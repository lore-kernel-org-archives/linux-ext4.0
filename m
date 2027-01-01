Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798816245;
	b=eJzMW9j4oAhEhbFvd+3HSw8fBvY99QLut/FrbUT9aBmkgKmy3fAa3HwAhVQtnH9xJuXk
	 1MoaVJQKgJ2n/a619ZLP1u8i0yFEncY60M0x/yqR50so43nTgsFRyHUT+llSfnKrAUliQ
	 +hA8KtAYGX429M00xlBj0+4rZfS59BmioD6ZuG34DmDGsmpqj/pGFAw68tTdcgFJ+wSfE
	 Om9WS7wJRxZuqFQWa/ekI5M7x3paZ74dvowpvNyWtUCyjLWhIHv4/2g5+tuZpQP2r2HZd
	 NNuoN+61M/gTzL/vx9OIcNGmlu/eGU0ZXgw97jp0AIfT9ZgHQhtQsoOvGAlTGAI06iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798816245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=DCnysfVcRTT0qyvdy+xZj6+fh65Tn/WpslZ8WTh0b5Q=;
	b=FYMsYDj8nAsfuEICnAc4JiUaHQypC6xGQF+AyrhhsQDW9h6ucC6T+o5rQwMViwJJBIEY
	 P7cc9DzKg1jGNOIeWR/xCZ8+7qkkKh4SXXVMAOedEZmLstiFC6s+eS3ggba9JATFJmpFA
	 Pe/LVVMArkdnkpTjPR+f0+S+3xUBe+E3yaafAeQSVbsfnEaefTNnNdLiszGp5z3nUsKQS
	 ljAWRSCRzKVcw0f0YtUx32m/GNBMMszX3Fj/epxox5W/XB5eg1X3oMK6rm82QzcEeiIeu
	 mhePfAhiJByqgSzUAHdlCYwi0vaSS0CbhPXyoLibmUfnL0Ckf+EhpbsNVuA8SLSBXyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=kSZOjTBG;
	arc=none smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65EDF606A684
	for <linux-ext4@vger.kernel.org>; Fri,  1 Jan 2027 15:10:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65EDF606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=kSZOjTBG
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3c3a4fd22deso68286911fa.3
        for <linux-ext4@vger.kernel.org>; Fri, 01 Jan 2027 07:10:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1798816243; x=1799421043; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DCnysfVcRTT0qyvdy+xZj6+fh65Tn/WpslZ8WTh0b5Q=;
        b=kSZOjTBGoWPbgog41AM77dnrNa2O6cbGLZY7sh3oGxclYyk1Elsa0XSCGeO9/vasUZ
         aL0vzs2dOVFaWfSjX8EgMi9vfYJB16ha4eiyrbsxwXIDojxxZX9IJt2PKq9x9ajqiQGv
         9MrmzDeo6p6io3tqLEDcJJ92G/SavK6aZPkm3zbF9XvrOJL95GpzGDvE5Qw8yOxOOeJ5
         jgyugIWRFd+qHoY7CuQWLVZI61bco3+bY5RoyojHGftgmEzb9fzKgdcz7BblOkHW3AzP
         owIhIBizLWJaHnQopgAiVRRh0zeO9BB+XzlQnpDffkfJIBjNu5ve5kej1RyrTEKuHPF/
         Il4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798816243; x=1799421043;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DCnysfVcRTT0qyvdy+xZj6+fh65Tn/WpslZ8WTh0b5Q=;
        b=2JBTWI+PBwWD2T6YC5FtbKv3FRlUSOwoqMZxxjR7DroDyDiU3dlktuGk21gQNMB/Fb
         +VkX7BTc5ZXPYPpZ7O7UTWVuUkakI+ufHM1lthQC2utSU7rr2QZCsBRpE0ssAw1aU28F
         xexnfUSQfSF3U1U8qYrReSO4tf8JLj2x7yS0e39cNqz0E6rweKYnw0EExN2lPwF6NUSA
         Kkscru+k85sjeANNu0mMvJxY4lMsfWSdmvNeA+FPPN+Hz9P60QsiTBSlOoPrSkqhXoL1
         JbzAjowosvRuRcBkcU1geoFjviKWjDlodB1HhaEJ5Fj4QmCwPt3LJgSLqgz1yHkgJWD3
         J3SQ==
