# memory total checker for processes
function memtotal
    smem -P $argv[1] -H | awk '!/python/ {sum += $6} END {print sum/1024 " MiB"}'
end
