Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859403;
	b=1LYo7fgLABm8vdegNnn2PrdjB5p8wFi5RzCITg4GYk1CMzWybxo4kgEcag12uLScvSYh
	 PGC5bCYGJWARRqYj1/RFknm6NfMwaXBDGCTj/Q+S33H4Laxh0UNaa+rgiDYPVwJ1pf5Ts
	 KWtQl0qy7ry7/xyqqicwafbKb1ZZeaFQY+SPoLZxbSHQWphfRuFzbucWecB90GLNHNHtA
	 iyWyMiGdVeCHMEqGKPF9Vg6W70e+D+K3ZYexAO76XI3dNTDI+Cf9O4u1TZ2D6voImipB2
	 npKeLRojdBSvpLKiEiTzIqrBoVhtvx6ji1Tif/RB0vV6plDo3KXH7zZ6Kg9pOuI+hZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859403;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+zd1n5eP4nFD0VWoXmZ84aFN8dG/6+DZFaZ6GFETWAw=;
	b=PA4MZLOeYubcsLMg+GOu8mF1bXX2XZEgjZTJtbw3uRLIHu9+XXpuXTgZkRP/CfrFCy9w
	 uZfq7wMtkbUCeYz+F8DRX+F88vllT2VCZRVCSiJwitByO3Ye6hSNNAKOIVP+ULG5L+L5L
	 maief+RAQ61eg8jU3FWp52HXzeXxis3Vdj43lSOSTON2Vk8vl5hBwIX9MtA4mfel1Lwrc
	 yOwOwJAT7ZnIs2/aJp4JA7RWm48yZnDUip0vj1JwAReQBYRT2f9ShsNlULtxZdHuPGYb4
	 UstR3+QieqeMLaBDouWzyUFP+oVjuDNYMbhWBo4VmFc/7Dj3HTmpjKO0MIOaxYz200Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b="XYI/IEiX";
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AA75B606A31A
	for <linux-ext4@vger.kernel.org>; Mon, 21 Dec 2026 13:23:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA75B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=XYI/IEiX
Received: by linux.microsoft.com (Postfix, from userid 1217)
	id 7EF6720B7167; Mon, 21 Dec 2026 05:23:20 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 7EF6720B7167
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797859400;
	bh=+zd1n5eP4nFD0VWoXmZ84aFN8dG/6+DZFaZ6GFETWAw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=XYI/IEiXC3z+sq3wNN2jD8ZObYbxKONmyIOACswZbPOLJw3BPDs1qVkqQEKDmnwje
	 SqBOBp0pPykPQQYWI8x7yix5V77KLb6uUshqKlKAL66rw9beBWgr8s5Kahn+0gMgjy
	 DzPctWU4FeDiDkAcnBSsNDbLmYGJG9s+x2R+opyI=
From: Nandakumar Raghavan <naraghavan@linux.microsoft.com>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	adilger@dilger.ca,
	srivatsa@csail.mit.edu,
	Nandakumar Raghavan <naraghavan@linux.microsoft.com>
Subject: [PATCH v5 2/2] e2fsck: take flock(LOCK_EX) on the whole-disk device while checking
Date: Mon, 21 Dec 2026 05:23:10 -0800
Message-ID: <2ad392f0a2f12a3d6c820c539d5cfdb5f834daaa.1797857488.git.naraghavan@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <cover.1797857488.git.naraghavan@linux.microsoft.com>
References: <ax8aKNEBfzjxhhJJ@mit.edu> <cover.1797857488.git.naraghavan@linux.microsoft.com>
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

