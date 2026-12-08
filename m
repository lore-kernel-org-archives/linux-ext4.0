Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764753;
	b=dMvfAZfwEoeMRf08w4n+m00cHHWi4cWciSt2CYl9DBwj8YTc8YcMkp5WmhN4qSJgK95K
	 ESvHRg8aqW1r+f8sISBa+X0tLQfYYyipWoOHYt7AySPciFTdV5rjHQaeI1EfGhamZU8Tz
	 EHPnlxJIYJmEtp+RpM5j7I5CtpZseOiBYKMdshTj3rFof2qSYvFIos6lTcJmwzG7yIWaI
	 F0WCDAuJikJ5fZinvgXx1aYPnJ8CINErlaomS8c2kdmFYbkfke3FR0yDbqi3cbXG1PtwG
	 kONCbMaE0LtqARjfcUXjMa+cpLgg/XWGqoQC62z5ZAEiBbTsC7HaQffGd9tE7lbzSSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=JgPFyG2yVSLdG4n35BkyHYpQNPgnsbURPURwiGCZ9Cc=;
	b=XACaFVCncFxHzA2CsIEcAPaF9hbUOcbWYOv0j1PbZtKxzWNKlAGT5P5Zp5Ej1LCn7e8g
	 uOLr1NUKlmQ8tlDP/s3S7Oo4zXr+IqXCqPyX2O/K77DIIHXDgqowMJk+e6MnWsDcLWCTy
	 vY2p7TtzzHy+cOp6HmJtIzBXukjBPJGGAIs4yj2VAVvAtNZDNglZPd+n446amt5OQH7XM
	 uKaXOAcrw8k9BFcWp+1W0zrjsDzIG044wZANPX8y/jE0MdmKXi/560N5wD+drQRb6WN+k
	 nauszkajvNFsH5FO9b4lVq6w2qfj86I+YMmo5JpLeNnUpagKjIeCAiy3OO1JhxAtQXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mQlt4F49;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F9E0606A31D
	for <linux-ext4@vger.kernel.org>; Tue,  8 Dec 2026 21:19:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F9E0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mQlt4F49
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso261781eec.0
        for <linux-ext4@vger.kernel.org>; Tue, 08 Dec 2026 13:19:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796764752; x=1797369552; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JgPFyG2yVSLdG4n35BkyHYpQNPgnsbURPURwiGCZ9Cc=;
        b=mQlt4F49mNLduUvyWYffcjUVlV29g1rlXVkw6SnhqPVzcjiJv5N80LqhYOBJtkYq4F
         V7OqDP9JUgFe9fPpAu+Ygx13X3KDdKEfJm8lEAbSJ1wQHky10ArgBIBY3jGfWeKnErDe
         kussQ+LBqwAFJ8Mi8KsSDTCFnrJPJLrNuBWw5MtJ6q0f9o+UDFNjOestWPlHhf2ryXy2
         DO0E71fwknEjcx6U7CXUQgW6TZ9JVo5MamoHO7AhiB1BTnC9plaw8NDblsKQU8vIb62u
         1I6/UuvVVu1hBYpFPf4Ej6f1stFDLRPs2rXOZs9jtfP5K54ConXCbc/9Gr0X9g2Wq+Gz
         3MwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796764752; x=1797369552;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JgPFyG2yVSLdG4n35BkyHYpQNPgnsbURPURwiGCZ9Cc=;
        b=1TFdrkcgjuNp9/pHtALsGh0ia90keZroVxDqwS+PXPGWBSaDYFsFhy8T7TcjdJ6+lc
         Y5GjM9y6BXxcvlI/sLxTt4E6dEIfn3LUjQ4yVg1XP+GrJvHTo9IkUSBOWrRZw//fhpsE
         kQI94axp+tQLcnW8P47E8a6HbvvLyf/9OW0//3+yhfuFwSeVKog5takxUEBHTS9oUgen
         6pj2yKaf1LsrBmOb5XuVBLLjhFYwWpVGiLC64Q/aMsKTRiyCQSVvUORKLiYCKCSXI8A7
         g4PfN5ePH0uKYGAp/NK0rlkJ9zZcojv5kyaVNUN1Fck9fg/nx2FHq82/xiQsUo1HWgyN
         BzmQ==
