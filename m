Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588971;
	b=SSgrzUkK8Eac5LLQLKHbqPTG4E50t4/oHa4QEqcLh/r1kJrNK98TLOZ2iEVyFc/kitZQ
	 78nyRk/OPnk4oor/XDxRbiC3N5KPFfkc0nmpfq6LahYT2d3zURelakJPQd+FX/E1BLGnQ
	 toIDHkk71FHa4HZJoING4nwQHRa9PUAAI0TY0XUKEj+vOiFdV9qZJItIN3Qu6y+ViEe4S
	 1xdwmr7iARv4EaMDa612Xc6FLZLlAgUPh3/90rqIO0VnnpUtnFAxGUdmdzFo3j6Y1Tkl7
	 h0wlmcSfVCim7alboX3yjlmaxABLWoA2c1p0tt7S+od/wCKq0LiKLh7L8K8rlrp5Qzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QSXI+Qip6OeT4y6YYwMLOYtNtJv1LBxeSuMySUAoHCI=;
	b=xalu/SvTWfDF3l8p3a4VL4TbjCCizwvc+1gWO0EB3b6k9lW6DB0lJ8pY91tgyGnqiOGI
	 vOLwzHFek1vPUdCcRXLOh5BG3YKUIvxL7SC2qqOECxD20eSMgcI6glZTahTE7B7ksKi8w
	 85H0q1Xhs4Uvgb4y8jx57b4OWLx36QOhosarl/SRehuVE8pBUt3VZB4fCaADO8N+1k+hh
	 wWB80mxLozVfTk/Q+zRtk6qqj27x9TwGsjtA98++7WxkBiiLOYqK57ybbXJMZmleyj4JH
	 MNEwOh6GgLSR0KVxqBmA9IYGFL7cLESJGLds7P/zOj1yDsaAR5Ij6jDHqA7gWPoN/IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nDU7qpJ7;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B97E8606A331
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 10:16:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B97E8606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nDU7qpJ7
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b5912156e9so254009a91.2
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 02:16:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588970; x=1798193770; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QSXI+Qip6OeT4y6YYwMLOYtNtJv1LBxeSuMySUAoHCI=;
        b=nDU7qpJ7QHJJEk7YCp3YBdFyFMs+KSk5VXwZ/AtXrvRT94qKodTOURuAykGM335Ei3
         4o0h1qxm/ouWUfaUId9/OzwxLMQD3e/Ru0xrcJRmOpKHBw/IEwT3TjLSFOxS7qTNuMOb
         uxrjZ+sIASbIbj/LT0owVCFN9e7DRUBCjBWHYT35H0AlMwfXSKRaZFa+NcgSAp4Er0qg
         NkFIY+fVqQwaG5vzYAmPJuBkBmz77Pzj+Kt58F8C9wHZ9uFCLqQs+O9AjIeNNz96auAA
         imjn5G3nHRoXTIgBg72Rx/xLMrMGFSB4I9ucGvIMlncu/hh81vYCj3d82J7GzHSvIBjT
         jU9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588970; x=1798193770;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QSXI+Qip6OeT4y6YYwMLOYtNtJv1LBxeSuMySUAoHCI=;
        b=0dxX3N0+W/QQVByB/V8Os9hWTguJck02mmHehJJDMg1IsS5eyBIE13MnOC4JBcOP0J
         cWf1BO5fRr1HAqxbn1J7JHeWT3sGscYcyHpPCCifcS7GgvBDT5emFx+PQrat53h7fG53
         YFEllcOGVX8dzNoacxeJg4X3+xtc9JRN230mT1YSwOsJuNLzl7kGQFc+jWEd3wDpUodL
         klsYdWtaJmmJeYUqtvTe9k3iBU32zh5SF2iQrs6biKydbIIhwwe9itpqGtAtkrS49bTk
         /E4UNb5QJ8C91OMsPyQHn5CUqSS7imKfik970320rr4N1gf5JF3OwjNKpLPG7uSrnH2z
         0dWg==
