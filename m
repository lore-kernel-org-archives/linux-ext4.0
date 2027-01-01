Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798816262;
	b=X+abUi9oGpxok7mklChOt6ltJ1J4fFE57Wn1P350MgAa17FII6aMeiJFoKRlSjO9RLgq
	 BhJTQediQqNh5iTyEm938QAGsvwnqXfama7nn8ZtdNSgRpUo27nBHqMbAzYE+qruY/jTV
	 UHWPY5QNq8N6leODbqdPiUQmdBNN6LeSagruuRgokvNXNVZJTOkzbQOOddWSIrnEWdv3Q
	 i5mTDaDeHLvgFGDTttiAbHOwrIcvXFK+SLEOtfIADvvT900QqiklZivaB/2UELOlV8i9T
	 K9brKFSZ7lzk5+6KcGm0oH8Pr+oUJPjT31Thzpf20Q7HfZluOOpYBQnwpTNnzyo1Dlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798816262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=O4JPaibK/Mp0XyOTLI+M0xGkF9cC1Iy8Va7wHJOqbxs=;
	b=lKjFWhWUq1esTG6HLpng1s+DPk4TR8jhnqIh+oS8aiOv7b7tgWlZ8mVag1PWc9x+EFa9
	 uELa0r9fE39M/X0gArGT379dJNK6gi2pKwbfOGF/dWBw+QlDWolUC+3j4HlNbDADtfUp1
	 SemDRiRTqz/qPna5Ybp8Jl1D7q9UEObxi1VqZhFnCzvFcZN7iuYx9+oChCyyi8OhBxBxa
	 CbFm+cAUTIYkaF6IykSHZrVkaL7W/6jCVQ7lO5gDlXnbdkiOhQygc6+oZsTdJ0/D8YIyX
	 nWIeOTGst9JN1zd4oId7jVOj74isz+ULK18VHA4m96zRc6rtLAL16d6npk+Wn/WddVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=i4xOxKDC;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44446606A31F
	for <linux-ext4@vger.kernel.org>; Fri,  1 Jan 2027 15:11:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44446606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=i4xOxKDC
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c74124660bso2965296e87.0
        for <linux-ext4@vger.kernel.org>; Fri, 01 Jan 2027 07:11:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1798816260; x=1799421060; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O4JPaibK/Mp0XyOTLI+M0xGkF9cC1Iy8Va7wHJOqbxs=;
        b=i4xOxKDCMa3rwVn+XgbYB2ixwXcze5uTbPjXzd745TkBWCrckD6jlukkgFYRWi9I63
         Jwjrk6y8lgx4E+TouPf0a0XGBQfG0jkmGppdNVEdx//cSwsDu6nP/HooERj78JMYwcCo
         rkSKPXwIgSw7Rf6DO7RGr7gaJ2BbPraOJSB+viZquwC72QAUGM6n8Rq5XX3U5+42IXK2
         JZPxwaYcMVbHKLOhT6ROSsYl+TLQnQEeAbTie920u2KYnKlJeprAVHFQbk6DsFQU/agY
         FZKGkG1/oJhjHNRK7ZL+9MaS2eTKrJRPW7Dp9Ar4LGd0VsxJwopNTMYVqZtxXFh+eYU8
         ZshA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798816260; x=1799421060;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O4JPaibK/Mp0XyOTLI+M0xGkF9cC1Iy8Va7wHJOqbxs=;
        b=JvU3BbKX8Bs581PdVPiDoXwZBduFlS5MIMZ7yIfzgrs0GZWm1neeE+1W+ypgAzKjmy
         vw/hrijMudXeHgNtv6R3IyG+FjoKdPSsiuajfgBo4DUkO/sLJRF/vdgDbY2DJMy04YVX
         1STfdD+t3inHuLDqll6yf70pCGAMtlIrf+O6hPp2GLDVR6nukFqOoF2qswBINc9A9/pO
         YAzhmZYwzIM55jIfiFdtq4Hcg+0bQHlyIce+14lSnR4AD0D6aFdx22/HMpWiBn0Ez7py
         CIPTeUdegjp9WlhVH8Qp0S+/n4Ll8wWrXbLXuevcNtXKXik4lnlKcU94wPSoPUcstaEJ
         KyTQ==
