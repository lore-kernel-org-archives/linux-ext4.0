Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323832;
	b=oyMgezUqp1sfq3WufLh2tj98LyGAku1RqBrY7OQdsK35KkFNu2ebGnkdlN1ocfZQP+A4
	 7B5u8EgFJY26To+1bmIp1xGGwoZOOG7zsjmPPKfD9vBKDE6W0iEMulcn9rOQJltO5wA9o
	 BQquU5Whwl9bpzx/VnmjDM/XYlPl35HoAIwteH/AVbiaa89v/qjV7Lh+qDOybCqHGrpk8
	 Bp2x0PIOhrCS+CiNF3shivswH8WGOB8WSpPHfOdfBLq5xl7+g3ZtJLB3mHwgxGX97YQdR
	 YsTsYm0rAOQVIw5jxUcvlu5KrqwJQiNKDj72Iu3zchfpwBcS7HDIyDumBWIwkOl64ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2h3Vd6u9I4fQY6wRiMV2a/Jt6fyc7+x/QrD5/YzQfh4=;
	b=GyT4Qdk57EpweB9wmiR+rYBIGQwcQmQyAjgHMzfd913bjz5fYEWZ0ZrWutSYGtyewaZb
	 0fSNj4ttPgs5gxn580HBCVu3Me1/ws90tCWs05kpdBUxIycu0nECSCdjFCDgdNymCnPYJ
	 G7+iRPnNs+bp73q857BwlIIZm178mZpm5IQR/MKoFRR79SOA2c2eansaxRkCufwJFHGIj
	 +QFWEAfKPGHaph4EvMpmSA2tiyWwP6H3eCRG0U7eQyPKCc1+WkhPeua6L2sy0k93K6iR5
	 oVHTuJ2hwSwgiJ328KJt/oiHAEAMlTiXypcYfJcR5BKJv1ypa/hO3NhSwi3s+ptJ22Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OLP9nCzN;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E1DB606A33C
	for <linux-ext4@vger.kernel.org>; Thu,  3 Dec 2026 18:50:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E1DB606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OLP9nCzN
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso166742f8f.2
        for <linux-ext4@vger.kernel.org>; Thu, 03 Dec 2026 10:50:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796323831; x=1796928631; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2h3Vd6u9I4fQY6wRiMV2a/Jt6fyc7+x/QrD5/YzQfh4=;
        b=OLP9nCzNApHRYb6gBo/dmFaV7WfptyJcoap0VH9+jQEgPLhTA1Bjhs5nt+tk+tRg/L
         SuySwv06sWq9EXyX0cw5OjAStpJYUyX14EJgGujQ8Za0W2FmouU3kmqxREE2zhzImLb0
         hme2ZZ/wFo/FFrXYhBjiuYGUGdQHbSpXpPOD4yrwyk0ghp+p43k15ZxYryYkFJ4XIX7p
         9bkWlqStNL8T09bm26Pl8L2wxgCbI7iA4xvijmwhOaqhom3+HvoYk0S0VrzS2tqJ7kMj
         Es44W7TWdMe6zqS2W0BgWymU3gRSqESDIkccH7y2N2XWD3ieUxro45W81L7fnkXKbdPN
         FLbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796323831; x=1796928631;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2h3Vd6u9I4fQY6wRiMV2a/Jt6fyc7+x/QrD5/YzQfh4=;
        b=Wc5tYfbarfJJUZo2WZWL+9ULc6kh8UvOTi90Zol3MmEw1anRMJFrZ0y7Hk93lU/DA1
         QfIxagvuB6vZQehZFrCkrrI0tq0zN6UQoLRscJmnYh7Yn/OIkKUMU34Mw9z3xJpCTB4y
         R/ZGDdOx5XJPRp0+nJWpWidt+7yj9Oa2RO/8z5mBmaWi51WeuQDMRt4E/ql1FQuyNKI8
         bniT/DO8rrbPysVNiEvwY+ZV2rVTlSIbY4ixpkpr+H4hwMWht26fjPDFvhjeBXPQDXWy
         /zSGa/Rw3NA6FuaA+T2BO8aGhhQ21h5GjO7DK87j6JmIhP4WyhdRppnMpDaAck+iTZbE
         Zksw==