systemd-udevd takes flock(LOCK_SH|LOCK_NB) on the whole-disk device
before it probes the disk or any of its partitions, and requeues the
event if that fails (https://systemd.io/BLOCK_DEVICE_LOCKING).  Take
LOCK_EX on the whole-disk device while e2fsck modifies the file system,
so udev never runs blkid on a superblock that is being updated.  The
previous patch narrows that window; this one closes it for udev.

The whole-disk device is found with blkid_devno_to_wholedisk() from
util-linux libblkid, which e2fsck already links, so this adds no new
dependency.  The locking code is built only on Linux, when configure
finds that function; otherwise e2fsck behaves as before.

To avoid the problems of a lock held for a long time:

 - The lock is taken only with -p or -y, after the check for a
   terminal.  It is not taken with -n, which never writes, or in
   interactive mode, where it would be held while waiting for answers.

 - flock() never blocks.  If the lock is held (for example by a caller
   running "udevadm lock -- e2fsck ..."), e2fsck retries for
   lock_whole_disk_timeout seconds (default 5), then continues without
   it, so it can't deadlock.  Another process holding LOCK_EX already
   keeps udev out.

 - A SIGINT or SIGTERM while waiting makes e2fsck exit with
   FSCK_CANCELED before it opens the file system.

 - The lock is released only after the file system has been closed (or
   flushed, on fatal_error() and preenhalt()), so the final superblock
   write still happens under it.  e2fsck then opens and closes the
   device for writing once more, because udevd before v250 drops events
   it can't lock instead of requeueing them.

 - It can be disabled with lock_whole_disk = false in e2fsck.conf, or
   for one run with -E no_lock_whole_disk.

While the lock is held, udev events for every partition on the same
disk are deferred, so checks of sibling partitions on one disk run one
after another.  This is documented in e2fsck.conf(5).

Signed-off-by: Nandakumar Raghavan <naraghavan@linux.microsoft.com>
---
 configure               |  50 ++++++++++++++
 configure.ac            |   3 +
 e2fsck/e2fsck.8.in      |   7 ++
 e2fsck/e2fsck.conf.5.in |  33 +++++++++
 e2fsck/e2fsck.h         |   4 ++
 e2fsck/unix.c           | 145 ++++++++++++++++++++++++++++++++++++++++
 e2fsck/util.c           |   6 ++
 lib/config.h.in         |   3 +
 8 files changed, 251 insertions(+)

diff --git a/configure b/configure
index ba0eabc1..eca5e2c1 100755
--- a/configure
+++ b/configure
@@ -13606,6 +13606,56 @@ then :
 
 printf "%s\n" "#define HAVE_BLKID_PROBE_ENABLE_PARTITIONS 1" >>confdefs.h
 
+fi
+
+  { printf "%s\n" "$as_me:${as_lineno-$LINENO}: checking for blkid_devno_to_wholedisk in -lblkid" >&5
+printf %s "checking for blkid_devno_to_wholedisk in -lblkid... " >&6; }
+if test ${ac_cv_lib_blkid_blkid_devno_to_wholedisk+y}
+then :
+  printf %s "(cached) " >&6
+else case e in #(
+  e) ac_check_lib_save_LIBS=$LIBS
+LIBS="-lblkid  $LIBS"
+cat confdefs.h - <<_ACEOF >conftest.$ac_ext
+/* end confdefs.h.  */
+
+/* Override any GCC internal prototype to avoid an error.
+   Use char because int might match the return type of a GCC
+   builtin and then its argument prototype would still apply.
+   The 'extern "C"' is for builds by C++ compilers;
+   although this is not generally supported in C code supporting it here
+   has little cost and some practical benefit (sr 110532).  */
+#ifdef __cplusplus
+extern "C"
+#endif
+char blkid_devno_to_wholedisk (void);
+int
+main (void)
+{
+return blkid_devno_to_wholedisk ();
+  ;
+  return 0;
+}
+_ACEOF
+if ac_fn_c_try_link "$LINENO"
+then :
+  ac_cv_lib_blkid_blkid_devno_to_wholedisk=yes
+else case e in #(
+  e) ac_cv_lib_blkid_blkid_devno_to_wholedisk=no ;;
+esac
+fi
+rm -f core conftest.err conftest.$ac_objext conftest.beam \
+    conftest$ac_exeext conftest.$ac_ext
+LIBS=$ac_check_lib_save_LIBS ;;
+esac
+fi
+{ printf "%s\n" "$as_me:${as_lineno-$LINENO}: result: $ac_cv_lib_blkid_blkid_devno_to_wholedisk" >&5
+printf "%s\n" "$ac_cv_lib_blkid_blkid_devno_to_wholedisk" >&6; }
+if test "x$ac_cv_lib_blkid_blkid_devno_to_wholedisk" = xyes
+then :
+
+printf "%s\n" "#define HAVE_BLKID_DEVNO_TO_WHOLEDISK 1" >>confdefs.h
+
 fi
 
 fi
diff --git a/configure.ac b/configure.ac
index d8bd558b..2ff2b4e9 100644
--- a/configure.ac
+++ b/configure.ac
@@ -1216,6 +1216,9 @@ if test -n "$BLKID_CMT"; then
   AC_CHECK_LIB(blkid, blkid_probe_enable_partitions,
 		      AC_DEFINE(HAVE_BLKID_PROBE_ENABLE_PARTITIONS, 1,
 				[Define to 1 if blkid has blkid_probe_enable_partitions]))
+  AC_CHECK_LIB(blkid, blkid_devno_to_wholedisk,
+		      AC_DEFINE(HAVE_BLKID_DEVNO_TO_WHOLEDISK, 1,
+				[Define to 1 if blkid has blkid_devno_to_wholedisk]))
 fi
 dnl
 if test -n "$DLOPEN_LIB" ; then
