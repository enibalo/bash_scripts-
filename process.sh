#!  /bin/sh 
# Sort the processes of the current user by mem or cpu usage
ps ux --sort="-%$1"  | sed 1d | head -n "$2"