X-Gm-Message-State: AB4q+uG1Z121clfoOrsSY52rIpG+SbBeRFj0BxynZYb/MmpQ3qFm4CYC
	MgL8TI65AQEgfs11haTEV5rd5BcuSufi6jgZWrDevrQJgMJ9C7OnvI0czDD9bZVBtAk=
X-Gm-Gg: AZFdTZdUZxnBYCyv0ViV2vmoLUOn6SeFCbCH8vnKRX+dSurqMG4/h6vM8vbhDTBVoJF
	72/5NCcprP8XMPG9OmZZbsqsIxfLrtziyLbethKEV7DtaZl3hwN10H2XGO6WP6zlq1Xq2kR/vxx
	jsYejx72MhvGEOTAGUk2/JKvnw/Jt1uvnZZpEfmh3md8TK18OqnvhtIQalnhGFnA4eMVXRTZI1p
	OEq387MS/mfwFHpf98UZnJnwcRKw39Gsw7k5F0odBCGDk71lc2Qb4zVL7nt2IKcl7kkhIOj8UH6
	91o3PkBLEVIpPXivyE5e0W/aauLupCHV1PW0vTZf3NpBVpP9wls/ZmQJlmoDOiRJpW/HAiYQs08
	9IUV/9j3+nwUCs0QEP+/kj95rNed5GnloeBdJ8kXZJdjtjJs558Sw8BlOunb4JMmL4R5M8K8OfV
	xA8rE4ExQvO/xkPaB5F87+Pvf6knhcWb8us3kqfqcCHrHxGMGI3Pevs1EjjD/O22M0O0dq9FMko
	rIL6N1b/29Lo+y4eW/ZAQ8/tww7Ying8SWWfH8Ou7xARLoD/lO48CDTBGoGUJ3G+D76+ej3+UpP
	LVXKqjGMG/ePtqbNoTei/oApjIOz3fc1vBsv3+T4lL9O0WgJNxgujDuHRtz8Dbi0CZne4Z/4cxh
	ILNYFxUGd9UR/ZjHnhIISd/sPV476nHhH1GtW0fJZOdeU
X-Received: by 2002:a05:7301:e8b:b0:387:4b50:f109 with SMTP id 5a478bee46e88-389bc5705acmr619152eec.18.1796764751875;
        Tue, 08 Dec 2026 13:19:11 -0800 (PST)
