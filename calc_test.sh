cd "$(dirname "${BASH_SOURCE[0]}")" || exit 1
repo=$PWD
out=$(bash calc.sh 2 3) && [ "$out" = 5 ] &&
out=$(bash calc.sh -2 3) && [ "$out" = 1 ] &&
out=$(cd / && bash "$repo/calc.sh" 2 3) && [ "$out" = 5 ] &&
echo ok
