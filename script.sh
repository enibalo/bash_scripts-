#! /bin/sh

version=$(java -version 2>&1)

if echo "$version" | grep "command not found"
then
	echo "java is not installed"  >&2
	exit 1
fi

version_number=$(echo "$version" | grep -Eo "[0-9]*" | head -n1 )

if [ $version_number -lt  12 ]
then
	echo "java is installed but the version is less than java 11"
	exit 1
fi

echo "java version $version_number is installed"
exit 0
