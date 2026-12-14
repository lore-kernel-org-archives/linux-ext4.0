Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253537;
	b=yXesvnfkhlLWg3Gr0xJrOH0XRpv0eLoi4PE5BT7hpVBo0rUVP2f1m3dLnpUSW7PaCXXk
	 sAaV76xcn4oN8NFwmjnW/ra2ufC+arK0LGRDA674kpGPi368fyZMqCc5Ejw3VPrhHsa/L
	 JBQgcAJ1lifBcNvL4ixZaBeT6+qAc8NFCkmDKLLObF13WQbH1E2keHXs7mRUK/5R2QxPo
	 AkRjQVDgBlJcrTDzualiGQyMvZWjihcD7G3knVaYipAmLkAU3dL4F9iaPDB04x8hGjeJ1
	 jRAwJoLBEH72jU+QGpWtMwbIgl3uJixuKa3FMFpE4+b/plIJqWA2csExUCRl4TXrJrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=q3eTU0wBHJi0JGabYYN8b6HaM7FyXkffSE7s6WpfKZk=;
	b=iLRQGaVMEfuqYkzCVs/1iZHrRR3l4BYqZAzyJ9o/6kwY/zRnqTm6sDPAyyzNhIqpcLE6
	 4nfJUcIvb8fV0WyKCXF/6KVSb6f3ywmpeS+Dwhg0egqONVARgqa8kNuNU4WWRCYvpEHub
	 DEnxyDVnMrwnDjZMEIC7jKMOlCiljK0NoG5Z13Xyils8KmthzTHLUXEQZEq3EveI/OWJ6
	 mjz6r8IfgqAoPFPUxrTRREWfbGZfdocnTUsB1WzVbx6gs1LcniCtfyL68xHMDxKVjldFj
	 USmHmoYJwQvZWkrY2Nv1O/IqwzxI+9WQu/BywESKd3yogcDFZYpVf1p9imnpYU55sTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=PFyXr3m+;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26A94606A327
	for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 13:05:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26A94606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=PFyXr3m+
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so21006285e9.2
        for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 05:05:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1797253535; x=1797858335; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q3eTU0wBHJi0JGabYYN8b6HaM7FyXkffSE7s6WpfKZk=;
        b=PFyXr3m+jVW2TStoG5kpNW/zJL1pUB7r9+nrd1SEaCssWi4d1Xnuaz3o5GHNoutZHQ
         7kkik0ZbBAc5uvlcWG8fcUSMqIchFjedjnvZd5hLofEzfbMWNy5yE/KJt/EwFUygrAIQ
         +XauzD2bvM2fTtE+FC1Sk08C1Tkem9u6LMAUZoIAiio6n9LRFLQ5Z6Si8zfGOZA1td8x
         qOwe+gtJwtGTo/sIVAVOb2tEEzi5OCdWsIyoB4JFhcNEQg5eKdzm1zh7R3XH+q+qbuxK
         cYX1tiVJo8Tg9OdEhFIPh21HGa0vKcjx8la84QhLtNWZ+2Oii2Z0ZXqmAu5bi0ULl4WH
         ZEBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253535; x=1797858335;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q3eTU0wBHJi0JGabYYN8b6HaM7FyXkffSE7s6WpfKZk=;
        b=CwXzOAtYUVz4OE5BQ4is9PZQ01I+2s91HyV1YdmcN9TrrGCDoEvm4Mtu5o1HXCgTwy
         IZsuruCoTSQXU7u8s1hVFdTwO8A0stU2aN1WtMGowU116smu+BiG4QB1fXptdpwJuerQ
         +uEY4DRmNtFs6UeC6JoyAhBUPD9PSw14X8NaAd6deWuSG5HDFnPcoKNWlAIKMi2SA0Lm
         +mWBkTuQfqrP76wM+62EiE8aebv0dq4IETWsWkrzzPh68s5uttMy3egI8XCJSZwWHeLh
         bsA2ryP54g5X1vRzJ7y1lg6wUDttpFTpqL3oLDn/faE8RjSRuu12ydb4f993AfUFJ8Ti
         CLeQ==
X-Forwarded-Encrypted: i=1; AL+hErFxRqk2JryRYpFzSFFjs6zStIhsceu1GaQGnO9OoBpw+TmROjjrsBw0dVHQaDZ2gCX+D4N6sAkcF2yz@vger.kernel.org
X-Gm-Message-State: APuU4Z9QcoyImKHRpfcJ3xmVphVEw3Z+6eWcMnf5CvCkjkc0Zi1B9zK1
	jeVvpTKCsGCe4cDgIxV7i3rqSe7iPomv0NmnN5IZwFfMC6wx+YOTyZL6f1JXWETHGIc=
X-Gm-Gg: AZFdTZc8nM14oGVYVpoYGxT06nB17hKXc1oyJB0Cujzprg1p2z9uzAjaxwfZ1firNz4
	JnLhMlq/uloZS4hiqLa+FxZKyibO7IexaRZZer/5Ho8REI5R+7YgApWNWIRtXa6ZHISotJkBvWE
	06hUocQg+3Wxo72Rz1pQpvBapf05bCQLl1pjZjHS5ASGik1mko+dYcSqpJLxMnoKHc4yKOGvAJu
	lRzMQ6EmkkbaLZhyzV1YRmtjrZQmAc2wYaL66toxLvwKTLBXjrgTIlrlZbdJ8EYpc1EutmdG/sx
	u7Cq9eboOA1S4+mRjBbrQbPtopPtd8oVwWL1NJmYleogiYcZyRJjaSlxS3myntf276Lwn2pgEob
	qXOORQSKByMO4fKcEN38gMlhDfHFgPP4YUwQLnbNHLk+/KppJtHaJ05EVXMk9jxOKzUQwGV/H8p
	mMrkkLUBiZ+LpD+Qi+T2D0sFfZvqxScec+dSHP1O4Kh/JvyDTh9o3ZmnT+LAzBjN+3NZt8qRL/t
	+CqxIJL8o36a+QPobR7ynqidF4JmJQDTw/HtAF27SytvskpE1mB+pU3lNdrpG9x09qAm8EQD6t4
	HT789yrtfVDHvrfdKLryFaqZmwOGYxUzOMxe9mOqIjJXPA==
X-Received: by 2002:a05:600c:548d:b0:4a1:d459:db4b with SMTP id 5b1f17b1804b1-4bc368c4184mr116408195e9.24.1797253535002;
        Mon, 14 Dec 2026 05:05:35 -0800 (PST)
Received: from fedora ([2001:1ae9:6617:a200:4752:c78a:bea5:1bc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd819962f1sm74423195e9.4.2026.12.14.05.05.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:05:34 -0800 (PST)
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
Subject: [PATCH v2 2/8] ext4: drop KUnit checks tied to how inline data conversion fails
Date: Mon, 14 Dec 2026 14:05:20 +0100
Message-ID: <20261214130526.1892040-3-petr.vanek@e2b.dev>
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

Signed-off-by: Petr Vaněk <petr.vanek@e2b.dev>
---
 fs/ext4/inline-test.c | 41 +++--------------------------------------
 1 file changed, 3 insertions(+), 38 deletions(-)

diff --git a/fs/ext4/inline-test.c b/fs/ext4/inline-test.c
index b3d7c51ad216..6566617f5ef7 100644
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

