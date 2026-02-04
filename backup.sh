#!/bin/bash
#
#this script is to backup user's home directory to /tmp/.


user=$(whoami)
input=/home/$user
output=/tmp/${user}_home_$(date +%y-%m-%d_%H%M%S).tar.gz


#spicing up our previous script by adding functions
#the functionn total_files reports a total number of files for a given directory

function total_files {
	find $1 -type f | wc -l
}

#the function total_directories reports a total number of directories for a given directory


function total_directories {
        find $1 -type d | wc -l
}

tar -czf $output $input 2> /dev/null

echo -n "Files to be included:"
total_files $input

echo -n "Directories to be included:"
total_directories $input

echo "backup of the $input completed!" 

echo "Details about the output backup file:"
ls -l $output
