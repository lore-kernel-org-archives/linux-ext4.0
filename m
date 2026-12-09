Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=121.127.44.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799146;
	b=BkIflwW8nN87JfT5YooR3OOmwi/EtBuZIOTFfmX113UWrU9xAe4eczLPr+OO5X5B7gEG
	 V/WZmQjbO5mYuzNsE/VUl7LLPx7fFT9gkaknZAQjJqO0Ug1yPvqa7drLD/GndVmvuoj2C
	 mAGIxx2Oywrt1gHOoCj69/phIs3rJiHYmXRXar6m3QEzRCrqGIg8dSXVHRuwvfqJOBr+x
	 VgRW9QCLA8TI5trg4wUMPqepkR69kDIVsRL6cxobInZ/iIhmcY/vi6Ie6xOtK+Cz6vCbL
	 XAmf2j1bzds0KqexnsQWsQEIbPCpxdVqDT8wSzMAQEQg5YGOc7VNOyBXQOZikS19qTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799146;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=T269t9IJSp2xdk8uEATZ6lIyOQibfoFhHNIv6+D1yL4=;
	b=hndzJHxKT7/oyUR1td8wGZgeoMHkceJ5aDbqY2FixAnVUh/hNgfjo4/LbqzMphkQx+W3
	 33CrT19H0daccwK/ciTGLMp1K84Hcqj6LMIVn8UNf1UXa5MRJ/wIMJjNEVUJygNYdllTh
	 rlX1u89i12pGpzyyE4zQJCOXvofxfh5PREr3wwZ+SU7wCUtjTNVQuHT3Fx05LRnddRyXD
	 6r/rTQv5X094KNF5HHYAHdIn38KMaVq4tvqcTuC4wq1eRwDALeV9KU9ZkY7ATAQHCtnEZ
	 6AMNVhIyHiJiBi2t1Jkk4MdKIOdIOEV9jLgMRF6dvRH/d50fonZ8TH8xs9jgVIFBd3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=varuniyer.net;
	spf=pass smtp.mailfrom=fe-bounces.varuniyer.net;
	dkim=pass header.d=varuniyer.net header.i=@varuniyer.net header.a=rsa-sha256 header.s=fe-a0685bee2b header.b=ngA9Q5na;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=NoXYSQsw;
	arc=none smtp.remote-ip=121.127.44.73
