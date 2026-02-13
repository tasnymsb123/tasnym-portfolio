<?php
mysql_connect("localhost","root","");
mysql_select_db("bdcolis");

$cin=$_POST['cin'];
$np=$_POST['np'];
$adr=$_POST['adr'];
$cp=$_POST['cp'];
$fr=$_POST['fr'];
$tr=$_POST['tr'];

$er=mysql_query("select * from colis where cinexp='$cin'");
if(mysql_num_rows($er)==0)
echo("expediteur inexistant");
else{
    $dt=date("Y/m/d");
    $er=mysql_query("insert into colis values('','$dt','$np','$adr','$cp','$fr','0','$cin','$tr'");
    if($er)
    echo("enregistrement realise avec succes");
}
?>