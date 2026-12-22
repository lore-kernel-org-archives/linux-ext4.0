Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928152;
	b=5fP1mj0PYQUlWithyvFkojKB6PxfD5izgJgN54IfM2Mr5j81Sk1KyHv00VuBSQGm3jW6
	 P5aAzOHXZvhtFhS20l5ztfLo/g2gV0iRKnjiVHnhdByvUp0Hb4n1rUpTrtyJiqe8d/6pD
	 Els1KqNuehyhepyKM1deB774hsZqzW/EctrP8+L1yWX6mJrN9APm558kCKiGMlEoUSEwo
	 rNI2oupAJ+sJSEBRGd3kZkYOKiXc6kwOripIMZWdEJnkmzyYZkWNGeHrJJpmKKUeFO37Y
	 uMP34D90xxPjZNOJ3EDzxZmwDgpPWnnGAFApFvsfjGpOL/nPzSxbwS93ymCiRE+w54w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=x+J6BR25d9gkhLKgZU9sC2SRt+guCDY+INZufvYFbgI=;
	b=Wbq+vCO1kCwmvf8DypYD2PKWe7sfL1EPqUWL8K2GjoM628rQB9dgXMYoxnYaS7Q8gZKI
	 9/7nKOhZrhkrrdFw7HGgA5N9qNhaI21JUHRiME90QY33KRXdrLL5GSJtmJzCZ7xpQzVAW
	 HpXyZIqYn8cSlJH0e/hPwxfGEqNWmho2bDysYI/QC6UoOR9qx1AHwSXvTRZ4YXJHuSd1j
	 KOvtC/dF9fcERrd+Egu2TwjFP/SlEzub+VnjA6O8RpXDhpq83ZoY8g33/a03TjU3xIr87
	 RfDmtr9tt0WGA4Zav+D/sWOnneQKjt0XDbcPZJu/s7cWPTR6ucILIKnL2uKQCeEOyTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=LCqBiOgB;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06AD5606A33A
	for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 08:29:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06AD5606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=LCqBiOgB
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so257440f8f.1
        for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 00:29:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1797928150; x=1798532950; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x+J6BR25d9gkhLKgZU9sC2SRt+guCDY+INZufvYFbgI=;
        b=LCqBiOgBNprEowXpzkSjb06fLd2lR+e92z/K+jtdng4ZNPKz9/3Q7Cywd+kjWlw5bd
         WB+NyPcwb/R3atEwH6TIymdWGmKnjZDKR62IbY2CiZEfTOfQuAm0WYGO4ByAfim7u95S
         Ay8nYkZ1YtkE0YfcWUcyElc46Of/MJjw1Zobq9mYDo1NR3KoZ9iyTz720hHLpxrgR33O
         Hq/gTskfdQTMN6yR/G7DUJt4icc6AmfGp9QR3yj4KLr+/E1iPAyTuorzDRO1ytzJcrlR
         kKTq/3kP/3vDLNclPvQktTngrSkUWrT1t4+8cLHDaEvnZLybPs7qWe+hYjSAWR1fVaDD
         93Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797928150; x=1798532950;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x+J6BR25d9gkhLKgZU9sC2SRt+guCDY+INZufvYFbgI=;
        b=FAbs/agEVtRmts8V6p4LIalAQRHqc4ST5o9j5LnfXhAhKSYY96pouAQK6wE9H/6D1q
         O6OvevTQRCuuhC92dBDhg32rO5za2NGlhiGSG+HNPv/0AquIy1ypVgk29msMcl9/GUtQ
         exyXIuNxVBb3AsMOytX+6ygRjK58l0z+OR+NNsGo8hAHnauo9sgl4IqrzMBmbx1oPmC2
         ERkZb1QwwQBS+r0fVpZhskJuWK1Nj+molAyf7IIoqrqcpx5LGngVRDx0++f467w8bf0b
         8w1x0DTbIEIGL7DN5xQO/U3wIe0VfCoy+nDo6sZ3lF0pKf8yPXgXSpqG/r52Vn4fh6Kp
         am1w==
X-Forwarded-Encrypted: i=1; AL+hErHKGAQZY9K1P0qIEP01io6SX/3HHiXN/ooj5zSa0qrJ4ZZpFkxLT4/uphdm5nHWDYPDpsON8UfXUUtY@vger.kernel.org
X-Gm-Message-State: AB4q+uGhu/MRJsi7pehML4jdG28wwXd4zSLtGw0V5UbgHu+N+mBngEZw
	pheCfoQNVvGXw9aQIDqUR9untpJd5EYGdKEgTVyo1VyDs0vMTEdDaHiqfjgG++9fbvM=
X-Gm-Gg: AZFdTZd9tLJzkP0NfZPkw+g4/hzSm0tNXi+eAj3Y/pGZKjWOgsnUQdywUDSy4EvS/FM
	NgsFHp22qH2bYR9xaE6edxXy/4k7fqGV3q5lQW4Zw+PihGBpuvgzfuBm/t0SKeYxXjjyaE4TcSg
	5V45kBdzkwsU17uiL2HjOCVAeELXKQlfMmYdAsjzYTWJK+LqzSKtJEtI5htlI8bxrfJIgYJ84yX
	9eY9pTL1+BHKhofmXf5oGK7opabra8UHRP3oyEUTDi8jP60i2tANSlGMxWo8apX3aN7syX/9u7m
	Q4ohyGQxs+LMmCcscNoOq9nBIMu36QKbOtZOmHHixb4YCDAXB2FdVde4zZZdKfuDNqU6JwrYXhi
	qWm9xVYfp/6ncRjCvokNF5RBLGOqpczN1KgzNCNppiOvISfzfODVifovu9ARIzdUZMBHy89KR0v
	HAAGyR38sb4bxzPcdeiwGxI29N6456lRKD7M5x04sY4L/tEB+xYTPiadunCPZYGRWTUGIFLzuRk
	EmS2CO5FXVzscFlVtpF9yvKAvVvp5LhVfr40/35BS4vO47N0X1su8/tUrmXpOMgSoVCwhivcK5+
	iiwYSl3P1jsqm7qWbm7P8JT9e7XpNfGhiw5Tgp2sIh1jD6txLYVN0Z8VTUsgv4wDc7nwYA==
X-Received: by 2002:a05:6000:2dc3:b0:4ef:cc53:972 with SMTP id ffacd0b85a97d-4effbcc6e5dmr2243974f8f.21.1797928150446;
        Tue, 22 Dec 2026 00:29:10 -0800 (PST)
Received: from fedora.sphynx-tuna.ts.net ([2a02:8308:397:e200:f9e9:8bad:f8cc:87a3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm23186865f8f.57.2026.12.22.00.29.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:29:10 -0800 (PST)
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
Subject: [PATCH v3 2/8] ext4: drop KUnit checks tied to how inline data conversion fails
Date: Tue, 22 Dec 2026 09:28:51 +0100
Message-ID: <20261222082857.734341-3-petr.vanek@e2b.dev>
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

