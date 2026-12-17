Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500785;
	b=BswTDMBYs9IiasmtW/QBcdZuCQMOHxhxWGX3CzR7VhfyCKkZuGczVwGFiHbYbgOCdMYy
	 VWGz9rPBbSPt5/q6J1rcMvjQbpN5VA+YtRGoHM/b62LYMbwGPj/jdOjbHuyv/5Mt0bh+1
	 3H8fC7iPfOvhLtfw7rGJeVSlUWL11OAYVFNLO5uqx/OpUmjoFA38nXhxqDi7E9EyzR3m8
	 LZinMxqMkNm3A1nNLMZAzxojC3vc5BEr5PXx0v3ZBUxh6lGm7mGBqClhJadAmysq7POB4
	 bjp97NkY44X9kjNqxYf71eDplJ5amp2cVzv18Bvqa19NJ60po6HPYD1w17wqN7NGaJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500785;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=wDKufcqQDR3gISXUPcbLBWb4+oqW/0INGfy32XPU0BI=;
	b=tn+U+tTya1rnlj7Gipxdej8OqV6INg2LRpuzMUOiKxCTYxbnu+Ag6A43WAfnMjRobAdM
	 bA8REZNmlMjkHyY2eyrulQ90ysyQfy34mRbaTSjFmhoQ4CHOoIrLxXdwIZe0WrrXxMU+P
	 aSzPdY/8JnTOEi62tKcPhffwX/E0Zt9vECyii07PKEYQX1q6kHucg4pe4hqIlSRgM+lFH
	 cXH7XODQp3g/JIwrJXdIBapuf09dwGzQBaOcwpIZZnLJO7nrgTMcj909qkEqh+gB5+5bS
	 3QV4OXyr1nC4fiOsVzAMnuuM1CHAVqC6cy2Kk5T85+d4o12jckOBrZkD3mwetCXb+UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pUMTsA0D;
	arc=none smtp.remote-ip=74.125.227.129