diff --git a/e2fsck/e2fsck.8.in b/e2fsck/e2fsck.8.in
index ea0f5148..f73cc03b 100644
--- a/e2fsck/e2fsck.8.in
+++ b/e2fsck/e2fsck.8.in
@@ -258,6 +258,13 @@ Disable the
 optimization.  This is the default unless otherwise specified in
 .BR /etc/e2fsck.conf .
 .TP
+.B no_lock_whole_disk
+Don't take an exclusive lock on the whole-disk device while checking
+the file system.  See
+.I lock_whole_disk
+in
+.BR e2fsck.conf (5).
+.TP
 .B readahead_kb
 Use this many KiB of memory to pre-fetch metadata in the hopes of reducing
 e2fsck runtime.  By default, this is set to the size of two block groups' inode
diff --git a/e2fsck/e2fsck.conf.5.in b/e2fsck/e2fsck.conf.5.in
index e82610d3..50caf4d3 100644
--- a/e2fsck/e2fsck.conf.5.in
+++ b/e2fsck/e2fsck.conf.5.in
@@ -172,6 +172,39 @@ file system.  For large file systems, this can be gigabytes of memory.
 additional 5.7 GB memory if this optimization is enabled.)  This setting
 defaults to false.
 .TP
+.I lock_whole_disk
+If this boolean relation is true, e2fsck will take an exclusive
+.BR flock (2)
+on the whole-disk device containing the file system while it is being
+checked, following the protocol described at
+.IR https://systemd.io/BLOCK_DEVICE_LOCKING .
+This causes
+.BR systemd-udevd (8)
+to defer probing the device and all of its partitions until e2fsck
+exits, so that it never sees a superblock that is in the middle of being
+updated (for example during journal replay).
+.IP
+The lock is only taken when checking a block device in preen (\fB-p\fR)
+or \fB-y\fR mode; it is not taken with \fB-n\fR or in interactive mode.
+While it is held, udev events for every partition on the same disk are
+delayed, so checks of sibling partitions on the same disk run one after
+another.  If another process already holds the lock (for example when
+e2fsck is run under
+.BR "udevadm lock" ),
+e2fsck waits for up to
+.I lock_whole_disk_timeout
+seconds and then continues without it.
+It can also be disabled for a single run with the
+.B no_lock_whole_disk
+extended option.  This relation only has an effect on Linux when e2fsck
+is built with the util-linux blkid library.
+This setting defaults to true.
+.TP
+.I lock_whole_disk_timeout
+This relation specifies how many seconds e2fsck waits for the whole-disk
+lock described above before continuing without it.
+The default is 5 seconds.
+.TP
 .I log_dir
 If the
 .I log_filename
diff --git a/e2fsck/e2fsck.h b/e2fsck/e2fsck.h
index c17dff44..3257ab9f 100644
--- a/e2fsck/e2fsck.h
+++ b/e2fsck/e2fsck.h
@@ -186,6 +186,7 @@ struct resource_track {
 #define E2F_OPT_UNSHARE_BLOCKS  0x40000
 #define E2F_OPT_CLEAR_UNINIT	0x80000 /* Hack to clear the uninit bit */
 #define E2F_OPT_CHECK_ENCODING  0x100000 /* Force verification of encoded filenames */
+#define E2F_OPT_NO_LOCK_WHOLE_DISK 0x200000 /* don't flock the whole disk */
 
 /*
  * E2fsck flags
@@ -667,6 +668,9 @@ int check_backup_super_block(e2fsck_t ctx);
 void check_resize_inode(e2fsck_t ctx);
 int check_init_orphan_file(e2fsck_t ctx);
 
+/* unix.c */
+extern void unlock_whole_disk(e2fsck_t ctx);
+
 /* util.c */
 extern void *e2fsck_allocate_memory(e2fsck_t ctx, unsigned long size,
 				    const char *description);
diff --git a/e2fsck/unix.c b/e2fsck/unix.c
index c3ccab76..78b35d96 100644
--- a/e2fsck/unix.c
+++ b/e2fsck/unix.c
@@ -36,6 +36,11 @@ extern int optind;
 #ifdef HAVE_SYS_IOCTL_H
 #include <sys/ioctl.h>
 #endif
+#if defined(__linux__) && defined(HAVE_BLKID_DEVNO_TO_WHOLEDISK)
+#define LOCK_WHOLE_DISK
+#include <sys/file.h>
+#include <sys/stat.h>
+#endif
 #ifdef HAVE_MALLOC_H
 #include <malloc.h>
 #endif
@@ -481,6 +486,7 @@ static void check_if_skip(e2fsck_t ctx)
 	log_out(ctx, "\n");
 skip:
 	ext2fs_close_free(&ctx->fs);
+	unlock_whole_disk(ctx);
 	e2fsck_free_context(ctx);
 	exit(FSCK_OK);
 }