X-Forwarded-Encrypted: i=1; AL+hErFDQd+4kY08+qOfNJzvhsP8dDP9+V9De59F/SgaXSfTls0rjXX+NjnTDP0enUq6rd1vja5DeWOkcvuU@vger.kernel.org
X-Gm-Message-State: AB4q+uGntNRgQoZGC71B2HdCJA514p4z6IdlVEMzE4ecv+DyNXoXH1vw
	6kMpFwnOBBUiDsquKK0nG+RcDIh6UjcuFLqrqNpfXLA3diG/cDrLoI1iBxCdie3p+3Y=
X-Gm-Gg: AZFdTZcG5jqwo+wcUapbeLCcfTD+NtYMcUAB/XY3GSeLi5ndmWdmHT46mV/qtPXWTaQ
	/ic6RsIIPM5UqfYwa4/nede0P96ONqY+B1SwqMqPXinXyF81Iy3LffoBSLAO+4Ti5ljs6UUwbqw
	R4Zd7v5OzgD/1neLMUU/9d/vIDRLXN2BgFHXYZUfAOpdEAlEyCyLoQkFoC5rLo8F/Of3UUfjHdH
	s1HSH0C57n0Bgkt2M+HQSj7nl5p7rOJORb9sbt3QVhpbZy4trFfzCYREAb0x5PCk3At7XdXWL6z
	s1KtxL25Ty8CQbgVArH1ZmwipZnc1Wdcas7UWmSLDOni09KZUBBOLqagy7Bvq0sXf9cwO9qI1qN
	38XHLTRp7nDaqNKNHob9b12y5HxznWM2YtJEXbDFp7KEBRJJgX0zTO14Vro/9MR4hOBUa0zTe7/
	bHoQdrgawcC18xibBB/WlMglhUP/6KL2ZmWbZ2ccPBM+sronU36JxzePHXL28RqZW1mgfWREmXO
	qQZBLY50pzoT+HqWRExz3bE39iKBODA8WgGRNQ7Ofpm9IItY8CcpxOPr38yPY2f4326vjgyFqQX
	wSkIcJeBB8Scu17tlYrd8/WE6mwO3UQtDwNQo/WQ9kGicaTTh/bu9/u3J0mG8xg4UXNf5ow2OOT
	CZ57QRNTFdaYERs5cW41dFw1sRFQ=
X-Received: by 2002:a05:6512:3c9b:b0:5c5:d0db:f1f6 with SMTP id 2adb3069b0e04-5c5d0dbf4f7mr4609580e87.60.1798816243464;
        Fri, 01 Jan 2027 07:10:43 -0800 (PST)
Received: from fedora.sphynx-tuna.ts.net (nat-86g.starnet.cz. [109.164.54.86])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c78d485f23sm78842e87.8.2027.01.01.07.10.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:10:43 -0800 (PST)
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
Subject: [PATCH v4 2/9] ext4: drop KUnit checks tied to how inline data conversion fails
Date: Fri,  1 Jan 2027 16:10:25 +0100
Message-ID: <20270101151032.1913906-3-petr.vanek@e2b.dev>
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

Two KUnit tests check details of how inline data is converted that the
next patches change:

 - test_convert_inline_data_and_rollback() checks that a regular file's
   inline data is written into the block device's buffer for the new
   block, and that failures to get or dirty that buffer restore the
   inline data.  Regular files will be converted through the page
   cache, where there is no such buffer.
 - test_write_triggers_inline_to_extent_conversion() checks that the
   inline data is gone after ext4_convert_inline_data_to_extent() fails
   with -ENOSPC.  It will be restored instead.

Drop those checks, and keep the ones that hold either way: the
conversion clears the inline data and sets the extents flag, errors are
propagated, no orphan is left behind, and an ext4_map_blocks() failure
in ext4_convert_inline_data() restores the inline data.

Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Petr Vaněk <petr.vanek@e2b.dev>
---
 fs/ext4/inline-test.c | 41 +++--------------------------------------
 1 file changed, 3 insertions(+), 38 deletions(-)

