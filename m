Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253540;
	b=sJKtGeiLj3wlD8JGRpB1USMZjr7E9MFcoD/JcNye3n6tOMjEujeXcV/mxQNdlNOoaXoZ
	 RravA2NnV7Aw/yDcSM0wMoVh71pcykQLqbbYUsWuND6g1mMwOw5sMZLcWVTT0JMxlLdCy
	 nj2IqRicJ0r1xuZ7yfAU0sP6qLCll+BPQ//BjxVMUWkoq5NkuUsWLnFDUAI/T3QI89bsb
	 odHRw5NoIiYUBVYmMqi99YcHiuxhL8FaeLb38Syv5Wryc4YyP3Mtqa/sPz2djSBXq9deT
	 TW9QV3T/+Lm5tEB0QcBP+q7ezXaU+Ucu9tRj2NUPmSNDs62pYNiHH5cI3W5CK3ix3vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zBWVsIhNJd+JU7qDpSxEUEeMKn2oQWKBEPu/MqsFS24=;
	b=Fiz89bhiA0AmV/KuxQEmrzK5qV2U8SYjqn+gUwG539QLbGnzxpEpogwTkghjox+PVyze
	 ZpcE75+S1GXIT3l7ojTBONIhSwGvF3sH8f9uShdBbLkKhMq+loUVlCAXqzlVqFoiQVrj3
	 e7/YD9CBD6dKTDN/XY9PpmAEunnwyJp8NHRlZYkYVVQLlNoklQ8uYNAI6Hjgvdzl7gGQo
	 E0fRmCEYBUWJiT+WLPOejT2B3naK4/Tu4dZkb4y2b0CRrC+ATMEWgFFDSDm3AJYvI0mOn
	 uMkuI0G3JEam4nDND0khCczR0p+yY+LGXzx1BbGhcOyxFFnsF9hJKPlPeIfkN1gC9ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=JmGoWVa7;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8273E606A32C
	for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 13:05:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8273E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=JmGoWVa7
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so27242605e9.3
        for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 05:05:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1797253539; x=1797858339; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zBWVsIhNJd+JU7qDpSxEUEeMKn2oQWKBEPu/MqsFS24=;
        b=JmGoWVa701iZK/wlzibd5QstgzEK42FNtCKjf0Csk/4xQH8gfIkw9VJqHJmFwFdnit
         8EklCRRNI1EAh9o068hVK+ylPs5cbxd1GZcx/u3VtwvS6Jw6FsTZpsCVJ21A8CxZFcLB
         6XIkewb15XPZ3+kKMyd/p/awRErb4gjhPTSEHoeVZCa7WPa0JzGFfJOCpSwLEW0T4Djs
         Ok7f1mmPdl+UpWEDPTmlchcDLeDxhQrmZfVFw30YjqPVOuDfHFRwDCiQqReo47SVstAs
         q2ZX8cpPbP+JAYmuZfnTH5tLz85/6ntHugpJo7UR0Eo1ms4mY0u7uw0+6uVjX62hNKYM
         k5oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253539; x=1797858339;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zBWVsIhNJd+JU7qDpSxEUEeMKn2oQWKBEPu/MqsFS24=;
        b=BWLsQ+Xl+VsxRgUoFSEpnHS3Fn/t9v5VE6zYKtGyakdN2pVYCK0tvpGWSnsTTOWdyq
         KowQF+i91J8UniG1IFx8h7lLegWSInF6o3odwR6AR8s7wHYOgq1w/sXBtsfABTpD7BIP
         3cXVu7oBTnIhH5hSDw9lJyoLBiM92GF4OheWuqeczRWxzl5PrAD2ZMgx9624bAA7XvvU
         fAKJaYusIkb2aScfA65ZF1+JL5zB89GP9OerMee7Ju/q5IZlQOK/VviJiWtziZFJCn7d
         i2QLF3W5Zqe1Z4kCHFAvIPkVzVDcCDHPbcG7DlpHhrYBC8/u4Js70bdF7ondA/hZ/dy5
         3QYg==
X-Forwarded-Encrypted: i=1; AL+hErF86PyumrbStQBFyNiAMLIoodeTFR4qBH1+34jg3RDJrHOANphiXnqoLnuRgB0NnL6FIWdE0T1P2+RW@vger.kernel.org
X-Gm-Message-State: APuU4Z+rRLqx14Vz6f0qR/I25gbk0L59Ihbpw/zSbSTGBr68GRHTDEDw
	BGXHExNV62m6Cl7zHToWPpdAPsxDh9g6hFf8kCod8We28/Ivbkjff5uvqb/MjN60Vbo=
