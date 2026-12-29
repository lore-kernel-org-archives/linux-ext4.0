Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798576946;
	b=Vfbb+AvBaA61DNQ5oBtivmgrwQ2stAWHZC0C2UJZRBQtyY09Ba9XQeZ46IMhTnSE1a+l
	 LxfSO1OZim+SUWp35ax5DBFYUkkGOK77DQOEwOBNqOk2TRA2JGtcujLnHrnCzcRpN1jsq
	 Btw99GIqtSL4hzjjokBiz99tzSt7x/WI3Sg+lQiC8pKrCxp3M8/kmfvsRpn9duX304fcP
	 nXqj4JSOeIMqCjvTIVYOzpxM/6mabuHbw3goHA/yL+5hlBs5g5+20jP/5F7Dsk+FyCPz/
	 4X6T3hdKVbdOuXCUXUtKDiBojSkYJH95DsaCFCEOrVwHvWX3W2Q1yZJfpbicu7AplYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798576946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=3tB6cAUSdjI7hEbeWqFzKKm2ww05SZRy+oPIGBEWm4s=;
	b=iO/LzFPwdQD0Y4JexQ3YQmU+w3W00gFimGj5maSCcs+VEx+dOXZEaCYw/z/3apyfqb+6
	 DUosLybbZhURnZG4Na6W2k3oDypdeaLs7Q+eJ5pX7dsGGRp2NZBDwBvof4bzzyqxgXfnx
	 TEYXvdOOeD5VfXDWxvzGWlnftDYqw2nIjjQCPq+PPszHbFED/msAuesfRZUnjdLamXL4b
	 as04WeKKvFn5kR3KDCpxtNrpHYCEIcDVdSTa8cMN8kXZxA271w1mz4MVDhxcIK/B1v5wr
	 Ecn8q/QfToI1MJTncgej4cII2b1LaQrZ6Qb1OaiWg9amKKbFoUNdk+0AjiKOW1OPhAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=proximabio.com;
	spf=pass smtp.mailfrom=vant.ai;
	dkim=pass header.d=vant-ai.20260707.gappssmtp.com header.i=@vant-ai.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LAV61CX5;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FBC4606A31F
	for <linux-ext4@vger.kernel.org>; Tue, 29 Dec 2026 20:42:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FBC4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=proximabio.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vant.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vant-ai.20260707.gappssmtp.com header.i=@vant-ai.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LAV61CX5
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so3725951f8f.0
        for <linux-ext4@vger.kernel.org>; Tue, 29 Dec 2026 12:42:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=vant-ai.20260707.gappssmtp.com; s=20260707; t=1798576944; x=1799181744; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3tB6cAUSdjI7hEbeWqFzKKm2ww05SZRy+oPIGBEWm4s=;
        b=LAV61CX5CFIIjExGUZaiiTHvodQDGFOjNDIMtVI4U6OyOUsecu+Xcyqql3vasOcig1
         dQYtQA1kXUR0wbh8K1IrdVpKLszbQ5l+fVB0eTajQVyU6qHxYSEULNrx1KiPxvE4uXLa
         4zUmkWDRp1scOp8QTQCtm3FVqkRWraaojBILRE1NMLLThr4EN/5aU10DKqQZyYGUVPTP
         JOKwi3y28sEetPpcs6DlSeeBW04gjIex9yhkh3Km7fFpe2e0sPEnJMkrX4cN5V+Dyhd5
         EX0sh+LBIaI17KusOLVulyR07qdG+6MO+iqYDeVb7+CeHeHcob+5ptX6Pux55V0ge1u0
         h8Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798576944; x=1799181744;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3tB6cAUSdjI7hEbeWqFzKKm2ww05SZRy+oPIGBEWm4s=;
        b=WA4jp8ls/ZOYXBC8zbgtM+lSuAZWgzqj/OYr6lEvIM02vzxUPbmDgHXIC0Ou/BhSuW
         QI88RVdwPIAGlpR8vVgjns5ojQLYgtg47NOlI8PegAmm9ZTIPpmIBYXVh+32OZdTHT8M
         N8LfqaTx153llZBU5deKV18iCvv29dw7n43CB6e07PfXh4cv16Q56IyUdaniX76EOib6
         HlJ1QTlMmzK53biW7HrgH39lPYsWjEhm77o4k2SJJXgUq3ZinL/UNoXJCD3YpQ/Orj3B
         E0fuYGFbSidA77hVoiFeRjrMDPW+4pbLYOTcNP28ZwjTnd0mmHXIqxty/jTOXhPoRsZN
         ETog==
