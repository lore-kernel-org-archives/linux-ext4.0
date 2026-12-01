Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796085973;
	b=bnezHW+XmFlOjjxpX7OVHJyErkf/5H3E7iOosfmpuoedd7euZzWJJZ5Us4f/R71QAmq8
	 UJRIOuxsbB4Sq461DH3llrBiAzE6bcFYJK3Bij7vpJLsTZcUxHSq0zMwjTl8DK6GyFDV4
	 6MPyfVeFibHT0VVHUgxnS61k4YFi7QQha6sTXN6j4tJ3eDd5cPeS2sBTDgdtaMfsnK+6K
	 crXfaPCGc/MzzJG77QeHGVSrXr2Td+25QgIghL1Y+Kbph56xBLRbhoj7Nph8o/LyyJFIP
	 J0eYcun1y5NCUPkjRiRugz31W9odeqVrr/Z3FbZxH6ZSGm6stPcEyeqbigzpKR7QmlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796085973;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Cax2KDu/R8jFJDULO/3atJEWJXZpoRFvGjMOjComXhI=;
	b=hgNzufNiocPdX3XQ0Y+JCsWIVC0TOM3GSZQ3ri6xN7ZwTQNaVbynVqyhBy7vQ1FE31h+
	 uG4L++XZuj5zHcLdwnpLCTavFLNH7pXK1ILrIP6HN7KYnKvNzoviarM9Dq8a9Kj5sn60B
	 jiNRnAGuX0guydLFEn5CEV7mqZg7D747lHDdR7XvYG2d49q4IKbC5WgPG6AdftkStpx94
	 e65I3KrEIEig/Cn05SeBsw7hZCU6RQSTIxl9FqVJs0rMLg4FjwVgr8AdvKVlmcGMv9dYf
	 UgAMgCKn594kcSh8/fVrNqSUSmTSWLVJhpfcecAuF9znuLSwTAFlT14b6KSSTagXI2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=YZa6C1rH;
	arc=none smtp.remote-ip=162.62.57.87
Received: from out162-62-57-87.mail.qq.com (out162-62-57-87.mail.qq.com [162.62.57.87])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24B36606A320
	for <linux-ext4@vger.kernel.org>; Tue,  1 Dec 2026 00:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24B36606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=YZa6C1rH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796085962; bh=Cax2KDu/R8jFJDULO/3atJEWJXZpoRFvGjMOjComXhI=;
	h=From:To:Cc:Subject:Date;
	b=YZa6C1rHjCTu5PsczD+U0yZV7SjtpcHmvJAutfndmF5nG8XMbkvic+cH8/fa/Dbhb
	 R5ZLteJz8eNz55KhPRX97ea4oS6y6zkQ+JGq2jpguzJEjXE+XlaEpWKamfY/zfGWRh
	 DWhAI8RX/Kz6yC7tN3hMIgelfedKQ/gOw+gAj+zE=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id B7B94876; Tue, 01 Dec 2026 08:45:59 +0800
