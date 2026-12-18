Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589009;
	b=D/wrmgj0p7r6FWeUlukBrwYnarfg6hj5GtNcQafn4c4aFCnokGh3V+FfBsVAxD4wGOI/
	 m2OLDQ7hQJsknPJePFY4kqOOitmS8Fuu0Ztpbf2yqx0MKZwlTdZcoC7t1NPWS89jN/yfb
	 yC7jbaltFGFXf8WQ+QKvj5h9K+zVbZJ03435ZmaUUXJzkbni+cmLzQUanevNlOG1wjEsN
	 xu6WogArmexo2d1FwGoyBaVxlmKvY2tCju3N3FHNjrePOu3OPehl6skwkZZIKZRB02j4u
	 dTTv9xEcuotaZygxhExMlfmytfUkMQZAYqdtWzOJ4h3tduy/OtYp140mf2hyhC3jqQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PSdvValAcH3ZgQQe7uQWSBCGVUA72dk4zn/bf/sXspI=;
	b=V9TzR3iyAcT0vCZhqX/hD81NDjz044GEjORiDCHqs0KH5j7HOrfLMUNCyqinPnNKcmRm
	 KbH2/F0J9b2wxTR+fB5LaZAylwhGiILvNFDAD8sTy2RKIhs9HimogA74OinB4DQEWlMyQ
	 BkFho8qQxmM/8n6PJ1/xnvM48kqVIFw+26qySrcr0D21d+Pu26HjAQl+MX7iUF4v/iuQd
	 pdEAUyjwxIWW/D5pp3+y5/+ER/CzVdYQcrdUNuE/l8XDitPLS9Qnev3M5I/w++ofbJjC3
	 G9ralxw7i9B3NqkTqGUtlpG4Z12iorBhBQPMy8OxCieYIMVTCa7fTWnsczjiWU6n0fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="CDQ25/xR";
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA7D1606A332
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 10:16:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA7D1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CDQ25/xR
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f09190e85fso1296435ad.3
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 02:16:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797589008; x=1798193808; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PSdvValAcH3ZgQQe7uQWSBCGVUA72dk4zn/bf/sXspI=;
        b=CDQ25/xR6tZo2ad8qyd8VFnkx3rRiuvCL4vbAF/Jm9zEU1M6Ii0aAE3C79aVZdUXj9
         9qL/KjnntRe7+Ktm0ktQn7lhtKgU9x2CqyLJ7PoBSQUJat6wAIPE5myqFAdy9ba/+zcl
         smJ6zAUPTAQzz+hwB9lbjfykhv8RSQ8K0GUOLnBmzpoaE2LYN0nT8buFBp3HTRgk02Xb
         TPzBubcFmDV4smZxJiqhIlerefy72XYtFIQsG8JZaXQeUxN/5nKLvN3zBcQlfBR2D5j5
         XwalzCNT/rhToTYVqzBP3TUvpDjv3N2Q1jKzgUCQMmI9oFsQGpnw2reJXiN4rZi4WOZ0
         wCkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589008; x=1798193808;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PSdvValAcH3ZgQQe7uQWSBCGVUA72dk4zn/bf/sXspI=;
        b=nu4sRRA86PcNikHq9rbo++TjXuy59UuHf/xPQtgxnQUMSVtruZSIAlsFJJAV6V2M6H
         oZUUXMu1RxEubWGWw9L9RUe8hk9gRSQn4u27cn4UnOhvoq3eyD9vGQNdUFyvdpBdGGUx
         jwdCJPuBZ9jjygYpE7B1zluHpxsGbnPEn4AiHJP+0avMY7au+yPIS8aKPM/gLba/nyP+
         8h88PIqWwa7U6FYjys6IWUqmJ2Py8kNe7VFQD28GtwR24u7VMBpASxjxHbLt/lS6elnj
         dVijPTs2yyvnUn/Ub8aXbkK4RPq28/dguOn3vAp/4yACm+MvV6L0tYzUHBgO0yxOLgNk
         WUMw==
