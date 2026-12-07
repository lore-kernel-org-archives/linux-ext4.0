Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652815;
	b=NNVeQpuW65THp/vyc5+R3t4dEHTpHdrLGqYwwqbJ2j/b7QzePYk0b8fn+lw8mTRZZmu9
	 iJu1PwfQ5mq216iezBp8wma3HJiqEE7Xr+VnVBxNg42LxeFZNPft7kqedtIpLkExXGI1+
	 zWnwCoI/ImXbuNCtJa9bMFzEbfxmFwQxS6vRHegZIT3G2PV+C37KJ5YjaqnE6G/ORpweW
	 niHK2CnbxLDpoKksrYKpFn4zdwGevr/anaSQu1PGf2Jhi6BLjixZF1fJwlR0ZcIgP8y+x
	 xhj6RrgcVmJPRldErseNLQGA1AK4LrPWyCU/NdkGccQBzXN2x8ZpPPeHR6e92DwVlFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YWxpeJOzMskFNbIzwfn1OZFfHEjlXUJk8WIPkBf+DTM=;
	b=ye4A93z1asTVfjfgBqvIC++L/fEyw1o89g8dnXkVEt3QGhL7OVRU0ow5MPnFVXSQiR1S
	 aiTAThSp/xeuJ6jBvnvfFuzPnxFC4hOT5n8MVvxIsERhOEwuVawYrnO0D0F3v3p8M4nWU
	 mNTnCBjPmB/ce8mBc8nq1+zzYv2Ue9rDp5ugQdS0eq3/W2rGUe40g0AzOSgblEM/i5hql
	 eeUDilYT6DcHomNHmF7Vl5sKAlL0yekUeddFF+5m2hKXBfmhl3lIawD/oOVt4aw9Uo6Lb
	 TKJYLzKYf3asiupSKXnJADu41snaWXIAk0OLDRjJKY2t7yNUmDKkheEwHHs7XDZ3fzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V5ahyxPK;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F9DF606A31D
	for <linux-ext4@vger.kernel.org>; Mon,  7 Dec 2026 14:13:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F9DF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V5ahyxPK
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b402824d07so2172326a91.1
        for <linux-ext4@vger.kernel.org>; Mon, 07 Dec 2026 06:13:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796652814; x=1797257614; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YWxpeJOzMskFNbIzwfn1OZFfHEjlXUJk8WIPkBf+DTM=;
        b=V5ahyxPKFZprIHNo0R8NhuLIGqcNa/UyFKjZGauMDaS5XkOegcOwE1w+8OYyzO0AOf
         u5ZzpCwd/ceix924jErNk2TX8MKUU8LbAA7h+nmOUfT+by5ppkAz5IYVwPHbTEiqHaWM
         tbjNwxYdErlqt1dDRH0TdvLhzrm8ThcciSyRRnlPhsYOJQeXRwMmnmkPYRKb8D2KynSs
         KmP9/BqJ0A+Ct36EclsidgOZUVfpXTKJ25x9zWPFgRU2wXQOfKhxKZU5DY4AfotkWHyv
         of450MHGsTaWZPcbdlgSFigFDXFl/nW+Fbxpy+RWx7GyjK/ciRLpumDBUiTvdBL0k+EK
         hU3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652814; x=1797257614;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YWxpeJOzMskFNbIzwfn1OZFfHEjlXUJk8WIPkBf+DTM=;
        b=wAc8+QO12Dah9rtzZS5mTYpoW994j+u5+B8pPYlF3r+CsbyCf3prIwgiJFP7NpmQjx
         QE5hvyiS+FUE9ZmAoXbdQg7b5zUQOhKJhM4q0UBfPu3J6pZOYnfyLMzKFcRxKiqt8iD+
         KCuluKU+SnuR/wjqCQmD6DZZVArI9ekj2ouEkJQFCWla28LXlGEUoidJc5U3u1vpejO3
         YQxU6aJ0yDUsBcIM1MzN96Ci9ZmUmWdz9w3xN9Qqeyl7y34NawtDoUr28En4n9Tj5bJY
         khm9XkZzhPNVieGN4hrjLbi8LUN73deeZi9ZVGXIo8t3KFo3aIaf6Km6anXNcELKkHdf
         LSLw==
