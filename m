Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798909778;
	b=b/vFBsiNysk3VGR1LqDHW+rFeBYcI3ORSPHgK5d0o/adFzCH6YiTFwUrG7XrFJPqjgMC
	 I+nvR1qAPJk7GjisfGZ7Y2IMmiXWawUafM5gv6lYud+8SP3kx6x09WnOvb0rdISRVGOuH
	 Ih9/DvqlC42Lq1EgmbLvb3yhcNaYE07FRaPHszUC2AgvvK4Wu/N3iaFf0zGoOysY9zTJh
	 0N/LlvLmcn+DyGd90yGBD03q48NrbZL3PinfINzf31+sSr+3PxJP9usM17YUKYxW6+e8y
	 2PK7YUD17QHveVtxkcgB87ZvjuWWE4DrkMnyKZRE/cjMfxxz5bx6LPKnxz6p0bN0yqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798909778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=eIYe/5sHDjEBzbgZlkyAp9ucObZc66UhRM00itmgz7E=;
	b=1mhH4w66L5fdwf34W0JEzyNqLaDMtrGJ/nMTmF6jl1V3Q0szl3A/+wxDL+2Xln9NdpXX
	 icu4+zJvsoU5ZfA2MvedcutBMK7OZjUYymfGtW/e9OVyB6tOIEIJUBgc3maLvmX2TDE41
	 OxmfFjNMvfkVvgpQ1D1fd9igOfW62gGYY0nifk8KV/6DXiYfIkCPa1idwTUQvmGlnB1Xu
	 KsjYYx3sBGMaJMC0Y0bQGSGbeeJhAOKAAniPeRAZk47MW8GSQUd4E8VHXl5/DM7BLpfZi
	 q4a1cKlkd7furDDfh421DFnb/9RacLcZNl6n9XURTQgK8wtZFZ8ChpnoC+kFMD91zCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=EMcgcRUn;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F5A606A31F
	for <linux-ext4@vger.kernel.org>; Sat,  2 Jan 2027 17:09:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7F5A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=EMcgcRUn
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so60399055e9.1
        for <linux-ext4@vger.kernel.org>; Sat, 02 Jan 2027 09:09:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1798909776; x=1799514576; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eIYe/5sHDjEBzbgZlkyAp9ucObZc66UhRM00itmgz7E=;
        b=EMcgcRUnX6GOCINUgu6tRXF+8WXbkUNbVKRMiesNhhoULXK7A4wyqkQz1Auv8ECwz0
         c0jTW8GAqDj4uNYvV/eBHqngva1N1nl4FLP+m0JBBNcGzKb/QBb87XXwiAjl0aHVtQpX
         s9k6tvLmejsZUu++/LJHTO0dMn0EKzO924vF0y6AXO2xDJeSRG0Idtf9b8bXSPxdEA7E
         DMO4LXwZ+WZMUxQgKZBLl7rL6QeUzNT3yzdbaCOuRfBJXCq7u716RsAE0WJ03fxuKazK
         KAM93Fi7qXjGJj2Jd6yCJPA3zxiO0/a8BCpE2IMWtx5SmewpQvLDQJds86nMZJ37xxGS
         0ghg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798909776; x=1799514576;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eIYe/5sHDjEBzbgZlkyAp9ucObZc66UhRM00itmgz7E=;
        b=jp2gAV5GX7MLxLeYLTn6FCyTw1DzMjITcVUMkpOSANL0Xw+0SeGEE2AqFkOttBrk86
         TYUIizUQdNN4GGUcuctEhjH1S08uK+NQJoD1LRuhPOTdXZ2ppG8QMrBSPQjYBxKCfkml
         d/FtjlwTrPNx6D/sgx9spffEfmtWU+zE3v9X2f/S6cBN5H2bs1XSCrWTmepDPpevChAk
         AimgxDzEwFFpX3sKtc2rRjHJWCFRDZkmvkRjNV2/76CK8Bv7lbQJS5gcgie/Caxg1FUc
         j8JWDI9z5NCLaI16hlw90uPHhb3a9VPT0krbVxk1IRrO36161ShFzX4SyunlRgr1CtB2
         63NA==
X-Forwarded-Encrypted: i=1; AL+hErH8mdbU8S63TDWcwQjiDoP9kBs3hOKEwTCnLA2l1Y9WKzsLd8dFeGtPfkTi2CmLArwEDim7y7eGkyvG@vger.kernel.org
X-Gm-Message-State: AB4q+uGpBmjRZerlzy6duFfLfSgs2bfXhKQanUjakp3ni7G59cnZp83c
	7ivZwUUJB1Hp1kfv/WWaUOlw/2fFkxdN2WWxN0hVjX8gUo3KV9uOd9/J/MFYU6adt3o=