Received: from smtp.forwardemail.net (smtp.forwardemail.net [121.127.44.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB5AC606A31D
	for <linux-ext4@vger.kernel.org>; Wed,  9 Dec 2026 06:52:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB5AC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=varuniyer.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.varuniyer.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=varuniyer.net header.i=@varuniyer.net header.a=rsa-sha256 header.s=fe-a0685bee2b header.b=ngA9Q5na;
	dkim=pass (1024-bit key, unprotected) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=NoXYSQsw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=varuniyer.net;
 h=Content-Transfer-Encoding: MIME-Version: Message-ID: Date: Subject: Cc:
 To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=fe-a0685bee2b;
 t=1796799140; bh=T269t9IJSp2xdk8uEATZ6lIyOQibfoFhHNIv6+D1yL4=;
 b=ngA9Q5natwigNTWMQ5fU25BWMEIa4WMTpjU8Zlay2AwTIaHvBvdnGfurbYp/jpH6nx2xSrUH1
 K4uFGZbM0i7PpGPBG2wLmJZdNopy2XDtQ8Pp0l0SBrHVCQYoMnTvXMik/mPbVfzWm+FHzPFt1Tx
 Br3ZR74K2sB0czxnz9POzI0=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Transfer-Encoding: MIME-Version: Message-ID: Date: Subject: Cc:
 To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=default;
 t=1796799140; bh=T269t9IJSp2xdk8uEATZ6lIyOQibfoFhHNIv6+D1yL4=;
 b=NoXYSQswWugNTHRlCteMIdA8CN3/4TfgieuDPaWGV6HT0JcpJge0RSW6iMwdl/2k8cLhnsslM
 OpRLwadfhnbPQH+JM8sNzVnZhZ4H1bQbE8ejHCbyJ7jAOCTTOhSKW07jM9AmMLqodATeNoL1T/H
 Uv9tlGhQJlqru0+iJIVQGKQ=
CFBL-Feedback-ID: 6b18faa373690db59b5317ec:737469dcee81feee49864187bf927ad4
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b18faa373690db59b5317ec
X-Forward-Email-Sender: rfc822; varun@varuniyer.net, smtp.forwardemail.net,
 121.127.44.73
X-Forward-Email-Version: 2.19.49
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
From: Varun Iyer <varun@varuniyer.net>
To: linux-ext4@vger.kernel.org
Cc: Theodore Ts'o <tytso@mit.edu>
Subject: [PATCH] mke2fs: label files from a file_contexts file
Date: Wed,  9 Dec 2026 00:52:03 -0600
Message-ID: <20261209065203.3581372-1-varun@varuniyer.net>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The new extended option file_contexts=<file> labels each inode with the
SELinux context that <file>, in the format of selabel_file(5), gives its
path. mke2fs looks each path up below the absolute directory given with
-M, or below / without it. An inode whose path has no entry keeps the
label that -d copied, and an inode with several hard links takes the
first label found. root_selinux takes precedence for the root
directory, including over the label that -d copies there.

mke2fs labels the inodes in a walk over the finished file system, as
android_configure_fs() in contrib/android does. The callbacks of
populate_fs3() reach only the files that -d copies, and the walk also
labels the root directory, lost+found, and a file system made without
-d.

mke2fs opens <file> and checks for the ext_attr feature before it writes
the file system. It looks contexts up in raw form, as setfiles does, so
mcstrans on the build host leaves the labels unchanged. libselinux
checks no context against the host's policy unless asked to, so an
unprivileged build can label an image with the policy of the system that
will mount it. Setting such a label through a mounted file system takes
CAP_MAC_ADMIN whenever the host's policy lacks the type.

configure links mke2fs with libselinux when pkg-config finds it, and
links mke2fs.static with the libraries that pkg-config --static names.
--without-selinux leaves libselinux out, and mke2fs built without it
rejects the option. The m_file_contexts test labels a tree as mounted on
/ and on /srv and with inline data directories. It checks hard links,
root_selinux beside -d, and the rejection of a relative -M and of a file
system without ext_attr.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Varun Iyer <varun@varuniyer.net>
---
 MCONFIG.in                   |   2 +
 configure                    | 115 +++++++++++++++++++
 configure.ac                 |  24 ++++
 lib/config.h.in              |   3 +
 misc/Makefile.in             |   6 +-
 misc/mke2fs.8.in             |  27 +++++
 misc/mke2fs.c                | 217 +++++++++++++++++++++++++++++++++++
 tests/m_file_contexts/expect |  62 ++++++++++
 tests/m_file_contexts/script |  94 +++++++++++++++
 9 files changed, 547 insertions(+), 3 deletions(-)
 create mode 100644 tests/m_file_contexts/expect
 create mode 100644 tests/m_file_contexts/script

diff --git a/MCONFIG.in b/MCONFIG.in
index d66e2f3b..a43a49bf 100644
--- a/MCONFIG.in
+++ b/MCONFIG.in
@@ -142,6 +142,8 @@ LIBSUPPORT = $(LIBINTL) $(LIB)/libsupport@STATIC_LIB_EXT@
 LIBBLKID = @LIBBLKID@ @PRIVATE_LIBS_CMT@ $(LIBUUID)
 LIBINTL = @LIBINTL@
 LIBARCHIVE = @ARCHIVE_LIBS@
+LIBSELINUX = @SELINUX_LIBS@
+STATIC_LIBSELINUX = @STATIC_SELINUX_LIBS@
 SYSLIBS = @LIBS@ @PTHREAD_LIBS@
 DEPLIBSS = $(LIB)/libss@LIB_EXT@
 DEPLIBCOM_ERR = $(LIB)/libcom_err@LIB_EXT@
diff --git a/configure b/configure
index ba0eabc1..62b7aa1b 100755
--- a/configure
+++ b/configure
@@ -701,6 +701,9 @@ FUSE_LIB
 fuse3_LIBS
 fuse3_CFLAGS
 CLOCK_GETTIME_LIB
+STATIC_SELINUX_LIBS
+SELINUX_LIBS
+SELINUX_CFLAGS
 ARCHIVE_LIBS
 ARCHIVE_CFLAGS
 MAGIC_LIB
@@ -929,6 +932,7 @@ with_libiconv_prefix
 with_libintl_prefix
 enable_largefile
 with_libarchive
+with_selinux
 enable_fuse2fs
 enable_fuse4fs
 enable_lto
@@ -956,6 +960,8 @@ PKG_CONFIG_PATH
 PKG_CONFIG_LIBDIR
 ARCHIVE_CFLAGS
 ARCHIVE_LIBS
+SELINUX_CFLAGS
+SELINUX_LIBS
 fuse3_CFLAGS
 fuse3_LIBS
 CXX
@@ -1652,6 +1658,7 @@ Optional Packages:
   --with-libintl-prefix[=DIR]  search for libintl in DIR/include and DIR/lib
   --without-libintl-prefix     don't search for libintl in includedir and libdir
   --without-libarchive    disable use of libarchive
+  --without-selinux       disable use of libselinux
   --with-multiarch=ARCH   specify the multiarch triplet
   --with-udev-rules-dir[=DIR]
                           Install udev rules into DIR.
@@ -1677,6 +1684,10 @@ Some influential environment variables:
               C compiler flags for ARCHIVE, overriding pkg-config
   ARCHIVE_LIBS
               linker flags for ARCHIVE, overriding pkg-config
+  SELINUX_CFLAGS
+              C compiler flags for SELINUX, overriding pkg-config
+  SELINUX_LIBS
+              linker flags for SELINUX, overriding pkg-config
   fuse3_CFLAGS
               C compiler flags for fuse3, overriding pkg-config
   fuse3_LIBS  linker flags for fuse3, overriding pkg-config
@@ -14404,6 +14415,110 @@ printf "%s\n" "#define CONFIG_DLOPEN_LIBARCHIVE 1" >>confdefs.h
     fi
 fi
 
+
+# Check whether --with-selinux was given.
+if test ${with_selinux+y}
+then :
+  withval=$with_selinux;
+else case e in #(
+  e) with_selinux=check ;;
+esac
+fi
+
+if test "$with_selinux" != "no"
+then
+
+pkg_failed=no
+{ printf "%s\n" "$as_me:${as_lineno-$LINENO}: checking for libselinux" >&5
+printf %s "checking for libselinux... " >&6; }
+
+if test -n "$SELINUX_CFLAGS"; then
+    pkg_cv_SELINUX_CFLAGS="$SELINUX_CFLAGS"
+ elif test -n "$PKG_CONFIG"; then
+    if test -n "$PKG_CONFIG" && \
+    { { printf "%s\n" "$as_me:${as_lineno-$LINENO}: \$PKG_CONFIG --exists --print-errors \"libselinux\""; } >&5
+  ($PKG_CONFIG --exists --print-errors "libselinux") 2>&5
+  ac_status=$?
+  printf "%s\n" "$as_me:${as_lineno-$LINENO}: \$? = $ac_status" >&5
+  test $ac_status = 0; }; then
+  pkg_cv_SELINUX_CFLAGS=`$PKG_CONFIG --cflags "libselinux" 2>/dev/null`
+		      test "x$?" != "x0" && pkg_failed=yes
+else
+  pkg_failed=yes
+fi
+ else
+    pkg_failed=untried
+fi
+if test -n "$SELINUX_LIBS"; then
+    pkg_cv_SELINUX_LIBS="$SELINUX_LIBS"
+ elif test -n "$PKG_CONFIG"; then
+    if test -n "$PKG_CONFIG" && \
+    { { printf "%s\n" "$as_me:${as_lineno-$LINENO}: \$PKG_CONFIG --exists --print-errors \"libselinux\""; } >&5
+  ($PKG_CONFIG --exists --print-errors "libselinux") 2>&5
+  ac_status=$?
+  printf "%s\n" "$as_me:${as_lineno-$LINENO}: \$? = $ac_status" >&5
+  test $ac_status = 0; }; then
+  pkg_cv_SELINUX_LIBS=`$PKG_CONFIG --libs "libselinux" 2>/dev/null`
+		      test "x$?" != "x0" && pkg_failed=yes
+else
+  pkg_failed=yes
+fi
+ else
+    pkg_failed=untried
+fi
+
+
+
+if test $pkg_failed = yes; then
+        { printf "%s\n" "$as_me:${as_lineno-$LINENO}: result: no" >&5
+printf "%s\n" "no" >&6; }
+
+if $PKG_CONFIG --atleast-pkgconfig-version 0.20; then
+        _pkg_short_errors_supported=yes
+else
+        _pkg_short_errors_supported=no
+fi
+        if test $_pkg_short_errors_supported = yes; then
+                SELINUX_PKG_ERRORS=`$PKG_CONFIG --short-errors --print-errors --cflags --libs "libselinux" 2>&1`
+        else
+                SELINUX_PKG_ERRORS=`$PKG_CONFIG --print-errors --cflags --libs "libselinux" 2>&1`
+        fi
+        # Put the nasty error message in config.log where it belongs
+        echo "$SELINUX_PKG_ERRORS" >&5
+
+
+	if test "$with_selinux" = "yes"
+	then
+	    as_fn_error $? "libselinux not found" "$LINENO" 5
+	fi
+	SELINUX_LIBS=
+
+elif test $pkg_failed = untried; then
+        { printf "%s\n" "$as_me:${as_lineno-$LINENO}: result: no" >&5
+printf "%s\n" "no" >&6; }
+
+	if test "$with_selinux" = "yes"
+	then
+	    as_fn_error $? "libselinux not found" "$LINENO" 5
+	fi
+	SELINUX_LIBS=
+
+else
+        SELINUX_CFLAGS=$pkg_cv_SELINUX_CFLAGS
+        SELINUX_LIBS=$pkg_cv_SELINUX_LIBS
+        { printf "%s\n" "$as_me:${as_lineno-$LINENO}: result: yes" >&5
+printf "%s\n" "yes" >&6; }
+
+
+printf "%s\n" "#define HAVE_LIBSELINUX 1" >>confdefs.h
+
+	CFLAGS="$SELINUX_CFLAGS $CFLAGS"
+	STATIC_SELINUX_LIBS=`$PKG_CONFIG --static --libs libselinux`
+
+fi
+fi
+
+
 { printf "%s\n" "$as_me:${as_lineno-$LINENO}: checking for clock_gettime in -lrt" >&5
 printf %s "checking for clock_gettime in -lrt... " >&6; }
 if test ${ac_cv_lib_rt_clock_gettime+y}
diff --git a/configure.ac b/configure.ac
index d8bd558b..1aee04b8 100644
--- a/configure.ac
+++ b/configure.ac
@@ -1370,6 +1370,30 @@ then
 fi
 AC_SUBST(ARCHIVE_LIBS)
 dnl
+dnl libselinux, for labeling files with mke2fs -E file_contexts
+dnl
+AC_ARG_WITH([selinux],
+AS_HELP_STRING([--without-selinux],[disable use of libselinux]),,
+[with_selinux=check])
+if test "$with_selinux" != "no"
+then
+    PKG_CHECK_MODULES([SELINUX],[libselinux],
+    [
+	AC_DEFINE(HAVE_LIBSELINUX, 1,
+		[Define to 1 if libselinux is available])
+	CFLAGS="$SELINUX_CFLAGS $CFLAGS"
+	STATIC_SELINUX_LIBS=`$PKG_CONFIG --static --libs libselinux`
+    ],[
+	if test "$with_selinux" = "yes"
+	then
+	    AC_MSG_ERROR([libselinux not found])
+	fi
+	SELINUX_LIBS=
+    ])
+fi
+AC_SUBST(SELINUX_LIBS)
+AC_SUBST(STATIC_SELINUX_LIBS)
+dnl
 dnl Check to see if librt is required for clock_gettime() (glibc < 2.17)
 dnl
 AC_CHECK_LIB(rt, clock_gettime, [CLOCK_GETTIME_LIB=-lrt])
diff --git a/lib/config.h.in b/lib/config.h.in
index 6a4ec6ce..36494ed6 100644
--- a/lib/config.h.in
+++ b/lib/config.h.in
@@ -211,6 +211,9 @@
 /* Define to 1 if you have the 'keyctl' function. */
 #undef HAVE_KEYCTL
 
+/* Define to 1 if libselinux is available */
+#undef HAVE_LIBSELINUX
+
 /* Define to 1 if you have the <linux/falloc.h> header file. */
 #undef HAVE_LINUX_FALLOC_H
 
diff --git a/misc/Makefile.in b/misc/Makefile.in
index 68454146..a2068ba1 100644
--- a/misc/Makefile.in
+++ b/misc/Makefile.in
@@ -284,7 +284,7 @@ mke2fs: $(MKE2FS_OBJS) $(DEPLIBS) $(LIBE2P) $(DEPLIBBLKID) $(DEPLIBUUID) \
 	$(E) "	LD $@"
 	$(Q) $(CC) $(ALL_LDFLAGS) -o mke2fs $(MKE2FS_OBJS) $(LIBS) $(LIBBLKID) \
 		$(LIBUUID) $(LIBEXT2FS) $(LIBE2P) $(LIBINTL) \
-		$(SYSLIBS) $(LIBMAGIC) $(LIBARCHIVE)
+		$(SYSLIBS) $(LIBMAGIC) $(LIBARCHIVE) $(LIBSELINUX)
 
 mke2fs.static: $(MKE2FS_OBJS) $(STATIC_DEPLIBS) $(STATIC_LIBE2P) $(DEPSTATIC_LIBUUID) \
 		$(DEPSTATIC_LIBBLKID)
@@ -292,7 +292,7 @@ mke2fs.static: $(MKE2FS_OBJS) $(STATIC_DEPLIBS) $(STATIC_LIBE2P) $(DEPSTATIC_LIB
 	$(Q) $(CC) $(LDFLAGS_STATIC) -o mke2fs.static $(MKE2FS_OBJS) \
 		$(STATIC_LIBS) $(STATIC_LIBE2P) \
 		$(STATIC_LIBBLKID) $(STATIC_LIBUUID) $(LIBINTL) $(SYSLIBS) \
-		$(LIBMAGIC) $(LIBARCHIVE)
+		$(LIBMAGIC) $(LIBARCHIVE) $(STATIC_LIBSELINUX)
 
 mke2fs.profiled: $(MKE2FS_OBJS) $(PROFILED_DEPLIBS) \
 	$(PROFILED_LIBE2P) $(PROFILED_DEPLIBBLKID) $(PROFILED_DEPLIBUUID)
@@ -300,7 +300,7 @@ mke2fs.profiled: $(MKE2FS_OBJS) $(PROFILED_DEPLIBS) \
 	$(Q) $(CC) $(ALL_LDFLAGS) -g -pg -o mke2fs.profiled \
 		$(PROFILED_MKE2FS_OBJS) $(PROFILED_LIBBLKID) \
 		$(PROFILED_LIBUUID) $(PROFILED_LIBE2P) \
-		$(LIBINTL) $(PROFILED_LIBS) $(SYSLIBS) $(LIBMAGIC)
+		$(LIBINTL) $(PROFILED_LIBS) $(SYSLIBS) $(LIBMAGIC) $(LIBSELINUX)
 
 chattr: $(CHATTR_OBJS) $(DEPLIBS_E2P)
 	$(E) "	LD $@"
diff --git a/misc/mke2fs.8.in b/misc/mke2fs.8.in
index 7e328875..3ba7564a 100644
--- a/misc/mke2fs.8.in
+++ b/misc/mke2fs.8.in
@@ -246,6 +246,33 @@ The only flag that can be set right now is \fIstrict\fR
 which means that invalid strings should be rejected by the file system.
 In the default configuration, the \fIstrict\fR flag is disabled.
 .TP
+.BI file_contexts= file
+Label each inode with the SELinux security context that
+\fIfile\fR, in the format of
+.BR selabel_file (5),
+gives its path, as
+.BR setfiles (8)
+labels a mounted file system.
+Paths are looked up below the directory given with
+.BR \-M ,
+which must then be an absolute path, or below
+.B /
+without it.
+The contexts are not checked against the policy loaded on the host, so
+\fIfile\fR can come from the policy of the system that will mount the
+file system.
+An inode whose path has no entry keeps any label that
+.B \-d
+copied, an inode reached through several hard links takes the first label
+found, and
+.B root_selinux
+takes precedence for the root directory.
+This option requires the
+.B ext_attr
+feature and an
+.B mke2fs
+built with libselinux.
+.TP
 .BI hash_seed= UUID
 Use the specified UUID as the seed for hashing, rather than generating a
 random seed each time. Intended for use with reproducible builds.
diff --git a/misc/mke2fs.c b/misc/mke2fs.c
index d96cd648..90889d12 100644
--- a/misc/mke2fs.c
+++ b/misc/mke2fs.c
@@ -65,6 +65,10 @@ extern int optind;
 #include "support/quotaio.h"
 #include "mke2fs.h"
 #include "create_inode.h"
+#ifdef HAVE_LIBSELINUX
+#include <selinux/selinux.h>
+#include <selinux/label.h>
+#endif
 
 #define STRIDE_LENGTH 8
 
@@ -96,6 +100,10 @@ static uid_t	root_uid;
 static mode_t 	root_perms = (mode_t)-1;
 static gid_t	root_gid;
 static char	*root_selinux = NULL;
+#ifdef HAVE_LIBSELINUX
+static char	*file_contexts = NULL;
+static struct selabel_handle *file_contexts_handle;
+#endif
 int	journal_size;
 int	journal_flags;
 int	journal_fc_size;
@@ -547,6 +555,109 @@ static void create_root_dir(ext2_filsys fs)
 	}
 }
 
