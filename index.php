<?php
define('ENVIRONMENT', isset($_SERVER['CI_ENV']) ? $_SERVER['CI_ENV'] : 'development');
switch (ENVIRONMENT) {
 case 'development': error_reporting(E_ALL & ~E_DEPRECATED & ~E_USER_DEPRECATED); ini_set('display_errors', 1); break;
 case 'testing': case 'production': ini_set('display_errors', 0); break;
 default: header('HTTP/1.1 503 Service Unavailable.', TRUE, 503); echo 'Environment tidak valid.'; exit(1);
}
$system_path = 'system';
$application_folder = 'application';
if (($_temp = realpath($system_path)) !== FALSE) $system_path = $_temp.DIRECTORY_SEPARATOR;
$system_path = rtrim($system_path, '/\\').DIRECTORY_SEPARATOR;
if (!is_dir($system_path)) { header('HTTP/1.1 503 Service Unavailable.', TRUE, 503); echo 'Folder system CodeIgniter tidak ditemukan. Letakkan folder system/ CodeIgniter 3 di samping index.php.'; exit(3); }
define('SELF', pathinfo(__FILE__, PATHINFO_BASENAME));
define('BASEPATH', $system_path);
define('FCPATH', dirname(__FILE__).DIRECTORY_SEPARATOR);
define('SYSDIR', basename(BASEPATH));
if (is_dir($application_folder)) {
 if (($_temp = realpath($application_folder)) !== FALSE) $application_folder = $_temp;
 define('APPPATH', $application_folder.DIRECTORY_SEPARATOR);
} else {
 if (!is_dir(BASEPATH.$application_folder.DIRECTORY_SEPARATOR)) { header('HTTP/1.1 503 Service Unavailable.', TRUE, 503); echo 'Folder application tidak ditemukan.'; exit(3); }
 define('APPPATH', BASEPATH.$application_folder.DIRECTORY_SEPARATOR);
}
if ( ! defined('VIEWPATH'))
{
	define('VIEWPATH', APPPATH.'views'.DIRECTORY_SEPARATOR);
}

require_once BASEPATH.'core/CodeIgniter.php';