Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589456;
	b=z776H3/uo4ZIys31mSzpnDzFENEk794+Jb9iCnWCNSrjnO0+flBRyEdPDTw38HcxK18F
	 B3CuWICXXlBaZjQE+nBlDYvYG4ekIjoWTJX+RsVTrA7pb5/UBKnlRSndJmdG5frYn/66q
	 wErs+BJr47YSaIlvAsz5O+CL/fn5tCkKyLyG9cJJ6i5iRbj+c8273pFxzgUXp7EPoqxgj
	 6CPASIe/JF/sFo9IgH4L6pTGHI6BI3avILcmm72AyIJwj7DlVVIfw5TlOZuwYzM4L/6pP
	 uIS+zwQuFxfp6gwIRxMrU4GX36Qa5Jmtp+0+KjxtRXCIGwbohaCMtXBWsBvKBSFNzBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ar1KBIT1pjsIyGaL3NOr2lbhPIsGiKDyiCcQ3w/hlQs=;
	b=fmxub1HWIhKgeuTZOrNgOPECo27Mh83ouAzetSIwh+rs6uXH2sI7IpjjlwuaNBUqDtfr
	 Da5xiboIXzmcuB9tQfu665Nkwq6/HpgJ4akZbe5LMDGndBU6eveTfK4/8bSoQIKSNWDXk
	 wGSjygGVtm3iD1NpOjvLyV3Y+rWI0f7KZpSgCvPC3dHl80lWWjWDh/PoAHb1RtQi9ue3l
	 OY6FCe4JOmZgOnUPtB2hiUSD6VE27bGfgI7pTNVO98BBSMwYrEajtWbOGlspCRz0ME9h6
	 7PPpdbXgGqSYsY91t7B1+1szD/+3ZHbNObZO5untcWH8rQeA92Ml567YifS3LkpAP1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Edso3SOG;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9DED606A32F
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 10:24:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9DED606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Edso3SOG
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so268250a91.0
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 02:24:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797589455; x=1798194255; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ar1KBIT1pjsIyGaL3NOr2lbhPIsGiKDyiCcQ3w/hlQs=;
        b=Edso3SOGbOhVBubsVnyDT7UG7jd7gi0dE8YPlWOT2Wmd3hIMsKx0TGS1Mt4ZX77VTk
         3Vd7d6Ivsqp1+6Z1UUrkaibVTQZRTzx0N7lsbQYB6hsELmpg7NjXuFj8wJ60tsqPiRPw
         s5AOZ9KsU4Cpe/PdN4vLv6J0kXsnxi/AmZZKefZw9q4xgqDo2z7LXC2iYVPn8iMR9OaQ
         DdPXljR1+BuUTZ4OrFAsWPsO0RoXpnfPO0r2KnYd4r5oK8VRbFdfN647JHn3AflfHt//
         P0qqQa2fvVGAosn2mE4SXIL1GBXtD5FubRjBDXVu0iavyS0L/ij2eL/80FiXiOtjzr7f
         cI4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589455; x=1798194255;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ar1KBIT1pjsIyGaL3NOr2lbhPIsGiKDyiCcQ3w/hlQs=;
        b=rW8jyQ9oScMl92dpDWxapdXRVLU+0PZS4TYHOtz4x+nMYD2AfwkXoA5M7sQBNSj8tw
         59rMrX9VX180/E6hS+sgkoAJWXMas34OKD2WehPimPCvn82qhv3+cDvUBEhsy12i34/F
         SSZOBy/o7YkQk0tJ85TKQ+3SLx0JVjH9H04DaiLwFph+mpU6VHEydqwZ+FD9q0KLLhHL
         zh2KmOPpG4bkC50FxCLI0CqPvWKaeuZKaYmNWYOdabIIk9Mo/+JXyFhvaKyQaO88sGkm
         Yh9pWfpBpt4fyEHyKq75LoEEpGklA2WLb4r0JJgVN2B06vMez7oMgTku6MNiOjBrJJwB
         2sAw==
X-Gm-Message-State: AB4q+uG1uzUe/T4Tp2FBtl2m83lhdwQn6IuKvqE/ybZjr1xwBduAIzCj
	R2FElUxOt6XiIZDtrtRotR2mRzssC9SAphlN7vxlr8vRxMz/pKtxNLET7ZslgUHF9y7khjbRRnL
	RVL/0rM0=
