@echo off
if not exist data mkdir data
echo Downloading dataset...
curl -L -o data/tandt_db.zip https://repo-sam.inria.fr/fungraph/3d-gaussian-splatting/datasets/input/tandt_db.zip
echo Extracting dataset...
tar -xf data/tandt_db.zip -C data
echo Done.
