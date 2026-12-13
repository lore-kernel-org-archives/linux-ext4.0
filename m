Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797175749;
	b=1CsIcXpIZph/6ZFgSDjP0c4vjCgodK6mtgrOD8xV81eJ/hLua9VvFFcRIJlU6S8CDQ8n
	 BB6duLAouujkxtRB3QHEfDI3RFSwPBvuPixET6dm7CBXq8oCWBPlxIgUv7+8mOTNzzPWr
	 QUXNGbWMHgyIJBLYUsD75kvfhuoGWJhMhLFnrcCeKdPAy1ptsVoSFCC7cvWsMe7JWbq3q
	 oJnUX+oMDE9GoZpj7FGnYZEYAoB52hmIo0MdB7SKZ+jCw6jSi8P7bpxmWVko0eJXBmNqp
	 BN0t5U3TU67qHRFk/JmQaYDmILcFag3F/uXHryR/5vOPKKuIPWOgH2W57HJ6ATMl6gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8PXOwmr4XVUFkmfY13wt4M9VdghCtVWqh3/vMgezjsU=;
	b=vPrm5qZSVCnT1zRwSh+H0Pm42mYHzDLHnhtWslgXP+wh7M7AkGse1ZaryJz4jAJl8cbU
	 hNEtz9whXcizd/L92+xLTuNgcQus+b7db1firv9pjVu2PK0n0EmYdSokqyWAO5PUMEC3U
	 JOKrHn/di83es3JfUmbQrlrvcGbCUsOjNp9RVPm6bH9tXbDAWkQu0MFJ12jFkP7c1fm4H
	 ZJig/A8SWP9/8ecwFN2e6n6H8g0+UfiGuMJ58WxSS8J6PyXTS5b1qkvyzKTwMQtFvEU39
	 Jw9fr2SgKYp2HkN6Ngr4GIZe9IWe/PIeyrgYsYEtLgGgcRnJH5k/LOToIjf0z4R12hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DsZRc48P;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B3D8606A31D
	for <linux-ext4@vger.kernel.org>; Sun, 13 Dec 2026 15:29:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B3D8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DsZRc48P
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so2737971a91.1
        for <linux-ext4@vger.kernel.org>; Sun, 13 Dec 2026 07:29:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797175748; x=1797780548; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8PXOwmr4XVUFkmfY13wt4M9VdghCtVWqh3/vMgezjsU=;
        b=DsZRc48PxU3wC8ZcuZvjA/XV3ZP61ThVxfZW3CwRZANu9QSEWRBn2miOB2FuaZwhmK
         IhgfBK9/fywhXb7NDeboQKj1izMhyxC8xpfyTAi9bYYxr/hwRmbe58k7PrGYbvt+uvCE
         1I5Z23H5P3C55fj+ux81kWn+IliJ3TS8BwBFqqsl34Gi1eQ9DY+JQPAm2Gn+UUkV9IHF
         pQCDxaX+yHShelkxl8bBwA9lAhMnTMJDbXN1k7tOTH9aGnYUnxPHVpI1Yft5IkgWkOAe
         MqvFA3UsxHEawvJGSgI67h5IIMexek5xJGALHLG1Lxx7Z7emgwzmNWy6TFyb7PDmVvw9
         1pPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797175748; x=1797780548;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8PXOwmr4XVUFkmfY13wt4M9VdghCtVWqh3/vMgezjsU=;
        b=VmCuwkWVWxmANuXMXmciTBApO+5nW7RKQ6DAE1gDU3ZFVNwcrEVuWV3/zikIKv5qHu
         /coBL4QAufmm0DQGw7+SllOpNyK4m6WG+sOLRayBuaTHjSedOjLM0oYDWs9tXOGvZqwK
         0VYgJcpvulGFypEBFsbzqH+waWDg2T35MQ0+6zWvwLnEkZ37+7Cei24Peqk/cBGKI2Iw
         W/77M0ClIbIWoy9Cyqs75zykViknNcH+cvVTGpAXGsr8hOnN0/8L4e1lyFet2ob642JI
         3gmAfhsToWBjkbfVRj0opA6kpRyvDSTyvt8f9gw08/D+DH4W4FhWusH0WdhVQlMeZuj0
         ll4g==
