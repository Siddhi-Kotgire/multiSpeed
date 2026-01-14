@echo off
echo Starting all OpenFAST cases...

REM Record start time
set STARTTIME=%TIME%

REM Convert start time to seconds
for /F "tokens=1-3 delims=:." %%a in ("%STARTTIME%") do (
    set /A start_seconds=%%a*3600 + %%b*60 + %%c
)

start "" "C:\Users\PZWind-SiddhiK\OneDrive\Desktop\openfast_x64.exe" DLC11_08_mps_steady.fst
start "" "C:\Users\PZWind-SiddhiK\OneDrive\Desktop\openfast_x64.exe" DLC11_12_mps_steady.fst
start "" "C:\Users\PZWind-SiddhiK\OneDrive\Desktop\openfast_x64.exe" DLC11_14_mps_steady.fst
start "" "C:\Users\PZWind-SiddhiK\OneDrive\Desktop\openfast_x64.exe" DLC11_16_mps_steady.fst
start "" "C:\Users\PZWind-SiddhiK\OneDrive\Desktop\openfast_x64.exe" DLC11_18_mps_steady.fst
start "" "C:\Users\PZWind-SiddhiK\OneDrive\Desktop\openfast_x64.exe" DLC11_20_mps_steady.fst
start "" "C:\Users\PZWind-SiddhiK\OneDrive\Desktop\openfast_x64.exe" DLC11_22_mps_steady.fst
start "" "C:\Users\PZWind-SiddhiK\OneDrive\Desktop\openfast_x64.exe" DLC11_24_mps_steady.fst

REM Wait for all OpenFAST processes to finish
:WAITLOOP
tasklist /FI "IMAGENAME eq openfast.exe" 2>NUL | find /I "openfast.exe" >NUL
IF NOT ERRORLEVEL 1 (
    timeout /t 2 /nobreak > NUL
    goto WAITLOOP
)

REM Record end time
set ENDTIME=%TIME%

REM Convert end time to seconds
for /F "tokens=1-3 delims=:." %%a in ("%ENDTIME%") do (
    set /A end_seconds=%%a*3600 + %%b*60 + %%c
)

REM Calculate elapsed time
set /A elapsed=end_seconds - start_seconds

REM Print results
echo.
echo Start Time:   %STARTTIME%
echo End Time:     %ENDTIME%
echo Elapsed Time: %elapsed% seconds
echo.
pause