X-Forwarded-Encrypted: i=1; AL+hErH4MhQ9OjDJxJbWhJzuWUA/BGFQkk5/5asBvi22TihARJujy+OZinCdBQVINjCmTa+bzfhSWYR8GSK+@vger.kernel.org
X-Gm-Message-State: AB4q+uGxU/0NnVjsTF6EaN3Ro2LLol1sLw3dF5e6rrQmTzNcJp9y/WLz
	c9McHHgOnfIOe7Yc0GHNl7qZM30Zoia8Q80X8PAnMh+IzDC/J3wa38Kd
X-Gm-Gg: AZFdTZe3BVspAQg80s+UY/m2m/VLwkbm1OujibOenvgfBp9trby0p5HF4cBC0XfcDlR
	xKzO/+bctfPHQj3HR/hWlSr1ZxMgaaGFUOVCguLSEPnz/0LXY/K+6d2BPCPQyGUVJPzfhvywSMB
	JJPc/YQAnb4UaJ6uV1D67VCPXYQX964nDlyTE+39kZt+PouF9H8ZjO0KR0ownOD7y3diCYPPXKf
	lb4Oa9GDaKWFJjtjwgZhtzx5n1Htikla2B6G02EORC3K9FK21xc+9I2Y6qiSyfvb/KNHJ3EBByD
	BalkGT0l3yuGoTrXt1kLgsaRdzSIVzZA3deH5+P9s3BS9xCdqzWJdKNcbqQA4kdNEhoBazRlIVt
	Lyd5SApEH8YYTiPu+/KzHAhpRpxtTbFSG9h/5IfmTZnSZVy1x7P6IJHPYbUeh+5v+1Y84k/RpHZ
	A8TEXh1xvtKDoBOm7IRRGjFYSn83v79ltGT40217IfTbAoSFCegvX/yjivB91JCJVIBEDh86v26
	RASA9AWNH6m/O39Dx0XfeJdq3qXtUTo0c9jGwxwtBHKYshGr5cEkvYoDPKUNXF7k4GGqyKhu4sH
	qCU7n5xOcYYff48qMipHNMdUG+aSHnuCTncv
X-Received: by 2002:a17:90b:5845:b0:3ac:7556:8ee6 with SMTP id 98e67ed59e1d1-3b5e06491a8mr9648289a91.16.1796652814436;
        Mon, 07 Dec 2026 06:13:34 -0800 (PST)
Received: from tmp.iUX4IWRKm6 ([110.180.128.71])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d32fe5sm23617571a91.7.2026.12.07.06.13.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:13:33 -0800 (PST)
From: Diangang Li <diangangli@gmail.com>
To: viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	tytso@mit.edu
Cc: linux-fsdevel@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	Diangang Li <lidiangang@bytedance.com>
Subject: [PATCH 1/2] writeback: export wakeup_flusher_threads_bdi()
Date: Mon,  7 Dec 2026 22:12:49 +0800
Message-Id: <20261207141250.120253-2-diangangli@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261207141250.120253-1-diangangli@gmail.com>
References: <20261207141250.120253-1-diangangli@gmail.com>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Diangang Li <lidiangang@bytedance.com>

Ext4 needs to kick asynchronous writeback on its backing_dev_info from
ext4_nonda_switch() without waiting on try_to_writeback_inodes_sb().
Export wakeup_flusher_threads_bdi() with EXPORT_SYMBOL_GPL() for it.

Signed-off-by: Diangang Li <lidiangang@bytedance.com>
---
 fs/fs-writeback.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/fs-writeback.c b/fs/fs-writeback.c
index 15260cf2a29b..4953d46e999e 100644
--- a/fs/fs-writeback.c
+++ b/fs/fs-writeback.c
@@ -2557,6 +2557,7 @@ void wakeup_flusher_threads_bdi(struct backing_dev_info *bdi,
 	__wakeup_flusher_threads_bdi(bdi, reason);
 	rcu_read_unlock();
 }
+EXPORT_SYMBOL_GPL(wakeup_flusher_threads_bdi);
 
 /**
  * filemap_dontcache_kick_writeback - kick flusher for IOCB_DONTCACHE writes
-- 
2.39.5