+#ifdef HAVE_LIBSELINUX
+struct label_walk {
+	ext2_filsys		fs;
+	ext2fs_inode_bitmap	labeled;
+	const char		*dir_path;
+	errcode_t		retval;
+};
+
+static errcode_t set_label(ext2_filsys fs, ext2_ino_t ino,
+			   const char *context, size_t size)
+{
+	struct ext2_xattr_handle *handle;
+	errcode_t retval, close_retval;
+
+	retval = ext2fs_xattrs_open(fs, ino, &handle);
+	if (retval)
+		return retval;
+	retval = ext2fs_xattrs_read(handle);
+	if (!retval)
+		retval = ext2fs_xattr_set(handle, "security.selinux", context,
+					  size);
+	close_retval = ext2fs_xattrs_close(&handle);
+	return retval ? retval : close_retval;
+}
+
+/* Label an inode with the context that file_contexts gives its path.  Of
+ * an inode's hard links, the first whose path has an entry labels it. */
+static errcode_t label_inode(struct label_walk *walk, ext2_ino_t ino,
+			     const char *path, __u16 *mode)
+{
+	struct ext2_inode inode;
+	errcode_t retval;
+	char *context;
+
+	retval = ext2fs_read_inode(walk->fs, ino, &inode);
+	if (retval)
+		return retval;
+	*mode = inode.i_mode;
+	if (ext2fs_test_inode_bitmap2(walk->labeled, ino))
+		return 0;
+
+	if (selabel_lookup_raw(file_contexts_handle, &context, path,
+			       inode.i_mode) < 0) {
+		/* No entry, or <<none>>: keep the label the copy made. */
+		if (errno == ENOENT)
+			return 0;
+		return errno;
+	}
+	/* The kernel stores the context with its terminating NUL. */
+	retval = set_label(walk->fs, ino, context, strlen(context) + 1);
+	freecon(context);
+	if (!retval)
+		ext2fs_mark_inode_bitmap2(walk->labeled, ino);
+	return retval;
+}
+
+static int label_dir_entry(ext2_ino_t dir EXT2FS_ATTR((unused)),
+			   int entry EXT2FS_ATTR((unused)),
+			   struct ext2_dir_entry *dirent,
+			   int offset EXT2FS_ATTR((unused)),
+			   int blocksize EXT2FS_ATTR((unused)),
+			   char *buf EXT2FS_ATTR((unused)),
+			   void *priv_data)
+{
+	struct label_walk *walk = priv_data;
+	const char *dir_path = walk->dir_path;
+	errcode_t retval;
+	char *path;
+	size_t len;
+	int name_len;
+	__u16 mode;
+
+	name_len = ext2fs_dirent_name_len(dirent);
+	/* Inline data directories pass ".." as an ordinary entry. */
+	if ((name_len == 1 && dirent->name[0] == '.') ||
+	    (name_len == 2 && dirent->name[0] == '.' && dirent->name[1] == '.'))
+		return 0;
+	len = strlen(dir_path) + name_len + 2;
+	path = malloc(len);
+	if (!path) {
+		walk->retval = EXT2_ET_NO_MEMORY;
+		return DIRENT_ABORT;
+	}
+	snprintf(path, len, "%s/%.*s", dir_path, name_len, dirent->name);
+	retval = label_inode(walk, dirent->inode, path, &mode);
+	if (!retval && LINUX_S_ISDIR(mode)) {
+		walk->dir_path = path;
+		retval = ext2fs_dir_iterate2(walk->fs, dirent->inode, 0, NULL,
+					     label_dir_entry, walk);
+		walk->dir_path = dir_path;
+	}
+	/* An entry below this one has already reported its own error. */
+	if (retval && !walk->retval) {
+		com_err(program_name, retval, _("while labeling \"%s\""),
+			path);
+		walk->retval = retval;
+	}
+	free(path);
+	return walk->retval ? DIRENT_ABORT : 0;
+}
+
+#endif
+
 static void create_lost_and_found(ext2_filsys fs)
 {
 	unsigned int		lpf_size = 0;
@@ -1160,6 +1271,25 @@ static void parse_extended_opts(struct ext2_super_block *param,
 				badopt = token;
 				continue;
 			}
+		} else if (!strcmp(token, "file_contexts")) {
+#ifdef HAVE_LIBSELINUX
+			if (!arg) {
+				r_usage++;
+				badopt = token;
+				continue;
+			}
+			free(file_contexts);
+			file_contexts = strdup(arg);
+			if (!file_contexts) {
+				com_err(program_name, ENOMEM, "%s",
+					_("in malloc for file_contexts"));
+				exit(1);
+			}
+#else
+			fprintf(stderr, "%s", _("file_contexts requires "
+				"mke2fs to be built with libselinux\n"));
+			exit(1);
+#endif
 		} else if (!strcmp(token, "android_sparse")) {
 			android_sparse_file = 1;
 		} else if (!strcmp(token, "encoding")) {
@@ -1220,6 +1350,7 @@ static void parse_extended_opts(struct ext2_super_block *param,
 			"\troot_owner=<uid of root dir>:<gid of root dir>\n"
 			"\troot_perms=<octal root directory permissions>\n"
 			"\troot_selinux=<selinux root directory label>\n"
+			"\tfile_contexts=<selinux file_contexts to label files>\n"
 			"\ttest_fs\n"
 			"\tdiscard\n"
 			"\tnodiscard\n"
@@ -2839,6 +2970,32 @@ profile_error:
 		exit(1);
 	}
 
+#ifdef HAVE_LIBSELINUX
+	if (file_contexts) {
+		struct selinux_opt opt = { SELABEL_OPT_PATH, file_contexts };
+
+		if (!ext2fs_has_feature_xattr(&fs_param)) {
+			com_err(program_name, 0, "%s",
+				_("file_contexts requires the ext_attr "
+				  "feature"));
+			exit(1);
+		}
+		if (mount_dir && mount_dir[0] != '/') {
+			com_err(program_name, 0, "%s",
+				_("file_contexts requires an absolute "
+				  "path for -M"));
+			exit(1);
+		}
+		file_contexts_handle = selabel_open(SELABEL_CTX_FILE, &opt, 1);
+		if (!file_contexts_handle) {
+			com_err(program_name, errno,
+				_("while opening file contexts \"%s\""),
+				file_contexts);
+			exit(1);
+		}
+	}
+#endif
+
 	/*
 	 * Warn the user that filesystems with 128-byte inodes will
 	 * not work properly beyond 2038.  This can be suppressed via
@@ -3755,6 +3912,66 @@ no_journal:
 			printf("%s", _("done\n"));
 	}
 
+#ifdef HAVE_LIBSELINUX
+	/* Label every inode as though the file system were mounted on -M. */
+	if (file_contexts) {
+		struct label_walk walk;
+		char *root_path;
+		size_t len;
+		__u16 mode;
+
+		memset(&walk, 0, sizeof(walk));
+		walk.fs = fs;
+		if (!quiet)
+			printf("%s", _("Labeling files: "));
+		retval = ext2fs_allocate_inode_bitmap(fs, _("labeled inodes"),
+						      &walk.labeled);
+		if (retval) {
+			com_err(program_name, retval, "%s",
+				_("while allocating inode bitmap"));
+			exit(1);
+		}
+		root_path = strdup(mount_dir ? mount_dir : "/");
+		if (!root_path) {
+			com_err(program_name, EXT2_ET_NO_MEMORY, "%s",
+				_("while labeling the file system"));
+			exit(1);
+		}
+		/* Entries are joined with "/", so / starts the walk from "". */
+		len = strlen(root_path);
+		while (len > 0 && root_path[len - 1] == '/')
+			root_path[--len] = 0;
+		walk.dir_path = root_path;
+
+		/* -d copied the source's label over root_selinux's. */
+		if (root_selinux) {
+			retval = set_label(fs, EXT2_ROOT_INO, root_selinux,
+					   strlen(root_selinux));
+			if (!retval)
+				ext2fs_mark_inode_bitmap2(walk.labeled,
+							  EXT2_ROOT_INO);
+		}
+		if (!retval)
+			retval = label_inode(&walk, EXT2_ROOT_INO,
+					     len ? root_path : "/", &mode);
+		if (!retval)
+			retval = ext2fs_dir_iterate2(fs, EXT2_ROOT_INO, 0, NULL,
+						     label_dir_entry, &walk);
+		if (retval) {
+			com_err(program_name, retval, "%s",
+				_("while labeling the root directory"));
+			exit(1);
+		}
+		if (walk.retval)
+			exit(1);
+		free(root_path);
+		ext2fs_free_inode_bitmap(walk.labeled);
+		selabel_close(file_contexts_handle);
+		if (!quiet)
+			printf("%s", _("done\n"));
+	}
+#endif
+
 	if (!quiet)
 		printf("%s", _("Writing superblocks and "
 		       "filesystem accounting information: "));
diff --git a/tests/m_file_contexts/expect b/tests/m_file_contexts/expect
new file mode 100644
index 00000000..0b70fd60
--- /dev/null
+++ b/tests/m_file_contexts/expect
@@ -0,0 +1,62 @@
+mke2fs
+/: system_u:object_r:test_root_t:s0
+/lost+found: system_u:object_r:test_lost_found_t:s0
+/etc: system_u:object_r:test_etc_t:s0
+/etc/passwd: system_u:object_r:test_etc_t:s0
+/etc/hl: system_u:object_r:test_etc_t:s0
+/etc/app: system_u:object_r:test_app_t:s0
+/etc/app/app.conf: system_u:object_r:test_app_t:s0
+/etc/app/conf.d/a.conf: system_u:object_r:test_app_t:s0
+/etc/app/link: system_u:object_r:test_link_t:s0
+/var: ea_get: Extended attribute key not found while getting extended attribute
+/var/lib/db: system_u:object_r:test_db_t:s0
+/bin/tool: ea_get: Extended attribute key not found while getting extended attribute
+/bin/hl: system_u:object_r:test_etc_t:s0
+Pass 1: Checking inodes, blocks, and sizes
+Pass 2: Checking directory structure
+Pass 3: Checking directory connectivity
+Pass 4: Checking reference counts
+Pass 5: Checking group summary information
+test.img: 24/1024 files (4.2% non-contiguous), 1110/4096 blocks
+mke2fs -M /srv
+/: system_u:object_r:test_srv_t:s0
+/lost+found: system_u:object_r:test_srv_t:s0
+/etc: system_u:object_r:test_srv_t:s0
+/etc/passwd: system_u:object_r:test_srv_t:s0
+/etc/hl: system_u:object_r:test_srv_t:s0
+/etc/app: system_u:object_r:test_srv_t:s0
+/etc/app/app.conf: system_u:object_r:test_srv_t:s0
+/etc/app/conf.d/a.conf: system_u:object_r:test_srv_t:s0
+/etc/app/link: system_u:object_r:test_srv_t:s0
+/var: system_u:object_r:test_srv_t:s0
+/var/lib/db: system_u:object_r:test_srv_t:s0
+/bin/tool: system_u:object_r:test_srv_t:s0
+/bin/hl: system_u:object_r:test_srv_t:s0
+Pass 1: Checking inodes, blocks, and sizes
+Pass 2: Checking directory structure
+Pass 3: Checking directory connectivity
+Pass 4: Checking reference counts
+Pass 5: Checking group summary information
+test.img: 24/1024 files (4.2% non-contiguous), 1110/4096 blocks
+mke2fs -O inline_data -E root_selinux
+/: system_u:object_r:test_root_selinux_t:s0
+/lost+found: system_u:object_r:test_lost_found_t:s0
+/etc: system_u:object_r:test_etc_t:s0
+/etc/hl: system_u:object_r:test_etc_t:s0
+/etc/app: system_u:object_r:test_app_t:s0
+/etc/app/conf.d/a.conf: system_u:object_r:test_app_t:s0
+/etc/app/link: system_u:object_r:test_link_t:s0
+/var/lib/db: system_u:object_r:test_db_t:s0
+/bin/hl: system_u:object_r:test_etc_t:s0
+Pass 1: Checking inodes, blocks, and sizes
+Pass 2: Checking directory structure
+Pass 3: Checking directory connectivity
+Pass 4: Checking reference counts
+Pass 5: Checking group summary information
+test.img: 24/1024 files (4.2% non-contiguous), 1097/4096 blocks
+mke2fs -M srv
+mke2fs: file_contexts requires an absolute path for -M
+exit status 1
+mke2fs -O ^ext_attr
+mke2fs: file_contexts requires the ext_attr feature
+exit status 1
diff --git a/tests/m_file_contexts/script b/tests/m_file_contexts/script
new file mode 100644
index 00000000..896ba050
--- /dev/null
+++ b/tests/m_file_contexts/script
@@ -0,0 +1,94 @@
+test_description="label files from a file_contexts file"
+if ! test -x $DEBUGFS_EXE; then
+	echo "$test_name: $test_description: skipped (no debugfs)"
+	return 0
+fi
+if [ "$(grep -c 'define HAVE_LIBSELINUX' ../lib/config.h)" -eq 0 ]; then
+	echo "$test_name: $test_description: skipped (no libselinux)"
+	return 0
+fi
+
+MKFS_DIR=$TMPFILE.dir
+FC=$TMPFILE.fc
+OUT=$test_name.log
+EXP=$test_dir/expect
+
+rm -rf $MKFS_DIR
+mkdir -p $MKFS_DIR/etc/app/conf.d $MKFS_DIR/var/lib/db $MKFS_DIR/bin
+echo conf > $MKFS_DIR/etc/app/app.conf
+echo conf > $MKFS_DIR/etc/app/conf.d/a.conf
+ln -s app.conf $MKFS_DIR/etc/app/link
+echo passwd > $MKFS_DIR/etc/passwd
+echo tool > $MKFS_DIR/bin/tool
+# /bin/hl comes first and has no entry, so the link in /etc labels the inode.
+echo hl > $MKFS_DIR/bin/hl
+ln $MKFS_DIR/bin/hl $MKFS_DIR/etc/hl
+
+# The types need not exist in the policy loaded on the host.
+cat > $FC << ENDL
+/			system_u:object_r:test_root_t:s0
+/lost\+found(/.*)?	system_u:object_r:test_lost_found_t:s0
+/etc(/.*)?		system_u:object_r:test_etc_t:s0
+/etc/app(/.*)?		system_u:object_r:test_app_t:s0
+/etc/app/link	-l	system_u:object_r:test_link_t:s0
+/var/lib/db	-d	system_u:object_r:test_db_t:s0
+/bin/tool		<<none>>
+/srv(/.*)?		system_u:object_r:test_srv_t:s0
+ENDL
+
+# filter.sed drops lines naming security.selinux, so print values alone.
+print_labels() {
+	for path in "$@"; do
+		echo "$path: $($DEBUGFS -R "ea_get -V $path security.selinux" \
+			$TMPFILE 2>&1 | sed -e 1d | tr -d '\0')" >> $OUT
+	done
+}
+
+# no_copy_xattrs keeps the source's own labels out of the image.
+for mount_dir in "" "-M /srv"; do
+	echo "mke2fs${mount_dir:+ $mount_dir}" >> $OUT
+	$MKE2FS -q -F -o Linux -T ext4 -I 256 $mount_dir \
+		-E no_copy_xattrs,file_contexts=$FC -d $MKFS_DIR \
+		$TMPFILE 16384 >> $OUT 2>&1
+	print_labels / /lost+found /etc /etc/passwd /etc/hl /etc/app \
+		/etc/app/app.conf /etc/app/conf.d/a.conf /etc/app/link /var \
+		/var/lib/db /bin/tool /bin/hl
+	$FSCK -f -n $TMPFILE >> $OUT 2>&1
+done
+
+# This run stores directories inline and lets -d copy the host's labels, so
+# it prints only the paths with an entry, whose labels replace the host's.
+echo "mke2fs -O inline_data -E root_selinux" >> $OUT
+$MKE2FS -q -F -o Linux -T ext4 -I 256 -O inline_data \
+	-E root_selinux=system_u:object_r:test_root_selinux_t:s0,file_contexts=$FC \
+	-d $MKFS_DIR $TMPFILE 16384 >> $OUT 2>&1
+print_labels / /lost+found /etc /etc/hl /etc/app /etc/app/conf.d/a.conf \
+	/etc/app/link /var/lib/db /bin/hl
+$FSCK -f -n $TMPFILE >> $OUT 2>&1
+
+echo "mke2fs -M srv" >> $OUT
+$MKE2FS -q -F -o Linux -T ext4 -M srv -E file_contexts=$FC \
+	$TMPFILE 16384 >> $OUT 2>&1
+echo "exit status $?" >> $OUT
+
+echo "mke2fs -O ^ext_attr" >> $OUT
+$MKE2FS -q -F -o Linux -T ext4 -O ^ext_attr -E file_contexts=$FC \
+	$TMPFILE 16384 >> $OUT 2>&1
+echo "exit status $?" >> $OUT
+
+sed -f $cmd_dir/filter.sed -e "s;$TMPFILE;test.img;" < $OUT > $OUT.tmp
+mv $OUT.tmp $OUT
+
+cmp -s $OUT $EXP
+status=$?
+
+if [ "$status" = 0 ] ; then
+	echo "$test_name: $test_description: ok"
+	touch $test_name.ok
+else
+	echo "$test_name: $test_description: failed"
+	diff $DIFF_OPTS $EXP $OUT > $test_name.failed
+fi
+
+rm -rf $FC $MKFS_DIR
+unset MKFS_DIR FC OUT EXP
-- 
2.56.0

