"""Turn observations into image files OpenCode can inspect with read."""
import json
from pathlib import Path
import subprocess

from PIL import Image, ImageDraw


def split_image(filename, height=800):
    path = Path(filename)
    with Image.open(path) as source:
        if source.height <= height:
            return []
        folder = path.with_suffix('.tiles')
        folder.mkdir(exist_ok=True)
        tiles = []
        for index, y in enumerate(range(0, source.height, height)):
            target = folder / f'{index:03d}-y{y}.png'
            source.crop((0, y, source.width, min(y + height, source.height))).save(target)
            tiles.append({'path': str(target.resolve()), 'y': y})
    (folder / 'manifest.json').write_text(json.dumps(tiles, indent=2))
    print('Full-page tiles (original width; inspect EACH with read):')
    for tile in tiles:
        print(tile['path'])
    return tiles


def extract_frames(filename, fps=2):
    path = Path(filename).resolve()
    folder = path.with_suffix('.frames')
    folder.mkdir(exist_ok=True)
    for pattern in ('[0-9][0-9][0-9][0-9].png', 'sheet-[0-9][0-9].png'):
        for previous in folder.glob(pattern):
            previous.unlink()
    subprocess.run(['ffmpeg', '-hide_banner', '-loglevel', 'error', '-i', str(path),
                    '-vf', f'fps={fps}', '-y', str(folder / '%04d.png')], check=True)
    frames = [{'path': str(p), 'time_sec': round(i / fps, 3)}
              for i, p in enumerate(sorted(folder.glob('[0-9][0-9][0-9][0-9].png')))]
    if not frames:
        raise RuntimeError('Video produced no readable frames')
    sheets = []
    for start in range(0, len(frames), 6):
        batch = frames[start:start + 6]
        sheet = Image.new('RGB', (1280, 600), '#202020')
        draw = ImageDraw.Draw(sheet)
        for i, frame in enumerate(batch):
            with Image.open(frame['path']) as img:
                img.thumbnail((420, 270))
                x, y = (i % 3) * 426, (i // 3) * 300
                sheet.paste(img, (x, y + 24))
                draw.text((x + 4, y + 5), f"t={frame['time_sec']:.3f}s", fill='white')
        target = folder / f'sheet-{start // 6:02d}.png'
        sheet.save(target)
        sheets.append(str(target))
    manifest = {'video': str(path), 'fps': fps, 'frames': frames, 'sheets': sheets}
    (folder / 'manifest.json').write_text(json.dumps(manifest, indent=2))
    print('Timestamped contact sheets (inspect with read, then open detail frames):')
    for name in sheets:
        print(name)
    print('Original-resolution frames and timestamps:', folder / 'manifest.json')
    return manifest
