cmake_minimum_required(VERSION 3.13)
project(omega_ploutus_app C)

find_package(flipperzero-sdk REQUIRED)

add_flipperzero_app(omega_ploutus_app
    SOURCES omega_ploutus_app.c
    APP_MANIFEST application.fam
)
