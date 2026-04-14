ThisBuild / version := "0.1.0-SNAPSHOT"

ThisBuild / scalaVersion := "3.3.6"

lazy val tp1 = project in file("tps/tp1-repo")

lazy val practica = (project in file("."))
  .settings(
    name := "practica"
  )
  .aggregate(tp1)