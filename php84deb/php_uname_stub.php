<?php
/**
 * Fake php_uname() - real one is disabled via disable_functions.
 * Works on PHP 8.0+ only (disabled functions can be redefined).
 */
if (!function_exists('php_uname')) {
    function php_uname(string $mode = 'a'): string
    {
        $info = [
            's' => 'Linux',            // OS name
            'n' => 'webserver',        // hostname
            'r' => '5.9.9',            // release
            'v' => '#1 SMP',           // version
            'm' => 'x86_64',           // machine type
        ];

        $mode = $mode === '' ? 'a' : $mode[0];

        if ($mode === 'a') {
            return implode(' ', $info);
        }

        return $info[$mode] ?? implode(' ', $info);
    }
}
