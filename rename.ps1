# 把目录中的照片按拍摄顺序重命名为 1.jpg ~ 47.jpg
# 用法：把本脚本放到照片所在文件夹，右键用 PowerShell 运行，或在该目录执行 .\rename.ps1
$ErrorActionPreference = 'Stop'

$map = @(
    @{ src = 'IMG_20261130_081803.jpg'; dst = '1.jpg' },
    @{ src = 'IMG_20261130_081810.jpg'; dst = '2.jpg' },
    @{ src = 'IMG_20261130_081853.jpg'; dst = '3.jpg' },
    @{ src = 'IMG_20261130_093932.jpg'; dst = '4.jpg' },
    @{ src = 'IMG_20261130_093935.jpg'; dst = '5.jpg' },
    @{ src = 'IMG_20261130_093938.jpg'; dst = '6.jpg' },
    @{ src = 'IMG_20261130_093939.jpg'; dst = '7.jpg' },
    @{ src = 'IMG_20261130_093940.jpg'; dst = '8.jpg' },
    @{ src = 'IMG_20261130_095909.jpg'; dst = '9.jpg' },
    @{ src = 'IMG_20261130_095915.jpg'; dst = '10.jpg' },
    @{ src = 'IMG_20261130_095917.jpg'; dst = '11.jpg' },
    @{ src = 'IMG_20261130_095934.jpg'; dst = '12.jpg' },
    @{ src = 'IMG_20261130_100542.jpg'; dst = '13.jpg' },
    @{ src = 'IMG_20261130_100543.jpg'; dst = '14.jpg' },
    @{ src = 'IMG_20261130_100718.jpg'; dst = '15.jpg' },
    @{ src = 'IMG_20261130_100723.jpg'; dst = '16.jpg' },
    @{ src = 'IMG_20261130_101434.jpg'; dst = '17.jpg' },
    @{ src = 'IMG_20261130_101437.jpg'; dst = '18.jpg' },
    @{ src = 'IMG_20261130_101441.jpg'; dst = '19.jpg' },
    @{ src = 'IMG_20261130_101450.jpg'; dst = '20.jpg' },
    @{ src = 'IMG_20261130_101517.jpg'; dst = '21.jpg' },
    @{ src = 'IMG_20261130_101723.jpg'; dst = '22.jpg' },
    @{ src = 'IMG_20261130_101906.jpg'; dst = '23.jpg' },
    @{ src = 'IMG_20261130_102432.jpg'; dst = '24.jpg' },
    @{ src = 'IMG_20261130_102436.jpg'; dst = '25.jpg' },
    @{ src = 'IMG_20261130_102720.jpg'; dst = '26.jpg' },
    @{ src = 'IMG_20261130_102721.jpg'; dst = '27.jpg' },
    @{ src = 'IMG_20261130_103403.jpg'; dst = '28.jpg' },
    @{ src = 'IMG_20261130_103430.jpg'; dst = '29.jpg' },
    @{ src = 'IMG_20261130_103431.jpg'; dst = '30.jpg' },
    @{ src = 'IMG_20261130_103433.jpg'; dst = '31.jpg' },
    @{ src = 'IMG_20261130_103555.jpg'; dst = '32.jpg' },
    @{ src = 'IMG_20261130_103556.jpg'; dst = '33.jpg' },
    @{ src = 'IMG_20261130_105028.jpg'; dst = '34.jpg' },
    @{ src = 'IMG_20261130_105037.jpg'; dst = '35.jpg' },
    @{ src = 'IMG_20261130_105039.jpg'; dst = '36.jpg' },
    @{ src = 'IMG_20261130_105056.jpg'; dst = '37.jpg' },
    @{ src = 'IMG_20261130_105103.jpg'; dst = '38.jpg' },
    @{ src = 'IMG_20261130_105132.jpg'; dst = '39.jpg' },
    @{ src = 'IMG_20261130_105139.jpg'; dst = '40.jpg' },
    @{ src = 'IMG_20261130_110334.jpg'; dst = '41.jpg' },
    @{ src = 'IMG_20261130_110840.jpg'; dst = '42.jpg' },
    @{ src = 'IMG_20261130_110913.jpg'; dst = '43.jpg' },
    @{ src = 'IMG_20261130_111539.jpg'; dst = '44.jpg' },
    @{ src = 'IMG_20261130_113631.jpg'; dst = '45.jpg' },
    @{ src = 'IMG_20261130_131010.jpg'; dst = '46.jpg' },
    @{ src = 'IMG_20261130_131011.jpg'; dst = '47.jpg' }
)

foreach ($item in $map) {
    if (Test-Path $item.src) {
        Copy-Item $item.src $item.dst -Force
        Write-Host ('已生成 ' + $item.dst)
    } else {
        Write-Warning ('缺少 ' + $item.src)
    }
}
