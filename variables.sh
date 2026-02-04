#!/bin/bash
#
#define a variable...

user="Alice"

echo "Holla, $user!"

#getting user's input

read -p "what's your favorite colour?" COLOUR

echo "$user's favorite colour is $COLOUR"

#store command's output

NOW=$(date)

echo "Current time is: $NOW"

