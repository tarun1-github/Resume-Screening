# ============================================================
# FITMENT.AI — Recruitment Intelligence Platform
# Permanent Startup Script
# ============================================================

$ProjectPath = "e:\Projects\resume-screening-agent"

$LogDirectory = "$ProjectPath\data\logs"

$LogFile = "$LogDirectory\portal-startup.log"

$Port = 8503

# ============================================================
# CREATE LOG DIRECTORY
# ============================================================

if (-not (Test-Path $LogDirectory)) {

    New-Item `
        -ItemType Directory `
        -Path $LogDirectory `
        -Force | Out-Null
}


# ============================================================
# STARTUP LOG
# ============================================================

"============================================================" |
    Out-File $LogFile -Append

"FITMENT.AI Recruitment Intelligence Platform Startup" |
    Out-File $LogFile -Append

"Startup Time: $(Get-Date)" |
    Out-File $LogFile -Append

"============================================================" |
    Out-File $LogFile -Append


try {

    # ========================================================
    # PROJECT DIRECTORY
    # ========================================================

    "Changing directory to: $ProjectPath" |
        Out-File $LogFile -Append

    Set-Location $ProjectPath

    "Current directory: $(Get-Location)" |
        Out-File $LogFile -Append


    # ========================================================
    # PYTHON EXECUTABLE
    # ========================================================

    $Python = "$ProjectPath\.venv\Scripts\python.exe"

    if (-not (Test-Path $Python)) {

        throw "Python executable not found: $Python"
    }

    "Python found: $Python" |
        Out-File $LogFile -Append


    # ========================================================
    # START STREAMLIT PORTAL
    # ========================================================

    "Starting FITMENT.AI Portal on port $Port..." |
        Out-File $LogFile -Append

    "URL: http://10.106.44.24:$Port" |
        Out-File $LogFile -Append

    "============================================================" |
        Out-File $LogFile -Append


    & $Python -m streamlit run "$ProjectPath\app.py" `
        --server.port $Port `
        --server.address 0.0.0.0 `
        --server.headless true `
        *>> $LogFile
}


catch {

    "============================================================" |
        Out-File $LogFile -Append

    "ERROR: $($_.Exception.Message)" |
        Out-File $LogFile -Append

    "STACK: $($_.ScriptStackTrace)" |
        Out-File $LogFile -Append

    "============================================================" |
        Out-File $LogFile -Append

    exit 1
}