X-Gm-Message-State: AB4q+uHfDAYyq8fjb/uetajBh0ic4x2PREDoPScbbac34VrdF3tApyEv
	hdgd9GsO7x9a2tNUzwVLJRzaZG2Dj5lJw4Dr4sXIG8rkMsyW5lRGnjinVVQARyYJQCvvI8KWbXN
	/bUGmvpQ=
X-Gm-Gg: AZFdTZeEfTDdhMe77AcHS4/wNJdjl/280hBsNtDugUHtN/GL5LWHm+y8D70oq6uyxkm
	ZRAvfafXzEW+JeXzDBnp1EWvEh7dFzNPl4NRxisA4izcsWa01jWZXgylVeY84LlFMRjb0M16Uha
	MLWTxvBzMqLr6+FR9ue+dTwH4LDr5keyevBLQnn2VjnAL+Om02zqOSkw1Q0BotSIUbZ1+pXoLhO
	7ifWcUDXC9ZIRdcxHvnm/mY2JOklkhcBHHNyIwaMUPheKpaIk4j7hUT8O9ebovbYal1VLST8KNM
	xhooxxmCwAdBgZxb/8muVDxKqqvzzCg60r9JYjIYhjZ8Rrzy2DaKC26/venQu1r+aW4BOd/jfKn
	3YvShK/t2xpCr7vSRp/Eh0k9xP3jpqQRGH/KleU+3Uc/QdRFkbcMFA31EDbzeZsXO7VYQ4y7ElR
	HKg0RdexQhrlM5mciZWpmWDYtfTJRLyRstq/K+Bo8mGfMP+Ma/rl87ZoJ0C51Moo5QNab+5ZdQI
	DrWHYCjbDjOrk5czwc+FUgYswPBluj7ucelLmxlgmA5rEbXiJToxOzMW9pw09A9V1yDpMPsaCtK
	nHraFMtx40cpD0X5DOgA/13vb2xWUEyd/Rg2QbcjgQVUGt495lzD+gZplQzWdIyEoSGM+mh6Dr7
	voH1K5MkBFnJffrKaoDgmAcMXQQ==
X-Received: by 2002:a05:600c:474f:b0:4bd:c336:88d2 with SMTP id 5b1f17b1804b1-4bdcf8bff47mr395944085e9.34.1798576943677;
        Tue, 29 Dec 2026 12:42:23 -0800 (PST)