X-Gm-Message-State: APuU4Z8huJMz9r09hYhC+qI4sN/YygISpfcn/s9wc4z2EXET6hdsCdYM
	p1yQO1z8aP1XkU1K/PLoVaYYjYC3XmcvVq9kUIqebmVsnr0Ovg01du8UDeoLn1Y4HXQ=
X-Gm-Gg: AZFdTZeTXouzjm2u5tXTj0TpJ/4hA0DctiNLN4/vWcW+617qCkE1YtVFwVZD2yYqyqZ
	p59ySQajBEeit6fxCg0uZoAEe4P4Mazc61XSDzrjhpBqXTSAszdkMrCmFHlG1G0KZbBIp0sjrmQ
	JgJo7Sg1+r9TznRzG2X09XHSKQyWTA4OARnR+3ozByE7iyZQr/0vbhSmRKayS7Io9ZWgpU3eyn2
	afGe5eHBwUgaqES09rZplW1xGgguW8Hw6OE5ObtdMbk8JfqxkdhUVOqDZfY5m010SEGSvKsBFwB
	eCd4udFKNZUx/SQg8sQ1/IfdIRod7hUiX/3uFbbCxgOOGs8/CufpPo//Waje/M904troKfLlDBY
	Kb5LFsHBzeJQpIniW4zuJgxn2CG0+rZF7h9wbQ0Cy3mYy1M2Pu4EgK7XhVXkfyIQZJw0CPl9zp8
	FIzl9Fx2E56/puiIVmRS7w3+39opqpTLC0G7IS2QpWKeHlNlGWCOKULNtaAG9+f50KNNHYMBb2o
	RhOMJfYibAZpX/z4jUjSFAH/H/9g1f2mjOjk5C3fJ/sVeI7nw13hgAptRdrXo9OGp/Pu5Ev4XkP
	e41PRm0tf5HdfcAdKFWLqXCd86VnH4jGhLJ8k0dr26mcmgposm1fqPU44E8IF7H1iXDK5cqIA+0
	DLjen
X-Received: by 2002:a05:6000:428a:b0:4a9:dcdb:2e11 with SMTP id ffacd0b85a97d-4abb8406ea4mr90119678f8f.41.1796323830383;
        Thu, 03 Dec 2026 10:50:30 -0800 (PST)
Received: from Cluster2.powerhub ([2a0a:ef40:979:8501:225:90ff:fefc:9ffe])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm753124f8f.41.2026.12.03.10.50.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:50:30 -0800 (PST)
From: Artem Blagodarenko <artem.blagodarenko@gmail.com>
X-Google-Original-From: Artem Blagodarenko <ablagodarenko@thelustrecollective.com>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	jack@suse.cz,
	adilger.kernel@dilger.ca,
	ablagodarenko@thelustrecollective.com,
	Artem Blagodarenko <artem.blagodarenko@gmail.com>,
	Andreas Dilger <adilger@dilger.ca>
Subject: [PATCH v15 03/13] ext4: replace ext4_dir_entry with ext4_dir_entry_2
Date: Thu,  3 Dec 2026 18:49:25 +0000
Message-ID: <20261203184938.422849-4-ablagodarenko@thelustrecollective.com>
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

Replace remaining uses of struct ext4_dir_entry in namei.c
with struct ext4_dir_entry_2.

The code paths affected by this change already depend on the
filetype feature, so using struct ext4_dir_entry_2 is
appropriate and avoids mixing the two directory entry types
unnecessarily.

This change does not affect support for 16-bit rec_len.

Signed-off-by: Artem Blagodarenko <artem.blagodarenko@gmail.com>
Reviewed-by: Andreas Dilger <adilger@dilger.ca>
---
 fs/ext4/ext4.h       |  6 ++----
 fs/ext4/namei-test.c | 28 ++++++++++++++--------------
 fs/ext4/namei.c      | 42 +++++++++++++++++++++---------------------
 fs/ext4/namei.h      |  4 ++--
 4 files changed, 39 insertions(+), 41 deletions(-)

diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
index dc2c181337a1..ca727888425a 100644
--- a/fs/ext4/ext4.h
+++ b/fs/ext4/ext4.h
@@ -2523,10 +2523,8 @@ static inline int ext4_emergency_state(struct super_block *sb)
  * Structure of a directory entry
  */
 #define EXT4_NAME_LEN 255
-/*
- * Base length of the ext4 directory entry excluding the name length
- */
-#define EXT4_BASE_DIR_LEN (sizeof(struct ext4_dir_entry_2) - EXT4_NAME_LEN)
+/* offsetof avoids sizeof()+padding giving 9 instead of the correct on-disk 8 */
+#define EXT4_BASE_DIR_LEN offsetof(struct ext4_dir_entry_2, name)
 
 struct ext4_dir_entry {
 	__le32	inode;			/* Inode number */
diff --git a/fs/ext4/namei-test.c b/fs/ext4/namei-test.c
index f0192135fcf2..30cba531a621 100644
--- a/fs/ext4/namei-test.c
+++ b/fs/ext4/namei-test.c
@@ -670,26 +670,26 @@ static void test_namei_dx_helpers_and_csum(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, dx_get_hash(entries + 1), 0x80001234U);
 	KUNIT_EXPECT_EQ(test, dx_get_block(entries + 1), 2U);
 
-	ext4_dx_csum_set_test(dir, (struct ext4_dir_entry *)root_bh->b_data);
+	ext4_dx_csum_set_test(dir, (struct ext4_dir_entry_2 *)root_bh->b_data);
 	KUNIT_EXPECT_EQ(test,
 			ext4_dx_csum_verify_test(dir,
-				(struct ext4_dir_entry *)root_bh->b_data), 1);
+				(struct ext4_dir_entry_2 *)root_bh->b_data), 1);
 
 	/* Corrupt hash -> csum verify fails */
 	dx_set_hash(entries + 1, 0x80001235U);
 	KUNIT_EXPECT_EQ(test,
 			ext4_dx_csum_verify_test(dir,
-				(struct ext4_dir_entry *)root_bh->b_data), 0);
+				(struct ext4_dir_entry_2 *)root_bh->b_data), 0);
 	dx_set_hash(entries + 1, 0x80001234U);
 	KUNIT_EXPECT_EQ(test,
 			ext4_dx_csum_verify_test(dir,
-				(struct ext4_dir_entry *)root_bh->b_data), 1);
+				(struct ext4_dir_entry_2 *)root_bh->b_data), 1);
 
 	/* Overflow limit -> no space for csum fails */
 	dx_set_limit(entries, 200);
 	KUNIT_EXPECT_EQ(test,
 			ext4_dx_csum_verify_test(dir,
-				(struct ext4_dir_entry *)root_bh->b_data), 0);
+				(struct ext4_dir_entry_2 *)root_bh->b_data), 0);
 
 	/* Set up a valid dx_node in node_bh */
 	node = (struct dx_node *)node_bh->b_data;
@@ -700,16 +700,16 @@ static void test_namei_dx_helpers_and_csum(struct kunit *test)
 	dx_set_hash(node->entries + 1, 0x40000000U);
 	dx_set_block(node->entries + 1, 4);
 
