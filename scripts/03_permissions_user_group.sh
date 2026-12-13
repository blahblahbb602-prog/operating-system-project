#!/usr/bin/env bash
# 03_permissions_user_group.sh  (Section 4.3)
# chmod demo in a SAFE test folder + user/group information.
# Permissions:  r = read (4)   w = write (2)   x = execute (1)
# Order for every file/dir: owner | group | others     e.g. 750 = rwxr-x---
# Usage: ./03_permissions_user_group.sh

TEST_DIR="./test_permissions"
mkdir -p "$TEST_DIR/subdir"
printf 'permission test file\n' > "$TEST_DIR/demo.txt"
printf '#!/usr/bin/env bash\necho hello from script\n' > "$TEST_DIR/run_me.sh"

echo "== Explanation =="
cat <<'EOF'
r (read)    : file -> view contents | directory -> list entries
w (write)   : file -> edit contents | directory -> create/delete entries
x (execute) : file -> run as program| directory -> enter / traverse it
chmod 644   : owner rw- , group r-- , others r--   (normal text file)
chmod 755   : owner rwx , group r-x , others r-x   (normal program / dir)
chmod 750   : owner rwx , group r-x , others ---   (private to group)
chmod 700   : owner rwx , group --- , others ---   (private to owner only)
EOF

echo
echo "== Applying chmod and showing the result with ls -l =="
chmod 644 "$TEST_DIR/demo.txt"   && echo "chmod 644 demo.txt"   || exit 1
chmod 755 "$TEST_DIR/run_me.sh"  && echo "chmod 755 run_me.sh (now executable: ./test_permissions/run_me.sh)"
chmod 750 "$TEST_DIR/subdir"     && echo "chmod 750 subdir"
chmod 700 "$TEST_DIR/demo.txt"   && echo "chmod 700 demo.txt (private)"
ls -l "$TEST_DIR"
echo "-- numeric view (stat) --"
stat -c '%a %n' "$TEST_DIR"/* 2>/dev/null || stat "$TEST_DIR"/*

echo
echo "== Running the now-executable script =="
bash "$TEST_DIR/run_me.sh"

echo
echo "== Restore a readable demo permission so the demo can be re-run =="
chmod 644 "$TEST_DIR/demo.txt"
ls -l "$TEST_DIR"

echo
echo "== User / group information =="
echo "-- whoami : current username";        whoami
echo "-- id     : uid, gid, group memberships"; id
echo "-- groups : groups this user belongs to"; groups
echo "-- who    : who is logged in";         who
echo "-- first 5 users in /etc/passwd (head)"; head -n 5 /etc/passwd
echo "-- groups in /etc/group (head)";        head -n 5 /etc/group
echo "-- getent group sudo (does group sudo exist?)"; getent group sudo || echo "(no sudo group)"

echo
echo "== User/group ADMINISTRATION (demonstrated safely) =="
if [ "$(id -u)" -eq 0 ]; then
    echo "Running as root - administration commands would be permitted here,"
    echo "e.g. useradd, usermod, groupadd, userdel. We do NOT run them by"
    echo "default so the demo machine is not filled with test accounts."
else
    echo "Not running as root (uid=$(id -u)), so creating users is NOT done."
    echo "On Ubuntu, with permission, the commands are:"
    cat <<'EOF'
    sudo groupadd os_project_group          # create a group
    sudo useradd -m -G os_project_group testuser   # create user in that group
    id testuser                              # verify
    sudo userdel -r testuser                 # clean up (removes home too)
    sudo groupdel os_project_group           # clean up group
EOF
fi
echo "Done. Only files inside $TEST_DIR were modified."
exit 0
