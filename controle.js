function verif(){
    cin=document.getElementById("cin").value;
    np=document.getElementById("np").value;
    adr=document.getElementById("adr").value;
    cp=document.getElementById("cp").value;
    fr1=document.getElementById("fr1").checked;
    fr2=document.getElementById("fr2").checked;
    tr=document.getElementById("tr").selectedIndex;

if(cin.length!=8 || isNaN(cin) ){alert("verife ton cin");return false;}
if( (cin.charAt(0)!=0) && (cin.charAt(0)!=1)){alert("verifie ton cin");return false;}
if(np<10 || np>100 || alpha(np)==false){alert("verifie ton nom et prenom");return false;}
if(cp.length!=4 || isNaN(cp)){alert("verife ton code postale");return false;}
if(fr1==false && fr2==false){alert("selection obligatoire de frafilite");return false;}
if(tr==0){alert("selection obligatoire dun transporteur");return false;}
return true;
}
function alpha(ch){
    i=0
    v=true
    while(i<ch.length && v){
        if((ch.charAt(i)>"A") && (ch.charAt(i)<"Z") && (ch.charAt(i)==""))
        {i++}
    
else{
        v=False
    }
    return v
}
}
