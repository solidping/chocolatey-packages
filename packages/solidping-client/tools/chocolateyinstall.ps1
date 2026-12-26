$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/solidping/solidping/releases/download/v0.78.1/sp-windows-amd64.zip'
  checksum64     = 'd3e4952864b61bb12f7766839d1d14b90b584a68af243c9e94a6f21305f851b2'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
