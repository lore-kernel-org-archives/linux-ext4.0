Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253542;
	b=KQTOAxx1SiMeJ0WbWmKO/7uZ7JuyTLNQEJEqaih2pULbj3qGtGrWivpcOpnKC7bWQBbb
	 uug9xvrLLh5MaZKphA+9WG3dq25Ymq84hDqdV0V5wmkzIT0IMzzhVbvHKQUYAWmLGQsb6
	 PrqcpNcDU3kSxeV7ZfH8sM3HO+5GIIfStvdKy8gzvHqeljM7JBT97rPFmDPB39/CVquMD
	 eT3WlqLuwMPetDGI45kWgrZSsI1e7IIt9xebcuhXUyBYcG3UFIpCnZeyIYMN8gH+pTfpQ
	 I89JTUbGbME0qxd/u2e/2EKuBbVXmsTk7PxE7GZcTX+gtwtUjRFPWXl/X0MScKZ73IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xrgaDiA1TMjd1d3kKCY++9AyAMs42adN5r/Ju7xrql8=;
	b=VQFnVJE4lZyYMOTKd130bL2KyIKEOdR3lbyN7RPwZwQlDNBuITN5NSnTDCySKgsr8MRm
	 eJYiadP0WvU8HMA7BWpe1gCs400iP5jBWS5vdNgW2uAL4vPHCnd8FAGIwGbUTwhmWWVM4
	 9kRfgh+oJRSbzCzh7tAazZl2LKe6w9Dmk+SGFBdsPVesEO0/s5MxSLXdL1mvEa8gHnZqp
	 b7sPH7qOeaR/DG8yMXdPBEyw6WMNO57vmnzx8FtdZJKEtd5167/L1P6bP2ul+r9ZGDjux
	 S0LF/ujS3Ar2Z++FQGWGMecupiL175X5AqbvTeedWpL6KjQISvknCjBKTQdNhdQdkGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=NME9Fcpo;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F6D4606A32C
	for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 13:05:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F6D4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=NME9Fcpo
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso4216945e9.1
        for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 05:05:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1797253541; x=1797858341; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xrgaDiA1TMjd1d3kKCY++9AyAMs42adN5r/Ju7xrql8=;
        b=NME9FcpoEGcu0rH+iwRYAi2bOf7+b81CSn/rscq0+KZnZDyuaoL4bGwqrw5qufC9er
         Acor3imDkxoPNIv+GBBknwJG5M5IAhrMsgU/mepgQD+GB+xDTXUPWBFghMTPUvZrrAkW
         WxsheZ4KoGVfnoqV+t94C+FGTVtkV6ek5S/pAn1O7kXT87pTXBTXSvz3DWzzgtkh9vZL
         iG2aSwnLB99KdQ8V0OgzqfoZCPsj5P3bUR+Qe09kFkSB5PYJU1X1o8PzfxT0hMeKycoV
         YJPHIuWd3MTQ4rUTAXXLh4DuJq7AoWvKrPMxTaCKew1/6gvCu2fU4IN22Bo/3oo9V3Lj
         a1sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253541; x=1797858341;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xrgaDiA1TMjd1d3kKCY++9AyAMs42adN5r/Ju7xrql8=;
        b=VBiYfec9kN3//F0Ah9Fvw3KEjidqQBu2QBPXWH2sBfJ7R7Tlz3mCm1CpOxhZka/IG9
         AwT2P5hvvDpvjTNZKwIiiLyUEXJj+gxjO0R1ugnjZdWtDFAWFx3RMsadRSLwLqKyW2l4
         /iNkZp7qDLXpwzEx1ntRu4eTGV61NFb3mnI+bM4ztmAiXjU22mgH6FsUgu3oP48/iqK9
         SXtkx7KEW4nCy4eqlC6YtbSGjZwJCVRCJiVbzCFusoQ9yS5Of/m7EQcuahMfhAgjT+M6
         u0dM7C9Gvvq+BqtG+8y43qJ58R7S4tgd8V8G2OCFv1UG/Z2+aamnhaRBx7d6IkXCBBvl
         RDRA==
