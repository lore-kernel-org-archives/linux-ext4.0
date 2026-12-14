Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253541;
	b=lBBqJ50oWaZ10CNMAL3Sg5VsRjLIYKF6CnJ3Mc39enhoqp2ClLQzRypBRimRU11atGFq
	 1n+StumUK2m2KTcgVa58nQ/5rzm00hxSNn1iMSVMvRquZFDx+TxUTHEQ2YN+fD6yh1NKD
	 cQpK+h/WsGv6NTUJtsUsX9abKIK1jADZtCb48DFYbfIKB4iayXDMFnWPxDdXXy8hvFf5C
	 cGdcIq6oB7TJDRqyylNKwkufFupHVfau0OKMoLBnADp1z9EnvD3g6YtowHKqMMPy8HFG0
	 wxuGJNzYK8ryrxOibTws5ACZMbSPAvj3lMh5Fhgcm+obKy4+Tym/9jJyG0BGjr4sFUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xyYmG/QFFcBC3VXGiV/GTD99E5VdM+EbDoD5ppnoNCA=;
	b=I/st325CgsP5cEddiz+V6j7YfjTNaE/5pGVjaSaAoi3fxcmc0Z5xpxPodE32xACuAQBA
	 RpWmnhSn0xdT4rAipcEP46dglhL2bwboebs2NzDcTl+4lcRgLnoPezW6RKsdG2F8fO/Px
	 4udK4Fa3RV1YISCkxTJVnvwA2tKYQdvyyOHh5+arv27oh2p7M+2IhYuatpY6csLHi+l7t
	 rKMVzwDB/OxEs7ihws7H8zhWCu3IQfZFEqfSKnsPwuxLPG+NeFTcfNWjuEhFFlEJXxuSj
	 Jc7v4ymOJAWwIHoWDoOnSW2rMsKvQ7G0uF0qcskr1tisTm73qRvl6/f+LIfYPxln3Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=ObIhVts+;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82772606A330
	for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 13:05:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82772606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=ObIhVts+
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so14603715e9.0
        for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 05:05:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1797253540; x=1797858340; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xyYmG/QFFcBC3VXGiV/GTD99E5VdM+EbDoD5ppnoNCA=;
        b=ObIhVts+7knj1qK3dd/vFflAsRlW9OIzJJemQ6vUlNZ0uckxCyfA0prh+kk9uGbt1f
         MkVADKUggq0AW3CcB5NcSYtp0kxUiqk2BIY6AScTDS1AjJ17NFyyH4jQW8z4qRQV5RvU
         DkK7CnGIcZoaQ/wkIQ6v3twq3d641GHnvopDszKGx6sDBMO51eXjy4H5Q/s45SxN0bos
         WLx9haxmlOqmpGaq4A12+085mKVnuDC086RJ6M8+cCVtjcxLHQDj5tc5Wug3Z+naiRes
         7N+TIAOqVf6jWSkZJaUYmFCWOSSlMogzuwSNuqGOXw7s0GbjtOmkKaeEjbtsdKQgiCuQ
         jsMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253540; x=1797858340;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xyYmG/QFFcBC3VXGiV/GTD99E5VdM+EbDoD5ppnoNCA=;
        b=NwqJuTCNYMt8kQiorOrKbSYEDeFZB0cuTLe59WaoN+EA2p5OxAktUO9hF/+pkfyHYl
         Bmg51DEmHDqTQnfnlwH6t1g/Pqc1c6NEx/Ny2qYrI539Rj7bk0J+P8OWW1M4qtgflX70
         ez8i2iPrc2eRmKWP+YLL5F0dzuvGaTW4LaR7OT7iVVnaDfx2SVluKSzOoPaE388OjvbQ
         OSAvWcVKGpH++/uQ/EJr3+uqG+g73EfHUzNakbIk8eEvVOqx5oAKjoo89C3u9ycVAA2s
         5utvx5c3BD15CFP83tF9j8RPgHek6+5vu9CbCQF1aCEBlo/oeIuPFhhtpwASoK7lF1xE
         Gs8w==
X-Forwarded-Encrypted: i=1; AL+hErE1iZSHkSLGuewGfRA/P4F08gW8lI7gqEp5npCfGj/R6dVgy2S7gz40QWdnkHN1B57rC/btYlo2/8QG@vger.kernel.org
X-Gm-Message-State: APuU4Z/rRA3/dlaw6KgkIsmIjpUt41jrflUSUkTB9C49h3Z+71/wH/Zq
	HRsEdQ+6vmijQVjur1F1wMbAPi9cHRs/TSq2v3x4r0Q4gCB/yNl+I73EngCix5cWv+Y=
X-Gm-Gg: AZFdTZca0dc/DIYDuPXGg5h+IsUsyWz2KyZxgVvPhE/qKoL8NPqreqBgsPx/hnMAwiC
	3FKX/chfGaCA/lAu35kwyl4By5/ApLErDydk6EPIzd3bejPxmCJpQYzRnnr3TmvOFtffMzv6943
	8VVCCwhZmQVogtvCpBB+MMPs9HJXDDuXDB6Rwr1+AZPUb3hwcdc8kStoyvNwhcfiC/Q/I28hUxe
	DJE8EMcGbSiUXUtPXY0OdSIV977ATfCckCnhejsBGoysJB5YDFO4pbLnZRnPErAwnB0IsmXT4Bl
	YwbnfGLzNrfAWHyYzH8aZSBQmcp4iCUh2C5lfVd2BtPmeLgrNskVoAytW5Q/jMKoLxGNsxF19Bj
	3VgmVr9eALRY/65clLJEksEVNbAVw1jLvDx6V/tjOfylEbmLUVrqp4hoqDzGCm3KSCDaq38DQIV
	LZWmbYyovo+M6X4U3SmSyX83HwiqscvMlSAZrSRgnYZE77MJehCGO9eHVaxVdKyjWRIxwCo33K6
	tzJQMa2MiNS9amVHmR+trmJ98fJYaK0LsBOx2vdV9fXOC5anVSy6QumfEmeVC8aFO4YDjfpdWoX
	uto/LEYu8zdEzIOWi20QfS21
X-Received: by 2002:a05:600c:800e:b0:4bc:67b9:d1f2 with SMTP id 5b1f17b1804b1-4bc67b9d3a0mr82829665e9.1.1797253539776;
        Mon, 14 Dec 2026 05:05:39 -0800 (PST)
Received: from fedora ([2001:1ae9:6617:a200:4752:c78a:bea5:1bc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd819962f1sm74423195e9.4.2026.12.14.05.05.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:05:39 -0800 (PST)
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
Subject: [PATCH v2 7/8] ext4: test that inline data conversion retries on -EAGAIN
Date: Mon, 14 Dec 2026 14:05:25 +0100
Message-ID: <20261214130526.1892040-8-petr.vanek@e2b.dev>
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