X-Gm-Gg: AZFdTZdycIcY1a80qO3oF5DMiy1cwhYGDm37MJ3ZyJpEhqFCR416cHfrvJ3mlbe+Sfn
	MFN6RsbvNl9nRaF9U7NceKomGw04asbjdrztj093u7b4nT3edb1eOoyUJ5M5onBywVUmJ5q3hmT
	ZVVtY21ASO004mk///y//WQCnakMsPJ88FRUlvpFtVaFvxUIcQQAEmlQfT2DFcpPZHkJGlq0nAk
	woV+glraIEqIUB770YxSxPA9f78PFLQjF7dhkBm9n86jJ6mT3Lox9dZSzuSIXjJA44lXUNiisXU
	7XEi3nHBXYcX1FlTBv+CK/4d0fJfjM/eWGVpNCGhH7bto5G3y1OLrQQ9WwM1g+fdvIZWo58jg8p
	eKwjh09ECr/0Tlm+8F0xusU17tb9+1/sqXrxb747PUq9OdbViypUKCZGtQJALxsGgq00HtVfQ56
	KGKTTc/slWOhxImRuco6JqT/exLm6mr0YbUEGMaGOiA56VqKVjcXuHgWrv1/68IZDbkl8LLms4r
	nT9T/g1j7PWMaodlLI6fzzfVk23Bgs1kyw1XTkyB6e9QezIXlfyyc7h+BCON4/xShL5eCjOyOHA
	eYIPR1GCSELxYhT1quU4Gz+GU06fd52omaKI6wZNlbn1TTEKh1ci2lE+xDFksM/cjL6aGMd4MKN
	Fp9nfqfTLizjawR4=
X-Received: by 2002:a05:600c:468f:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bdcf8af11dmr563911705e9.19.1798909776176;
        Sat, 02 Jan 2027 09:09:36 -0800 (PST)
