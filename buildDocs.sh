#bin/bash!
cd ~/Repositories/goGPS_MATLAB.wiki
cp -f ./docs/Home.md ./docs/index.md
mkdocs build
rm -Rf ../goGPS_Website/wiki
mv ./site ../goGPS_Website/wiki