diff --git a/fs/ext4/inline-test.c b/fs/ext4/inline-test.c
index b3d7c51ad216b..6566617f5ef76 100644
--- a/fs/ext4/inline-test.c
+++ b/fs/ext4/inline-test.c
@@ -1149,7 +1149,6 @@ static void test_convert_inline_data_and_rollback(struct kunit *test)
 	ret = ext4_convert_inline_data(inode);
 	KUNIT_EXPECT_EQ(test, ret, 0);
 	KUNIT_EXPECT_FALSE(test, ext4_has_inline_data(inode));
-	KUNIT_EXPECT_MEMEQ(test, ctx->data_block_buf, buf, sizeof(buf));
 
 	/*
 	 * 3. Error rollback when ext4_map_blocks fails (-ENOSPC):
@@ -1171,46 +1170,13 @@ static void test_convert_inline_data_and_rollback(struct kunit *test)
 	ctx->map_blocks_ret = 1;
 
 	/*
-	 * 4. Error rollback when ext4_map_blocks returns unmapped block -> -EIO
+	 * 4. Successful conversion via ext4_convert_inline_data():
+	 * destroys inline data, initializes extent tree.
 	 */
-	ctx->map_flags = 0;
-	ret = ext4_convert_inline_data(inode);
-	KUNIT_EXPECT_EQ(test, ret, -EIO);
-	KUNIT_EXPECT_TRUE(test, ext4_has_inline_data(inode));
-	ctx->map_flags = EXT4_MAP_MAPPED;
-
-	/*
-	 * 5. Error rollback when ext4_inline_getblk returns NULL -> -ENOMEM
-	 */
-	ctx->getblk_fail = true;
-	ret = ext4_convert_inline_data(inode);
-	KUNIT_EXPECT_EQ(test, ret, -ENOMEM);
-	KUNIT_EXPECT_TRUE(test, ext4_has_inline_data(inode));
-	ctx->getblk_fail = false;
-
-	/*
-	 * 6. Error rollback when ext4_handle_dirty_metadata fails on data_bh
-	 */
-	ctx->dirty_metadata_err = -EIO;
-	ctx->dirty_metadata_fail_on_call = 1;
-	ctx->dirty_metadata_calls = 0;
-	ret = ext4_convert_inline_data(inode);
-	KUNIT_EXPECT_EQ(test, ret, -EIO);
-	KUNIT_EXPECT_TRUE(test, ext4_has_inline_data(inode));
-	ctx->dirty_metadata_err = 0;
-	ctx->dirty_metadata_fail_on_call = 0;
-
-	/*
-	 * 7. Successful conversion via ext4_convert_inline_data():
-	 * copies 80 bytes into data_bh, destroys inline data, initializes
-	 * extent tree.
-	 */
-	memset(ctx->data_block_buf, 0, sizeof(ctx->data_block_buf));
 	ret = ext4_convert_inline_data(inode);
 	KUNIT_EXPECT_EQ(test, ret, 0);
 	KUNIT_EXPECT_FALSE(test, ext4_has_inline_data(inode));
 	KUNIT_EXPECT_TRUE(test, ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS));
-	KUNIT_EXPECT_MEMEQ(test, ctx->data_block_buf, buf, sizeof(buf));
 }
 
 static void test_write_triggers_inline_to_extent_conversion(struct kunit *test)
@@ -1284,7 +1250,7 @@ static void test_write_triggers_inline_to_extent_conversion(struct kunit *test)
 	/*
 	 * 3. Error paths in ext4_convert_inline_data_to_extent when
 	 * ext4_get_block fails during ext4_block_write_begin (-EIO and -ENOSPC):
-	 * cleans up orphan and propagates error.
+	 * propagates the error and leaves no orphan.
 	 */
 	reset_inode_state(ctx, S_IFREG | 0644);
 	ret = create_inline_file(inode, buf, sizeof(buf));
@@ -1311,7 +1277,6 @@ static void test_write_triggers_inline_to_extent_conversion(struct kunit *test)
 					    &folio);
 	inode_unlock(inode);
 	KUNIT_EXPECT_EQ(test, ret, -ENOSPC);
-	KUNIT_EXPECT_FALSE(test, ext4_has_inline_data(inode));
 	KUNIT_EXPECT_TRUE(test, list_empty(&ctx->ei.i_orphan));
 	ctx->map_blocks_ret = 1;
 
-- 
2.56.1

