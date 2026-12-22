Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928160;
	b=QMwVBjBIrGh578Cz+Ln7eRr0SOx8nmQAfECGKlvZxZU9atjNY+DmXPVYXBs5/9D1P6qB
	 oe1VAppO8B98UBhOmt9DQa/jRHbOfeDBxIzK2VSMKUiqzWe2etN6M0oi7Q8nHGnI9kzbg
	 sf5DKOU/OyNR0O60aMWKGbNWwGy95KUAFajCsZM41xYLOgZ9WEGwFkC9bI0yACOJmE1Uq
	 3celydywauywTCF9oN42AcZQSSL/4d0v/NIYHsDtKm6WOXgHGFC+5fvn/eyDRZLCTu7lR
	 2kGZyXcwL5LUaRE+0SMeOoZU0i9RNGtBIPv4SmgM5+hr4Gw+e3A10KwP/pXJrqn3Jog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lq8YvePFTxfumJpZyBBuhtwn6S2HeN7fSaap0AZuV7g=;
	b=Kus2TfniPG1eaMkx7DM4F0jSM9ah6Lsd8Fg4vlf4IEWyrOQGbHDbHVYw/kUTMgzDsfOk
	 esVx2SP2qIfdMk/YRxXMns1ZA5XseiTyULUizaWkGtuV7sQF6W+WDp5+wQFV89hRhxg7w
	 ubemiRYwZeh2b57b6pL0NecCUlJ6d4UDLrvgaGNkbxzpfpc+WWe56B41NrXJAvyqVVKRP
	 1Qw2iw9qODXdzuPLF6BMvTW6BOfmdYbe4jQg9lcGNFW6ATWnRnOlIK1N44SJRCSlmYpZM
	 gl0tzgPnNYcHGpd2mZHoZT+UFu1LJECcna7ZRmkrv/98nF4hZANfGWuRa3WBT5r9YdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=i6BztmET;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B60F8606A689
	for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 08:29:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B60F8606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=i6BztmET
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so4565365e9.1
        for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 00:29:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1797928158; x=1798532958; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lq8YvePFTxfumJpZyBBuhtwn6S2HeN7fSaap0AZuV7g=;
        b=i6BztmETSVIj9CaHfYEmyRmBWNsWD/JP0fklhp1gIQAB74p0/PZ6U/RajN7nxSDCKc
         NRs04FT0BKytKiz8Ni1pdSYb7DbAN0BZORbLDRV0hWn3WuHrj1U7vUuL1rXm5Nu29xJj
         BDsSoOZauK7JgqdreLXB3yUvzJykm/9zIozp7T4UUSxcM8Meorh0rTi3yRtNd68p7JiD
         IRgjKlju7liHN/nct8Zvk9sUS4P+xr4o/4SQthMu1MTUZzh+bp66S8e2tuBACB6mqF7U
         BbcCk7+++k4coB46vcv11ifAfXO6tKo3dOAd8wB9YzOE0VUSTlKc7UCuA1nAjBQheQYE
         FZkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797928158; x=1798532958;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lq8YvePFTxfumJpZyBBuhtwn6S2HeN7fSaap0AZuV7g=;
        b=k9lAbrfRP547wG+FLTtlLNZ6dn6/cY90KYd732r/NMJFRtze0I8Z01uNHwtt8x3hz9
         65tLefPe5w0cNfl7ZgHXTEklwNX6RJaimFOba26tCbzcvsj6CbBkTvgGv2WlfQSxy3Wl
         OSVnLc2RBqmb/AK/qH3wwgEdk9w1SK9GziV2sicKTDDQJpNurZ3hNYi7MgRYpwYBAqBv
         N42BXrnhvYjxNY7hlBk1yJGRBORlMTojmDjlY6+kiJbqRwbpP/DabA7MLSy58sppdNMp
         SEVDs0+WlqJ6lj8g2d4KbV1hrCKZg6anzrlGyA1+Bbp9qmn0OZ6sJLI2h6UQpdB8qdhs
         4Yzg==
X-Forwarded-Encrypted: i=1; AL+hErGtN5RDzKHJc21cWGxTrIjXTZmgs7Vbe6GCuW7ojgsEt71DQ47xiq9haq5ctzwElAXChPS6jwWFZ+/f@vger.kernel.org
X-Gm-Message-State: AB4q+uHcxCuTPef+PE83WuadEUHtgKisvkHG4CV6YkfzDM+BIn609e+z
	rFWHCPIoaW+iZrP530EBWgyxSAnJXBfP0bUwqklKEFNLG6PYFUAbAI8fUwxtb6EH1Ws=
X-Gm-Gg: AZFdTZfX7hECnsm1SdxtrXfV2XuVMuXz1IThXEi5B6/fgr3B48PFn+1Ywvxnu3Tcnba
	/MeaguPnzQb5LBI0dHsb459YL9kzguUj0LE3YDke0pjoID9KoOajSPZmAbmdzb16OxVzB+/blHx
	L5cZZ/xGG06dmANIimA1q4nVi75fFGvw+wOrZfHuUU5QZUsXetRwJhXKukTLkm6CMb1vPbUzTSX
	duQ2q5QFbHq6u6b3ipc9LkhQYyEctdgvZF3ubWJrHjDeDrHj3OYN5bm2t7eom6qZE0dEgh9QG3I
	68WfORTzAe8Vkb0iAymMmEpIjv7BCo0nO916cpL20UD6dOhe2zVcHHimhTW5NPMDpotOWyFWjA7
	5XlObdYYQBQDadICzOTAYdb62jRXzDKjfG5i3JU+fpV9gd7RK6P6y0f25IVRwdYOwPGOjNl4zMl
	1N8l4n5kgQlTNzwhfdMz9HykQ3AKYxb+S/SJPoHAS1hFCy/TFilGikZ9UNvUsd5CQlEL+795GL9
	STou7NRTbmK2Ur5DBIkQ1PuZ9c4HWP+7LqqtezOJgm5BRwPr4R8fomah3GoRlRF9oxoLBHvHAHY
	Hzg/cLsLgk2cInJ00csfjMehty8s5JDgprZU2v+zw/b/mgTru/eACYJ598M9K+FqvnsHJQ==
X-Received: by 2002:a05:600c:628f:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bdcf85c8e6mr21985795e9.1.1797928158073;
        Tue, 22 Dec 2026 00:29:18 -0800 (PST)
Received: from fedora.sphynx-tuna.ts.net ([2a02:8308:397:e200:f9e9:8bad:f8cc:87a3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm23186865f8f.57.2026.12.22.00.29.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:29:17 -0800 (PST)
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
Subject: [PATCH v3 8/8] ext4: test inline data conversion through the page cache
Date: Tue, 22 Dec 2026 09:28:57 +0100
Message-ID: <20261222082857.734341-9-petr.vanek@e2b.dev>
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
index 8b97c3c4d3af..3230d0b11f6c 100644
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