X-Forwarded-Encrypted: i=1; AL+hErGpQ/r7PmaZY0qFN5YVyYFcw6OtMdgDPRlh5cJz6cqxjwICumSPR2B8plhUKbZ6+su109d62F9lv6PC@vger.kernel.org
X-Gm-Message-State: AB4q+uHCtqFpT6uS+b/3CetzCbE0ybanvs3RaUpGvXmxDEypd+s5w4Qo
	EHgNaCGDsg8ChB1lYCZc4bqYPpzn9u0D8EAyB4/7Jcm5ntAo7qIUIjrF
X-Gm-Gg: AZFdTZdDf97s+peNPZyPKwdduV7z4j1gSE3Q+SzlF732597GMIV/fovyLqJP1GqIJIl
	i+1MA6tqcGSiorDCwHmFJjJ9kMvC5Zg+IUsjy0IeDndeANuicK76cYtZzu2xg9T5IT3mCG3PzKM
	8NuuSwseOX3B2S+sUhP/MuPGtJoRANJGhEfKcWlxOnPWicx7uvwIZMPZgefyu9SEpqSPfRuskGA
	mQEnnMJ764iJM8JeaSDM3jW4m2ZkXcmZ/4gIIoPbASSJB1GIANP7yjwUqsoodRVjtcaY3sburT0
	GAHiT3v68YAb5Koq8cbz4ss0QpkMlGd6T50gdLkfntUM5ZOwqWB33FW5vXUhxdAX3bHzCl+ZWTc
	dSS38fH584DUpV50WmIHQmpCLSZ2Oh6+lecMcRPf6zynzCa40FxkMC03rH0k5gCJ0aeX4OZlyuC
	jysaH9xHwn/cnz11boSBVhr811RmV2uyFVRFHjQQxmzHrSNZlzZOaobvAxweFiJNvKC7JOTz3uh
	X84trZO2hN6MJG2+qEYZaoTBWnhGu8LftC5T0w0vAfV3DM79EmOVKGS09EIxiq8IK2EmBAbJPpK
	7uRkm1wfnB+gTQN+MX3kNBmZzCNmqxBYzrLwLXqUQH1mUtTEir74+r+JwFEr9ZBvx8b85yMKly4
	MMgW2nFxPtHTqWpU+b5T+HEfxmyJHAAUOFiFnpsZPuviDG+SbU3oFYjdjRg==
X-Received: by 2002:a17:90b:4a50:b0:3b3:cb03:8740 with SMTP id 98e67ed59e1d1-3b96ffe48e7mr5939307a91.5.1797588970036;
        Fri, 18 Dec 2026 02:16:10 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:09 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>
Cc: Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	David Sterba <dsterba@suse.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	Dave Kleikamp <shaggy@kernel.org>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	linux-fsdevel@vger.kernel.org,
	exfat@lists.linux.dev,
	linux-ext4@vger.kernel.org,
	jfs-discussion@lists.sourceforge.net,
	linux-nilfs@vger.kernel.org,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 04/11] ext2: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:11:55 +0800
Message-ID: <20261218101202.241119-5-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218101202.241119-1-zwwe1f@gmail.com>
References: <20261218101202.241119-1-zwwe1f@gmail.com>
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

ext2 does direct I/O with iomap to the block device it is mounted on.
Report the alignment that needs with generic_fill_statx_dioalign(): the
DMA alignment of the device for memory, and its logical block size for
file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/ext2/inode.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/ext2/inode.c b/fs/ext2/inode.c
index 9a5416fcd8ab..7db0d4f90837 100644
--- a/fs/ext2/inode.c
+++ b/fs/ext2/inode.c
@@ -1628,6 +1628,7 @@ int ext2_getattr(const struct mnt_idmap *idmap, const struct path *path,
 			STATX_ATTR_NODUMP);
 
 	generic_fillattr(&nop_mnt_idmap, request_mask, inode, stat);
+	generic_fill_statx_dioalign(inode, stat, request_mask);
 	return 0;
 }
 
-- 
2.53.0

