Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928159;
	b=5INtfJRxKHVMD+jvmhqcyIp4xb5GL41+C/NvyDDnNMUUArjz1hM03lO4whBJWrod+qQg
	 E5DYvjPaKn3I8bPaXcJqZtxuvhtBLC3u/ikDb+cOL6nE2msERmpStmcuINKtwqkW7ALtr
	 ap5b0l92IX7nD+GF0WzzC8heDsCrumHetUc0oe4qHojkjwCzOiq4MLGxRehOsd/++SIlm
	 HikfDITftHv3m599qvKOh2o6ZHjE+ExvC2btC81Z2tn9hZxu7GoS6OTOWDdECsuLV/Fka
	 xnUbuo74D/lyFyYcJDct3G+apfpkEsbk24oBqQxv5Q1oDkLflZxdMl52hxD+M3hseTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xyYmG/QFFcBC3VXGiV/GTD99E5VdM+EbDoD5ppnoNCA=;
	b=aRisLDkdPlyHBWWIIfskPfAdl+ZhYz7FI2WOHPl/l0xI/ev4Yf6ZIavO9jJQ6fKx83jW
	 rsLl637E7p2kTh7yAruBTTCUULhSUzKxL5+JE0QuPscl860oFi6ee/IBd651LdSHyYCkj
	 H6fFTsMpAbVcNgIIIAN/R39djfto6DdiaFp9Ky6UO8I5UYuPwMsJphUZ6epnaKIzPktmH
	 YrmKcFGd1bXGo7Dosl+7tnnd3LtumsrURNUksvji7tFu8wgH5y0/ND/PfKHsdWljpGFBX
	 o03sYkOCVxcSqBWlJodRGOjXpc3UHjlWEnkQWS49Qe1TRyof+YK9Em6Rb/aZImXswzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=N8u+G8jO;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EA75606A683
	for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 08:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EA75606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=N8u+G8jO
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso3689495e9.3
        for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 00:29:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1797928157; x=1798532957; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xyYmG/QFFcBC3VXGiV/GTD99E5VdM+EbDoD5ppnoNCA=;
        b=N8u+G8jOOFPHV32NbkTfeVauZgqeNKRjYbUc+AWi/kJm+xIqFmZ7hVGOv9xDgpJXLk
         GXnUxnkBZiqMAyuDaGGR+vX+kE7NodNCY1xTO9kujBDoJxCjLumRPBVvD7DWjY/Kh43x
         SxmFLctmjZj5FYu/7q9q5g5gy7uxYiq/iMLlv0AyMSfrXt2vOBThyw4+MTSPGdDbyrrU
         rTGStzAWtMAmlKX2zv7CJ2bL8ehFjL72kEOfoxoC/1Sglc3AbMtGYrDDzxYNJD/TNKMr
         0UAfZm/kQ5LHqfV10O8DnrkDh8duUrzQzMNPzM6xHl4UV3JnA1egrUEUJClzv2rioGYy
         K7cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797928157; x=1798532957;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xyYmG/QFFcBC3VXGiV/GTD99E5VdM+EbDoD5ppnoNCA=;
        b=BXMDltoWdKqLe8G8m+IidVCcZJEIqkyml7iQ3qizgJ0qtZJHhihg2HtegnZKMilfNj
         BcRFOGuDgansv6AC7c6DypYM7Vx86y4SjyX2BU0dPg52VZ1+D4YgVeAcCwTUWsB+w55y
         /4AJblhUSxivYtyQsX1MuuLET7SrWXZbbBRey+iiwM/U5v+ZiUhvmeG/buX/E3tIYn/o
         zTbeVcfGBEELGw314GmvwqMwoR3JVkj42t6i5fGIeDz3rpzEAfmDzN+D5HL4Dl7L37WE
         2R/rO1Ky06V6yeDAUeNp37q7svvW5f3u94fWoohrTLA1HBTnuZOtou2mwbKvikuEkDuX
         xmvA==