-	ext4_dx_csum_set_test(dir, (struct ext4_dir_entry *)node_bh->b_data);
+	ext4_dx_csum_set_test(dir, (struct ext4_dir_entry_2 *)node_bh->b_data);
 	KUNIT_EXPECT_EQ(test,
 			ext4_dx_csum_verify_test(dir,
-				(struct ext4_dir_entry *)node_bh->b_data), 1);
+				(struct ext4_dir_entry_2 *)node_bh->b_data), 1);
 
 	/* Corrupt fake.rec_len -> get_dx_countlimit returns NULL */
 	node->fake.rec_len = ext4_rec_len_to_disk(12, TEST_BLK_SIZE);
 	KUNIT_EXPECT_EQ(test,
 			ext4_dx_csum_verify_test(dir,
-				(struct ext4_dir_entry *)node_bh->b_data), 0);
+				(struct ext4_dir_entry_2 *)node_bh->b_data), 0);
 }
 
 /*
@@ -861,7 +861,7 @@ static void test_namei_read_dirblock(struct kunit *test)
 			     dx_root_limit(dir, sizeof(struct dx_root_info)));
 		dx_set_count(root->entries, 1);
 		dx_set_block(root->entries, 1);
-		ext4_dx_csum_set_test(dir, (struct ext4_dir_entry *)bh->b_data);
+		ext4_dx_csum_set_test(dir, (struct ext4_dir_entry_2 *)bh->b_data);
 		if (p->id == RDB_BAD_INDEX_CSUM)
 			dx_set_block(root->entries, 99);
 		clear_buffer_verified(bh);
@@ -1635,7 +1635,7 @@ static void test_namei_dx_index_level_growth_and_fallback(struct kunit *test)
 			dx_set_hash(root->entries + i, (u32)i * 0x02000000U);
 		dx_set_block(root->entries + i, 1);
 	}
-	ext4_dx_csum_set_test(dir, (struct ext4_dir_entry *)bh0->b_data);
+	ext4_dx_csum_set_test(dir, (struct ext4_dir_entry_2 *)bh0->b_data);
 
 	/* Fill leaf block 1 completely so adding one more entry splits it */
 	KUNIT_ASSERT_EQ(test,
@@ -1703,7 +1703,7 @@ static void test_namei_dx_index_level_growth_and_fallback(struct kunit *test)
 			dx_set_block(node->entries + i, 1);
 		}
 		ext4_dx_csum_set_test(dir,
-				      (struct ext4_dir_entry *)bh2->b_data);
+				      (struct ext4_dir_entry_2 *)bh2->b_data);
 
 		/* Refill leaf block 1 to capacity */
 		for (i = 60; i < 120; i++) {
@@ -1744,7 +1744,7 @@ static void test_namei_dx_index_level_growth_and_fallback(struct kunit *test)
 			dx_set_block(root->entries + i, 2);
 		}
 		ext4_dx_csum_set_test(dir,
-				      (struct ext4_dir_entry *)bh0->b_data);
+				      (struct ext4_dir_entry_2 *)bh0->b_data);
 		init_mock_dentry(&child_dentry, &parent_dentry,
 				 "max_level_enospc", file1, &ctx->sb);
 		KUNIT_EXPECT_EQ(test,
@@ -1759,7 +1759,7 @@ static void test_namei_dx_index_level_growth_and_fallback(struct kunit *test)
 		dx_set_count(root->entries, 1);
 		dx_set_block(root->entries + 0, 2);
 		ext4_dx_csum_set_test(dir,
-				      (struct ext4_dir_entry *)bh0->b_data);
+				      (struct ext4_dir_entry_2 *)bh0->b_data);
 		init_mock_dentry(&child_dentry, &parent_dentry,
 				 "interior_node_split", file1, &ctx->sb);
 		KUNIT_ASSERT_EQ(test,
@@ -1775,7 +1775,7 @@ static void test_namei_dx_index_level_growth_and_fallback(struct kunit *test)
 	 *    EXT4_INODE_INDEX and returns -EFSCORRUPTED.
 	 */
 	root->info.hash_version = 99;
-	ext4_dx_csum_set_test(dir, (struct ext4_dir_entry *)bh0->b_data);
+	ext4_dx_csum_set_test(dir, (struct ext4_dir_entry_2 *)bh0->b_data);
 	init_mock_dentry(&child_dentry, &parent_dentry, "after_corrupt",
 			 file1, &ctx->sb);
 	KUNIT_EXPECT_EQ(test,
diff --git a/fs/ext4/namei.c b/fs/ext4/namei.c
index 1caa041b4286..8fc3cdbbfd64 100644
--- a/fs/ext4/namei.c
+++ b/fs/ext4/namei.c
@@ -104,7 +104,7 @@ static struct buffer_head *ext4_append(handle_t *handle,
 }
 
 static int ext4_dx_csum_verify(struct inode *inode,
-			       struct ext4_dir_entry *dirent);
+			       struct ext4_dir_entry_2 *dirent);
 
 #define ext4_read_dirblock(inode, block, type) \
 	__ext4_read_dirblock((inode), (block), (type), __func__, __LINE__)
@@ -116,7 +116,7 @@ static struct buffer_head *__ext4_read_dirblock(struct inode *inode,
 						unsigned int line)
 {
 	struct buffer_head *bh;
-	struct ext4_dir_entry *dirent;
+	struct ext4_dir_entry_2 *dirent;
 	int is_dx_block = 0;
 
 	if (block >= inode->i_size >> inode->i_blkbits) {
@@ -148,7 +148,7 @@ static struct buffer_head *__ext4_read_dirblock(struct inode *inode,
 	}
 	if (!bh)
 		return NULL;
-	dirent = (struct ext4_dir_entry *) bh->b_data;
+	dirent = (struct ext4_dir_entry_2 *) bh->b_data;
 	/* Determine whether or not we have an index block */
 	if (is_dx(inode)) {
 		if (block == 0)
@@ -233,13 +233,13 @@ static struct ext4_dir_entry_tail *get_dirent_tail(struct inode *inode,
 	int blocksize = EXT4_BLOCK_SIZE(inode->i_sb);
 
 #ifdef PARANOID
-	struct ext4_dir_entry *d, *top;
+	struct ext4_dir_entry_2 *d, *top;
 
-	d = (struct ext4_dir_entry *)bh->b_data;
-	top = (struct ext4_dir_entry *)(bh->b_data +
+	d = (struct ext4_dir_entry_2 *)bh->b_data;
+	top = (struct ext4_dir_entry_2 *)(bh->b_data +
 		(blocksize - sizeof(struct ext4_dir_entry_tail)));
 	while (d < top && ext4_rec_len_from_disk(d->rec_len, blocksize))
-		d = (struct ext4_dir_entry *)(((void *)d) +
+		d = (struct ext4_dir_entry_2 *)(((void *)d) +
 		    ext4_rec_len_from_disk(d->rec_len, blocksize));
 
 	if (d != top)
@@ -328,22 +328,22 @@ int ext4_handle_dirty_dirblock(handle_t *handle,
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_handle_dirty_dirblock);
 
 static struct dx_countlimit *get_dx_countlimit(struct inode *inode,
-					       struct ext4_dir_entry *dirent,
+					       struct ext4_dir_entry_2 *dirent,
 					       int *offset)
 {
-	struct ext4_dir_entry *dp;
+	struct ext4_dir_entry_2 *de;
 	struct dx_root_info *root;
 	int count_offset;
 	int blocksize = EXT4_BLOCK_SIZE(inode->i_sb);
 	unsigned int rlen = ext4_rec_len_from_disk(dirent->rec_len, blocksize);
 
 	if (rlen == blocksize)
-		count_offset = 8;
+		count_offset = sizeof(struct dx_node);
 	else if (rlen == 12) {
-		dp = (struct ext4_dir_entry *)(((void *)dirent) + 12);
-		if (ext4_rec_len_from_disk(dp->rec_len, blocksize) != blocksize - 12)
+		de = (struct ext4_dir_entry_2 *)(((void *)dirent) + 12);
+		if (ext4_rec_len_from_disk(de->rec_len, blocksize) != blocksize - 12)
 			return NULL;
-		root = (struct dx_root_info *)(((void *)dp + 12));
+		root = (struct dx_root_info *)(((void *)de + 12));
 		if (root->reserved_zero ||
 		    root->info_length != sizeof(struct dx_root_info))
 			return NULL;
@@ -356,7 +356,7 @@ static struct dx_countlimit *get_dx_countlimit(struct inode *inode,
 	return (struct dx_countlimit *)(((void *)dirent) + count_offset);
 }
 
-static __le32 ext4_dx_csum(struct inode *inode, struct ext4_dir_entry *dirent,
+static __le32 ext4_dx_csum(struct inode *inode, struct ext4_dir_entry_2 *dirent,
 			   int count_offset, int count, struct dx_tail *t)
 {
 	struct ext4_inode_info *ei = EXT4_I(inode);
@@ -374,7 +374,7 @@ static __le32 ext4_dx_csum(struct inode *inode, struct ext4_dir_entry *dirent,
 }
 
 static int ext4_dx_csum_verify(struct inode *inode,
-			       struct ext4_dir_entry *dirent)
+			       struct ext4_dir_entry_2 *dirent)
 {
 	struct dx_countlimit *c;
 	struct dx_tail *t;
@@ -408,7 +408,7 @@ static int ext4_dx_csum_verify(struct inode *inode,
 	return 1;
 }
 
-static void ext4_dx_csum_set(struct inode *inode, struct ext4_dir_entry *dirent)
+static void ext4_dx_csum_set(struct inode *inode, struct ext4_dir_entry_2 *dirent)
 {
 	struct dx_countlimit *c;
 	struct dx_tail *t;
@@ -443,7 +443,7 @@ static inline int ext4_handle_dirty_dx_node(handle_t *handle,
 					    struct inode *inode,
 					    struct buffer_head *bh)
 {
-	ext4_dx_csum_set(inode, (struct ext4_dir_entry *)bh->b_data);
+	ext4_dx_csum_set(inode, (struct ext4_dir_entry_2 *)bh->b_data);
 	return ext4_handle_dirty_metadata(handle, inode, bh);
 }
 
@@ -1348,7 +1348,7 @@ int ext4_search_dir(struct buffer_head *bh, char *search_buf, int buf_size,
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_search_dir);
 
 static int is_dx_internal_node(struct inode *dir, ext4_lblk_t block,
-			       struct ext4_dir_entry *de)
+			       struct ext4_dir_entry_2 *de)
 {
 	struct super_block *sb = dir->i_sb;
 
@@ -1479,7 +1479,7 @@ static struct buffer_head *__ext4_find_entry(struct inode *dir,
 		}
 		if (!buffer_verified(bh) &&
 		    !is_dx_internal_node(dir, block,
-					 (struct ext4_dir_entry *)bh->b_data) &&
+					 (struct ext4_dir_entry_2 *)bh->b_data) &&
 		    !ext4_dirblock_csum_verify(dir, bh)) {
 			EXT4_ERROR_INODE_ERR(dir, EFSBADCRC,
 					     "checksumming directory "
@@ -4136,14 +4136,14 @@ struct buffer_head *ext4_read_dirblock_test(struct inode *inode,
 }
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_read_dirblock_test);
 
-void ext4_dx_csum_set_test(struct inode *inode, struct ext4_dir_entry *dirent)
+void ext4_dx_csum_set_test(struct inode *inode, struct ext4_dir_entry_2 *dirent)
 {
 	ext4_dx_csum_set(inode, dirent);
 }
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_dx_csum_set_test);
 
 int ext4_dx_csum_verify_test(struct inode *inode,
-			     struct ext4_dir_entry *dirent)
+			     struct ext4_dir_entry_2 *dirent)
 {
 	return ext4_dx_csum_verify(inode, dirent);
 }
diff --git a/fs/ext4/namei.h b/fs/ext4/namei.h
index 41a12410433a..d5c261d0faf3 100644
--- a/fs/ext4/namei.h
+++ b/fs/ext4/namei.h
@@ -186,9 +186,9 @@ struct buffer_head *ext4_append_test(handle_t *handle, struct inode *inode,
 struct buffer_head *ext4_read_dirblock_test(struct inode *inode,
 					    ext4_lblk_t block,
 					    enum dirblock_type type);
-void ext4_dx_csum_set_test(struct inode *inode, struct ext4_dir_entry *dirent);
+void ext4_dx_csum_set_test(struct inode *inode, struct ext4_dir_entry_2 *dirent);
 int ext4_dx_csum_verify_test(struct inode *inode,
-			     struct ext4_dir_entry *dirent);
+			     struct ext4_dir_entry_2 *dirent);
 struct dx_frame *dx_probe_test(struct ext4_filename *fname, struct inode *dir,
 			       struct dx_hash_info *hinfo,
 			       struct dx_frame *frame_in);
-- 
2.52.0

