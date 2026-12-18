Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588986;
	b=fCiWsyYslmNq2lipURaj5lmqU30R3JydHduRHcvbC74lGcZUrIBnQmrfW0tKaR7+83M9
	 9BVfsymO39yVhA4YrDr4BDehVaeuASwDv5VYwz6Z95TKznSbjdjL0HltYdKHUMnR1qYmT
	 6LkFamsL8PKYR2x9xqABg6pufdR4odjt61t3GJ+/sreHHKiwpu9+XT+bwu2Br1g02SADg
	 vagPZTQj5aO2F0qH8GN1TzJ6tDeOeA2pD1pbtnyFBQ3m3SHfovYHsjoS2A+GjqeZR506e
	 cdioIHFJ4v8YtgTkzbD+pluTBl6sK5VB1b1QUXHzwIShDyKDdICwq7srP9IPxaWui0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c0gra5h3nHt2mmxx8JiCDv24m2aHx1tGR1O2lxkvWwM=;
	b=GJ+yl9qygJUtvEVmX41Y6/DIh83S2WS0PuF5fGiGO/gHFxLFZ7ZnSKpzNc8nvWVbBaZZ
	 8EUzPXJSTkDej/wW+9NDPHcsfA9Ppq4B8STB754AlGqMBLsUlKhJeU/00sb1Pm5n+2yYB
	 3zmXY4uYvJI9prXbVfwHf3IJsSEZmLFPl6hntrD8JmbztCk8T3SlScsVzzuprlW+Il+Up
	 lTlS/996QNBVy/748uNh7NMogQRY5mRarwecL94CpKDGAW51Rn+R3Ah7a53g7Zjm/ca08
	 /hOhVCQWCxcxHjb4/qvLUW7O4zei7KJtkHyqReL0UsyiAgwLAn5pZCMZpPTZbQFk0zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ANcTs2Hm;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F7A606A32D
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 10:16:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02F7A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ANcTs2Hm
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e3ec810d05so67532b3a.2
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 02:16:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588985; x=1798193785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c0gra5h3nHt2mmxx8JiCDv24m2aHx1tGR1O2lxkvWwM=;
        b=ANcTs2Hmd1JYstds9c4FAbc081kf+CqKA411L5MRi3pvsnT9ZEmbZAiNf5kT7zW9U2
         74VwUH78dAkA+QJp56hpI6IIQ0PEL3Ae25IgW/A+F+x5Vl5FvAcli6FdQL0uOxIuZzLs
         0p5U+CjBlsk5PEvPjRcFSJTyzpfANqKKZLKXdqcX2wc3tFWYF+RQryNo1HpkR/Jz6mlb
         Rwr9PBt0eaNNKM9m75ABEVO8WGNjY9RspeSAv66t1jh43kryKLcqrZK2bRuYnIQiFsf4
         wSFtRNMCVaLvttc6XN77OTgyNkbpYdGA4JoPhV3vTagOhqo8WXmCaykwD/jIOTiyznXQ
         05Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588985; x=1798193785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c0gra5h3nHt2mmxx8JiCDv24m2aHx1tGR1O2lxkvWwM=;
        b=zgx2j60y2thpYGaq11Y5uOunXbc+zAlGTXdkqLHzzYB6Zxka7pIEliYROvlpcmDfeT
         RBJJmjxUQLCkkm28U/pym459l6WddX/0P2kYAHWICwjD3XfvuIfD1ITSBpjsroUAd9Ac
         ZSVu+oynPuiw+KFYGMZ9M92snti0D7Dn7jfCpS1xhKJCXGe7/H1J7yYAP8yynJ6S9jZK
         VmCIFs1Romjlqeqkg/JRl2E5QWs+xdhMjy7N/O063qdQO4E8R86t8IB4WA0gSim2CUnT
         O0aPSXgT4C8dbkK1n9GM7L42L1IIRJU2vVZ2n2P6AVCHXpWi0cBSOBzLcejozvVQuC5b
         5+YA==
