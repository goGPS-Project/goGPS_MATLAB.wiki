#bin/bash!
cd ~/Repositories/goGPS_MATLAB.wiki
cp -f ./docs/Home.md ./docs/index.md

# change rel path for mkdocs
for f in docs/*.md
do
	echo "Filtering - $f"
   sed -i.bk -e 's/[(].\/image/(tmp.image/g' $f
   sed -i.bk -e 's/[(].\//(..\//g' $f
   sed -i.bk -e 's/[(]tmp.image/(.\/image/g' $f
done