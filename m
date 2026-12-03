Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323835;
	b=bO/5q9y8V6AgRRb6KuPJq7+/0PQj1Ff5dST1zmfLU0WfH3XR25Jh1EZfX1M2SS6oJPvZ
	 xwC4A8fyMQyl5qhFLcw4MbEmgSh3Z3Kp62gGa8ZG6cLpesKPL3s9Iz/FizBsndismECHa
	 kN4LTaXffBgPi4vAmFtExk8UW4YmmkvCS3B0YWKRzXtZS08+G7XnxWhQkU8Avn7kJyio/
	 4lMyiUbeOJSa7gDV2sAtaeiF5MMDWUg6HLEmaMrxZEmuzUHpiB4osrXXBfH3HBlM3e+zi
	 O5UpZSsLuSZZ3a6SCEwuYWvKSQs3lrcuYUozQI8InXQ/Yb7tJpa+gToe2Td+TdlcQvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rSF8bwYW4/FEy7wSE8NMrEIiim3ChDbwPimWDF9Xmxs=;
	b=2PjJhowxFUrPlcqdZfBIu5pjuNUvlE1MuCVuHMh34qkjq1aGA/orvk7DVna6uFnHtxKx
	 +6JK8KHwV74VnwP50WYYigNbG3bbvt5PAS9dEKXhz2ZRElLq0AFGKNisDj7TuMTd7Clel
	 W16v3GA+UXJ149jrnkbtvXSQ865PdzXq57mTHr+Np3fI17USTlSS/NSStXAZb1NcSliB4
	 c/qeQhbDwkIHavasyuAtbrihJ4hRhwIOKt+2MVJ36io3iHswvh/L1JMLrN5nKFdoLhlhS
	 602y32h4dVl5+hi/BuSJi+cVzpZy837yOaqHDiHb0mk9Y0NB24PdwDtuPAf0UABlrig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r7HmaqgW;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED0CB606A322
	for <linux-ext4@vger.kernel.org>; Thu,  3 Dec 2026 18:50:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED0CB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r7HmaqgW
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-490d59c3edaso79093f8f.1
        for <linux-ext4@vger.kernel.org>; Thu, 03 Dec 2026 10:50:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796323833; x=1796928633; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rSF8bwYW4/FEy7wSE8NMrEIiim3ChDbwPimWDF9Xmxs=;
        b=r7HmaqgWI+Du5s6bOIG1L5jkG2uFj33tfxeYxH2q6SnKnLfZeJtnjmegQ8qpNB/Rvr
         JeVjzfkOpM0zdUWbnkBr9uX7q57giil9CiY2hSCWT7BeI/VEu3VEGNjQ1WcO+2Q6BpLv
         XGi3j6ZCtWWzs+gqV5jdo8W1eMOtQMYPPDmXZuIT6R2PJPipaUN5fTwTO60usUOOQMeQ
         u5clhQM+yLun6OkRiQivh27XC4tH/jllC/ctpmduESshSk0wyT1ovY+ky08l6pK6e4Vv
         YYvP26kZg4mzWrplM59CZ1qKwdrCFESHbo56fgldhpCMC4tEBALYs9zLBcu4UIZyX7Rk
         Qk0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796323833; x=1796928633;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rSF8bwYW4/FEy7wSE8NMrEIiim3ChDbwPimWDF9Xmxs=;
        b=gK/y0mVKZdE5I5+DEDzkOGG5WARuhUgKScA/jhPjLMGr4QVRCdVl5YYJmvSpY35DuG
         LPmVfo0gnSoRigF1hJTdGWwh4DM7DcO0wB+J3o67uTr7/i4uus5uBXnzPpW3wa53mINy
         +lm3QpPdkHGybuiLO4z2XiCaWieoOdD88Y10rZYL1XpTqyYPDTSyEDjm+yqx4Kgukaxj
         QaN3wcMt/LDYAGTJAA1PHKyt8Cj5T8VZtdoka+AJGqDUwQd3OSXmIbki9SYGYe9FCGmw
         U7Ryb9xeZeFAvgSlNfamN3CvfD/VRY/74bEPFLg6QWhJOqFFUZcg5ASs/05wLBNss8g1
         O2mA==
X-Gm-Message-State: APuU4Z/TKjkX6mM2UMF/JruYDrTZ8/ERQWPUvteagOAWB/YpoZjf7gAD
	yKOkCC11ndh+Fy8bDWLpasSAIaB00Od6b4DB0ftuPp/ImSJrgiKadvqZcyFUYCxRTZ4=
