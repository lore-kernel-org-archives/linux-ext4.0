Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654213;
	b=dsVKBNuOvUoU7Pp/DCLNLEH9fLwyDKTwQ1wmGuYIz7F4V5paPm1ikPwYZqbe6t3QJZRK
	 bz2OCNdcRB0ZzXh7H8ajZ6J8vUc2ZIepR0qV+YGoaSczYIFd7F8RbQ3wzQH/a3gCvSvgm
	 jCg/JAdyTGtpRK40o3dDFaZa9Ces6R70CKsmncQ5KM2iep4ZNcnxZdgyJ2wV/PZWL7Q1v
	 cGcau0keDubNqWsEkKXaC7t4pW3gVzdG8+6fiVH5TSjg2/XORMkNRYWuf075wHSze0sl+
	 TuIg+kq545HhURVgqyUhOOgTV80aSmPsjpXDmYN5JhDJWq6bEzrH+FvjSrSRklNGq0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1j25D7rVpn+P4gkuuG9JvdR66fLihD4U6WNHLGH355c=;
	b=eP+3+Ma0YsWHnojCKXjEk/kAF8xwAIe1LG08PHrTU+TIHLsCW9QQ+hqA8p4lHV2xxL8a
	 +qMwau9SYJIjCtgpWHTfvohOgWIOB0bckfbR2ygTtX5ax0MDCMzJez5gXosZfVqdExpSs
	 1Sr0M/LEH0S6pDSOsbHNK2Y8nPLqtzFqqiakdttt8cfEl0C2tAtXcdc8Sh/xHyFKar4yt
	 PydPIBC7q+6QD+t7KeATYVDCdRsYaBNmpFrf/+WuE1eQiWHUbbKAGOQw1Un4+PvoQaDGW
	 HPCYWkOGjP7pliEXUKc1lu7WxXO+7Zoj/XCdzq//QaZmqjmzb2PEfwfWod23Edk4Kcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=RiYY4p+W;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C99A7606A32D
	for <linux-ext4@vger.kernel.org>; Sat, 19 Dec 2026 04:23:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C99A7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=RiYY4p+W
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f557f9bbceso15503955ad.2
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 20:23:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797654212; x=1798259012; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1j25D7rVpn+P4gkuuG9JvdR66fLihD4U6WNHLGH355c=;
        b=RiYY4p+WGQgfzxQC8BR5JkF3or/25eilJRwGKbY42bz+q9Kp0SyJWExfO+EH/iHSZi
         EVIbSJ6sEGCuTRxLsO5mhoTd8KCx6KSLzklaNm22EUHSurKJvt3Dw+Gj1W6Pc5DbPXub
         D9lHvnmWid0iSgrkox96VeiJkFxBISepW4r9VMnqRKRkpg/+4d+MODMY8AwR+f3Ubmc4
         ccoC/OOO/vUOKKVUgWaa2x+P11eDfC4TJ9HjzZ8+xmzctPKLWFfwTSEGkQwugnopZoR2
         eCHO2c2JbJsXCttzbNciHqWBF33iklpoPXRnKAliTWqrAkRfw5lpj9oUOVTedCUY2uQh
         CJjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797654212; x=1798259012;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1j25D7rVpn+P4gkuuG9JvdR66fLihD4U6WNHLGH355c=;
        b=enY/EfeT4mpUqwfK9EeA/Dy+Ce1l4zGK5A1gsPPRqRZt8sFDBeICVBySz+HBb7J6mc
         vN2eEni1iUJQFDBFd6FowbZ7cqKzZJ2q5a7kLcVSC70Kl9vYmfJ6bGEUa1kqp2+YBAyc
         o7jKVdsgbGZMp0yNoICmo6kBKVhLqvt36rYZpkWRwPQiJoE9ul5vzZd8mcG8i3TgFE/2
         Y5vxlkJ4A2uzxL9BTI24iSzv6jsMsrLzYngA+eLQzOFWQeRT/L513v0MF7WN2+HGLTO5
         uKy0Fc0nJS4XReSCxTcw2m9h4DFGtzItN6XRnQ6CSVkZ3JxS07UJvtmsToCuWOajShhS
         wnVw==
X-Gm-Message-State: AB4q+uHGOO2T/nTd0VS9QX0Qd375tBVEbfINHaz1aR/AoesmqpmXk9Z4
	P5kH2UH0RsXwadDqIRs1NldG4Av/I7rMBfJFqOuuRwzo7rjGYFU59SI/AnlwbqkyNn0vITYD+Z0
	v7SzNviSm5A==
X-Gm-Gg: AZFdTZe0UKIfeePVfuO5q0WcnkqUPZpOqIkDhgQOFSR7nmJaRPlIF1/gUR8UXOwdxAe
	UjwQuP1/ESr6ntK8ZfhzRqj+EC30hXSbXD0JrymbA5t/unEQtm+dBgaPVG46Kdk0JyQgyWleaIo
	7B4ybue1XJX5kH4jj6SHkHgyxtAmWQAhb0c9JcHD5aeXWAnqNxrb+ugicmJQ7VT76SNoH5S6lHz
	iOyTwCAd9gX4YqPukyL+AyzdyjowIoRzRzI6fcLWP8AZyi0e59sL9PdzfPgLwggIH4mufTwwgpa
	gCxB4nic6klNTdj832XojGa2A2wXjtTLR+S1zjHpA0WPqbhJMFkFXqavflw0jAEAPDMHQmG7TB3
	t18GiOSFtJW6ka93EBwVsSOleKxmoxPLSCTK6Ej3yyc1CwF6FYriS1bkVt1gwcuxaR2T/MAFTRR
	jyisDdAeNBvExZIEm75YPzmj9kfDLhOGbtw1tOOdmzyZgJkbYruKYu5qJmOeX6aJAESDW+T1wJL
	ut2Rl7QhBx4xjqYlvRgJ+1v+RCCvMzsJZiYfEMGzRivj3rEW0u1klcXbEWo8sNzeEpVZjZbuR/f
	Igk68g6DKHYpmgmp24ZPx2KuPQfGolFlwiGtx0h0YCAW7hyQCLk+
X-Received: by 2002:a17:902:cec8:b0:2f5:38f3:3f1c with SMTP id d9443c01a7336-2f590b334bfmr4531935ad.21.1797654211974;
        Fri, 18 Dec 2026 20:23:31 -0800 (PST)
Received: from localhost ([180.164.34.93])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f58a21246asm3106105ad.21.2026.12.18.20.23.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:23:31 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: linux-ext4@vger.kernel.org
Cc: yi.zhang@huawei.com,
	ritesh.list@gmail.com,
	ojaswin@linux.ibm.com,
	jack@suse.cz,
	libaokun@linux.alibaba.com,
	adilger.kernel@dilger.ca,
	tytso@mit.edu,
	Julian Sun <sunjunchao@bytedance.com>
Subject: [PATCH v2 3/3] ext4: clear dirty folios in ext4_iomap_writepages() on shutdown
Date: Sat, 19 Dec 2026 12:23:08 +0800
Message-ID: <20261219042308.106000-4-sunjunchao@bytedance.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261219042308.106000-1-sunjunchao@bytedance.com>
References: <20261219042308.106000-1-sunjunchao@bytedance.com>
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
Reviewed-by: Jan Kara <jack@suse.cz>
---
 fs/ext4/inode.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index d4fa1e12a8ca..f0da4c2bc399 100644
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
2.47.3

