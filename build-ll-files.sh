# #!/bin/bash
# #Author: Supriya-Bhide
# #Purpose: Creates a single .ll file from multiple *.c files
# # ---------------------------------------------------------.

# directory=$1
# # current_dir=$(pwd)
# echo current directory:"$directory"
# # src_dir="$current_dir"/src  

# echo \*.c files directory:"$directory"
# NAMES_OF_LL_FILES=""

#  for c_file in "$directory"/*.c; do
#     lloutput $c_file
#     NAMES_OF_LL_FILES=$NAMES_OF_LL_FILES " " $c_file

# # run: llvm-link file1.ll file2.ll ... -o = output.bc
# # run llvm-dis output.bc -o=output.ll
# echo "$NAMES_OF_LL_FILES"

#!/bin/bash
#Author: Supriya-Bhide
#Purpose: Creates a single .ll file from multiple *.c files
# ---------------------------------------------------------.

# directory=$1
# echo \*.c files directory:"$directory"
# NAMES_OF_LL_FILES=""

# for c_file in "$directory"/*.c; do
#     ll_file="${c_file%.c}.ll"
#     clang-14 -S -emit-llvm "$c_file" -o "$ll_file"
#     NAMES_OF_LL_FILES="$NAMES_OF_LL_FILES $ll_file"
# done

# echo "$NAMES_OF_LL_FILES"
# llvm-link-14 -S $NAMES_OF_LL_FILES -o "$directory"/output.ll

# -------------------------------
directory=$1
echo \*.c files directory:"$directory"
NAMES_OF_LL_FILES=""

for c_file in "$directory"/*.c; do
    ll_file="${c_file%.c}.ll"
    clang-14 -S -emit-llvm -fcommon -DSPEC_CPU -DNDEBUG -DSPEC_CPU_LP64 "$c_file" -o "$ll_file" || exit 1
    NAMES_OF_LL_FILES="$NAMES_OF_LL_FILES $ll_file"
done

llvm-link-14 -S $NAMES_OF_LL_FILES -o "$directory"/output.ll && echo "Created $directory/output.ll"