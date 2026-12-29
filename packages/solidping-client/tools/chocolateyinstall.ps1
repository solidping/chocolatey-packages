$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/solidping/solidping/releases/download/v0.80.0/sp-windows-amd64.zip'
  checksum64     = '75d9909f6d7a0d292f80a3a12ef89804f979c478454b44a4a217174d55227d1d'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
