#!/bin/bash

NAME=nxlog
VERSION=`ls -d nxlog-ce-*.*.*.tar.gz | head -n 1 | sed 's/nxlog-ce-\(.*\).tar.gz/\1/'`
DISTRO=RHEL`cut -d. -f1 /etc/redhat-release | rev | cut -d' ' -f1`

cd nxlog-*/packaging/redhat
TOPDIR=`pwd`/rpmbuild

MKDIRLIST="$TOPDIR/BUILD/$NAME-root $TOPDIR/RPMS $TOPDIR/SOURCES $TOPDIR/SPECS $TOPDIR/SRPMS"

for dirn in $MKDIRLIST
do
	mkdir -p $dirn
done


if test x$SPEC_FILE = 'x'; then
    SPEC_FILE="$NAME.spec.$DISTRO.in"
fi
RPM_SPEC="$TOPDIR/SPECS/$SPEC_FILE"

cp ../../../nxlog-*.tar.gz $TOPDIR/SOURCES/
cat $SPEC_FILE | sed s/@VERSION@/$VERSION/ > $SPEC_FILE
cp $SPEC_FILE $RPM_SPEC
cd "$TOPDIR/SPECS/"
rpmbuild -bb --define="_topdir $TOPDIR" --define="_tmppath $TOPDIR/tmp" --buildroot=$TOPDIR/BUILD/$NAME-root $SPEC_FILE


#echo "Cleaning up tempfiles"
#echo "rm -r $TOPDIR"
#rm -r $TOPDIR