@@ -766,6 +772,9 @@ static void parse_extended_opts(e2fsck_t ctx, const char *opts)
 		} else if (strcmp(token, "check_encoding") == 0) {
 			ctx->options |= E2F_OPT_CHECK_ENCODING;
 			continue;
+		} else if (strcmp(token, "no_lock_whole_disk") == 0) {
+			ctx->options |= E2F_OPT_NO_LOCK_WHOLE_DISK;
+			continue;
 #ifdef CONFIG_DEVELOPER_FEATURES
 		} else if (strcmp(token, "clear_all_uninit_bits") == 0) {
 			ctx->options |= E2F_OPT_CLEAR_UNINIT;
@@ -793,6 +802,7 @@ static void parse_extended_opts(e2fsck_t ctx, const char *opts)
 		fputs("\tno_optimize_extents\n", stderr);
 		fputs("\tinode_count_fullmap\n", stderr);
 		fputs("\tno_inode_count_fullmap\n", stderr);
+		fputs("\tno_lock_whole_disk\n", stderr);
 		fputs(_("\treadahead_kb=<buffer size>\n"), stderr);
 		fputs("\tbmap2extent\n", stderr);
 		fputs("\tunshare_blocks\n", stderr);
@@ -1398,6 +1408,133 @@ err:
 	return retval;
 }
 
+/*
+ * Whole-disk locking, following https://systemd.io/BLOCK_DEVICE_LOCKING.
+ *
+ * systemd-udevd takes flock(LOCK_SH|LOCK_NB) on the whole-disk device
+ * before probing it or any of its partitions, and requeues the event if
+ * that fails.  Holding LOCK_EX while e2fsck modifies the file system
+ * keeps udev (blkid) from probing a superblock that is in the middle of
+ * being updated.
+ */
+static int whole_disk_lock_fd = -1;
+
+#ifdef LOCK_WHOLE_DISK
+static void lock_sleep_ms(int ms)
+{
+	struct timespec ts;
+
+	ts.tv_sec = ms / 1000;
+	ts.tv_nsec = (ms % 1000) * 1000000L;
+	/* EINTR is fine; the caller checks for cancellation */
+	(void) nanosleep(&ts, NULL);
+}
+
+static void lock_whole_disk(e2fsck_t ctx)
+{
+	struct stat st;
+	dev_t disk_devno;
+	char *disk_name;
+	int fd, use_lock = 1, timeout = 5, waited_ms = 0;
+
+	/*
+	 * Only lock when e2fsck can modify the file system without
+	 * stopping to ask the user: -n never writes, and in interactive
+	 * mode the lock would be held while waiting for answers.
+	 */
+	if ((ctx->options & E2F_OPT_READONLY) ||
+	    (ctx->options & E2F_OPT_NO_LOCK_WHOLE_DISK) ||
+	    !(ctx->options & (E2F_OPT_PREEN | E2F_OPT_YES)))
+		return;
+
+	profile_get_boolean(ctx->profile, "options", "lock_whole_disk",
+			    0, 1, &use_lock);
+	if (!use_lock)
+		return;
+	profile_get_integer(ctx->profile, "options", "lock_whole_disk_timeout",
+			    0, 5, &timeout);
+
+	if (stat(ctx->filesystem_name, &st) < 0 || !S_ISBLK(st.st_mode))
+		return;
+
+	/* For a partition this is the parent disk; for a disk, itself */
+	if (blkid_devno_to_wholedisk(st.st_rdev, NULL, 0, &disk_devno) < 0)
+		return;
+
+	disk_name = blkid_devno_to_devname(disk_devno);
+	if (!disk_name)
+		return;
+
+	fd = open(disk_name, O_RDONLY | O_CLOEXEC);
+	if (fd < 0) {
+		free(disk_name);
+		return;
+	}
+
+	/*
+	 * Never block: if someone else holds the lock (e.g. a caller
+	 * running "udevadm lock -- e2fsck ..."), a blocking flock() would
+	 * deadlock.  udevd only holds LOCK_SH briefly while probing, so
+	 * retry for a short time, then carry on without the lock.  If
+	 * another process holds LOCK_EX, udevd is locked out anyway.
+	 */
+	while (flock(fd, LOCK_EX | LOCK_NB) != 0) {
+		if (errno != EWOULDBLOCK && errno != EINTR) {
+			com_err(ctx->program_name, errno,
+				_("while trying to lock %s"), disk_name);
+			goto fail;
+		}
+		if (ctx->flags & E2F_FLAG_SIGNAL_MASK)
+			goto fail;
+		if (waited_ms >= timeout * 1000) {
+			log_err(ctx, _("%s: %s is locked by another process; continuing without the whole-disk lock\n"),
+				ctx->program_name, disk_name);
+			goto fail;
+		}
+		lock_sleep_ms(100);
+		waited_ms += 100;
+	}
+
+	free(disk_name);
+	whole_disk_lock_fd = fd;
+	return;
+
+fail:
+	close(fd);
+	free(disk_name);
+}
+#else
+static void lock_whole_disk(e2fsck_t ctx EXT2FS_ATTR((unused)))
+{
+}
+#endif /* LOCK_WHOLE_DISK */
+
+/*
+ * Release the whole-disk lock.  This must be called only after the
+ * file system has been closed or flushed, so the final superblock write
+ * happens while the lock is still held.  Also called from fatal_error().
+ */
+void unlock_whole_disk(e2fsck_t ctx)
+{
+	int fd;
+
+	if (whole_disk_lock_fd < 0)
+		return;
+	close(whole_disk_lock_fd);
+	whole_disk_lock_fd = -1;
+
+	/*
+	 * Closing the file system's writable fd triggered a udev event
+	 * while we still held the lock.  Older udevd versions (before
+	 * v250) drop events they can't lock instead of requeueing them,
+	 * so open and close the device for writing once more to make
+	 * udev re-probe the now-consistent file system.
+	 */
+	fd = open(ctx->filesystem_name, O_WRONLY | O_CLOEXEC);
+	if (fd >= 0)
+		close(fd);
+}
+
 int main (int argc, char *argv[])
 {
 	errcode_t	retval = 0, retval2 = 0, orig_retval = 0;
@@ -1496,6 +1633,12 @@ int main (int argc, char *argv[])
 			fatal_error(ctx,
 				    _("need terminal for interactive repairs"));
 	}