X-Forwarded-Encrypted: i=1; AL+hErGoov8T+QfEVvM5+UjIJK+b6i4nBa5NGfY9Dse2HbMDlO83mKIl/UKZyboHYkvfy37mvDTNpNQ961AS@vger.kernel.org
X-Gm-Message-State: AB4q+uG45cxu4q+g5dE22N4qjwU+e9JsaOe4tnAvYI+z5txde+SHQbva
	UXg7X3Vp+tWHx6baWYq8cny+l7lSNWSjHyiX8iWSS+lQwaRbENGXgCEf6hpGmwd19X4=
X-Gm-Gg: AZFdTZffhXebFKsR7ndH+7GUbm3MvwzEiecfXBrc4ie91my141bJLGJ14L1YRL8z8Mj
	jiZ9P706VqcehHeqBc7bCECnhtb3M45QNNRCKmgsgJlakahaOBcrgQh8Y2sFW8CvfOHw5VNvJ5T
	jdWl7WZWDNJhIVoA2B32E+HeUaUdsTPpPrUjk1rCcrpT1eZb5MM3ogp4WsEzbOiSJhHat1pQWx3
	ONZf3ofz3Z2OLS3yBkrCvrPi5iNGy4nCfPnWQ7NuknyE/rjs1BxihMpNwmG9MyIn4GftdzDlE1k
	yJGzPnjpvmc6Ef8suEdQwIURnMDtGIDmsAUkZhgbvqgDLh2WecXt/9z9k1JfhbAq8czH/lFRihG
	WXGpDi2xgZirpHIyXmudgOdv9UJ8hbFcuq+FuKxz6ECgTzyisObRElfbE1FRboLfU4LkQMBHkQp
	TQCSTB4TIo2e+QdJAcEf2MYf/ebPwYSUZ+RilbazCCmAe82pKy4x5htPfaHa4WaVAZmvUqLLBJ2
	0veq513LLZK7OuiS2z8x3qH0wGFkhXIR71FmllmrEIb6hHWolQOOi7oo6akoiqrcEDj3uQDfrSG
	vUNP4ErnlYpF6kq/zAxbpk/M2/UdL14xqHjByM3yyZJGhAziLXyomY3Pmq//BV+bqie6YA==
X-Received: by 2002:a05:600c:a47:b0:4bd:c30a:8d4b with SMTP id 5b1f17b1804b1-4bdcf8e4c44mr23043105e9.33.1797928156984;
        Tue, 22 Dec 2026 00:29:16 -0800 (PST)
Received: from fedora.sphynx-tuna.ts.net ([2a02:8308:397:e200:f9e9:8bad:f8cc:87a3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm23186865f8f.57.2026.12.22.00.29.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:29:16 -0800 (PST)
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
	Lingxing Guo <lingxing.guo@linux.dev>,
	linux-ext4@vger.kernel.org,
	=?UTF-8?q?Petr=20Van=C4=9Bk?= <petr.vanek@e2b.dev>
Subject: [PATCH v3 7/8] ext4: test that inline data conversion retries on -EAGAIN
Date: Tue, 22 Dec 2026 09:28:56 +0100
Message-ID: <20261222082857.734341-8-petr.vanek@e2b.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222082857.734341-1-petr.vanek@e2b.dev>
References: <20261222082857.734341-1-petr.vanek@e2b.dev>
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

Make the first extension of the handle fail, as if the running
transaction was full, during a buffered write that converts inline
data.  Check that the conversion is retried and that block 0 ends up
mapped and dirty in folio 0 with the inline data.

Signed-off-by: Petr Vaněk <petr.vanek@e2b.dev>
---
 fs/ext4/inline-test.c | 73 +++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)

diff --git a/fs/ext4/inline-test.c b/fs/ext4/inline-test.c
index 679c83d96a90..8b97c3c4d3af 100644
--- a/fs/ext4/inline-test.c
+++ b/fs/ext4/inline-test.c
@@ -63,6 +63,7 @@ struct inline_test_ctx {
 	int dirty_metadata_calls;
 	int da_get_block_prep_err;
 	int journal_mode;
+	int ensure_credits_fail;
 };
 
 static struct inline_test_ctx *t_ctx;
@@ -176,6 +177,17 @@ static int stub_inode_journal_mode(struct inode *inode)
 	return t_ctx->journal_mode;
 }
 