Received: from Mac.fritz.box.net ([2001:a61:a6a:4901:b43d:d66f:6a7f:99a2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm465184235e9.4.2026.12.29.12.42.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 12:42:23 -0800 (PST)
From: Kai Wohlfahrt <kai@proximabio.com>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	Kai Wohlfahrt <kai@proximabio.com>
Subject: [PATCH e2fsprogs] mke2fs: add hash_signedness extended option
Date: Tue, 29 Dec 2026 21:42:04 +0100
Message-ID: <20261229204204.46106-1-kai@proximabio.com>
X-Mailer: git-send-email 2.54.0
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

The hash_signedness=signed|unsigned flag allows explicitly configuring
the directory hash signedness, instead of inferring it based on the host
signedness of char. With the flag, it is possible to build bit-identical
filesystems from different host architectures (tested on x86_64 and
aarch64).

Without this flag, filesystems built on different host architectures
differ in the signed/unsigned hash flag. If SOURCE_DATE_EPOCH,
"-U <UUID>", and "-E hash_seed=<seed>" are set, the hash signedness is
the only remaining difference I observed.

ext2fs_initialize() now only applies the default signedness if it is not
already configured. Previously, the default was OR'd with any existing
value.

These changes were developed with the assistance of Claude Code (model
Fable 5.2).

Signed-off-by: Kai Wohlfahrt <kai@proximabio.com>
---
 lib/ext2fs/initialize.c        | 12 ++---
 misc/mke2fs.8.in               | 13 ++++++
 misc/mke2fs.c                  | 45 +++++++++++++++++++
 misc/mke2fs.conf.5.in          | 14 ++++++
 tests/m_hash_signedness/expect | 28 ++++++++++++
 tests/m_hash_signedness/name   |  1 +
 tests/m_hash_signedness/script | 80 ++++++++++++++++++++++++++++++++++
 7 files changed, 188 insertions(+), 5 deletions(-)
 create mode 100644 tests/m_hash_signedness/expect
 create mode 100644 tests/m_hash_signedness/name
 create mode 100644 tests/m_hash_signedness/script

diff --git a/lib/ext2fs/initialize.c b/lib/ext2fs/initialize.c
index 1cde1693..a0ffebda 100644
--- a/lib/ext2fs/initialize.c
+++ b/lib/ext2fs/initialize.c
@@ -574,11 +574,13 @@ ipg_retry:
 	free_blocks &= ~EXT2FS_CLUSTER_MASK(fs);
 	ext2fs_free_blocks_count_set(super, free_blocks);
 
-	c = (char) 255;
-	if (((int) c) == -1) {
-		super->s_flags |= EXT2_FLAGS_SIGNED_HASH;
-	} else {
-		super->s_flags |= EXT2_FLAGS_UNSIGNED_HASH;
+	if (!(super->s_flags &
+	      (EXT2_FLAGS_SIGNED_HASH | EXT2_FLAGS_UNSIGNED_HASH))) {
+		c = (char) 255;
+		if (((int) c) == -1)
+			super->s_flags |= EXT2_FLAGS_SIGNED_HASH;
+		else
+			super->s_flags |= EXT2_FLAGS_UNSIGNED_HASH;
 	}
 
 	ext2fs_mark_super_dirty(fs);
diff --git a/misc/mke2fs.8.in b/misc/mke2fs.8.in
index 7e328875..cf0c612f 100644
--- a/misc/mke2fs.8.in
+++ b/misc/mke2fs.8.in
@@ -250,6 +250,19 @@ In the default configuration, the \fIstrict\fR flag is disabled.
 Use the specified UUID as the seed for hashing, rather than generating a
 random seed each time. Intended for use with reproducible builds.
 .TP
+.BI hash_signedness= signedness
+Record in the superblock whether directory hashes are computed by
+treating the characters of a file name as
+.B signed
+or
+.B unsigned
+values.  By default this follows the signedness of the C
+.I char
+type on the system where
+.B mke2fs
+was built, which differs between architectures.  Intended for use with
+reproducible builds.
+.TP
 .BR lazy_itable_init [ = < 0 " to disable | " 1 " to enable>]
 If enabled and the \fBuninit_bg\fR feature is enabled, the inode table will
 not be fully initialized by \fBmke2fs\fR. This speeds up file system
diff --git a/misc/mke2fs.c b/misc/mke2fs.c
index d96cd648..d72d8428 100644
--- a/misc/mke2fs.c
+++ b/misc/mke2fs.c
@@ -845,6 +845,26 @@ static int set_os(struct ext2_super_block *sb, char *os)
 
 #define PATH_SET "PATH=/sbin"
 
+/*
+ * Select the signedness of the directory hash. Returns non-zero if an invalid
+ * option value is passed.
+ */
+static int set_hash_signedness(struct ext2_super_block *sb, const char *str)
+{
+	__u32	flag;
+
+	if (strcmp(str, "signed") == 0)
+		flag = EXT2_FLAGS_SIGNED_HASH;
+	else if (strcmp(str, "unsigned") == 0)
+		flag = EXT2_FLAGS_UNSIGNED_HASH;
+	else
+		return -1;
+
+	sb->s_flags &= ~(EXT2_FLAGS_SIGNED_HASH | EXT2_FLAGS_UNSIGNED_HASH);
+	sb->s_flags |= flag;
+	return 0;
+}
+
 static void parse_extended_opts(struct ext2_super_block *param,
 				const char *opts)
 {
@@ -918,6 +938,19 @@ static void parse_extended_opts(struct ext2_super_block *param,
 				r_usage++;
 				continue;
 			}
+		} else if (strcmp(token, "hash_signedness") == 0) {
+			if (!arg) {
+				r_usage++;
+				badopt = token;
+				continue;
+			}
+			if (set_hash_signedness(param, arg) != 0) {
+				fprintf(stderr,
+					_("Invalid hash_signedness: %s\n"),
+					arg);
+				r_usage++;
+				continue;
+			}
 		} else if (strcmp(token, "offset") == 0) {
 			if (!arg) {
 				r_usage++;
@@ -1227,6 +1260,7 @@ static void parse_extended_opts(struct ext2_super_block *param,
 			"\tencoding=<encoding>\n"
 			"\tencoding_flags=<flags>\n"
 			"\thash_seed=<UUID for hash seed>\n"
+			"\thash_signedness=<signed|unsigned>\n"
 			"\tquotatype=<quota type(s) to be enabled>\n"
 			"\tassume_storage_prezeroed=<0 to disable, 1 to enable>\n\n"),
 			badopt ? badopt : "");
@@ -2670,6 +2704,17 @@ profile_error:
 				e2p_get_encoding_flags(encoding);
 	}
 
+	/* Extended options, parsed below, override the profile setting */
+	tmp = get_string_from_profile(fs_types, "hash_signedness", NULL);
+	if (tmp) {
+		if (set_hash_signedness(&fs_param, tmp) != 0) {
+			com_err(program_name, 0,
+				_("Invalid hash_signedness: %s"), tmp);
+			exit(1);
+		}
+		free(tmp);
+	}
+
 	/* Get options from profile */
 	for (cpp = fs_types; *cpp; cpp++) {
 		tmp = NULL;
diff --git a/misc/mke2fs.conf.5.in b/misc/mke2fs.conf.5.in
index 09f57441..6296ca56 100644
--- a/misc/mke2fs.conf.5.in
+++ b/misc/mke2fs.conf.5.in
@@ -348,6 +348,20 @@ accepted are:
 and
 .IR tea .
 .TP
+.I hash_signedness
+This relation specifies whether directory hashes treat the characters
+of a file name as signed or unsigned values.  Valid values are
+.I signed
+and
+.IR unsigned .
+If it is not specified, the signedness of the C
+.I char
+type on the system where
+.BR mke2fs (8)
+was built is used.  It can be overridden with the
+.B hash_signedness
+extended option.
+.TP
 .I flex_bg_size
 This relation specifies the number of block groups that will be packed
 together to create one large virtual block group on an ext4 file system.
diff --git a/tests/m_hash_signedness/expect b/tests/m_hash_signedness/expect
new file mode 100644
index 00000000..d6fcdf3f
--- /dev/null
+++ b/tests/m_hash_signedness/expect
@@ -0,0 +1,28 @@
+mke2fs.conf: default
+mke2fs -q -F -o Linux -b 1024 -E hash_signedness=signed test.img 1024
+Exit status is 0
+Filesystem flags:         signed_directory_hash
+mke2fs.conf: default
+mke2fs -q -F -o Linux -b 1024 -E hash_signedness=unsigned test.img 1024
+Exit status is 0
+Filesystem flags:         unsigned_directory_hash
+mke2fs.conf: hash_signedness = signed
+mke2fs -q -F -o Linux -b 1024  test.img 1024
+Exit status is 0
+Filesystem flags:         signed_directory_hash
+mke2fs.conf: hash_signedness = unsigned
+mke2fs -q -F -o Linux -b 1024  test.img 1024
+Exit status is 0
+Filesystem flags:         unsigned_directory_hash
+mke2fs.conf: hash_signedness = signed
+mke2fs -q -F -o Linux -b 1024 -E hash_signedness=unsigned test.img 1024
+Exit status is 0
+Filesystem flags:         unsigned_directory_hash
+mke2fs.conf: default
+mke2fs -q -F -o Linux -b 1024 -E hash_signedness=bogus test.img 1024
+Exit status is 1
+Invalid hash_signedness: bogus
+mke2fs.conf: hash_signedness = bogus
+mke2fs -q -F -o Linux -b 1024  test.img 1024
+Exit status is 1
+Invalid hash_signedness: bogus
diff --git a/tests/m_hash_signedness/name b/tests/m_hash_signedness/name
new file mode 100644
index 00000000..b2ce6064
--- /dev/null
+++ b/tests/m_hash_signedness/name
@@ -0,0 +1 @@
+mke2fs directory hash signedness selection
diff --git a/tests/m_hash_signedness/script b/tests/m_hash_signedness/script
new file mode 100644
index 00000000..259ff56f
--- /dev/null
+++ b/tests/m_hash_signedness/script
@@ -0,0 +1,80 @@
+OUT=$test_name.log
+EXP=$test_dir/expect
+CONF=$TMPFILE.conf
+
+#
+# Create a file system with the given mke2fs.conf hash_signedness
+# setting (or "none") and extended options (or "none"), then report the
+# directory hash flag recorded in the superblock.  The stock filter.sed
+# drops the "Filesystem flags:" line because it normally depends on the
+# signedness of char on the build host, so it is extracted by hand.
+#
+hash_signedness_test()
+{
+	if [ "$1" = none ]; then
+		MKE2FS_CONF=$MKE2FS_CONFIG
+		echo "mke2fs.conf: default" >> $OUT
+	else
+		cat > $CONF <<-ENDL
+			[defaults]
+			base_features = sparse_super,filetype,resize_inode,dir_index,ext_attr
+			blocksize = 1024
+			hash_signedness = $1
+		ENDL
+		MKE2FS_CONF=$CONF
+		echo "mke2fs.conf: hash_signedness = $1" >> $OUT
+	fi
+	if [ "$2" = none ]; then
+		MKE2FS_EOPT=
+	else
+		MKE2FS_EOPT="-E $2"
+	fi
+
+	echo "mke2fs -q -F -o Linux -b 1024 $MKE2FS_EOPT test.img 1024" >> $OUT
+	MKE2FS_CONFIG=$MKE2FS_CONF $MKE2FS -q -F -o Linux -b 1024 \
+		$MKE2FS_EOPT $TMPFILE 1024 > $OUT.mke2fs 2>&1
+	status=$?
+	echo Exit status is $status >> $OUT
+
+	if [ "$status" = 0 ]; then
+		$DUMPE2FS -h $TMPFILE 2> /dev/null | \
+			sed -n -e 's/ *$//' -e '/^Filesystem flags:/p' >> $OUT
+	else
+		sed -n -e 's/^.*\(Invalid hash_signedness\)/\1/p' \
+			$OUT.mke2fs >> $OUT
+	fi
+	rm -f $CONF $OUT.mke2fs
+}
+
+rm -f $OUT
+
+# The extended option selects the flag regardless of the build host.
+hash_signedness_test none hash_signedness=signed
+hash_signedness_test none hash_signedness=unsigned
+
+# So does the mke2fs.conf relation.
+hash_signedness_test signed none
+hash_signedness_test unsigned none
+
+# The extended option takes precedence over mke2fs.conf.
+hash_signedness_test signed hash_signedness=unsigned
+
+# Anything else is rejected.
+hash_signedness_test none hash_signedness=bogus
+hash_signedness_test bogus none
+
+rm -f $TMPFILE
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
+unset -f hash_signedness_test
+unset OUT EXP CONF MKE2FS_CONF MKE2FS_EOPT
-- 
2.54.0 (Apple Git-157)

