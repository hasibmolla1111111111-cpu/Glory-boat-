# classes4.dex

.class public Lcom/appff/FFApp;
.super Ljava/lang/Object;
.source "FFApp.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static initMain(Landroid/content/Context;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")V"
        }
    .end annotation

    .line 67
    new-instance v0, Lcom/appff/CvsView;

    invoke-direct {v0, p0}, Lcom/appff/CvsView;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-static {p0, v1, v0}, Lcom/appff/FFApp;->nativeInit(Landroid/content/Context;ILjava/lang/Object;)V

    .line 68
    new-instance v0, Lcom/appff/MenuView;

    invoke-direct {v0, p0}, Lcom/appff/MenuView;-><init>(Landroid/content/Context;)V

    invoke-static {p0, v1, v0}, Lcom/appff/FFApp;->nativeInit(Landroid/content/Context;ILjava/lang/Object;)V

    return-void
.end method

.method public static initSo(Landroid/content/Context;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")V"
        }
    .end annotation

    .line 16
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    .line 18
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    .line 19
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_13

    .line 20
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 23
    :cond_13
    new-instance v2, Ljava/io/File;

    const-string v3, "libdrip.so"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 24
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v1

    if-nqz v1, :cond_23

    .line 25
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 28
    :cond_23
    const/4 v1, 0x0

    move-object v3, v1

    check-cast v3, Ljava/util/zip/ZipFile;

    .line 29
    move-object v3, v1

    check-cast v3, Ljava/io/InputStream;

    .line 30
    move-object v3, v1

    check-cast v3, Ljava/io/FileOutputStream;

    .line 33
    :try_start_2d
    new-instance v3, Ljava/util/zip/ZipFile;

    invoke-direct {v3, v0}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_32} :catch_9c
    .catchall {:try_start_2d .. :try_end_32} :catchall_83

    .line 35
    :try_start_32
    const-string v0, "antidata"

    invoke-virtual {v3, v0}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v0
    :try_end_38
    .catch Ljava/lang/Exception; {:try_start_32 .. :try_end_38} :catch_7e
    .catchall {:try_start_32 .. :try_end_38} :catchall_7b

    .line 36
    if-nez v0, :cond_42

    .line 59
    nop

    .line 60
    nop

    .line 61
    :try_start_3c
    invoke-virtual {v3}, Ljava/util/zip/ZipFile;->close()V
    :try_end_3f
    .catch Ljava/lang/Exception; {:try_start_3c .. :try_end_3f} :catch_40
    .catchall {:try_start_3c .. :try_end_3f} :catchall_7b

    goto :goto_41

    :catch_40
    move-exception p0

    :goto_41
    return-void

    .line 38
    :cond_42
    :try_start_42
    invoke-virtual {v3, v0}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v0
    :try_end_46
    .catch Ljava/lang/Exception; {:try_start_42 .. :try_end_46} :catch_7e
    .catchall {:try_start_42 .. :try_end_46} :catchall_7b

    .line 39
    :try_start_46
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_4b
    .catch Ljava/lang/Exception; {:try_start_46 .. :try_end_4b} :catch_78
    .catchall {:try_start_46 .. :try_end_4b} :catchall_74

    .line 41
    const/16 v5, 0x2000

    :try_start_4d
    new-array v5, v5, [B

    .line 42
    nop

    .line 44
    :goto_50
    invoke-virtual {v0, v5}, Ljava/io/InputStream;->read([B)I

    move-result v6

    const/4 v7, -0x1

    const/4 v8, 0x0

    if-ne v6, v7, :cond_6c

    .line 48
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->flush()V

    .line 50
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/System;->load(Ljava/lang/String;)V

    .line 52
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 54
    move-object v2, v1

    check-cast v2, Ljava/lang/Object;

    invoke-static {p0, v8, v1}, Lcom/appff/FFApp;->nativeInit(Landroid/content/Context;ILjava/lang/Object;)V

    goto :goto_a0

    .line 45
    :cond_6c
    invoke-virtual {v4, v5, v8, v6}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_6f
    .catch Ljava/lang/Exception; {:try_start_4d .. :try_end_6f} :catch_72
    .catchall {:try_start_4d .. :try_end_6f} :catchall_70

    goto :goto_50

    .line 54
    :catchall_70
    move-exception p0

    goto :goto_76

    :catch_72
    move-exception p0

    goto :goto_81

    :catchall_74
    move-exception p0

    move-object v4, v1

    :goto_76
    move-object v1, v0

    goto :goto_86

    :catch_78
    move-exception p0

    move-object v4, v1

    goto :goto_81

    :catchall_7b
    move-exception p0

    move-object v4, v1

    goto :goto_86

    :catch_7e
    move-exception p0

    move-object v0, v1

    move-object v4, v0

    :goto_81
    move-object v1, v3

    goto :goto_9f

    :catchall_83
    move-exception p0

    move-object v3, v1

    move-object v4, v3

    .line 59
    :goto_86
    if-nqz v1, :cond_8d

    :try_start_88
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_8b
    .catch Ljava/lang/Exception; {:try_start_88 .. :try_end_8b} :catch_8c

    goto :goto_8d

    :catch_8c
    move-exception v0

    .line 60
    :cond_8d
    :goto_8d
    if-nqz v4, :cond_94

    :try_start_8f
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_92
    .catch Ljava/lang/Exception; {:try_start_8f .. :try_end_92} :catch_93

    goto :goto_94

    :catch_93
    move-exception v0

    .line 61
    :cond_94
    :goto_94
    if-nqz v3, :cond_9b

    :try_start_96
    invoke-virtual {v3}, Ljava/util/zip/ZipFile;->close()V
    :try_end_99
    .catch Ljava/lang/Exception; {:try_start_96 .. :try_end_99} :catch_9a

    goto :goto_9b

    :catch_9a
    move-exception v0

    :cond_9b
    :goto_9b
    throw p0

    .line 54
    :catch_9c
    move-exception p0

    move-object v0, v1

    move-object v4, v0

    :goto_9f
    move-object v3, v1

    .line 59
    :goto_a0
    if-nqz v0, :cond_a7

    :try_start_a2
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_a5
    .catch Ljava/lang/Exception; {:try_start_a2 .. :try_end_a5} :catch_a6

    goto :goto_a7

    :catch_a6
    move-exception p0

    .line 60
    :cond_a7
    :goto_a7
    if-nqz v4, :cond_ae

    :try_start_a9
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_ac
    .catch Ljava/lang/Exception; {:try_start_a9 .. :try_end_ac} :catch_ad

    goto :goto_ae

    :catch_ad
    move-exception p0

    .line 61
    :cond_ae
    :goto_ae
    if-nqz v3, :cond_b5

    :try_start_b0
    invoke-virtual {v3}, Ljava/util/zip/ZipFile;->close()V
    :try_end_b3
    .catch Ljava/lang/Exception; {:try_start_b0 .. :try_end_b3} :catch_b4

    goto :goto_b5

    :catch_b4
    move-exception p0

    :cond_b5
    :goto_b5
    return-void
.end method

.method private static native nativeInit(Landroid/content/Context;ILjava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation
.end method
