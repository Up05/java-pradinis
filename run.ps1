#!/bin/sh
# 
# Šitas skriptas sukompiliuoja, paleidžia ir išvalo Java failus. 
# manau, tai yra paprasčiausias būdas šitą daryti.
# 
# skriptą paleisti į konsolę(CMD/PowerShell/...) įrašykite:
#   powershell (Windows) > powershell run.ps1
#   shell/bash (kitur)   > sh run.ps1

javac *.java  # JAVA Compiler, sugeneruoja .class failus
java    Main  # surenka visus .class failus aplankale ir paleidžia Main.main()
rm    *.class # ReMove, ištrina .class failus

# 1. neverta naudoti su IntelliJ IDEA
# 2. java kode nenaudokit: `package bet.kas;` eilutės
# 3. failus reikia laikyti viename aplankale:
#
# mano-projektas
# ├ run.ps1 
# └ Main.java 
#
# .. o ne visur po biški:
#
# mano-projektas
# ├╴out
# └╴src
#   └╴me
#     └╴augustinas
#       └╴mano-projektas        
#         └╴java       
#           └╴Main.java 
