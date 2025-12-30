
echo "Greetings"
#no. of files

Target_dir="."
echo "Starting count from $Target_dir"
no_of_files=$(find "$Target_dir" -type f | wc -l)
echo "tot files = $no_of_files"

#backup files