X-Gm-Gg: AZFdTZfqp797e70PdafrgVi8OxWXHsfa7LIkcXGz9Xi55Yc/XDI8CcD4gK+U8gnZmTq
	6mYU7k7nVQhHrFJuCZpZCvx9AxLlVLu2KKt62fLripUMZujeeR43LPw0dBVy9TaxlhIB9WX/p8A
	e+saqU/Yx4J1gqyYtdhuOapjFIfJMqiYt+j9MfFP66h4Q0P3k8SWJZ52kr4xndNNyMxmYs5SuNl
	pygfcEHn42V+zgqiRKNQdfPP+ulz2Hm7qz6W6gFW0Rdeyh6hvtXK/r6Hpe3Fg265dBrU3ULqMBB
	Cz9LsIgfMBeEkNkIFZy7piPbV65gmN04A8T1atdU+Ea1ahYwgnnI8hJ/qLhKsQHY0Hep6uCBp6q
	q/pkCFE0055YFu6e3K3UD839llhtMgCt41XnjGQ95k24IIrWWsMPFcAP454xblAZAyyjmpBqA/q
	TRu+WCJYVM3eNgBB1rTUPjQfjwNAFFpwisdXJ9/xrUtkqzLkAAATjkj8FtCsQXA0D9i5vdOO53J
	5PViv61M+8c5Is3kuZ46+sevf2X7/y1zHtDKb8nphk8iQrPNVysnkeOHKEuy6cZSljlUse9pejQ
	IxdR/hnF8MU90vgpi1C7yg/zfDFJChDFwP5xZfWGTUCl14n/pxxqgGD8jixWMk2hwpiFmCSDfve
	wBY89QA==
X-Received: by 2002:a5d:628c:0:b0:491:e477:6820 with SMTP id ffacd0b85a97d-4cf4699c93dmr4459114f8f.20.1796323833308;
        Thu, 03 Dec 2026 10:50:33 -0800 (PST)
Received: from Cluster2.powerhub ([2a0a:ef40:979:8501:225:90ff:fefc:9ffe])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm753124f8f.41.2026.12.03.10.50.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:50:32 -0800 (PST)
From: Artem Blagodarenko <artem.blagodarenko@gmail.com>
X-Google-Original-From: Artem Blagodarenko <ablagodarenko@thelustrecollective.com>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	jack@suse.cz,
	adilger.kernel@dilger.ca,
	ablagodarenko@thelustrecollective.com,
	Artem Blagodarenko <artem.blagodarenko@gmail.com>
Subject: [PATCH v15 07/13] ext4: size the htree root from where its dx_entry array starts
Date: Thu,  3 Dec 2026 18:49:29 +0000
Message-ID: <20261203184938.422849-8-ablagodarenko@thelustrecollective.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261203184938.422849-1-ablagodarenko@thelustrecollective.com>
References: <20261203184938.422849-1-ablagodarenko@thelustrecollective.com>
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

From: Artem Blagodarenko <artem.blagodarenko@gmail.com>

dx_root_limit() assumed that '.' and '..' take 12 bytes each, so the
dx_entry array of the root always started 32 bytes into the block.  With
dirdata, '.' and '..' can be longer.

Pass the offset of the dx_entry array to dx_root_limit() instead.  Both
callers already have the array: dx_probe() found it through
dx_get_dx_info(), and make_indexed_dir() has just placed it.  The root is
not looked up a second time, so the limit always matches the array that
was written or read.  For a root without dirdata the offset is
offsetof(struct dx_root, entries), and the limit is unchanged.

Also mask the dirdata flags out of the file type in get_dtype(), so an
entry that carries dirdata still reports its type to readdir.

Signed-off-by: Artem Blagodarenko <artem.blagodarenko@gmail.com>
Assisted-by: Claude:claude-opus-5-5
---
 fs/ext4/ext4.h       |  8 +++++---
 fs/ext4/namei-test.c | 12 ++++++------
 fs/ext4/namei.c      | 12 ++++++------
 fs/ext4/namei.h      | 19 +++++++++++++------
 4 files changed, 30 insertions(+), 21 deletions(-)

diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
index aa45735a9bb7..32401150503e 100644
--- a/fs/ext4/ext4.h
+++ b/fs/ext4/ext4.h
@@ -3108,12 +3108,14 @@ static const unsigned char ext4_filetype_table[] = {
 	DT_UNKNOWN, DT_REG, DT_DIR, DT_CHR, DT_BLK, DT_FIFO, DT_SOCK, DT_LNK
 };
 
-static inline  unsigned char get_dtype(struct super_block *sb, int filetype)
+static inline unsigned char get_dtype(struct super_block *sb, int filetype)
 {
-	if (!ext4_has_feature_filetype(sb) || filetype >= EXT4_FT_MAX)
+	unsigned char fl_index = filetype & EXT4_FT_MASK;
+
+	if (!ext4_has_feature_filetype(sb) || fl_index >= EXT4_FT_MAX)
 		return DT_UNKNOWN;
 
-	return ext4_filetype_table[filetype];
+	return ext4_filetype_table[fl_index];
 }
 extern int ext4_check_all_de(struct inode *dir, struct buffer_head *bh,
 			     void *buf, int buf_size);
diff --git a/fs/ext4/namei-test.c b/fs/ext4/namei-test.c
index 2a918fd12b05..bc10fdb13928 100644
--- a/fs/ext4/namei-test.c
+++ b/fs/ext4/namei-test.c
@@ -629,7 +629,7 @@ static void test_namei_dx_helpers_and_csum(struct kunit *test)
 	/* Check limits without METADATA_CSUM (1024B block) */
 	/* Root: (1024 - 12 - 12 - 8) / 8 = 124 */
 	KUNIT_EXPECT_EQ(test,
-			dx_root_limit(dir, sizeof(struct dx_root_info)), 124U);
+			dx_root_limit(dir, offsetof(struct dx_root, entries)), 124U);
 	/* Node: (1024 - 8) / 8 = 127 */
 	KUNIT_EXPECT_EQ(test, dx_node_limit(dir), 127U);
 
@@ -637,7 +637,7 @@ static void test_namei_dx_helpers_and_csum(struct kunit *test)
 	ctx->es.s_feature_ro_compat |=
 		cpu_to_le32(EXT4_FEATURE_RO_COMPAT_METADATA_CSUM);
 	KUNIT_EXPECT_EQ(test,
-			dx_root_limit(dir, sizeof(struct dx_root_info)), 123U);
+			dx_root_limit(dir, offsetof(struct dx_root, entries)), 123U);
 	KUNIT_EXPECT_EQ(test, dx_node_limit(dir), 126U);
 
 	/* Set up a valid dx_root in root_bh */
@@ -658,7 +658,7 @@ static void test_namei_dx_helpers_and_csum(struct kunit *test)
 	root->info.info_length = sizeof(struct dx_root_info);
 	root->info.hash_version = DX_HASH_HALF_MD4;
 	entries = root->entries;
-	dx_set_limit(entries, dx_root_limit(dir, sizeof(struct dx_root_info)));
+	dx_set_limit(entries, dx_root_limit(dir, offsetof(struct dx_root, entries)));
 	dx_set_count(entries, 2);
 	dx_set_block(entries + 0, 0xf0000001U); /* high 4 bits masked */
 	dx_set_hash(entries + 1, 0x80001234U);
@@ -858,7 +858,7 @@ static void test_namei_read_dirblock(struct kunit *test)
 		root->info.info_length = sizeof(struct dx_root_info);
 		root->info.hash_version = DX_HASH_HALF_MD4;
 		dx_set_limit(root->entries,
-			     dx_root_limit(dir, sizeof(struct dx_root_info)));
+			     dx_root_limit(dir, offsetof(struct dx_root, entries)));
 		dx_set_count(root->entries, 1);
 		dx_set_block(root->entries, 1);
 		ext4_dx_csum_set_test(dir, (struct ext4_dir_entry_2 *)bh->b_data);
@@ -1368,7 +1368,7 @@ static void setup_valid_dx_root(struct inode *dir, struct buffer_head *bh)
 	root->info.info_length = sizeof(struct dx_root_info);
 	root->info.hash_version = DX_HASH_HALF_MD4;
 	dx_set_limit(root->entries,
-		     dx_root_limit(dir, sizeof(struct dx_root_info)));
+		     dx_root_limit(dir, offsetof(struct dx_root, entries)));
 	dx_set_count(root->entries, 2);
 	dx_set_block(root->entries + 0, 1);
 	dx_set_hash(root->entries + 1, 0x80000000U);
