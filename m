Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205671;
	b=ZC7/O3iD1MObT3+i1yJ67Rz4w7OpKQ8KHEB7GxcdmMPSOj+hdaxh0Ew0fD1TEsv7T5Wj
	 eDuCWUJwPG6GSkP14FuQaV6q8/UolPhbEagyrebLG/TXp2IF3iDsNi2SC9694hp0stBhj
	 +JiXwG+BQpmVwTgnKwDOSRNatcgUBCjw8Uz9Ox1WpooE3VaSjVgCDzMki1+RnDMZvoRTH
	 2AjesRgZ2j9d+vMq9GBIL2prw/EmrVYhO71T6X6DcjEDcNw5KxvuFo6YFUddL8c5jdx+g
	 Wdlg2/awpZ6Vkpv7UOQIZ6RPCNiO/r598B/QeGfu9JfOY3sL4ayqeUV7nwa4R7IC0NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205671;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/nrigvQhG98v6/CXfAbt1d8JNZzqF5ZWKf3aNBrvPyI=;
	b=C065KMRH7a+VDnXPGw5THO75LMLBU0ROj+4F85msBUeTFivSEZovu1nq/Nc3Nl+7uByx
	 /X01j0nAdNE2/Sm5IA7hIkTihwZxVXf6NQBvLTYRGeLdbmtCdDoVlRigVYitQBtHYuP0R
	 S0OlcFfIBJ5DVezDYcO0nlApuULNGO6bdNjfTD4D6gVvGXMPGK8BnzOB4FE84RspcSN/n
	 2bcxZ6u4ZR+Af5P+j3LarZYg0172jb0t1w05abqYJCSJwEssaVqVcqni1HeRKnRkUhliZ
	 l9G56q5N78kRws/5kHm61GOuAi60xp8Dbg3NsJtg1f4OavuFZDsFNybab+r26ucwgng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=OzfixwOa;
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EE554606A32D;
	Wed,  2 Dec 2026 10:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE554606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=OzfixwOa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=OzfixwOahxiqqpLGWcsbgutKoZH1q50qj1NqI6Rmsv/48HAref6hX+yH/WHZU8OynGnUR2qI9d/yY
	 /FVCk4S7XD8oGxuj+0ogFSy5xgzaYcakrtk06avfeiGiOjxuQnjfnSFJbXjA0i32gtovyB7zc5fsmE
	 +0PAIn0CLslvc74s=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app02-12002 (RichMail) with SMTP id 2ee26b0fec5be86-ccb4e;
	Wed, 02 Dec 2026 18:01:00 +0800 (CST)
X-RM-TRANSID:2ee26b0fec5be86-ccb4e
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from desktop-c950f82eaac8410e-20260515094303939 (unknown[10.55.1.71])
	by rmsmtp-syy-appsvr10-12010 (RichMail) with SMTP id 2eea6b0fec59904-cabc8;
	Wed, 02 Dec 2026 18:00:59 +0800 (CST)
X-RM-TRANSID:2eea6b0fec59904-cabc8
From: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
To: tytso@mit.edu
Cc: adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	jack@suse.cz,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	linux-ext4@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	yangguikun19@qq.com,
	syzbot+68178aa1e39c8606392e@syzkaller.appspotmail.com,
	Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
Subject: [PATCH] ext4: load the casefold encoding when it is enabled online
Date: Wed,  2 Dec 2026 18:00:56 +0800
Message-ID: <20261202100056.1419-1-zhaimingbing@cmss.chinamobile.com>
X-Mailer: git-send-email 2.53.0.windows.1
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

EXT4_IOC_SET_TUNE_SB_PARAM can enable casefold on a mounted
filesystem, but the runtime unicode map (sb->s_encoding) is only
built by ext4_encoding_init() from the mount path.  With the feature
bit set and sb->s_encoding left NULL, a lookup in a casefolded
directory dereferences NULL:

  KASAN: null-ptr-deref in utf8nlookup fs/unicode/utf8-norm.c:306
   ext4_fname_setup_ci_filename fs/ext4/namei.c:1226
   ext4_lookup fs/ext4/namei.c:1619

Load the encoding after enabling the feature, and refuse to enable
it when the kernel has no unicode support, like the mount path does.

Fixes: 04a91570ac67 ("ext4: implemet new ioctls to set and get superblock parameters")
Reported-by: syzbot+68178aa1e39c8606392e@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=68178aa1e39c8606392e
Reported-by: Guikun Yang <yangguikun19@qq.com>
Link: https://lore.kernel.org/r/tencent_B079992E4541FB5447D9A4067D6F8D40380A@qq.com
Cc: stable@vger.kernel.org
---
 fs/ext4/ext4.h  |  9 +++++++++
 fs/ext4/ioctl.c | 11 +++++++++++
 fs/ext4/super.c |  7 +------
 3 files changed, 21 insertions(+), 6 deletions(-)

diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
index dc2c181337a16..001b95a78cfff 100644
--- a/fs/ext4/ext4.h
+++ b/fs/ext4/ext4.h
@@ -3494,6 +3494,15 @@ extern int ext4_convert_meta_bg_test(struct super_block *sb,
 #endif
 
 /* super.c */
+#if IS_ENABLED(CONFIG_UNICODE)
+int ext4_encoding_init(struct super_block *sb, struct ext4_super_block *es);
+#else
+static inline int ext4_encoding_init(struct super_block *sb,
+				      struct ext4_super_block *es)
+{
+	return 0;
+}
+#endif
 extern struct buffer_head *ext4_sb_bread(struct super_block *sb,
 					 sector_t block, blk_opf_t op_flags);
 extern struct buffer_head *ext4_sb_bread_unmovable(struct super_block *sb,
diff --git a/fs/ext4/ioctl.c b/fs/ext4/ioctl.c
index 83630cd40712c..f227304d3490c 100644
--- a/fs/ext4/ioctl.c
+++ b/fs/ext4/ioctl.c
@@ -1480,6 +1480,8 @@ static int ext4_validate_tune_sb_params(struct super_block *sb,
 		if (params->set_feature_incompat_mask &
 		    EXT4_FEATURE_INCOMPAT_CASEFOLD) {
 			enabling_casefold = 1;
+			if (!IS_ENABLED(CONFIG_UNICODE))
+				return -EOPNOTSUPP;
 			if (!(params->set_flags & EXT4_TUNE_FL_ENCODING)) {
 				params->encoding = EXT4_ENC_UTF8_12_1;
 				params->set_flags |= EXT4_TUNE_FL_ENCODING;
@@ -1555,6 +1557,15 @@ static int ext4_ioctl_set_tune_sb(struct file *filp,
 		return ret;
 
 	ret = ext4_update_superblocks_fn(sb, ext4_sb_setparams, &params);
+
+	if ((params.set_feature_incompat_mask &
+	     EXT4_FEATURE_INCOMPAT_CASEFOLD) &&
+	    ext4_has_feature_casefold(sb)) {
+		int err = ext4_encoding_init(sb, sbi->s_es);
+
+		if (err && !ret)
+			ret = err;
+	}
 	mnt_drop_write_file(filp);
 
 	if (params.set_flags & EXT4_TUNE_FL_DEF_HASH_ALG)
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



