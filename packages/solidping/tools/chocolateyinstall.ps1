$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/solidping/solidping/releases/download/v0.78.0/solidping-windows-amd64.zip'
  checksum64     = '4994ea271c0bb2552c3a0f6905c7b8d13231cc8dc1194d2eee264ef2d905e55c'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
