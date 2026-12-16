$ErrorActionPreference = 'Stop'
$images = @('vista-v332-runtime:20261207', 'vista-v332-agent-base:20261207', 'kairo-opencode-reference:1.0.0')
foreach ($image in $images) {
    docker pull "ghcr.io/iamlv/$image"
    if ($LASTEXITCODE -ne 0) { throw "Pull failed for $image" }
    docker tag "ghcr.io/iamlv/$image" $image
    if ($LASTEXITCODE -ne 0) { throw "Tag failed for $image" }
}
