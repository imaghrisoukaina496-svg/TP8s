
#!/usr/bin/env bash

# Script de sauvegarde et restauration MySQL
DB=universite
TEST_DB=universite_test
USER=root

echo "=== Sauvegarde complète ==="
mysqldump -u $USER -p \
  --routines --triggers --events \
  --single-transaction \
  $DB > universite_full.sql

echo "=== Sauvegarde structure seule ==="
mysqldump -u $USER -p --no-data $DB > universite_schema.sql

echo "=== Sauvegarde données seules ==="
mysqldump -u $USER -p --no-create-info $DB > universite_data.sql

echo "=== Restauration base de test ==="
mysql -u $USER -p -e "DROP DATABASE IF EXISTS $TEST_DB; CREATE DATABASE $TEST_DB;"
mysql -u $USER -p $TEST_DB < universite_full.sql

echo "=== Analyse et optimisation ==="
mysql -u $USER -p -e "
USE $TEST_DB;
ANALYZE TABLE inscription;
OPTIMIZE TABLE inscription;
"

echo "=== Fin du script ==="
