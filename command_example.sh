#"!/bin/bash
# ./command_example.sh


file_absolute_path="$(readlink -f "$0")"
echo "$file_absolute_path"

# awk if and
awk 'NF >= 3 && NF < 5 {print "oneline:"$0}' test.txt
# エラーになる
# echo 'test.txt' | xargs awk 'NF >= 3 && NF < 5 print $0'


# awk if and
awk '
{
    if (NF >= 3 && NF < 5) {
        print "multiple line:"$0
    }
}
' test.txt

awk '
{
    if (NF >= 3 && NF < 5) {
        print "該当行:" $0
    }
}
' test.txt