+/* Fail the next ensure_credits_fail extensions as if the journal was full. */
+static int stub_journal_ensure_credits(handle_t *handle, int check_cred,
+				       int extend_cred, int revoke_cred)
+{
+	if (t_ctx->ensure_credits_fail > 0) {
+		t_ctx->ensure_credits_fail--;
+		return 1;
+	}
+	return 0;
+}
+
 /* --- Helpers --- */
 
 static void *raw_inline_i_block(struct inline_test_ctx *ctx)
@@ -1122,6 +1134,35 @@ static void test_inline_data_truncate(struct kunit *test)
  * =========================================================================
  */
 
+/*
+ * Check that a regular file's inline data was moved into folio 0, dirty and
+ * mapped to the new block, so that writeback writes it out.
+ */
+static void expect_converted_folio(struct kunit *test, struct inode *inode,
+				   const void *buf, size_t len)
+{
+	struct buffer_head *bh;
+	struct folio *folio;
+	void *kaddr;
+
+	folio = filemap_lock_folio(inode->i_mapping, 0);
+	KUNIT_ASSERT_FALSE(test, IS_ERR(folio));
+	KUNIT_EXPECT_TRUE(test, folio_test_uptodate(folio));
+	KUNIT_EXPECT_TRUE(test, folio_test_dirty(folio));
+	bh = folio_buffers(folio);
+	KUNIT_EXPECT_NOT_NULL(test, bh);
+	if (bh) {
+		KUNIT_EXPECT_TRUE(test, buffer_mapped(bh));
+		KUNIT_EXPECT_TRUE(test, buffer_dirty(bh));
+		KUNIT_EXPECT_EQ(test, bh->b_blocknr, (sector_t)TEST_PBLK);
+	}
+	kaddr = kmap_local_folio(folio, 0);
+	KUNIT_EXPECT_MEMEQ(test, kaddr, buf, len);
+	kunmap_local(kaddr);
+	folio_unlock(folio);
+	folio_put(folio);
+}
+
 static void test_convert_inline_data_and_rollback(struct kunit *test)
 {
 	struct inline_test_ctx *ctx = test->priv;
@@ -1179,6 +1220,37 @@ static void test_convert_inline_data_and_rollback(struct kunit *test)
 	KUNIT_EXPECT_TRUE(test, ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS));
 }
 
+/*
+ * A buffered write that converts inline data must retry when the handle
+ * cannot be extended for the new extent, as ext4_write_begin() does, and
+ * still map and dirty block 0 with the inline data.
+ */
+static void test_write_conversion_retries_eagain(struct kunit *test)
+{
+	struct inline_test_ctx *ctx = test->priv;
+	struct inode *inode = &ctx->ei.vfs_inode;
+	struct folio *folio = NULL;
+	char buf[50];
+	int ret;
+
+	memset(buf, 'K', sizeof(buf));
+	ret = create_inline_file(inode, buf, sizeof(buf));
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	kunit_activate_static_stub(test, __ext4_journal_ensure_credits,
+				   stub_journal_ensure_credits);
+	ctx->ensure_credits_fail = 1;
+
+	inode_lock(inode);
+	ret = ext4_try_to_write_inline_data(&inode->i_data, inode, 0, 200,
+					    &folio);
+	inode_unlock(inode);
+	KUNIT_EXPECT_EQ(test, ctx->ensure_credits_fail, 0);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_FALSE(test, ext4_has_inline_data(inode));
+	expect_converted_folio(test, inode, buf, sizeof(buf));
+}
+
 static void test_write_triggers_inline_to_extent_conversion(struct kunit *test)
 {
 	struct inline_test_ctx *ctx = test->priv;
@@ -1817,6 +1889,7 @@ static struct kunit_case ext4_inline_test_cases[] = {
 	KUNIT_CASE(test_inline_data_truncate),
 	KUNIT_CASE(test_convert_inline_data_and_rollback),
 	KUNIT_CASE(test_write_triggers_inline_to_extent_conversion),
+	KUNIT_CASE(test_write_conversion_retries_eagain),
 	KUNIT_CASE(test_update_final_de),
 	KUNIT_CASE(test_inline_dir_lifecycle_and_operations),
 	KUNIT_CASE(test_inline_dir_conversion_and_corruptions),
-- 
2.56.1

