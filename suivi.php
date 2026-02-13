<?php
mysql_connect("localhost","root","");
mysql_select_db("bdcolis");

echo"<table border=1
<tr><td>colis</td>
<td>date depot</td>
<td>destinaire</td>
<td>adresse destinaire</td>
<td>etat</td>
</tr>"
$er=mysql_query("select idcolis,datecolis,nomdest,adrdest,codepostal,etat from colis");
while ($t=mysql_fetch_array($er))
echo"<tr><td>$t[0]</td> <td>[$t1]</td> <td>[$t2]</td> <td>[$t3]</td> <td>[$t4]</td></tr>";
?>
