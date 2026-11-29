@echo off
rem Lance Revive sans Docker : base H2 en memoire + jeu de demonstration, puis ouvrir http://localhost:8080
cd /d %~dp0
gradlew.bat bootRun --args="--spring.profiles.active=h2,demo"
