robocopy "C:\JenkinsConfig\JenkinsWorkspace\mysample-project-2-dev" "C:\JenkinsConfig\PipelineConfig\mysample-project-2\dev\Package\Content\D_C\Build\Jenkins\workspace\CICD\cicd\obj\Release\Package\PackageTmp" /e

echo off
cls
echo
set Folder=C:\JenkinsConfig\PipelineConfig\mysample-project-2\dev\Deploy
set ZIPFILE=%Folder%\mysample-project-2-dev.zip
set SrcFolder=C:\JenkinsConfig\PipelineConfig\mysample-project-2\dev\Package\*

@echo on

cd %Folder%

del %ZIPFILE%

"c:\Program Files\7-Zip\7z.exe" a %ZIPFILE% "%SrcFolder%"