@@ -1626,7 +1626,7 @@ static void test_namei_dx_index_level_growth_and_fallback(struct kunit *test)
 
 	setup_valid_dx_root(dir, bh0);
 	root = (struct dx_root *)bh0->b_data;
-	root_limit = dx_root_limit(dir, sizeof(struct dx_root_info));
+	root_limit = dx_root_limit(dir, offsetof(struct dx_root, entries));
 	dx_set_limit(root->entries, root_limit);
 	dx_set_count(root->entries, root_limit);
 	/* Point every index entry at leaf block 1 in ascending hash order */
diff --git a/fs/ext4/namei.c b/fs/ext4/namei.c
index edbe033b623e..78ee4936e6cc 100644
--- a/fs/ext4/namei.c
+++ b/fs/ext4/namei.c
@@ -666,7 +666,7 @@ static struct dx_frame *
 dx_probe(struct ext4_filename *fname, struct inode *dir,
 	 struct dx_hash_info *hinfo, struct dx_frame *frame_in)
 {
-	unsigned count, indirect, level, i;
+	unsigned count, indirect, level, i, limit;
 	struct dx_entry *at, *entries, *p, *q, *m;
 	struct dx_root_info *info;
 	struct dx_frame *frame = frame_in;
@@ -749,10 +749,10 @@ dx_probe(struct ext4_filename *fname, struct inode *dir,
 
 	entries = (struct dx_entry *)(((char *)info) + info->info_length);
 
-	if (dx_get_limit(entries) != dx_root_limit(dir, info->info_length)) {
+	limit = dx_root_limit(dir, (char *)entries - frame->bh->b_data);
+	if (dx_get_limit(entries) != limit) {
 		ext4_warning_inode(dir, "dx entry: limit %u != root limit %u",
-				   dx_get_limit(entries),
-				   dx_root_limit(dir, info->info_length));
+				   dx_get_limit(entries), limit);
 		goto fail;
 	}
 
@@ -2224,10 +2224,10 @@ static int make_indexed_dir(handle_t *handle, struct ext4_filename *fname,
 		dx_info->hash_version =
 				EXT4_SB(dir->i_sb)->s_def_hash_version;
 
-	entries = (void *)dx_info + sizeof(*dx_info);
+	entries = (void *)dx_info + dx_info->info_length;
 	dx_set_block(entries, 1);
 	dx_set_count(entries, 1);
-	dx_set_limit(entries, dx_root_limit(dir, sizeof(*dx_info)));
+	dx_set_limit(entries, dx_root_limit(dir, (char *)entries - (char *)dot_de));
 
 	/* Initialize as for dx_probe */
 	fname->hinfo.hash_version = dx_info->hash_version;
diff --git a/fs/ext4/namei.h b/fs/ext4/namei.h
index e66c5d1c2aae..569409c52f58 100644
--- a/fs/ext4/namei.h
+++ b/fs/ext4/namei.h
@@ -145,15 +145,22 @@ static inline void dx_set_limit(struct dx_entry *entries, unsigned int value)
 	((struct dx_countlimit *)entries)->limit = cpu_to_le16(value);
 }
 
-static inline unsigned int dx_root_limit(struct inode *dir, unsigned int infosize)
+/*
+ * Number of dx_entry slots in an htree root block whose dx_entry array starts
+ * @entries_offset bytes into the block.  The offset depends on the length of
+ * '.' and '..', which can carry dirdata; for a root without dirdata it is
+ * offsetof(struct dx_root, entries).
+ */
+static inline unsigned int dx_root_limit(struct inode *dir,
+					 unsigned int entries_offset)
 {
-	unsigned int entry_space = dir->i_sb->s_blocksize -
-			ext4_dir_rec_len(1, NULL) -
-			ext4_dir_rec_len(2, NULL) - infosize;
+	unsigned int used = entries_offset;
 
 	if (ext4_has_feature_metadata_csum(dir->i_sb))
-		entry_space -= sizeof(struct dx_tail);
-	return entry_space / sizeof(struct dx_entry);
+		used += sizeof(struct dx_tail);
+	if (used >= dir->i_sb->s_blocksize)
+		return 0;
+	return (dir->i_sb->s_blocksize - used) / sizeof(struct dx_entry);
 }
 
 static inline unsigned int __dx_node_limit(struct inode *dir,
-- 
2.52.0

