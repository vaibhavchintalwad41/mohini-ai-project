$ErrorActionPreference = "Stop"

$MAVEN_VERSION = "3.9.6"
$MAVEN_ZIP = "apache-maven-${MAVEN_VERSION}-bin.zip"
$MAVEN_URL = "https://archive.apache.org/dist/maven/maven-3/${MAVEN_VERSION}/binaries/${MAVEN_ZIP}"
$MAVEN_DIR = "$PSScriptRoot\.maven"
$MVN_CMD = "$MAVEN_DIR\apache-maven-${MAVEN_VERSION}\bin\mvn.cmd"

Write-Host ""
Write-Host "  MOHINI AI - Building Application (via embedded Maven)" -ForegroundColor Cyan
Write-Host ""

# Ensure a valid JAVA_HOME (needs a JDK because Maven compiles with javac)
function Test-JdkHome([string]$JdkHome) {
    if ([string]::IsNullOrWhiteSpace($JdkHome)) { return $false }
    $javac = Join-Path $JdkHome "bin\javac.exe"
    $java  = Join-Path $JdkHome "bin\java.exe"
    return (Test-Path $javac) -and (Test-Path $java)
}

if (-not (Test-JdkHome $env:JAVA_HOME)) {
    try {
        $javacCmd = Get-Command javac.exe -ErrorAction Stop
        $jdkBin = Split-Path $javacCmd.Path -Parent
        $jdkHome = Split-Path $jdkBin -Parent
        if (Test-JdkHome $jdkHome) {
            $env:JAVA_HOME = $jdkHome
            Write-Host "Using detected JDK at JAVA_HOME=$env:JAVA_HOME" -ForegroundColor DarkGray
        }
    } catch {
        # fall through to error below
    }
}

if (-not (Test-JdkHome $env:JAVA_HOME)) {
    try {
        $javaHomeLine = (& java.exe -XshowSettings:properties -version 2>&1 | Select-String -Pattern '^\s*java\.home\s*=' | Select-Object -First 1)
        if ($null -ne $javaHomeLine) {
            $javaHome = ($javaHomeLine.Line -split '=', 2)[1].Trim()
            if (Test-JdkHome $javaHome) {
                $env:JAVA_HOME = $javaHome
                Write-Host "Using JDK from java.home at JAVA_HOME=$env:JAVA_HOME" -ForegroundColor DarkGray
            }
        }
    } catch {
        # fall through to error below
    }
}

if (-not (Test-JdkHome $env:JAVA_HOME)) {
    Write-Host "JAVA_HOME is not set to a valid JDK. Please install a JDK (11+) and set JAVA_HOME to the JDK folder." -ForegroundColor Red
    Write-Host "Example: JAVA_HOME=C:\Program Files\Java\jdk-21.0.2" -ForegroundColor Yellow
    exit 1
}

if (-Not (Test-Path $MVN_CMD)) {
    Write-Host "Maven not found. Downloading Apache Maven $MAVEN_VERSION..." -ForegroundColor Yellow
    if (-Not (Test-Path $MAVEN_DIR)) {
        New-Item -ItemType Directory -Force -Path $MAVEN_DIR | Out-Null
    }
    
    $zipPath = Join-Path $MAVEN_DIR $MAVEN_ZIP
    $ProgressPreference = 'SilentlyContinue'
    Invoke-WebRequest -Uri $MAVEN_URL -OutFile $zipPath -UseBasicParsing
    
    Write-Host "Extracting Maven..." -ForegroundColor Yellow
    Expand-Archive $zipPath -DestinationPath $MAVEN_DIR -Force
    Remove-Item $zipPath
}

Write-Host "Compiling and packaging project (downloading dependencies via Maven)..." -ForegroundColor Yellow
& $MVN_CMD clean package

if ($LASTEXITCODE -ne 0) {
    Write-Host "Compilation FAILED!" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "BUILD SUCCESSFUL!" -ForegroundColor Green
Write-Host "Run: java -jar target/MohiniAI-1.0.jar" -ForegroundColor Cyan
Write-Host ""