X-Gm-Gg: AZFdTZeptIGLu39h2wMsA/HU74EsSwH5AUi5Xf6EkHWEFxV/kQtgIdDJmSqiAv1z3E1
	IBjopAMj5yT41ZflbYfih9uE/X+yEejLxFEOc5n4E+8KNchUFU4xYI06+Iw6bkI+IRjZUujbahR
	H5I9rkJpXO7H6yFNtiPkjO0cxRjkMm7gvP/U6DOA7sMJXLsrmpjUM27nv7R/dBiluflXwPuPo4S
	aobljSJ7iA53lbb7dmqlAJAjhPYg2k3fWw53leW5Kgc8N6OPq2iIWntPk8vg/7WX/p5ePDnRtHt
	SzVSu0GP6mpE3EuqKRMI2TvuLH3jOrCCkS+25656gOOyQ5MJTswSEBOV950w9vLPriZBeUBf/+h
	TCldwlLstCFoDjrqnrJxE8hPZR3XnORxJOpuvodvadrp2aLfaakUH1Hhp1UrbJtw4k6/fDxhkvy
	lwLsdQ1Ozh0gTxShOnEMgFmgN9mcPR7M5wUZv3PM/LcgoZ4yrhQFm6uFPxvPozn8mmVY9NQ2jc4
	agKiJkxMrKGg6w5u3bYEA998+SRQHcMPZXj7Gz72eMgHIQSXpK6kPpgr8aZNGaMK3nxNGDvcxAT
	Do1Zyqw++p5hpKPbG1YhQRTB
X-Received: by 2002:a05:600c:e554:b0:4bd:8348:62c0 with SMTP id 5b1f17b1804b1-4bd83486547mr30984205e9.25.1797253538908;
        Mon, 14 Dec 2026 05:05:38 -0800 (PST)
Received: from fedora ([2001:1ae9:6617:a200:4752:c78a:bea5:1bc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd819962f1sm74423195e9.4.2026.12.14.05.05.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:05:38 -0800 (PST)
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
Subject: [PATCH v2 6/8] ext4: test that a failed inline data conversion keeps the inline data
Date: Mon, 14 Dec 2026 14:05:24 +0100
Message-ID: <20261214130526.1892040-7-petr.vanek@e2b.dev>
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

A buffered write whose conversion of inline data fails with -ENOSPC
must leave the inline data in place, since no block was mapped to hold
it.  Check that test_write_triggers_inline_to_extent_conversion() finds
the inline data still there after the failure.

Signed-off-by: Petr Vaněk <petr.vanek@e2b.dev>
---
 fs/ext4/inline-test.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/inline-test.c b/fs/ext4/inline-test.c
index 6566617f5ef7..679c83d96a90 100644
--- a/fs/ext4/inline-test.c
+++ b/fs/ext4/inline-test.c
@@ -1250,7 +1250,7 @@ static void test_write_triggers_inline_to_extent_conversion(struct kunit *test)
 	/*
 	 * 3. Error paths in ext4_convert_inline_data_to_extent when
 	 * ext4_get_block fails during ext4_block_write_begin (-EIO and -ENOSPC):
-	 * propagates the error and leaves no orphan.
+	 * propagates the error, restores the inline data and leaves no orphan.
 	 */
 	reset_inode_state(ctx, S_IFREG | 0644);
 	ret = create_inline_file(inode, buf, sizeof(buf));
@@ -1277,6 +1277,8 @@ static void test_write_triggers_inline_to_extent_conversion(struct kunit *test)
 					    &folio);
 	inode_unlock(inode);
 	KUNIT_EXPECT_EQ(test, ret, -ENOSPC);
+	KUNIT_EXPECT_TRUE(test, ext4_has_inline_data(inode));
+	KUNIT_EXPECT_MEMEQ(test, raw_inline_i_block(ctx), buf, sizeof(buf));
 	KUNIT_EXPECT_TRUE(test, list_empty(&ctx->ei.i_orphan));
 	ctx->map_blocks_ret = 1;
 
-- 
2.56.1

