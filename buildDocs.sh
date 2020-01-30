#bin/bash!
cd ~/Repositories/goGPS_MATLAB.wiki
cp -f ./docs/Home.md ./docs/index.md

# change back to relative path
for f in docs/*.md
do
	echo "Filtering back - $f"
   sed -i.bk -e 's/[(][.][.]\//(.\//g' $f
done
rm docs/*.bk
mkdocs build

rm -Rf ../goGPS_Website/wiki
mv ./site ../goGPS_Website/wiki