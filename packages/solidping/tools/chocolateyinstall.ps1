$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/solidping/solidping/releases/download/v0.81.0/solidping-windows-amd64.zip'
  checksum64     = 'f06a1e1d490cd7c06abbd2dbbd01d365067ac553463b6f49334b74a976a2e69f'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