X-Forwarded-Encrypted: i=1; AL+hErHwB0GmeDooHXAyvEvh9vst7mwKKauiNpBvbmg4EosibjiTSadFGdKfEXOqVuQLFVJy8R5DDTAsvNRj@vger.kernel.org
X-Gm-Message-State: AB4q+uHb4EZsuqQ2ulMnn72+grwGxRWPI1LQq1R4VuQ1gXgw38Jv98/a
	jG6CSkWyi71gw9qxSHJBeiiE2ORJ+2qAfxGtaGiq9mpqK4o4RhJv9L4T
X-Gm-Gg: AZFdTZd+QSrpzr1jAICIN+3sggxRxJfcNjruJGb2ES0vVIaHKpbqHP7MqFq2gzfttCa
	btStNU6XOjV87d4tWxUI5pBawNAnwVvgLiURWlFozO+E4G8xY0guD2Cqxc5tG2xogn/pxkgvDU1
	sAP7LygosC7NW04jXIILdYHvQUtLQqmZ7inNBdQZ8094EcohVx9LSR7NePWUZcWzSoM9Vb6gvBd
	+xvQdDS8YNNrGREpJ/2OI520xE/2uXxaBU6SKBW/jJWRhNeD+H/U4MyygPHxhRz04YsEYtXeTsz
	ajE91kMArvdI7r2WobzZ+gj59yvAeFdFpfdRHbkpT8FEw4fYUMLjsc0TWktszV2xq/XGAp00Iaq
	aHWmapmFpRRVLRMnT1HYYpOHCFLQkZVUo9NhmlG9Rfpikp/mq0ud3spdNmYRUkCRN+Xh7su6DTH
	4nwgSWTGCo+FFsT1g3gATWnfEq71JD89wLgC3IemBd1cjiJVe91MNwn7Da4nUN0VV6Sh2RhnpdM
	zquqqHubmQB+BFnYUW2b2B0U0TFk2O1jQaDPMIIIGWO5xTjAWcWMpLBhBnpU0xVbGsc6ExJsImA
	zWK3EcMTl4xIvz/hGmYQ2FP5aBZAKMDXyUaiooZ9o/2yteaJebha79qrgCX7Ny4Zr67fD/ETwQe
	T+fNghXrF90yRvLxbAbhlCRXlnO7WGXHOfYOI
X-Received: by 2002:a17:90b:35c7:b0:3b5:29e:11bc with SMTP id 98e67ed59e1d1-3b970027898mr5907397a91.6.1797588985346;
        Fri, 18 Dec 2026 02:16:25 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:24 -0800 (PST)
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
Subject: [PATCH 06/11] hfs: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:11:57 +0800
Message-ID: <20261218101202.241119-7-zwwe1f@gmail.com>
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

hfs does direct I/O with __blockdev_direct_IO() to the block device it
is mounted on.  Add a ->getattr for regular files that reports the
alignment that needs with generic_fill_statx_dioalign(): the logical
block size of the device, for memory and for file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/hfs/inode.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/hfs/inode.c b/fs/hfs/inode.c
index 40c169d67664..8e3ad35cafe7 100644
--- a/fs/hfs/inode.c
+++ b/fs/hfs/inode.c
@@ -744,9 +744,21 @@ static const struct file_operations hfs_file_operations = {
 	.release	= hfs_file_release,
 };
 
+static int hfs_getattr(const struct mnt_idmap *idmap, const struct path *path,
+		       struct kstat *stat, u32 request_mask,
+		       unsigned int query_flags)
+{
+	struct inode *inode = d_inode(path->dentry);
+
+	generic_fillattr(idmap, request_mask, inode, stat);
+	generic_fill_statx_dioalign(inode, stat, request_mask);
+	return 0;
+}
+
 static const struct inode_operations hfs_file_inode_operations = {
 	.lookup		= hfs_file_lookup,
 	.setattr	= hfs_inode_setattr,
+	.getattr	= hfs_getattr,
 	.listxattr	= generic_listxattr,
 	.fileattr_get	= hfs_fileattr_get,
 };
-- 
2.53.0

