Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798816260;
	b=e+H5oZxxgEuLmnc6i6JB3fUh9Hs1pTSYL9hEwqhKBYPoeE8nJBRb8sqCyrHPw2kO/rDJ
	 /u3JZQoyh/dpC43QE1QfFqgIC+Zy2ZMwDLmB2qQmvxevT86iOOVhYrlBHZuhEuYtjI9z1
	 erQKHtHwWqB6Reigi+/2JyysDEs4aHWFYeUzbjwB1q9qTky8H5TQGmhrRHYLGBRZHSsCv
	 0PpXQwtGM0aEkmxyZocJRzJA4B5DerYgBf3OSQ81aXlQJetUHGQi1JbLcXIES/BUN09Q/
	 LErxoFnzJqLjRkE+EXJQ7M0pCbovKyFqEBLLXKUbRl3VdZE6wFHZvDAwXo+5ppMepWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798816260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hptBAsZhugYGAVTEQtJyewKtK5GAHj3B63hcVwIQwEA=;
	b=uLZBG3ikrS6gaiGXDNuwBTmCFit/oIuSGV1CFQH2OvCzRkY3m1xXbOV+dmhcliqG4Mg8
	 ISH/dSiFjLqZNOOdD4IpOvtlNRYW5v+QHvc541AULPqHAtgSol4buN12kKOYmgssWvx1F
	 rE2Eedu8yvWTCHGyWGoUDVhZgXNLCB9spsuTkucgZspk80V7j9vfdMnnCOjXWW2LWc3E/
	 FXEpLmYFxWl+6uovfrVQPc4XgGFr+F4Ylw+t6r3/Gbanwm6l9dLJlT+9jSFteQgp6Y0jG
	 oVPIgmoqXPHf4+WCODgPu7Q7PE0Q0hogacrUqzokPlQTpTWIou41G2wv4Y+FCJHUgeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=Fxor4q1P;
	arc=none smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABD56606A31F
	for <linux-ext4@vger.kernel.org>; Fri,  1 Jan 2027 15:10:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABD56606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=Fxor4q1P
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c5c2755cafso6212401e87.1
        for <linux-ext4@vger.kernel.org>; Fri, 01 Jan 2027 07:10:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1798816258; x=1799421058; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hptBAsZhugYGAVTEQtJyewKtK5GAHj3B63hcVwIQwEA=;
        b=Fxor4q1PMRufTWMC/UQv/VTXMeJnw6qz2WJcZVM1MDRQIBB4NWKBnKjqlLiTVGG0rv
         0BdiDTXfGDfvNaZ6hNpL1JCyPXHpv9BxRNWZ0biVRIXeCH3rh08K/OpBOeH9yXo5GBgS
         I55zuIEY4AJN7AINJr6VLtRt9reYBFAbmPGnQs/a8JrAYiSrODImimDK4oCUVitcBMIl
         3NNYkvHuP7cLSylTxEcnYdkyf98WokTYkiLyQLlvRjPKB3aG4ukd26pKg2ksdfsGT78H
         7JLZtV7pmxWppObqpSOGqSCJQ/2E9630VQIR0CXCT1OQ3Grjfye2cyJE9lIEp3b3mOeQ
         IEfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798816258; x=1799421058;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hptBAsZhugYGAVTEQtJyewKtK5GAHj3B63hcVwIQwEA=;
        b=aJdQqeSwkNghQ+jmeXkcXgMZzSs2yd1VSbTnuy5p6SLiBiWPZ/FNvrnTF27tLxW0Wd
         dKTDWDfKqpbIzSfwFBT3Clx/fG0Ho+UuFQHmUrDPU26zyBFS0KhtGMA4vBCcHzreQkLh
         K+XGt3qzQ647Y6qh8ilQGDHPxzUtW8DF2/Qolrx46X70QdKrKbHNwyD/OTYzsyceiY88
         LpmV2BI3V9PPOAjlV3zRmx+Oz9OPWDkvG/5USyP5eN8FzVa8hVOVl5tso0LyhXsJhShV
         aOCw8LG+GdUYgA+U+huAaw9Bwl9s+Zqx5jN+hu7KfoyYfxjYppbejCdcmDj3WaZCbLrc
         yjUg==
X-Forwarded-Encrypted: i=1; AL+hErFRU0sWRf5uo/qViWvF9PDem/J7onqSnMy7Mipms72ngYi12kspmjNEhBuM/P14xmlhEoX38Z1DaeCw@vger.kernel.org
X-Gm-Message-State: AB4q+uGyPXcy33S5gBe09T+1rlYEhgaOolFm75x2YQt5FYNPwxBFDT79
	SD7vHIrEqs9Fyb/CFh2LllpPpgpH8zPLNM6uOXJHUhMrXimmEk8kC3WpEKUYzxicCtQ=
X-Gm-Gg: AZFdTZfNG/WuxFIb+52Lt2nCrLg+kWdq5/CgYKRFjl+/Zv++cU3rZq2gzkeICVtAKkj
	6ysnrBXMwxAWTBh4mWairO8eCInmmbfKiNhNwtG80DighQjIgtMdOqt2jnccD/yK1Pf8l4EMBZN
	QK2yeHSJVOJE0QfC+1tEucW+B+NdQ2J8nwa9vnulMNYULHLVCgouBC84C39ZvrWTWVRGaI0FUr6
	a0n3YOyZraq9CsEkCwnpnDDulv8m63+fIQGptBC2vGjCL2hP+5xuo1Gnu9belVmOYFcR5UtcB8Z
	347j2+mbGOnjY2aW9lYh8v0u3rCx8/1d+cNt2v6FvV7hWJtiPWChhibrieVcjdHT2h/9w6VFu4O
	gg4CYV/86c2Xf4PLYamzPh32CnC+MhHbGY+ZbUmCgUYhqvNHkf+6XqQhFhpOHEwTXLm/Q16BT0v
	rtMJn/sv9hAQLZy+n7lG1DL3O7Vtm5iXcpEclcYIVNK4Dq68S+/HL5iYiKAhsrYdw9zJEXahRWq
	zgLIpj0mrwomEBAUQ/6SOp2p5eSEGVYa+vYVJMVFjRXXaF0r196gNdcHYcN7X8+d54Z2LlKrEZY
	UXuJJH2QbwOa1wtS05GFJ1FKOImIWjesNCSm1m5/06O4b4VtdYEKxwPdDI0mlTyGaj8QQL7KN7R
	WwljyHw==
X-Received: by 2002:a05:6512:1310:b0:5c5:e925:c514 with SMTP id 2adb3069b0e04-5c5e925c687mr3815959e87.34.1798816257776;
        Fri, 01 Jan 2027 07:10:57 -0800 (PST)
Received: from fedora.sphynx-tuna.ts.net (nat-86g.starnet.cz. [109.164.54.86])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c78d485f23sm78842e87.8.2027.01.01.07.10.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:10:56 -0800 (PST)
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
Subject: [PATCH v4 8/9] ext4: test that inline data conversion retries on -EAGAIN
Date: Fri,  1 Jan 2027 16:10:31 +0100
Message-ID: <20270101151032.1913906-9-petr.vanek@e2b.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101151032.1913906-1-petr.vanek@e2b.dev>
References: <20270101151032.1913906-1-petr.vanek@e2b.dev>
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
index 679c83d96a90b..8b97c3c4d3af4 100644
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