X-Forwarded-Encrypted: i=1; AL+hErHJy4567hJHiBKZ9wOoowvjVqtcBEb2YNviVtQ4sKux+1wEbuoXKW4OS0YM2eExSya9BTiwZZetN9P7@vger.kernel.org
X-Gm-Message-State: AB4q+uG04MOEHpM3Zsw/BNEjvdAVcu2stgY535yFD846OAHdaqq56k00
	Lh7mJ4nGhN9H2dcc4mu9K8lTP901MmS8GhusxTOt/7O2OeVwqc9sCTRMI3LYDRRp6tXjQeN8KlV
	C346YE4U=
X-Gm-Gg: AZFdTZf6NShbaDa1UOftJmJadt9OPQiXhMMC+X9EYhzYO+CxlUtx8xFLqJjJ7x/T2Ss
	7EBti/ft4pi9q9hcYliaaGZd4Dx0izrxdPVeztizGPQ7s7nksg9rMYhwl3MxldkkgOcq4NdnY6N
	56RkyoQNVVYHi+kOzyRmst3/QZamD8HC0LoqtstK2s4TLUkXzqBchorsXnAdGlDsrrEefwnsV+M
	V2aaSweurfe1IpL9y9EHrfcPBu5pc/cjW3BaWy++B08aalfQ/EAOdMQrRGpC2vF1FU3ocTnqROI
	fvsiKFD/KQgcWAbirP6I7T0McR9THbL3nKGfqTXhER3JbTuR5gXa5VVBy7TJ7RqEmEbo3Kpov+Q
	yZ3VbWkC2fb3UaTHuCflet/5StNIdwZmfDftlLZPOyDX+IPHrXmQ8qmDcC4bBWNv61FQ8I+JJ4E
	ckX2ug88C8lzP928d+NLaGBcKe7Mb91ga2T2RC+dKIIQPOOK6b6QcRjNwKAkcrq68QIbfkd2dNM
	8KVpfnaIqJyehkKsqEp2OS0QWJN5QwJGzVdkhPUy5+HkKMdRUqNKsuW6aSAtL5v8D7TcplthARR
	UgTZL73D+TloUOnSKLDNCmlO3DLcezkA/19SqbfhYb+yHjYCChLs910Da+CAaM+ZvMK9tLiS9s2
	oKK/iGA==
X-Received: by 2002:a05:6512:33cd:b0:5c5:9fcc:ac65 with SMTP id 2adb3069b0e04-5c59fccaddamr5779808e87.43.1798816260413;
        Fri, 01 Jan 2027 07:11:00 -0800 (PST)
Received: from fedora.sphynx-tuna.ts.net (nat-86g.starnet.cz. [109.164.54.86])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c78d485f23sm78842e87.8.2027.01.01.07.10.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:10:59 -0800 (PST)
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
Subject: [PATCH v4 9/9] ext4: test inline data conversion through the page cache
Date: Fri,  1 Jan 2027 16:10:32 +0100
Message-ID: <20270101151032.1913906-10-petr.vanek@e2b.dev>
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
 - drops the inline data of an empty file without mapping a block.

Signed-off-by: Petr Vaněk <petr.vanek@e2b.dev>
---
 fs/ext4/inline-test.c | 71 +++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 69 insertions(+), 2 deletions(-)

diff --git a/fs/ext4/inline-test.c b/fs/ext4/inline-test.c
index 8b97c3c4d3af4..3230d0b11f6c6 100644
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
@@ -1210,14 +1217,74 @@ static void test_convert_inline_data_and_rollback(struct kunit *test)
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
+
+	/*
+	 * 8. An empty file has nothing to copy: the conversion drops the
+	 * inline data without mapping a block, so a failing
+	 * ext4_map_blocks() is never reached.
+	 */
+	reset_inode_state(ctx, S_IFREG | 0644);
+	ret = create_inline_file(inode, NULL, 0);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	KUNIT_ASSERT_TRUE(test, ext4_has_inline_data(inode));
+	ctx->map_blocks_ret = -EIO;
+	ret = ext4_convert_inline_data(inode);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_FALSE(test, ext4_has_inline_data(inode));
+	KUNIT_EXPECT_TRUE(test, ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS));
+	ctx->map_blocks_ret = 1;
 }
 
 /*
-- 
2.56.1