X-Forwarded-Encrypted: i=1; AL+hErHyU7DKj5VyXiPpGJ9m4y1ZNt0oQ4o5Uh429JafQLklgs4aJ7CsPHE3ZrInfHdHf74+PN92oRYXnkQJ@vger.kernel.org
X-Gm-Message-State: AB4q+uE53e6DeoSlAJHQV6kxRkPHLROllhM1HjIxXoXoDeUYlNhxgQ+m
	UrNxFcm9HAP7tcKYrsh1TtI+JpIlJ0UDqG3fSeEXpW638JP7vkoY6hhq
X-Gm-Gg: AZFdTZeaRLyfEabv609DMxS5nLydstCga4xbMXLSrC9wjIhlWRcgs5cH5UIJYBxn/0M
	u4EAY6rmsUog3SmPoP0lGZICxlUNcu2JzkSaQ+k2jDzIttLuiW1VzN+JdCOTJ1HZPOxgE5GJhlU
	Gku/NsZ/T/LmHXXqn8A0nosBr7cvGEkVoBZofrS2DvjI7B24nTV81os6c0hZT04XqGPQMAPbAf3
	L/iTgh++BqXEkkDadOUqr/x9IvkPOmBGLoCT2FtpSLFm3/MQdxrjitoKxs62QdgZWNLj9A7WOLa
	nlPIfatjd5a8jcfEuPtF9r6H2Hegc64XuzXn5QDzaFW+MqPg+DKZuGWefXQkqh4cySan+2VF95j
	TkpyqJQsZKR2NoQ3c7AX85U0z84HE1JNTN0K+MB+A3rEYaKDK/mh8MNmUfMLFsJ2bx5gwwemurJ
	xfBSwhDq3jrPxv6p7kkmJ4rSGgkrxVCLHOJomKjLOmoMMf6Rbzx8z23TVDMFv6NhsyMPeDb1oEB
	G90rSwWk6cc8GnTWr6MAFP8IvuauZPoIOGD8DnHTr4+9c7OR4rU4pOPIptO1q8ZTl5eG2DVIB6z
	sv2313xMCTlJAwedYOu8KYj9VUQjuo3KB3PbSS9So6OytKw4
X-Received: by 2002:a17:90b:2d0c:b0:3b7:e593:e076 with SMTP id 98e67ed59e1d1-3b8dd739aa5mr2605589a91.9.1797175748333;
        Sun, 13 Dec 2026 07:29:08 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac5:55f0:18be::277:27])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bea50206sm12285815a91.0.2026.12.13.07.29.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 07:29:07 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: Theodore Ts'o <tytso@mit.edu>,
	Zhang Yi <yi.zhang@huawei.com>
Cc: Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Hugh Dickins <hughd@google.com>,
	linux-ext4@vger.kernel.org
Subject: [PATCH v5 2/2] ext4: punch hole beyond i_size
Date: Sun, 13 Dec 2026 23:28:42 +0800
Message-ID: <20261213152842.56121-3-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213152842.56121-1-dingf3ng@gmail.com>
References: <20261213152842.56121-1-dingf3ng@gmail.com>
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

ext4_punch_hole() returns early when the hole starts at or past i_size,
and otherwise ends it at the block that holds i_size. Blocks that
fallocate(FALLOC_FL_KEEP_SIZE) allocated past EOF can therefore never be
punched out; only a truncate frees them. XFS and tmpfs remove them.
fallocate(2) says that "within the specified range, partial filesystem
blocks are zeroed, and whole filesystem blocks are removed
from the file".

A 4096-byte file with 1 MiB allocated by FALLOC_FL_KEEP_SIZE, then
PUNCH_HOLE|KEEP_SIZE over [4096, 1M), on v7.4-rc5 (x86_64, QEMU):

   ext4   st_blocks 2048 -> 2048
   xfs    st_blocks 2048 -> 8
   tmpfs  st_blocks 2048 -> 8

Hugh Dickins reported this in 2012 [1]. Allison Henderson's fix removed
the early return [2], and Lukas Czerner carried it in a later series,
but it was held back: the LSF 2012 discussion concluded to wait for range
locks rather than take i_mutex for a punch beyond i_size [3]. Today
ext4_punch_hole() always runs with the inode lock held.

Remove extents up to the end of the range. A hole that reaches i_size
still extends to the end of the block that holds i_size, as before, so
it frees that block unless it starts inside it. A hole that starts at or
past i_size neither zeroes partial blocks nor moves i_disksize; one that
starts below i_size zeroes partial blocks only up to the end of the
block that holds i_size.

