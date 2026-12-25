$ErrorActionPreference = 'Stop'

$previousToken = $env:SONAR_TOKEN
$temporaryToken = $null
$tokenPointer = [IntPtr]::Zero

try {
    if ([string]::IsNullOrWhiteSpace($env:SONAR_TOKEN)) {
        $temporaryToken = Read-Host 'Jeton SonarQube' -AsSecureString
        $tokenPointer = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($temporaryToken)
        $env:SONAR_TOKEN = [Runtime.InteropServices.Marshal]::PtrToStringBSTR($tokenPointer)
    }

    mvn.cmd -B clean verify org.sonarsource.scanner.maven:sonar-maven-plugin:5.5.0.6356:sonar `
        '-Dsonar.host.url=http://localhost:9000'

    if ($LASTEXITCODE -ne 0) {
        throw "L'analyse SonarQube a échoué (code $LASTEXITCODE)."
    }
}
finally {
    if ($null -ne $temporaryToken) { $temporaryToken.Dispose() }
    if ($tokenPointer -ne [IntPtr]::Zero) { [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($tokenPointer) }
    $env:SONAR_TOKEN = $previousToken
}

Write-Host 'Analyse terminée. Ouvrir http://localhost:9000/dashboard?id=tp28-sonarqube-local'
