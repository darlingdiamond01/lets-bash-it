#!/bin/bash
#
#welcome message


greeting="Welcome"
user=$(whoami)
day=$(date +%A)

echo "$greeting back $user! Today is $day, which is the best day of the week."
echo "yout Bash shell version is: $BASH_VERSION. Enjoy!"


#Let’s look at the script more closely. First, we have declared a variable greeting and assigned a string value Welcome to it. The next variable user contains a value of user name running a shell session. This is done through a technique called command substitution. Meaning that the output of the whoami command will be directly assigned to the user variable. The same goes for our next variable day which holds a name of today’s day produced by date +%A command.

#The second part of the script utilises the echo command to print a message while substituting variable names now prefixed by $ sign with their relevant values. In case you wonder about the last variable used $BASH_VERSION know that this is a so called internal variable defined as part of your shell.