+
+	lock_whole_disk(ctx);
+	if (ctx->flags & E2F_FLAG_SIGNAL_MASK) {
+		log_out(ctx, _("%s: e2fsck canceled.\n"), ctx->filesystem_name);
+		exit(FSCK_CANCELED);
+	}
 	ctx->superblock = ctx->use_superblock;
 
 	flags = EXT2_FLAG_SKIP_MMP | EXT2_FLAG_THREADS;
@@ -2170,6 +2313,8 @@ skip_write:
 	ext2fs_close_free(&ctx->fs);
 	free(ctx->journal_name);
 
+	unlock_whole_disk(ctx);
+
 	if (ctx->logf)
 		fprintf(ctx->logf, "Exit status: %d\n", exit_value);
 	e2fsck_free_context(ctx);
diff --git a/e2fsck/util.c b/e2fsck/util.c
index e55953a2..26d8a4c7 100644
--- a/e2fsck/util.c
+++ b/e2fsck/util.c
@@ -80,6 +80,11 @@ out:
 	ctx->flags |= E2F_FLAG_ABORT;
 	if (ctx->flags & E2F_FLAG_SETJMP_OK)
 		longjmp(ctx->abort_loc, 1);
+	/*
+	 * The file system has been flushed above, so it is safe to let
+	 * udev probe it again.
+	 */
+	unlock_whole_disk(ctx);
 	if (ctx->logf)
 		fprintf(ctx->logf, "Exit status: %d\n", exit_value);
 	exit(exit_value);
@@ -365,6 +370,7 @@ void preenhalt(e2fsck_t ctx)
 		ext2fs_mark_super_dirty(fs);
 		ext2fs_close_free(&fs);
 	}
+	unlock_whole_disk(ctx);
 	exit(FSCK_UNCORRECTED);
 }
 
diff --git a/lib/config.h.in b/lib/config.h.in
index 6a4ec6ce..589f49cf 100644
--- a/lib/config.h.in
+++ b/lib/config.h.in
@@ -58,6 +58,9 @@
 /* Define to 1 if you have the 'backtrace' function. */
 #undef HAVE_BACKTRACE
 
+/* Define to 1 if blkid has blkid_devno_to_wholedisk */
+#undef HAVE_BLKID_DEVNO_TO_WHOLEDISK
+
 /* Define to 1 if blkid has blkid_probe_enable_partitions */
 #undef HAVE_BLKID_PROBE_ENABLE_PARTITIONS
 
-- 
2.55.0