Received: from localhost.localdomain ([2601:645:8100:18e8:d8b0:a411:6a02:78e8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm1386773eec.3.2026.12.08.13.19.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 13:19:11 -0800 (PST)
From: nams1570 <amanganapathy@gmail.com>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	Aman Ganapathy <amanganapathy@gmail.com>
Subject: [PATCH] e2fsck: reopen the file system before replaying fast commits
Date: Tue,  8 Dec 2026 13:19:06 -0800
Message-Id: <20261208211906.32611-1-amanganapathy@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

From: Aman Ganapathy <amanganapathy@gmail.com>

If there's a crash after a full commit and a later fast commit, for
example after `echo one > f1`, the next periodic commit, and
`echo two > f2; fsync f2`, then running e2fsck before mounting either
loses f1:

    Entry 'f1' in / (2) has deleted/unused inode 14.  Clear? yes

or leaves a superblock with a bad checksum, so the file system can't
be mounted or checked:

    e2fsck: Superblock checksum does not match superblock while trying to re-open test.img

Mounting the same image recovers f1.

This happens because the full commits are written straight to disk,
but the fast commits are then replayed through the superblock, group
descriptors and inode cache that e2fsck read before recovery, which
overwrite the newer blocks. The kernel doesn't hit this because both
replays go through its buffer cache.

e2fsck already reopens the file system after recovery for this
reason. Fix this by moving that reopen into a helper and also calling
it before the fast commit replay.

Fixes: 3ba3ec0b3345 ("e2fsck: add fast commit replay skeleton")
Signed-off-by: Aman Ganapathy <amanganapathy@gmail.com>
---
I hit this on a crash image where logdump shows the inode table block
with f1's inode in a full commit, and then a fast commit that writes
f2's inode into the same block. The test sets up the same thing with
debugfs and fails without the fix. Happy to send the repro script if
need be!


 e2fsck/journal.c                      | 79 ++++++++++++++-----------
 tests/j_fc_after_full_commit/expect.0 |  2 +
 tests/j_fc_after_full_commit/expect.1 |  8 +++
 tests/j_fc_after_full_commit/expect.2 |  7 +++
 tests/j_fc_after_full_commit/name     |  1 +
 tests/j_fc_after_full_commit/script   | 85 +++++++++++++++++++++++++++
 6 files changed, 149 insertions(+), 33 deletions(-)
 create mode 100644 tests/j_fc_after_full_commit/expect.0
 create mode 100644 tests/j_fc_after_full_commit/expect.1
 create mode 100644 tests/j_fc_after_full_commit/expect.2
 create mode 100644 tests/j_fc_after_full_commit/name
 create mode 100644 tests/j_fc_after_full_commit/script

diff --git a/e2fsck/journal.c b/e2fsck/journal.c
index b906b201..7291cc59 100644
--- a/e2fsck/journal.c
+++ b/e2fsck/journal.c
@@ -1097,6 +1097,49 @@ static int ext4_fc_handle_del_range(e2fsck_t ctx, struct ext4_fc_tl *tl,
 		&ctx->fc_replay_state.fc_extent_list, &extent);
 }
 
+/*
+ * Reload the filesystem context to get up-to-date data from disk
+ * because journal recovery will change the filesystem under us.
+ */
+static void e2fsck_reopen_fs(e2fsck_t ctx)
+{
+	io_manager io_ptr = ctx->fs->io->manager;
+	int blocksize = ctx->fs->blocksize;
+	int journal_on_fs = (ctx->journal_io == ctx->fs->io);
+	errcode_t	retval;
+	io_stats	stats = 0;
+	unsigned long long kbytes_written = 0;
+	__u16 s_error_state;
+
+	if (ctx->fs->super->s_kbytes_written &&
+	    ctx->fs->io->manager->get_stats)
+		ctx->fs->io->manager->get_stats(ctx->fs->io, &stats);
+	if (stats && stats->bytes_written)
+		kbytes_written = stats->bytes_written >> 10;
+	s_error_state = ctx->fs->super->s_state & EXT2_ERROR_FS;
+
+	ext2fs_mmp_stop(ctx->fs);
+	ext2fs_free(ctx->fs);
+	retval = ext2fs_open(ctx->filesystem_name, ctx->openfs_flags,
+			     ctx->superblock, blocksize, io_ptr,
+			     &ctx->fs);
+	if (retval) {
+		com_err(ctx->program_name, retval,
+			_("while trying to re-open %s"),
+			ctx->device_name);
+		fatal_error(ctx, 0);
+	}
+	ctx->fs->priv_data = ctx;
+	ctx->fs->now = ctx->now;
+	ctx->fs->flags |= EXT2_FLAG_MASTER_SB_ONLY;
+	ctx->fs->super->s_kbytes_written += kbytes_written;
+	ctx->fs->super->s_state |= s_error_state;
+	e2fsck_set_bitmap_type(ctx->fs, EXT2FS_BMAP64_RBTREE, "default", NULL);
+	ehandler_init(ctx->fs->io);
+	if (journal_on_fs)
+		ctx->journal_io = ctx->fs->io;
+}
+
 /*
  * Main recovery path entry point. This function returns JBD2_FC_REPLAY_CONTINUE
  * to indicate that it is expecting more fast commit blocks. It returns
@@ -1127,6 +1170,8 @@ static int ext4_fc_replay(journal_t *journal, struct buffer_head *bh,
 	if (state->fc_current_pass != pass) {
 		/* Starting replay phase */
 		state->fc_current_pass = pass;
+		e2fsck_reopen_fs(ctx);
+		journal->j_sb_buffer->b_io = ctx->journal_io;
 		/* We will reset checksums */
 		ctx->fs->flags |= EXT2_FLAG_IGNORE_CSUM_ERRORS;
 		ret = errcode_to_errno(ext2fs_read_bitmaps(ctx->fs));
@@ -1996,12 +2041,7 @@ errout:
 
 errcode_t e2fsck_run_ext3_journal(e2fsck_t ctx)
 {
-	io_manager io_ptr = ctx->fs->io->manager;
-	int blocksize = ctx->fs->blocksize;
 	errcode_t	retval, recover_retval;
-	io_stats	stats = 0;
-	unsigned long long kbytes_written = 0;
-	__u16 s_error_state;
 
 	printf(_("%s: recovering journal\n"), ctx->device_name);
 	if (ctx->options & E2F_OPT_READONLY) {
@@ -2014,34 +2054,7 @@ errcode_t e2fsck_run_ext3_journal(e2fsck_t ctx)
 		ext2fs_flush(ctx->fs);	/* Force out any modifications */
 
 	recover_retval = recover_ext3_journal(ctx);
-
-	/*
-	 * Reload the filesystem context to get up-to-date data from disk
-	 * because journal recovery will change the filesystem under us.
-	 */
-	if (ctx->fs->super->s_kbytes_written &&
-	    ctx->fs->io->manager->get_stats)
-		ctx->fs->io->manager->get_stats(ctx->fs->io, &stats);
-	if (stats && stats->bytes_written)
-		kbytes_written = stats->bytes_written >> 10;
-	s_error_state = ctx->fs->super->s_state & EXT2_ERROR_FS;
-
-	ext2fs_mmp_stop(ctx->fs);
-	ext2fs_free(ctx->fs);
-	retval = ext2fs_open(ctx->filesystem_name, ctx->openfs_flags,
-			     ctx->superblock, blocksize, io_ptr,
-			     &ctx->fs);
-	if (retval) {
-		com_err(ctx->program_name, retval,
-			_("while trying to re-open %s"),
-			ctx->device_name);
-		fatal_error(ctx, 0);
-	}
-	ctx->fs->priv_data = ctx;
-	ctx->fs->now = ctx->now;
-	ctx->fs->flags |= EXT2_FLAG_MASTER_SB_ONLY;
-	ctx->fs->super->s_kbytes_written += kbytes_written;
-	ctx->fs->super->s_state |= s_error_state;
+	e2fsck_reopen_fs(ctx);
 
 	/* Set the superblock flags */
 	e2fsck_clear_recover(ctx, recover_retval != 0);
diff --git a/tests/j_fc_after_full_commit/expect.0 b/tests/j_fc_after_full_commit/expect.0
new file mode 100644
index 00000000..22825276
--- /dev/null
+++ b/tests/j_fc_after_full_commit/expect.0
@@ -0,0 +1,2 @@
+ 2  (12) .    2  (12) ..    11  (20) lost+found    12  (12) f1   
+ 13  (956) f2   
diff --git a/tests/j_fc_after_full_commit/expect.1 b/tests/j_fc_after_full_commit/expect.1
new file mode 100644
index 00000000..9f6677c5
--- /dev/null
+++ b/tests/j_fc_after_full_commit/expect.1
@@ -0,0 +1,8 @@
+test_filesys: recovering journal
+Pass 1: Checking inodes, blocks, and sizes
+Pass 2: Checking directory structure
+Pass 3: Checking directory connectivity
+Pass 4: Checking reference counts
+Pass 5: Checking group summary information
+test_filesys: 13/320 files (7.7% non-contiguous), 1148/2560 blocks
+Exit status is 0
diff --git a/tests/j_fc_after_full_commit/expect.2 b/tests/j_fc_after_full_commit/expect.2
new file mode 100644
index 00000000..2ed7094c
--- /dev/null
+++ b/tests/j_fc_after_full_commit/expect.2
@@ -0,0 +1,7 @@
+Pass 1: Checking inodes, blocks, and sizes
+Pass 2: Checking directory structure
+Pass 3: Checking directory connectivity
+Pass 4: Checking reference counts
+Pass 5: Checking group summary information
+test_filesys: 13/320 files (7.7% non-contiguous), 1148/2560 blocks
+Exit status is 0
diff --git a/tests/j_fc_after_full_commit/name b/tests/j_fc_after_full_commit/name
new file mode 100644
index 00000000..00fde393
--- /dev/null
+++ b/tests/j_fc_after_full_commit/name
@@ -0,0 +1 @@
+fast commit replay after a full commit replay
diff --git a/tests/j_fc_after_full_commit/script b/tests/j_fc_after_full_commit/script
new file mode 100644
index 00000000..b0df7aac
--- /dev/null
+++ b/tests/j_fc_after_full_commit/script
@@ -0,0 +1,85 @@
+if ! test -x $DEBUGFS_EXE; then
+	echo "$test_name: $test_description: skipped (no debugfs)"
+	return 0
+fi
+if ! perl -e 'exit 0' >/dev/null 2>&1; then
+	echo "$test_name: $test_description: skipped (no perl)"
+	return 0
+fi
+
+SKIP_GUNZIP="true"
+
+$MKE2FS -q -F -o Linux -t ext4 -b 1024 -I 256 \
+	-O fast_commit,metadata_csum \
+	-E lazy_itable_init=0,lazy_journal_init=0 \
+	-U 11111111-1111-1111-1111-111111111111 $TMPFILE 2560 >/dev/null 2>&1
+
+# A full commit that creates /f1 (inode 12)
+cp $TMPFILE $TMPFILE.f1
+$DEBUGFS -w -R "write /dev/null f1" $TMPFILE.f1 >/dev/null 2>&1
+ibitmap=$($DUMPE2FS $TMPFILE 2>/dev/null |
+	sed -n 's/^.*Inode bitmap at \([0-9]*\).*$/\1/p')
+itable=$($DEBUGFS -R "imap <12>" $TMPFILE 2>/dev/null |
+	sed -n 's/^.*located at block \([0-9]*\),.*$/\1/p')
+rootdir=$($DEBUGFS -R "bmap <2> 0" $TMPFILE 2>/dev/null)
+for b in 1 2 $ibitmap $itable $rootdir; do
+	$DD if=$TMPFILE.f1 bs=1024 skip=$b count=1 2>/dev/null
+done > $TMPFILE.blocks
+$DEBUGFS -w $TMPFILE << EOF > /dev/null 2>&1
+jo
+jw -b 1,2,$ibitmap,$itable,$rootdir $TMPFILE.blocks
+jc
+EOF
+rm -f $TMPFILE.f1 $TMPFILE.blocks
+
+# A fast commit that creates /f2 (inode 13)
+jsb=$($DEBUGFS -R "bmap <8> 0" $TMPFILE 2>/dev/null)
+fc0=$($DEBUGFS -R "bmap <8> 1025" $TMPFILE 2>/dev/null)
+perl -e '
+use strict; use warnings;
+my ($img, $jsb, $fc0) = @ARGV;
+
+sub crc32c_raw {
+	my ($crc, $data) = @_;
+	for my $b (unpack("C*", $data)) {
+		$crc ^= $b;
+		for (1..8) {
+			$crc = ($crc >> 1) ^ ($crc & 1 ? 0x82f63b78 : 0);
+		}
+	}
+	return $crc;
+}
+sub tlv { my ($t, $p) = @_; return pack("vv", $t, length($p)) . $p; }
+
+open(my $fh, "+<:raw", $img) or die $!;
+
+# JSB: s_feature_incompat=0x20 (+40)
+seek($fh, $jsb * 1024 + 40, 0) or die $!;
+print $fh pack("N", 0x20);
+
+my $raw13 = "\0" x 160;
+substr($raw13, 0, 2, pack("v", 0100644));
+substr($raw13, 26, 2, pack("v", 1));
+substr($raw13, 32, 4, pack("V", 0x80000));
+substr($raw13, 40, 12, pack("vvvvV", 0xf30a, 0, 4, 0, 0));
+substr($raw13, 128, 2, pack("v", 32));
+
+my $body = tlv(9, pack("VV", 0, 2))
+	. tlv(6, pack("V", 13) . $raw13)
+	. tlv(3, pack("VV", 2, 13) . "f2");
+my $tail_hdr = pack("vvV", 8, 8, 2);
+my $crc = crc32c_raw(0, $body . $tail_hdr);
+my $fc = $body . $tail_hdr . pack("V", $crc);
+$fc .= "\0" x (1024 - length($fc));
+
+seek($fh, $fc0 * 1024, 0) or die $!;
+print $fh $fc;
+close($fh);
+' $TMPFILE $jsb $fc0
+
+AFTER_CMD='$DEBUGFS -R "ls /" $TMPFILE > $test_name.0.log 2>/dev/null'
+PASS_ZERO="true"
+
+. $cmd_dir/run_e2fsck
+
+unset ibitmap itable rootdir b jsb fc0
-- 
2.39.5 (Apple Git-154)