Received: from fedora.sphynx-tuna.ts.net ([2a02:8308:397:e200:f9e9:8bad:f8cc:87a3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm1076413665e9.11.2027.01.02.09.09.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 09:09:35 -0800 (PST)
From: =?UTF-8?q?Petr=20Van=C4=9Bk?= <petr.vanek@e2b.dev>
To: "Theodore Ts'o" <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>
Cc: =?UTF-8?q?Petr=20Van=C4=9Bk?= <petr.vanek@e2b.dev>,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org,
	linux-ext4@vger.kernel.org
Subject: [PATCH] ext4: reserve extent tree credits for inline data conversion
Date: Sat,  2 Jan 2027 18:09:24 +0100
Message-ID: <20270102170926.2370886-1-petr.vanek@e2b.dev>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ext4_convert_inline_data_to_extent() sizes its handle while the inode
still has inline data and no extents flag, so ext4_index_trans_blocks()
counts index blocks for an indirect-mapped inode.  Once the inline data
is dropped, the inode is extent-mapped and ext4_block_write_begin() asks
for more credits, so every conversion has to extend its handle.  When
the running transaction cannot grow, that fails with -EAGAIN, and on a
nodelalloc mount so does the write.

On a filesystem with extents, count an inode with inline data as
extent-mapped, and reserve one more credit for the inode buffer that
dropping the inline data dirties first.  Other handles sized for an
inline inode get the larger estimate too.

ext4_ext_index_trans_blocks() had a special case for inline data, but no
caller reached it.  Remove it together with its KUnit check, which
called the function directly and so could not notice the bug.  Check
ext4_chunk_trans_extent() instead, which the conversion uses to size its
handle.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/linux-ext4/sashiko-outbox-236164@kernel.org/
Fixes: e2c4c49dee64 ("ext4: restart handle if credits are insufficient during allocating blocks")
Cc: stable@vger.kernel.org
Signed-off-by: Petr Vaněk <petr.vanek@e2b.dev>
---
Sashiko spotted this while reviewing v1 of "ext4: fix data loss in
inline data conversion of regular files" [1].  The code that series
changes already had the problem, so this is a separate fix.

The two are independent and apply in either order.  Patch 5 of [1]
retries the conversion on -EAGAIN instead of failing, but the retry can
spin until the next commit.  With this patch the handle no longer needs
to be extended, so the conversion doesn't get that -EAGAIN.

Tested in QEMU with 8 threads converting inline data by write() for 60
seconds, while another thread calls sync() in a loop to keep the journal
committing.  The filesystem has 1k blocks and a 1 MB journal and is
mounted with nodelalloc:

             conversions   handle extensions   failed with EAGAIN
  before          250295              250949                  654
  after           244136                   0                    0

On top of [1], conversions by write(), truncate() and mmap no longer
extend the handle either.  KUnit (fs/ext4) passes, and the new check
fails without the fix.  kvm-xfstests ext4/inline -g quick, also with
data=journal, shows no new failures.

AI assistance: Claude Opus analysed the bug and wrote the fix, changelog
and tests.  I reviewed the patch and the test scripts, and ran the KUnit
tests and the QEMU stress test myself, with and without the fix, with
similar results.

[1] https://lore.kernel.org/linux-ext4/20270101151032.1913906-1-petr.vanek@e2b.dev/

 fs/ext4/extents-test.c | 7 -------
 fs/ext4/extents.c      | 4 ----
 fs/ext4/inline.c       | 6 +++++-
 fs/ext4/inode-test.c   | 9 +++++++++
 fs/ext4/inode.c        | 5 ++++-
 5 files changed, 18 insertions(+), 13 deletions(-)

diff --git a/fs/ext4/extents-test.c b/fs/ext4/extents-test.c
index 6458345ea958c..13bb376fde151 100644
--- a/fs/ext4/extents-test.c
+++ b/fs/ext4/extents-test.c
@@ -2415,13 +2415,6 @@ static void test_ext_credits_calculation(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, ext4_ext_index_trans_blocks(inode, 2),
 			EXT4_MAX_EXTENT_DEPTH * 3 + 2);
 
-	/* Inline data inode needs only 1 index block credit */
-	ext4_set_inode_flag(inode, EXT4_INODE_INLINE_DATA);
-	EXT4_I(inode)->i_inline_off = 1;
-	KUNIT_EXPECT_EQ(test, ext4_ext_index_trans_blocks(inode, 2), 1);
-	EXT4_I(inode)->i_inline_off = 0;
-	ext4_clear_inode_flag(inode, EXT4_INODE_INLINE_DATA);
-
 	ext_reset_tree(inode);
 	KUNIT_ASSERT_EQ(test, ext_insert_one(inode, 10, 2, 100, false, 0), 0);
 
diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
index b65b0261ee5c3..9526844ac7ca6 100644
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -2437,10 +2437,6 @@ int ext4_ext_index_trans_blocks(struct inode *inode, int extents)
 {
 	int index;
 
-	/* If we are converting the inline data, only one is needed here. */
-	if (ext4_has_inline_data(inode))
-		return 1;
-
 	/*
 	 * Extent tree can change between the time we estimate credits and
 	 * the time we actually modify the tree. Assume the worst case.
diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
index acdc65ce47960..25e0e501d1889 100644
--- a/fs/ext4/inline.c
+++ b/fs/ext4/inline.c
@@ -604,7 +604,11 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
 		return 0;
 	}
 
-	needed_blocks = ext4_chunk_trans_extent(inode, 1);
+	/*
+	 * Mapping block 0 checks the credits after dropping the inline data,
+	 * which has used one for the inode buffer.
+	 */
+	needed_blocks = ext4_chunk_trans_extent(inode, 1) + 1;
 
 	ret = ext4_get_inode_loc(inode, &iloc);
 	if (ret)
diff --git a/fs/ext4/inode-test.c b/fs/ext4/inode-test.c
index 529cab24db48f..53b3db301917b 100644
--- a/fs/ext4/inode-test.c
+++ b/fs/ext4/inode-test.c
@@ -3069,6 +3069,15 @@ static void inode_test_trans_credits_and_disksize(struct kunit *test)
 	chunk_ext = ext4_chunk_trans_extent(inode, 5);
 	KUNIT_EXPECT_EQ(test, ext4_chunk_trans_blocks(inode, 5), chunk_ext);
 
+	/* Inline data needs the credits of the extent tree it is converted to */
+	ext4_clear_inode_flag(inode, EXT4_INODE_EXTENTS);
+	ext4_set_inode_flag(inode, EXT4_INODE_INLINE_DATA);
+	ctx->ei.i_inline_off = 1;
+	KUNIT_EXPECT_EQ(test, ext4_chunk_trans_extent(inode, 5), chunk_ext);
+	ctx->ei.i_inline_off = 0;
+	ext4_clear_inode_flag(inode, EXT4_INODE_INLINE_DATA);
+	ext4_set_inode_flag(inode, EXT4_INODE_EXTENTS);
+
 	clear_opt(ctx->sb, DELALLOC);
 	ext4_set_inode_flag(inode, EXT4_INODE_JOURNAL_DATA);
 	ctx->sbi.s_journal = (journal_t *)1;
diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 07a62d8569d31..5e3d9ddcfa014 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -7422,7 +7422,10 @@ EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_file_getattr);
 static int ext4_index_trans_blocks(struct inode *inode, int lblocks,
 				   int pextents)
 {
-	if (!(ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS)))
+	/* Inline data is converted to an extent tree on extent filesystems. */
+	if (!ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS) &&
+	    !(ext4_has_inline_data(inode) &&
+	      ext4_has_feature_extents(inode->i_sb)))
 		return ext4_ind_trans_blocks(inode, lblocks);
 	return ext4_ext_index_trans_blocks(inode, pextents);
 }

base-commit: aceadbccd428fb8e6593b27a3091d961f80225d1
-- 
2.56.1

