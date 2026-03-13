<?xml version="1.0" encoding="UTF-8"?>
<Algo>
    <description courant="FIN_ALGORITHME" texte=""/>
    <extension extnom="inactif"/>
    <fonction fctcode="" fctetat="inactif"/>
    <F2 F2defaut="" F2lignes="" F2para="" F2etat="inactif"/>
    <repere repcode="-10#10#-10#10#2#2" repetat="inactif"/>
    <param epaisseurPoint="2" nbDecimales="8" maxBoucle="500000" totalAffichages="1000" epaisseurLigne="2" arrondiAuto="vrai" totalBoucles="5000000"/>
    <item code="200#declarationfonctions" algoitem="FONCTIONS_UTILISEES"/>
    <item code="100#declarationsvariables" algoitem="VARIABLES">
        <item code="1#NOMBRE#n" algoitem="n EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#i" algoitem="i EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#j" algoitem="j EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#S" algoitem="S EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#M" algoitem="M EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#max" algoitem="max EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#min" algoitem="min EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#posmax" algoitem="posmax EST_DU_TYPE NOMBRE"/>
        <item code="1#NOMBRE#posmin" algoitem="posmin EST_DU_TYPE NOMBRE"/>
        <item code="1#LISTE#T" algoitem="T EST_DU_TYPE LISTE"/>
        <item code="1#NOMBRE#temp" algoitem="temp EST_DU_TYPE NOMBRE"/>
    </item>
    <item code="101#debutalgo" algoitem="DEBUT_ALGORITHME">
        <item code="4#Entrer n#0" algoitem="AFFICHER &quot;Entrer n&quot;"/>
        <item code="2#n#pasliste" algoitem="LIRE n"/>
        <item code="5#S#0#pasliste" algoitem="S PREND_LA_VALEUR 0"/>
        <item code="12#i#1#n" algoitem="POUR i ALLANT_DE 1 A n">
            <item code="13#debutpour" algoitem="DEBUT_POUR"/>
            <item code="4#entrer un nombre#0" algoitem="AFFICHER &quot;entrer un nombre&quot;"/>
            <item code="2#T#i" algoitem="LIRE T[i]"/>
            <item code="5#S#S+T[i]#pasliste" algoitem="S PREND_LA_VALEUR S+T[i]"/>
            <item code="6#i=1" algoitem="SI (i=1) ALORS">
                <item code="7#debutsi" algoitem="DEBUT_SI"/>
                <item code="5#max#T[i]#pasliste" algoitem="max PREND_LA_VALEUR T[i]"/>
                <item code="5#min#T[I]#pasliste" algoitem="min PREND_LA_VALEUR T[I]"/>
                <item code="5#posmax#1#pasliste" algoitem="posmax PREND_LA_VALEUR 1"/>
                <item code="5#posmin#1#pasliste" algoitem="posmin PREND_LA_VALEUR 1"/>
                <item code="8#finsi" algoitem="FIN_SI"/>
                <item code="9#sinon" algoitem="SINON">
                    <item code="10#debutsinon" algoitem="DEBUT_SINON"/>
                    <item code="6#T[i]>max" algoitem="SI (T[i]>max) ALORS">
                        <item code="7#debutsi" algoitem="DEBUT_SI"/>
                        <item code="5#max#T[i]#pasliste" algoitem="max PREND_LA_VALEUR T[i]"/>
                        <item code="5#posmax#i#pasliste" algoitem="posmax PREND_LA_VALEUR i"/>
                        <item code="8#finsi" algoitem="FIN_SI"/>
                    </item>
                    <item code="6#T[i]&lt;min" algoitem="SI (T[i]&lt;min) ALORS">
                        <item code="7#debutsi" algoitem="DEBUT_SI"/>
                        <item code="5#min#T[i]#pasliste" algoitem="min PREND_LA_VALEUR T[i]"/>
                        <item code="5#posmin#i#pasliste" algoitem="posmin PREND_LA_VALEUR i"/>
                        <item code="8#finsi" algoitem="FIN_SI"/>
                    </item>
                    <item code="11#finsinon" algoitem="FIN_SINON"/>
                </item>
            </item>
            <item code="14#finpour" algoitem="FIN_POUR"/>
        </item>
        <item code="5#M#S/n#pasliste" algoitem="M PREND_LA_VALEUR S/n"/>
        <item code="3#S#0#pasliste" algoitem="AFFICHER S"/>
        <item code="3#M#0#pasliste" algoitem="AFFICHER M"/>
        <item code="3#max#0#pasliste" algoitem="AFFICHER max"/>
        <item code="3#posmax#0#pasliste" algoitem="AFFICHER posmax"/>
        <item code="3#min#0#pasliste" algoitem="AFFICHER min"/>
        <item code="3#posmin#0#pasliste" algoitem="AFFICHER posmin"/>
        <item code="12#i#1#n-1" algoitem="POUR i ALLANT_DE 1 A n-1">
            <item code="13#debutpour" algoitem="DEBUT_POUR"/>
            <item code="12#j#i+1#n" algoitem="POUR j ALLANT_DE i+1 A n">
                <item code="13#debutpour" algoitem="DEBUT_POUR"/>
                <item code="6#T[i]>T[j]" algoitem="SI (T[i]>T[j]) ALORS">
                    <item code="7#debutsi" algoitem="DEBUT_SI"/>
                    <item code="5#temp#T[i]#pasliste" algoitem="temp PREND_LA_VALEUR T[i]"/>
                    <item code="5#T#T[j]#i" algoitem="T[i] PREND_LA_VALEUR T[j]"/>
                    <item code="5#T#temp#j" algoitem="T[j] PREND_LA_VALEUR temp"/>
                    <item code="8#finsi" algoitem="FIN_SI"/>
                </item>
                <item code="14#finpour" algoitem="FIN_POUR"/>
            </item>
            <item code="14#finpour" algoitem="FIN_POUR"/>
        </item>
        <item code="4#ordre croissant#0" algoitem="AFFICHER &quot;ordre croissant&quot;"/>
        <item code="12#i#1#n" algoitem="POUR i ALLANT_DE 1 A n">
            <item code="13#debutpour" algoitem="DEBUT_POUR"/>
            <item code="3#T#0#i" algoitem="AFFICHER T[i]"/>
            <item code="14#finpour" algoitem="FIN_POUR"/>
        </item>
        <item code="4#ordre decroissant#0" algoitem="AFFICHER &quot;ordre decroissant&quot;"/>
        <item code="12#i#1#n" algoitem="POUR i ALLANT_DE 1 A n">
            <item code="13#debutpour" algoitem="DEBUT_POUR"/>
            <item code="3#T#0#i" algoitem="AFFICHER T[i]"/>
            <item code="14#finpour" algoitem="FIN_POUR"/>
        </item>
    </item>
    <item code="102#finalgo" algoitem="FIN_ALGORITHME"/>
</Algo>
