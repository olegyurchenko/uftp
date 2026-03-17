TEMPLATE = app
CONFIG += console
CONFIG -= app_bundle
CONFIG -= qt

SOURCES += \
  controlChannel/controlChannel.c \
  dataChannel/dataChannel.c \
  ftpCommandElaborate.c \
  ftpData.c \
  ftpServer.c \
  library/auth.c \
  library/configRead.c \
  library/connection.c \
  library/daemon.c \
  library/dynamicMemory.c \
  library/dynamicVectors.c \
  library/errorHandling.c \
  library/fileManagement.c \
  library/log.c \
  library/openSsl.c \
  library/serverHelpers.c \
  library/signals.c \
  uFTP.c

INCLUDEPATH += \
controlChannel \
dataChannel \
library \
.

LIBS += -lpthread
#DEFINES += PAM_SUPPORT_ENABLED
DEFINES += LARGE_FILE_SUPPORT_ENABLED _LARGEFILE64_SOURCE
DEFINES += IPV6_ENABLED
DEFINES += ENABLE_PRINTF
DEFINES += ENABLE_PRINTF_ERROR

