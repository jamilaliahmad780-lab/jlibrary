$hash = 'f925916e2754e5e03f75dd58a5733251'
$common = @('admin','password','admin123','admin1234','admin@123','library','root','123456','12345678','admin12345','user','admin@1234','admin@12345','library123','phpgurukul','phpgurukul123','phpgurukul@123','Admin','Password','Admin123','Admin@123','Admin1234','Admin@1234','Library','Library123','Library@123')
function Get-MD5([string]$text) {
    $bytes = [System.Text.Encoding]::UTF8.GetBytes($text)
    return ([System.BitConverter]::ToString([System.Security.Cryptography.MD5]::Create().ComputeHash($bytes))).Replace('-','').ToLower()
}
foreach ($w in $common) {
    if (Get-MD5 $w -eq $hash) { Write-Output $w; exit }
}
# test patterns
foreach ($prefix in @('admin','Admin','password','Password','user','User','library','Library','phpgurukul','PhpGurukul')) {
    for ($i = 0; $i -le 9999; $i++) {
        $candidate = "$prefix$i"
        if (Get-MD5 $candidate -eq $hash) { Write-Output $candidate; exit }
    }
}
# test simple suffix patterns
foreach ($prefix in @('admin','Admin','password','Password','user','User','library','Library')) {
    foreach ($suffix in @('@123','@1234','@12345','123','1234','12345','!','!@#','$','@')) {
        $candidate = "$prefix$suffix"
        if (Get-MD5 $candidate -eq $hash) { Write-Output $candidate; exit }
    }
}
Write-Output 'no match'