X-Gm-Gg: AZFdTZeOOgKVQijeRXiiIQlh1YoRQiR5l+EIwhj3g+jHSOl08COet4WWIoLt76Lv8bE
	wUnq3bZTiB7orlcZFZWFex6mNUcDKU71YoFKC9QD2aF9HaJx2Tg/PG0ZFilREzG+TfXAHkiLq70
	Z5pcXt5iE5U4MiPvfeS3LI8PWKZL5tfiVfw07ncD3tfsmvwjCUYJGp+vKf3WmVIGi9WOGZU1chf
	KHfw+4spCnq3XUPnx+CeP62u3mFDfrNVfpTgnQ86tfTn7XiPJAtHfgrI8RI1/JgUy0QEWg+5PHK
	WlGfafp7Zp/HSH0xtKvzWTICNEVCC1GwC8zS/1CetbXNrJ7aMZB8N7PKjyO5jfGvLibWTTw8yTp
	xfGoA8hdIMK6C93Xy1R72CtKzL+3xiV3VeDXjmxZfVOtGt4Ujn5m8MgNt3X9y1zQ2vyzPBQOXbi
	H8E33n2157gMX9pSU8fx3yVtG+wwwdYzZF6o1hCGHWjr9hmthmb4krNNdMOLttVZYp/nmXFi9nE
	PUtlsdy8xFL2vPf9aBiZujv0xkiPeLn+3t9Aa8cOOmZG7KazPHhuDLdESz1CmKUobga6adwSNcx
	MgafK28IijHJIcC0q1MuPfKWsmn0ylWxLUakUmX8VdArgJ0SIUGLZl8=
X-Received: by 2002:a17:90b:3ec6:b0:3a0:d7f2:5a58 with SMTP id 98e67ed59e1d1-3b96fac3cb8mr2720229a91.3.1797589454977;
        Fri, 18 Dec 2026 02:24:14 -0800 (PST)
Received: from localhost ([116.132.239.31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5339e13e1sm56502305ad.25.2026.12.18.02.24.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:24:14 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	adilger.kernel@dilger.ca,
	jack@suse.cz,
	yi.zhang@huawei.com,
	brauner@kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-xfs@vger.kernel.org
Subject: [PATCH 3/3] ext4: clear dirty folios in ext4_iomap_writepages() on shutdown
Date: Fri, 18 Dec 2026 18:23:53 +0800
Message-Id: <20261218102353.2641547-4-sunjunchao@bytedance.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261218102353.2641547-1-sunjunchao@bytedance.com>
References: <20261218102353.2641547-1-sunjunchao@bytedance.com>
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

Like ext4_writepages(), ext4_iomap_writepages() currently returns -EIO
immediately on EXT4_FLAGS_SHUTDOWN without clearing pre-existing dirty
folios, bypassing iomap's standard writeback-failure cleanup.

On forced shutdown, only return early when the mapping has no dirty
folios, letting iomap_writepages() run its standard error path to
discard dirty state and delayed allocations (matching XFS).
EXT4_FLAGS_EMERGENCY_RO continues to return early without discarding
dirty folios.

Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
---
 fs/ext4/inode.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index c1928102a492..0aa78edb3e37 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -4648,9 +4648,18 @@ static int ext4_iomap_writepages(struct address_space *mapping,
 		.ops = &ext4_writeback_ops,
 	};
 
+	/*
+	 * On forced shutdown, reads already return -EIO so dirty folios cannot
+	 * be read out for backup; let iomap_writepages() discard them so they
+	 * can be reclaimed. Under EMERGENCY_RO, keep them pinned for recovery.
+	 */
 	ret = ext4_emergency_state(sb);
-	if (unlikely(ret))
-		return ret;
+	if (unlikely(ret)) {
+		if (!ext4_forced_shutdown(sb) ||
+		    !mapping->nrpages ||
+		    !mapping_tagged(mapping, PAGECACHE_TAG_DIRTY))
+			return ret;
+	}
 
 	/*
 	 * Submit the pending zeroed EOF block range if the entire
@@ -4665,11 +4674,13 @@ static int ext4_iomap_writepages(struct address_space *mapping,
 	 */
 	if (!ext4_inode_buffered_iomap(inode)) {
 		ext4_writepages_up_read(sb, alloc_ctx);
-		return 0;
+		return ret;
 	}
 
 	trace_ext4_writepages(inode, wbc);
 	ret = iomap_writepages(&wpc);
+	if (!ret)
+		ret = ext4_emergency_state(sb);
 	trace_ext4_writepages_result(inode, wbc, ret, nr - wbc->nr_to_write);
 	ext4_writepages_up_read(sb, alloc_ctx);
 
-- 
2.39.5