X-Forwarded-Encrypted: i=1; AL+hErEc4th5a5++elOIV98HUVgRSSd+Z60SgBr6sU8zlom8E5xQrcuOD5LWt4QOjPkSBBIAHqtY5QTBNoET@vger.kernel.org
X-Gm-Message-State: APuU4Z8QroOl5Oa2jjDFLbGKEQ7K/AMrXEWgdObBUB7ghWz1XFq2sD/3
	83an/dQ1JNSKSbNMGkuYMCGeA5uK7MemjQNVc4h4NMsxPxCoavJ18m7Jn14iqSBFXTY=
X-Gm-Gg: AZFdTZejzr4L8gdFe92oy5c0NxOpe9l/TawZ+IZxi5/xHT6309mpKtnFsoBaU1+sqb4
	qXGLAO5k7pXjrdCZLFAzLwzow8CrQ2qpdWUqZKLbE6kuT/R9Hd5SVsnXDVmnakglOJDRsumsu6A
	Sir2ORpRYq9+69s6g70cOnuXOO6rYu2W1Zpne/MJQgRyiM+gZHFOVIWNFheJZoGBjbkz5JOPYWA
	cvjTW6DGKHXbiNouu54G7a/aVlQkh04qRvNKGP6rGhc7Hhptz3RbZ+r+3pHB6g6kZaEJwQ1FGaH
	RplOzJXKhJdKmrdLgvFkns1fB145xma+ym4KmizziZ58quFH6oX8JfviWvN/iCJ/KaopO+M0MFF
	j18yMzYvFylssy1DbdSnDoZ5I/pQgE+ZygKpH1ZXpMVn/5r0/EnXKg+gCw+ZT4/7XtN2s/ZS4EI
	GjPqoB3gJEeK1dcdLRaL5Vk10yI2Hua4U1XmEbu4fiK75+oJA3y6ESaYbONhpxt78DXt9eM5/Ml
	MFC0q6xLdCe7KpmX8VQL0xmPFig9pt4QOPmHhiomksOSzeYbNmCx3DECpLrIigeCfuxtU8+nIEF
	nyBaUWgofIzHS7up7STrsP++
X-Received: by 2002:a05:600c:3e0f:b0:4bc:1564:93f6 with SMTP id 5b1f17b1804b1-4bc34d69851mr120037085e9.35.1797253540747;
        Mon, 14 Dec 2026 05:05:40 -0800 (PST)
