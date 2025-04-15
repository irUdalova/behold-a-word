<?php

class DatabaseConnector {
  public static $connection;
  private function __construct() {
  }

  public static function getConnection() {
    if (!isset(DatabaseConnector::$connection)) {

      $host = 'localhost';
      $username = 'root';
      $password = '';
      $db_name = 'behold_a_word';


      mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT);
      try {
        DatabaseConnector::$connection = mysqli_connect($host, $username, $password, $db_name);
      } catch (mysqli_sql_exception $e) {
        echo "Error connection" . $e->getMessage();
        exit;
      }
    }
    return DatabaseConnector::$connection;
  }
}