Received: from mail-pj2-f1.google.com (mail-pj2-f1.google.com [74.125.227.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34476606A31D
	for <linux-ext4@vger.kernel.org>; Thu, 17 Dec 2026 09:46:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34476606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pUMTsA0D
Received: by mail-pj2-f1.google.com with SMTP id 98e67ed59e1d1-3b863a0a63cso305729a91.1
        for <linux-ext4@vger.kernel.org>; Thu, 17 Dec 2026 01:46:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500784; x=1798105584; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wDKufcqQDR3gISXUPcbLBWb4+oqW/0INGfy32XPU0BI=;
        b=pUMTsA0DguqCRle/YveaZwvAefq0lq+Qwnehpdr3g5joO1XE1Fjn2f7bTMio2B7DIJ
         dH5AVxZmv9cT7R50bKr2q1YDK/DwG2iDN3sbtprhIrauMIrW/Nn99L0yaNJOZHcWEgAb
         wYn0QU9pj4UUB8lp1ahta295Q8V/Hvr8BA1cqr6Aj1/KU+VtZm32cYa/xBmugd8da3aM
         1fXJ3s41qkSb+sOvjIN+DPPgO8dKUaDLCOu5UsLJAYwDx6TAaF9Kl7/sDVCfL66qj2fy
         trCnsiLhx8BqEJSBgB8t9Tzuo3R6TM2DnyBp58UYXMqHplI/IbJisGHm1dd4Ggt2EMGW
         cc1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500784; x=1798105584;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wDKufcqQDR3gISXUPcbLBWb4+oqW/0INGfy32XPU0BI=;
        b=e8v962VV53icKdDwH4wuhUhSJrDJDv+XY4FEs/ARJ5V2u2OpT/1K2m8rYw/sUOKhrb
         B2jqbYRYiPTF1/6AKiSN5PoEI/0AsTxuZtiOLHfrBrQjNWYqSRLjMzDpMPLX1MsGUUmx
         LROZIobGyrzTEdq7ceQD3tSEftYJ6usEg8H2xCugrrBxY1zjjZgTt+RHQZesaH+c72UF
         x2PR54uso71YmNcV3XSDY8H1dKPYWQywAVFxs+ZOhH3GLiZG00UWdMqeYETCGp27Dtrx
         zZava5fCqiSsd8ZKLshNNuj0JcgZ+ctL8wpGCyFcU4xwCsdt0OeXMEe2DP8tZbLG8UU/
         rCyg==
X-Gm-Message-State: AB4q+uEFPYd3jbi/k+QUMQZ2fy/j5lKTxvA1LiHtWSdwvHkBrDEawZze
	JWwWb6o4L60ImMWVHdV6IbJeEasOgQbDiypYzFymEFjDo5mXEN0oVHxBeMEvg9nk
X-Gm-Gg: AZFdTZcsHmPpWecJA4a1jFQhObcZiCZRbFTrH7PpNX49d9PM/wxj8fI+ceFlwBLIkwz
	yBC97AFzobeMLCaLvCJUuq4SThLMd5tiaQLSHwxOdzGJ413BLRFTSW9gRP5O5SnXOkbtKgLbqN5
	wl0exPA9ELocdtaruTY1rEK/hnEJTtVXWUxS3qbS+9/gCM2BN59fLP/9zxlT0c7il4rk8BMJj3B
	0+HIdugBvdSa8x+clGMJaOu9phdci5PXArYwSYDSkaRYfJe7+3urYYQvi/2yDmr7o1wq6MhAvyJ
	P0hc8ZGORtxDfbf7TexfYotz7hf/6IytZ/S/JRf+8toHpAo3YQfm/gwB0AHzicjwMH4t/T62vBg
	XELsi8AqxiGYo0cnL8AmOOUhZns929cClbFlv6pRq4rmX9JsFbzLBtm65qdtIIR4qT9rfMKaAP+
	QG4DltPI0NOW4O5UGiqedJkg30dGtm6mKzTyR1DAAGiJZvDfwLZPDnLxjQZBsdHhvbVDU+qU0HT
	J9gsdUSuYgaw53gZSl9XJXWKiu4Udtp4hRyF8EnveQWZCNhX1s6Izyk3lnFJqFVlRN09Bv1M8NG
	D6khm6DvsIq+ySWEUSZT3AArFRdNKkOyPVLJQfii5TDLM/lTMc6lCjU1okr1av3FGTm0xuBQ
X-Received: by 2002:a17:90b:51c3:b0:3b9:4809:894f with SMTP id 98e67ed59e1d1-3b9701cc387mr1072951a91.19.1797500784397;
        Thu, 17 Dec 2026 01:46:24 -0800 (PST)
Received: from yifei-server.wingtecher.com ([166.111.80.238])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f01bef44e6sm6026141b3a.9.2026.12.17.01.46.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:46:24 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: linux-ext4@vger.kernel.org
Cc: Theodore Ts'o <tytso@mit.edu>,
	Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	hongao <hongao@uniontech.com>,
	Yifei Chu <yifeichu24@gmail.com>
Subject: [PATCH v2] ext4: clamp implied cluster allocations to the maximum extent length
Date: Thu, 17 Dec 2026 09:46:18 +0000
Message-Id: <20261217094618.872918-1-yifeichu24@gmail.com>
X-Mailer: git-send-email 2.25.1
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

When a bigalloc filesystem has a cluster larger than the maximum extent
length, the implied cluster allocation paths in ext4_ext_map_blocks()
skip the extent length clamping done for normal allocations.
get_implied_cluster_alloc() can return a mapping of up to s_cluster_ratio
blocks, which is then stored in the 16-bit ee_len field.  This can hit
BUG_ON() in ext4_ext_mark_unwritten() for unwritten allocations, or store
a truncated length and a wrong unwritten bit on disk.

Clamp ar.len at got_allocated_blocks so that both allocation paths respect
the maximum initialized and unwritten extent lengths.

Fixes: 4d33b1ef1099 ("ext4: teach ext4_ext_map_blocks() about the bigalloc feature")
Signed-off-by: Yifei Chu <yifeichu24@gmail.com>
---
Changes in v2:
 - add Fixes trailer

Tested on 7.4.0-rc7 with KASAN in QEMU, using a 1024 MB image created
with "-O bigalloc,^has_journal -b 1024 -C 64M".  The reproducer writes
one block and then calls fallocate(fd, 0, 1024, 32768 * 1024).

Before: kernel BUG at fs/ext4/ext4_extents.h:193 in ext4_ext_map_blocks().
After: fallocate() returns 0 and no BUG or other report is seen.

 fs/ext4/extents.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
index b65b0261e..1f7ed1576 100644
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -4509,6 +4509,16 @@ int ext4_ext_map_blocks(handle_t *handle, struct inode *inode,
 		ar.len = allocated;
 
 got_allocated_blocks:
+	/*
+	 * The implied cluster allocation paths above bypass the extent length
+	 * clamping.  A bigalloc cluster can be larger than the maximum extent
+	 * length, so clamp here before the length is stored in ee_len.
+	 */
+	if (flags & EXT4_GET_BLOCKS_UNWRIT_EXT)
+		ar.len = min_t(unsigned int, ar.len, EXT_UNWRITTEN_MAX_LEN);
+	else
+		ar.len = min_t(unsigned int, ar.len, EXT_INIT_MAX_LEN);
+
 	/* try to insert new extent into found leaf and return */
 	pblk = newblock + offset;
 	ext4_ext_store_pblock(&newex, pblk);
-- 
2.25.1