For i_disksize, let ext4_update_disksize_before_punch() return early for
a range that starts at i_size, too. This also changes zero range: after a
buffered 1 MiB append, FALLOC_FL_ZERO_RANGE|FALLOC_FL_KEEP_SIZE at 1 MiB
moved i_disksize up to i_size ahead of writeback, and a crash then left
1 MiB of zeros. Now the file comes back empty, as it does without the
zero range.

[1] https://lists.openwall.net/linux-ext4/2012/01/12/3
[2] https://lists.openwall.net/linux-ext4/2012/01/14/7
[3] https://lists.openwall.net/linux-ext4/2012/05/16/3

Reported-by: Hugh Dickins <hughd@google.com>
Fixes: 2be4751b21ae ("ext4: fix 2nd xfstests 127 punch hole failure")
Signed-off-by: Ding Feng <dingf3ng@gmail.com>
---
 fs/ext4/inode-test.c | 36 ++++++++++++++++++++++++++++++++----
 fs/ext4/inode.c      | 27 +++++++++++++++++----------
 2 files changed, 49 insertions(+), 14 deletions(-)

diff --git a/fs/ext4/inode-test.c b/fs/ext4/inode-test.c
index 529cab2..5fce788 100644
--- a/fs/ext4/inode-test.c
+++ b/fs/ext4/inode-test.c
@@ -3100,6 +3100,12 @@ static void inode_test_trans_credits_and_disksize(struct kunit *test)
 			0);
 	KUNIT_EXPECT_EQ(test, ctx->ei.i_disksize, 4096LL);
 
+	/* So is a punch that starts at i_size */
+	KUNIT_EXPECT_EQ(test,
+			ext4_update_disksize_before_punch(inode, 12000, 4096),
+			0);
+	KUNIT_EXPECT_EQ(test, ctx->ei.i_disksize, 4096LL);
+
 	/* Punch within [0, 8192) advances i_disksize to 8192 */
 	KUNIT_EXPECT_EQ(test,
 			ext4_update_disksize_before_punch(inode, 4096, 4096),
@@ -3225,7 +3231,7 @@ static void inode_test_punch_hole_and_truncate(struct kunit *test)
 			      EXTENT_STATUS_WRITTEN, 0);
 	up_write(&ctx->ei.i_data_sem);
 
-	/* 1. Punch past i_size is a no-op */
+	/* 1. Punch past i_size frees nothing: no block is allocated there */
 	inode_lock(inode);
 	err = ext4_punch_hole(dummy_file, 5 * INODE_TEST_BLK_SIZE,
 			      INODE_TEST_BLK_SIZE);
@@ -3233,7 +3239,29 @@ static void inode_test_punch_hole_and_truncate(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, err, 0);
 	KUNIT_EXPECT_EQ(test, ctx->total_freed_blocks, 0UL);
 
-	/* 2. Punch middle 2 blocks [4096, 12288) -> frees pblk 101..102 */
+	/* 2. Punch lblk 5 of the preallocated lblk 5..6 -> frees pblk 104 */
+	inode_test_insert_leaf_extent(inode, 5, 2, INODE_TEST_DATA_BLK0 + 4,
+				      true);
+	inode_lock(inode);
+	err = ext4_punch_hole(dummy_file, 5 * INODE_TEST_BLK_SIZE,
+			      INODE_TEST_BLK_SIZE);
+	KUNIT_EXPECT_EQ(test, err, 0);
+	KUNIT_EXPECT_EQ(test, ctx->total_freed_blocks, 1UL);
+	KUNIT_EXPECT_EQ(test, ctx->last_free_pblk,
+			(ext4_fsblk_t)(INODE_TEST_DATA_BLK0 + 4));
+
+	/* Punch from i_size to the end of lblk 6 -> frees pblk 105 */
+	err = ext4_punch_hole(dummy_file, inode->i_size,
+			      3 * INODE_TEST_BLK_SIZE);
+	inode_unlock(inode);
+	KUNIT_EXPECT_EQ(test, err, 0);
+	KUNIT_EXPECT_EQ(test, ctx->total_freed_blocks, 2UL);
+	KUNIT_EXPECT_EQ(test, ctx->last_free_pblk,
+			(ext4_fsblk_t)(INODE_TEST_DATA_BLK0 + 5));
+	KUNIT_EXPECT_EQ(test, inode->i_size, 4LL * INODE_TEST_BLK_SIZE);
+	ctx->total_freed_blocks = 0;
+
+	/* 3. Punch middle 2 blocks [4096, 12288) -> frees pblk 101..102 */
 	inode_lock(inode);
 	err = ext4_punch_hole(dummy_file, INODE_TEST_BLK_SIZE,
 			      2 * INODE_TEST_BLK_SIZE);
