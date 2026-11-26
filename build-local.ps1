param(
    [string]$JdkPath = 'C:\Program Files\Zulu\zulu-25',
    [string[]]$GradleTasks = @('build')
)

$ErrorActionPreference = 'Stop'
if (-not (Test-Path -LiteralPath (Join-Path $JdkPath 'bin\javac.exe'))) {
    throw '找不到 JDK，請透過 -JdkPath 指定 JDK 25 的目錄。'
}

# 僅在本次執行期間指定 JDK，不修改系統設定。
$previousJavaHome = $env:JAVA_HOME
$previousGradleHome = $env:GRADLE_USER_HOME
try {
    $env:JAVA_HOME = $JdkPath
    $env:GRADLE_USER_HOME = Join-Path $PSScriptRoot '.gradle-user-home'
    & "$PSScriptRoot\gradlew.bat" "-Dorg.gradle.java.home=$JdkPath" @GradleTasks
    if ($LASTEXITCODE -ne 0) {
        throw "Gradle 建置失敗，結束代碼：$LASTEXITCODE"
    }
}
finally {
    $env:JAVA_HOME = $previousJavaHome
    $env:GRADLE_USER_HOME = $previousGradleHome
}