X-QQ-mid: xmsmtpt1796085959t9i3u93jh
Message-ID: <tencent_A8E6DCBBA4155872E5A59BFE7031C49E2709@qq.com>
X-QQ-XMAILINFO: M1rD3f8svNznL0IQPv3bfDXSsNTyT4pM20DYB2J33vBGvAKzWKdQdR0IeIvGEx
	 SFMsDZ9XpQiSVHvtU9Dwk8RokI3fF7bNEvGQgyASSRxtgxOwDvVU0/a9Oqmrww+ovTfmZmEcGzVl
	 /eyQ5MkI4bNyFpVbU6VeBXbBVP6U+DXMx55Ky/V2SUqj/T5ftq3RbGhvO53HUdxi+29BFqZb3Kad
	 KOUjWvxUqG4CSjpldJLa8wf5fJv4moa5LCSZJfNpPn9Yt1+c4pQQm/siru2zEzUy5AjYOm81oybP
	 zl1Ws4/eZAV0ce1fv7ckyYJoxmZ45MhWdiv2oEQC8oTViol31hiPNOOqdA9T2LlLL1EsPLnEhT16
	 ZBkWWscw8VsLCx9++pihh9vsRwpE6Rj2bHLMyYhAIiUfn9721VhlNot38r8SKVYePfSy+h97lNYX
	 wxtt92L+FPoAFRCOIGFb7/LlRsO4GAMVM/ykWLk6WQz5RroXJcEtqh72H9qGcEi6TkEZIrifvknr
	 cHHix7Bgkp8er9KBl590LMcqveK8M0tUbf9iuaLrYn1J8p7muiNl3hCxg8pHJ/XrLL+YxnWmfWkL
	 3oLkSRXBilg+P++bb4EaWe9bCym1Td9dmXMpXq1Ju/MUW7TJxJQw/VWn3kDfOI1zAQn06YGYHs21
	 2BYeXHzS9CiSNW55op/acjRLNHFDoWpUYpHgCIzTtUMgjH/jysAiTzSuzWokGI4StAAuQyXCcE/p
	 pUp8l0IkOCtBb5C1sqOwRfMJzyAtkOn8zJIC2KDqI5/yZvDQ5QU2X6GMm1j9eJJS6DpuG+Rx+oaN
	 4CYx015dPIOF1/dPX2A5s7M4lFpBHS535xLMPpHn8s1eu7OswJgnUv0kH070yZTeWQdxcpPxcaqe
	 lD6NBYdVRoMSvrCYnSEbPt2KuPdz2gprlQSDEeh4Bcn3kJeeYQzyBMgGzq1xS9I+oQilYWCgDYrD
	 bMddndvz08aLgRx3b2A0XDEIeRxVx5rmXQGFdQbUhX8h+G3mwlKGK6uOrNbAqWRbeShKdJTHNHUh
	 npPjcMsZ5LwOGhyrOw2hk7b3aM6lyKx12wLNgc4LiSeqv3xVpeY0skFOC2jjN9dSGKEkvD0g==
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Shuai Liu <847807867@qq.com>
To: tytso@mit.edu
Cc: Shuai Liu <847807867@qq.com>,
	linux-ext4@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	adilger.kernel@dilger.ca,
	jack@suse.cz,
	syzbot+68178aa1e39c8606392e@syzkaller.appspotmail.com
Subject: [PATCH] ext4: fix NULL s_encoding after runtime tune_sb enables casefold
Date: Tue,  1 Dec 2026 08:45:59 +0800
X-OQ-MSGID: <20261201004559.1523333-1-847807867@qq.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When EXT4_IOC_SET_TUNE_SB_PARAM is used at runtime to enable the
CASEFOLD incompat feature, ext4_validate_tune_sb_params() auto-sets
encoding parameters (defaulting to UTF8_12_1), and ext4_sb_setparams()
updates the on-disk superblock and the in-memory sbi->s_es copy.
However, ext4_ioctl_set_tune_sb() never calls ext4_encoding_init()
to actually load sb->s_encoding.

This leaves sb->s_encoding as NULL while ext4_has_feature_casefold()
returns true. A subsequent FS_IOC_SETFLAGS setting FS_CASEFOLD_FL on
a directory succeeds (the tune_sb validation passes), and any lookup
in that directory calls ext4_fname_setup_ci_filename() which invokes
utf8_casefold(dir->i_sb->s_encoding, ...) with a NULL um pointer.

Reproducer trace from syzbot:
  mount(ext4) → EXT4_IOC_SET_TUNE_SB_PARAM(enables casefold) →
  mkdir → FS_IOC_SETFLAGS(FS_CASEFOLD_FL) → open triggers lookup →
  utf8_casefold(NULL, ...) → utf8nlookup+0x39 NULL ptr deref → GPF

Fix: call ext4_encoding_init() after the tune_sb update succeeds so
sb->s_encoding gets loaded at runtime, mirroring what happens during
mount. If encoding_init fails for an unexpected reason (e.g. an
unsupported encoding version) we print a warning but do not roll
back the already-committed superblock change.

Also add defensive NULL checks at both callers that dereference
s_encoding (ext4_fname_setup_ci_filename and ext4fs_dirhash) so any
future code path that enables casefold without loading encoding wont
crash. The defensive checks let the casefold path safely fall back
to the non-casefold code when s_encoding is missing.

The ext4_encoding_init() stub was previously defined as static inline in
super.c for CONFIG_UNICODE=n. Move the stub declaration into ext4.h so it
is available to callers in other translation units.

Link: https://syzbot.org/bug?extid=68178aa1e39c8606392e
Reported-by: syzbot+68178aa1e39c8606392e@syzkaller.appspotmail.com
Closes: https://syzbot.org/bug?extid=68178aa1e39c8606392e
Signed-off-by: Shuai Liu <847807867@qq.com>
---
 fs/ext4/ext4.h  | 6 ++++++
 fs/ext4/hash.c  | 1 +
 fs/ext4/ioctl.c | 9 +++++++++
 fs/ext4/namei.c | 1 +
 fs/ext4/super.c | 7 +------
 5 files changed, 18 insertions(+), 6 deletions(-)

diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
index dc2c181337a16..1425ad717442b 100644
--- a/fs/ext4/ext4.h
+++ b/fs/ext4/ext4.h
@@ -2958,6 +2958,7 @@ extern unsigned ext4_free_clusters_after_init(struct super_block *sb,
 ext4_fsblk_t ext4_inode_to_goal_block(struct inode *);
 
 #if IS_ENABLED(CONFIG_UNICODE)
+extern int ext4_encoding_init(struct super_block *sb, struct ext4_super_block *es);
 extern int ext4_fname_setup_ci_filename(struct inode *dir,
 					const struct qstr *iname,
 					struct ext4_filename *fname);
@@ -2968,6 +2969,11 @@ static inline void ext4_fname_free_ci_filename(struct ext4_filename *fname)
 	fname->cf_name.name = NULL;
 }
 #else
+static inline int ext4_encoding_init(struct super_block *sb, struct ext4_super_block *es)
+{
+	return 0;
+}
+
 static inline int ext4_fname_setup_ci_filename(struct inode *dir,
 					       const struct qstr *iname,
 					       struct ext4_filename *fname)
diff --git a/fs/ext4/hash.c b/fs/ext4/hash.c
index 978bd92da0ad3..981eb087ec2b0 100644
--- a/fs/ext4/hash.c
+++ b/fs/ext4/hash.c
@@ -321,6 +321,7 @@ int ext4fs_dirhash(const struct inode *dir, const char *name, int len,
 	struct qstr qstr = {.name = name, .len = len };
 
 	if (len && IS_CASEFOLDED(dir) &&
+	   dir->i_sb->s_encoding &&
 	   (!IS_ENCRYPTED(dir) || fscrypt_has_encryption_key(dir))) {
 		buff = kzalloc(PATH_MAX, GFP_KERNEL);
 		if (!buff)
diff --git a/fs/ext4/ioctl.c b/fs/ext4/ioctl.c
index 83630cd40712c..7830089413b31 100644
--- a/fs/ext4/ioctl.c
+++ b/fs/ext4/ioctl.c
@@ -1557,6 +1557,15 @@ static int ext4_ioctl_set_tune_sb(struct file *filp,
 	ret = ext4_update_superblocks_fn(sb, ext4_sb_setparams, &params);
 	mnt_drop_write_file(filp);
 
+	if (ret == 0) {
+		int enc_ret = ext4_encoding_init(sb, sbi->s_es);
+
+		if (enc_ret < 0)
+			ext4_msg(sb, KERN_WARNING,
+				 "runtime tune_sb: encoding_init failed (%d)",
+				 enc_ret);
+	}
+
 	if (params.set_flags & EXT4_TUNE_FL_DEF_HASH_ALG)
 		sbi->s_def_hash_version = params.def_hash_alg;
 
diff --git a/fs/ext4/namei.c b/fs/ext4/namei.c
index b2753daad49f4..385e6d0bda98f 100644
--- a/fs/ext4/namei.c
+++ b/fs/ext4/namei.c
@@ -1214,6 +1214,7 @@ int ext4_fname_setup_ci_filename(struct inode *dir, const struct qstr *iname,
 	int len;
 
 	if (!IS_CASEFOLDED(dir) ||
+	    !dir->i_sb->s_encoding ||
 	    (IS_ENCRYPTED(dir) && !fscrypt_has_encryption_key(dir))) {
 		cf_name->name = NULL;
 		return 0;
diff --git a/fs/ext4/super.c b/fs/ext4/super.c
index 880f664d6c04b..9cdf610293dfe 100644
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -4737,7 +4737,7 @@ static int ext4_inode_info_init(struct super_block *sb,
 }
 
 #if IS_ENABLED(CONFIG_UNICODE)
-static int ext4_encoding_init(struct super_block *sb, struct ext4_super_block *es)
+int ext4_encoding_init(struct super_block *sb, struct ext4_super_block *es)
 {
 	const struct ext4_sb_encodings *encoding_info;
 	struct unicode_map *encoding;
@@ -4777,11 +4777,6 @@ static int ext4_encoding_init(struct super_block *sb, struct ext4_super_block *e
 
 	return 0;
 }
-#else
-static inline int ext4_encoding_init(struct super_block *sb, struct ext4_super_block *es)
-{
-	return 0;
-}
 #endif
 
 static int ext4_init_metadata_csum(struct super_block *sb, struct ext4_super_block *es)
-- 
2.43.0