X-Forwarded-Encrypted: i=1; AL+hErGbqV5ElvbQPTvwnpGaaQV9eHKPbador8X2ko5E/2FyTXhfSPAtNfa32qdNY4SrKEIBmJNGBqmFyXC/@vger.kernel.org
X-Gm-Message-State: AB4q+uG+yT0JDf0huBqYfsOtVwArFuPN/kkemvs5avNTK6YE2q/eN63F
	mYzAHi2RA+vqSNczl2V5pCF3vUclKrPNtfgARuNMarvTRjdovWfywfpL
X-Gm-Gg: AZFdTZdG8+uI4WAp2ikBC+kOk2r5U3YQcov8xW7M9hI/zuRdKOgb94rigKU2jfxdqwk
	mBN3m6o9PJyhBZm4pI1rgnhi+liTu2BfSpPLUrA2gnCcLr8oKw0FT1EFKk1rKQ6GdNZgNz7LM05
	BJ9WKuXW6vZ2IRNTfFmlWdoOu9QP5aq96EcbSKaD3uIMI1jgcgl78+jTbhFqu9CzBPWjqUmmU+K
	114mClAPLDiEqfAuwN7sZ9yaE8I3xQQYpWotm6V0Id5d+YvDWNonFIaWQNEsrXeGX3eoPy81nTx
	oPRPYiEDI7ZoFzZABEh5tN0sf9PVLH1fx/wENeOA6d5VKmUJ/L+idHvFkaAD/E/DjaQpMSBtdP/
	UUiiG+mbVN1FAT0ujIfHRo8BeG57sK4+DvsDuXJd2wqpIT1DRtZcrgENQUyz+lrtW3RZSSqtf6S
	+F0XdZ+wq11KiNSus/qta0N+Hmh9ImuDFzY8nRcQjZk5fZ6DZFem2IxIO2HVrZeB82O13pObZzM
	FbLmXHSvJ95W91+j6f2zzNI0xkK8keQDXwpnvVBJeyd0lYtCXWYIK1OkCYC2/GRjFKzvc8wE5cg
	ynHu9n2QDGt4Y+qAlRhvUKSGUM/P5oQFd6nlygFdHHk0XpBNfMr8yibMQxYRzZaEneE1JVRa2x5
	zoA6l1vPl2uekA7phGjEIXHWU3BY+hwMwXhyTm24=
X-Received: by 2002:a17:90b:2d8e:b0:3ab:a188:b898 with SMTP id 98e67ed59e1d1-3b96f5b7220mr6649371a91.2.1797589008261;
        Fri, 18 Dec 2026 02:16:48 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:47 -0800 (PST)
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
Subject: [PATCH 09/11] nilfs2: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:12:00 +0800
Message-ID: <20261218101202.241119-10-zwwe1f@gmail.com>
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

nilfs2 does direct reads with iomap to the block device it is mounted
on, and turns direct writes into buffered writes.  Add a ->getattr for
regular files that reports the alignment of the reads with
generic_fill_statx_dioalign(): the DMA alignment of the device for
memory, and its logical block size for file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/nilfs2/file.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/nilfs2/file.c b/fs/nilfs2/file.c
index d1bf52b00349..9baad1b8654f 100644
--- a/fs/nilfs2/file.c
+++ b/fs/nilfs2/file.c
@@ -190,8 +190,20 @@ const struct file_operations nilfs_file_operations = {
 	.setlease	= generic_setlease,
 };
 
+static int nilfs_getattr(const struct mnt_idmap *idmap,
+			 const struct path *path, struct kstat *stat,
+			 u32 request_mask, unsigned int query_flags)
+{
+	struct inode *inode = d_inode(path->dentry);
+
+	generic_fillattr(idmap, request_mask, inode, stat);
+	generic_fill_statx_dioalign(inode, stat, request_mask);
+	return 0;
+}
+
 const struct inode_operations nilfs_file_inode_operations = {
 	.setattr	= nilfs_setattr,
+	.getattr	= nilfs_getattr,
 	.permission     = nilfs_permission,
 	.fiemap		= nilfs_fiemap,
 	.fileattr_get	= nilfs_fileattr_get,
-- 
2.53.0

