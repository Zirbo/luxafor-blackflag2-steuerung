#! /bin/bash -e
# requires root rights!

options="valid options: off red blue green yellow purple cyan austria"

echo $1

if [ "$1" = 'off' ]; then
  for i in {0..2}; do
    for colour in "red" "green" "blue"; do
      echo 0 > /sys/class/leds/luxafor3\:${colour}\:led${i}/brightness
    done
  done
elif [ "$1" = 'red' ]; then
  for i in {0..2}; do
    echo 20 > /sys/class/leds/luxafor3\:red\:led${i}/brightness
    for colour in "green" "blue"; do
      echo 0 > /sys/class/leds/luxafor3\:${colour}\:led${i}/brightness
    done
  done
elif [ "$1" = 'blue' ]; then
  for i in {0..2}; do
    echo 20 > /sys/class/leds/luxafor3\:blue\:led${i}/brightness
    for colour in "green" "red"; do
      echo 0 > /sys/class/leds/luxafor3\:${colour}\:led${i}/brightness
    done
  done
elif [ "$1" = 'green' ]; then
  for i in {0..2}; do
    echo 20 > /sys/class/leds/luxafor3\:green\:led${i}/brightness
    for colour in "blue" "red"; do
      echo 0 > /sys/class/leds/luxafor3\:${colour}\:led${i}/brightness
    done
  done
elif [ "$1" = 'yellow' ]; then
  for i in {0..2}; do
    echo 0 > /sys/class/leds/luxafor3\:blue\:led${i}/brightness
    for colour in "green" "red"; do
      echo 20 > /sys/class/leds/luxafor3\:${colour}\:led${i}/brightness
    done
  done
elif [ "$1" = 'purple' ]; then
  for i in {0..2}; do
    echo 0 > /sys/class/leds/luxafor3\:green\:led${i}/brightness
    for colour in "blue" "red"; do
      echo 20 > /sys/class/leds/luxafor3\:${colour}\:led${i}/brightness
    done
  done
elif [ "$1" = 'cyan' ]; then
  for i in {0..2}; do
    echo 0 > /sys/class/leds/luxafor3\:red\:led${i}/brightness
    for colour in "green" "blue"; do
      echo 20 > /sys/class/leds/luxafor3\:${colour}\:led${i}/brightness
    done
  done
elif [ "$1" = 'austria' ]; then
  echo 20 > /sys/class/leds/luxafor3\:red\:led0/brightness
  echo 20 > /sys/class/leds/luxafor3\:red\:led1/brightness
  echo 20 > /sys/class/leds/luxafor3\:red\:led2/brightness
  echo  0 > /sys/class/leds/luxafor3\:green\:led0/brightness
  echo 20 > /sys/class/leds/luxafor3\:green\:led1/brightness
  echo  0 > /sys/class/leds/luxafor3\:green\:led2/brightness
  echo  0 > /sys/class/leds/luxafor3\:blue\:led0/brightness
  echo 20 > /sys/class/leds/luxafor3\:blue\:led1/brightness
  echo  0 > /sys/class/leds/luxafor3\:blue\:led2/brightness
elif [ "$1" = '-h' ]; then
  echo $options
else
  echo "unknown colour"
  echo $options
fi
