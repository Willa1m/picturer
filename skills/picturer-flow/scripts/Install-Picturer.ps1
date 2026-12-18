[CmdletBinding()]
param([string]$Package,[switch]$Download,[switch]$Install)
$ErrorActionPreference='Stop'
$expected='A05DC9A63819C95E7175D0CB044CDD3BD23836233F73BE6E6A6664E10D03B4A6'
$url='https://github.com/Willa1m/picturer/releases/download/v1.17.0/Picturer-Windows-x64-1.17.0.zip'
if($Package -and $Download){throw 'Choose a local file or the official download, not both.'}
if($Download){
 $tempFolder=Join-Path ([IO.Path]::GetTempPath()) ('Picturer-'+[Guid]::NewGuid().ToString('N'))
 New-Item -ItemType Directory -Path $tempFolder -ErrorAction Stop |Out-Null
 $Package=Join-Path $tempFolder 'Picturer-Windows-x64-1.17.0.zip'
 Invoke-WebRequest -UseBasicParsing -Uri $url -OutFile $Package -TimeoutSec 120
}
if(!$Package){throw 'Supply -Package with a local ZIP or -Download. Add -Install only for a requested installation.'}
$zip=Get-Item -LiteralPath $Package -ErrorAction Stop
if($zip.PSProvider.Name -ne 'FileSystem' -or $zip.PSIsContainer -or $zip.Extension -ne '.zip'){throw 'Expected a ZIP file.'}
if((Get-FileHash -LiteralPath $zip.FullName -Algorithm SHA256).Hash -ne $expected){throw 'SHA256 mismatch. Nothing installed.'}
Write-Output 'Verified the Picturer 1.17.0 family ZIP.'
if(!$Install){return}
if($env:OS -ne 'Windows_NT' -or ![Environment]::Is64BitOperatingSystem){throw 'Use Windows x64.'}
$key='HKCU:\Software\Google\Chrome\NativeMessagingHosts\com.picturer.bridge'
$target=Join-Path $env:LOCALAPPDATA 'Programs\Picturer-Family'
if((Test-Path -LiteralPath $key) -or (Test-Path -LiteralPath $target)){throw 'Existing installation found. Do not overwrite or register twice. See setup.md.'}
Add-Type -AssemblyName System.IO.Compression.FileSystem
New-Item -Path $target -ItemType Directory -ErrorAction Stop|Out-Null
[IO.Compression.ZipFile]::ExtractToDirectory($zip.FullName,$target,[Text.Encoding]::UTF8)
$folders=@(Get-ChildItem -LiteralPath $target -Directory)
if($folders.Count -ne 1){throw 'Unexpected package layout.'}
$base=$folders[0].FullName
$extension=Join-Path $base 'extension'
$m=Get-Content -LiteralPath (Join-Path $extension 'manifest.json') -Encoding UTF8 -Raw|ConvertFrom-Json
if($m.version -ne '1.17.0' -or !(Test-Path -LiteralPath (Join-Path $base 'Picturer.exe'))){throw 'Version mismatch.'}
& (Join-Path $base 'register.ps1')
if(!(Test-Path -LiteralPath $key) -or (Get-Item -LiteralPath $key).GetValue('') -ne (Join-Path $base 'native.json')){throw 'Check registration.'}
Write-Output "Helper registered. In Chrome load this unpacked folder: $extension"
Write-Output 'The extension and sign-in still require your action. See page 1 in the PDF.'
