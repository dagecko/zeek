# @TEST-DOC: Check that an errno string is included in the error message if -o is used and the file can't be opened
#
# @TEST-REQUIRES: test -x ${BUILD}/tools/systemd-generator/zeek-cluster-layout-generator
#
# @TEST-EXEC: mkdir out && chmod 200 out
# @TEST-EXEC-FAIL: ${BUILD}/tools/systemd-generator/zeek-cluster-layout-generator -o out
# @TEST-EXEC-FAIL: ${BUILD}/tools/systemd-generator/zeek-cluster-layout-generator -o out/cluster-layout.zeek
# @TEST-EXEC: test ! -f out/cluster-layout.zeek
# @TEST-EXEC: btest-diff .stderr