@@ -3245,7 +3273,7 @@ static void inode_test_punch_hole_and_truncate(struct kunit *test)
 	KUNIT_EXPECT_TRUE(test, ext4_es_is_hole(&es));
 	KUNIT_EXPECT_EQ(test, es.es_len, 2U);
 
-	/* 3. Truncate down to 1 block (4096B) -> frees trailing pblk 103 */
+	/* 4. Truncate down to 1 block (4096B) -> frees trailing pblk 103 */
 	ctx->total_freed_blocks = 0;
 	ctx->orphan_add_calls = 0;
 	ctx->orphan_del_calls = 0;
@@ -3260,7 +3288,7 @@ static void inode_test_punch_hole_and_truncate(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, ctx->last_free_pblk,
 			(ext4_fsblk_t)(INODE_TEST_DATA_BLK0 + 3));
 
-	/* 4. Truncate to 0 sets EXT4_STATE_DA_ALLOC_CLOSE & frees pblk 100 */
+	/* 5. Truncate to 0 sets EXT4_STATE_DA_ALLOC_CLOSE & frees pblk 100 */
 	ctx->total_freed_blocks = 0;
 	inode->i_size = 0;
 	inode_lock(inode);
diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 866c1d9..c042e38 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -5232,7 +5232,7 @@ int ext4_update_disksize_before_punch(struct inode *inode, loff_t offset,
 	loff_t size = i_size_read(inode);
 
 	WARN_ON(!inode_is_locked(inode));
-	if (offset > size)
+	if (offset >= size)
 		return 0;
 
 	/*
@@ -5356,6 +5356,7 @@ int ext4_punch_hole(struct file *file, loff_t offset, loff_t length)
 	ext4_lblk_t start_lblk, end_lblk;
 	loff_t max_end = sb->s_maxbytes;
 	loff_t end = offset + length;
+	loff_t zero_end;
 	handle_t *handle;
 	unsigned int credits;
 	unsigned int partial_zeroed = 0;
@@ -5371,19 +5372,22 @@ int ext4_punch_hole(struct file *file, loff_t offset, loff_t length)
 	if (!ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS))
 		max_end = EXT4_SB(sb)->s_bitmap_maxbytes - sb->s_blocksize;
 
-	/* No need to punch hole beyond i_size */
-	if (offset >= inode->i_size || offset >= max_end)
+	if (offset >= max_end)
 		return 0;
-
 	/*
-	 * If the hole extends beyond i_size, set the hole to end after
-	 * the block that contains i_size to save pointless tail block zeroing.
+	 * A hole that reaches i_size also covers the rest of the block that
+	 * holds i_size, so it frees that block unless it starts inside it.
 	 */
 	if (end >= inode->i_size)
-		end = round_up(inode->i_size, sb->s_blocksize);
+		end = max_t(loff_t, end, round_up(inode->i_size, sb->s_blocksize));
 	if (end > max_end)
 		end = max_end;
 	length = end - offset;
+	/*
+	 * Blocks past i_size (from FALLOC_FL_KEEP_SIZE) are removed too, but
+	 * nothing after the block that contains i_size needs zeroing.
+	 */
+	zero_end = min_t(loff_t, end, round_up(inode->i_size, sb->s_blocksize));
 
 	ret = ext4_update_disksize_before_punch(inode, offset, length);
 	if (ret)
@@ -5394,9 +5398,12 @@ int ext4_punch_hole(struct file *file, loff_t offset, loff_t length)
 	if (ret)
 		return ret;
 
-	ret = ext4_zero_partial_blocks(inode, offset, length, &partial_zeroed);
-	if (ret)
-		return ret;
+	if (offset < inode->i_size) {
+		ret = ext4_zero_partial_blocks(inode, offset, zero_end - offset,
+					       &partial_zeroed);
+		if (ret)
+			return ret;
+	}
 	/*
 	 * On the iomap path, partial invalidate of a folio without an ifs
 	 * leaves sub-block dirty bits uncleared.  Drain writeback before
-- 
2.56.1