Received: from fedora ([2001:1ae9:6617:a200:4752:c78a:bea5:1bc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd819962f1sm74423195e9.4.2026.12.14.05.05.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:05:40 -0800 (PST)
From: =?UTF-8?q?Petr=20Van=C4=9Bk?= <petr.vanek@e2b.dev>
To: Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>
Cc: Deepanshu Kartikey <kartikey406@gmail.com>,
	Arbab Haider <arbabhaider649@gmail.com>,
	Qing Zhang <diasyzhangqing@gmail.com>,
	linux-ext4@vger.kernel.org,
	=?UTF-8?q?Petr=20Van=C4=9Bk?= <petr.vanek@e2b.dev>
Subject: [PATCH v2 8/8] ext4: test inline data conversion through the page cache
Date: Mon, 14 Dec 2026 14:05:26 +0100
Message-ID: <20261214130526.1892040-9-petr.vanek@e2b.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214130526.1892040-1-petr.vanek@e2b.dev>
References: <20261214130526.1892040-1-petr.vanek@e2b.dev>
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

Regular files are now converted to an extent through folio 0.  Check
that ext4_convert_inline_data():

 - leaves folio 0 uptodate and dirty, holding the old inline data, with
   its buffer mapped to the new block, and dirties no metadata buffer.
   Drop the page cache first, so that folio 0 has to be read from the
   inline data.
 - restores the inline data when ext4_map_blocks() fails with -EIO.
 - journals the folio's buffer in data=journal mode.
 - retries when the handle cannot be extended once, and still maps and
   dirties block 0.

Signed-off-by: Petr Vaněk <petr.vanek@e2b.dev>
---
 fs/ext4/inline-test.c | 55 +++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 53 insertions(+), 2 deletions(-)

diff --git a/fs/ext4/inline-test.c b/fs/ext4/inline-test.c
index 8b97c3c4d3af..651eb9c36a1c 100644
--- a/fs/ext4/inline-test.c
+++ b/fs/ext4/inline-test.c
@@ -1183,13 +1183,20 @@ static void test_convert_inline_data_and_rollback(struct kunit *test)
 	/*
 	 * 2. Inline inode without EXT4_STATE_MAY_INLINE_DATA -> calls
 	 * filemap_flush() and finishes converting inline data if still inline.
+	 * Drop the page cache first so that folio 0 must be read from the
+	 * inline data.
 	 */
 	ret = create_inline_file(inode, buf, sizeof(buf));
 	KUNIT_ASSERT_EQ(test, ret, 0);
+	truncate_inode_pages(&inode->i_data, 0);
 	ext4_clear_inode_state(inode, EXT4_STATE_MAY_INLINE_DATA);
+	ctx->dirty_metadata_calls = 0;
 	ret = ext4_convert_inline_data(inode);
 	KUNIT_EXPECT_EQ(test, ret, 0);
 	KUNIT_EXPECT_FALSE(test, ext4_has_inline_data(inode));
+	expect_converted_folio(test, inode, buf, sizeof(buf));
+	/* The data goes through the page cache, not a metadata buffer. */
+	KUNIT_EXPECT_EQ(test, ctx->dirty_metadata_calls, 0);
 
 	/*
 	 * 3. Error rollback when ext4_map_blocks fails (-ENOSPC):
@@ -1210,14 +1217,58 @@ static void test_convert_inline_data_and_rollback(struct kunit *test)
 			   sizeof(buf) - EXT4_MIN_INLINE_DATA_SIZE);
 	ctx->map_blocks_ret = 1;
 
+	/* 4. Error rollback when ext4_map_blocks fails with -EIO */
+	ctx->map_blocks_ret = -EIO;
+	ret = ext4_convert_inline_data(inode);
+	KUNIT_EXPECT_EQ(test, ret, -EIO);
+	KUNIT_EXPECT_TRUE(test, ext4_has_inline_data(inode));
+	KUNIT_EXPECT_MEMEQ(test, raw_inline_i_block(ctx), buf,
+			   EXT4_MIN_INLINE_DATA_SIZE);
+	ctx->map_blocks_ret = 1;
+
 	/*
-	 * 4. Successful conversion via ext4_convert_inline_data():
-	 * destroys inline data, initializes extent tree.
+	 * 5. Successful conversion via ext4_convert_inline_data():
+	 * copies 80 bytes into folio 0, destroys inline data, initializes
+	 * extent tree.
 	 */
 	ret = ext4_convert_inline_data(inode);
 	KUNIT_EXPECT_EQ(test, ret, 0);
 	KUNIT_EXPECT_FALSE(test, ext4_has_inline_data(inode));
 	KUNIT_EXPECT_TRUE(test, ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS));
+	expect_converted_folio(test, inode, buf, sizeof(buf));
+
+	/*
+	 * 6. data=journal: the folio's buffer is journalled as data and
+	 * dirtied through ext4_handle_dirty_metadata().
+	 */
+	reset_inode_state(ctx, S_IFREG | 0644);
+	ret = create_inline_file(inode, buf, sizeof(buf));
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	truncate_inode_pages(&inode->i_data, 0);
+	ctx->journal_mode = EXT4_INODE_JOURNAL_DATA_MODE;
+	ctx->dirty_metadata_calls = 0;
+	ret = ext4_convert_inline_data(inode);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_FALSE(test, ext4_has_inline_data(inode));
+	KUNIT_EXPECT_GT(test, ctx->dirty_metadata_calls, 0);
+	expect_converted_folio(test, inode, buf, sizeof(buf));
+	ctx->journal_mode = EXT4_INODE_WRITEBACK_DATA_MODE;
+
+	/*
+	 * 7. The handle cannot be extended for the new extent once: the
+	 * conversion restores the inline data and is retried.
+	 */
+	reset_inode_state(ctx, S_IFREG | 0644);
+	ret = create_inline_file(inode, buf, sizeof(buf));
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	kunit_activate_static_stub(test, __ext4_journal_ensure_credits,
+				   stub_journal_ensure_credits);
+	ctx->ensure_credits_fail = 1;
+	ret = ext4_convert_inline_data(inode);
+	KUNIT_EXPECT_EQ(test, ctx->ensure_credits_fail, 0);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_FALSE(test, ext4_has_inline_data(inode));
+	expect_converted_folio(test, inode, buf, sizeof(buf));
 }
 
 /*
-- 
2.56.1

