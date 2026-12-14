Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253538;
	b=sLn6uGpwKha7tqzlFlJdwgvd3bNK4G01GKENTdruRZIhqmfNfxEgfCAibVnXVxyd17JZ
	 qWRFhnBafNI9Nf0+faIeF5bPXpoGBfOLiAIFOiGht2zdtz/F9tbU1sqYzNnBDEr/vST1X
	 sH0oqQhAAx9V0ZWU8aU6cqucPpEE6a8Yqgg2WTL1qJd9CSAhNWwn5DwNqE7r8X20tOoeW
	 CtJ4LByPUBc97a37f8e6DUNuatdI+FdiD9dRc11FYvIf+cScGViwVV/22vyxo8VvjVjoG
	 k6+y2vfKn2oNFwgdyurmxAr3l9sbJwa+6a4jXJ7BsFSeZpIEruKJZmDhvNOFaa9QXEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=42/MWS3k8CYfHx2XY63JOzQC7YA7NDlblklzRXBC9LM=;
	b=nVTZcJ3VRD7WBtEKz8sTMp5vgIlEnwLcajvojcBb0XXwDePD9yNXHixOQjb+ibJOuG+y
	 KNY0OZnc0UDnB8kKhm+SMEhKxWdFlfrfhMahQancnaVk0KpbOIQWxUtlEuB2Zv3nqObvg
	 NClKZEJDA1RQLLOdzaeeAvDKs9CdUeL+Roks87wwOUAPhKsWP1KDBYlAZ6gawxQrSSMNh
	 xAPV/FIzaT6NXrNxb+KlgojutwHSMwrtsDXnk2HNk+MIU5IKEIQFfVtdulyRZeKVuvb60
	 e1ofynJf2Or+Arh1yHWQl3Ru7SxpGtgKYYVIDZOolzSNg6Sz38janLi4YqrWvTiN1Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=MQdr0X6D;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9888A606A329
	for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 13:05:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9888A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=MQdr0X6D
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd81927addso8558935e9.2
        for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 05:05:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1797253536; x=1797858336; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=42/MWS3k8CYfHx2XY63JOzQC7YA7NDlblklzRXBC9LM=;
        b=MQdr0X6DmuviOSaYPzd3Ut1/1s3mXy08pF4m8Kv1X5Qkv9Vzsv9KE3F7DKRhIWN4Vo
         0SCj4STDZuN1KHrAJ3DtuX2NGAEMG5Mwta+6ifGDsUQTV+D5EdSNEyAYLghqtBYULSj9
         nXKoLc5w6qXUyXKvGluMPf+U6FqVg8xknyDahRufZ7tS80UjuMdOyVffu89AlmUBalh5
         7YbEntwEcZk+ST8wwoIFnvo3GU+l1TFOcFnBHmWsnwVPQL/TvfEeE6OW5wfqAQpvSJSk
         IzyMU4UJD97quZmxa/8qqBHTSeoE045N9W9wnZHtXTC6HwgDYB5VyYSDyzKNP/oqWlrQ
         ieDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253536; x=1797858336;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=42/MWS3k8CYfHx2XY63JOzQC7YA7NDlblklzRXBC9LM=;
        b=k2ZEKS4obfPM2bIQtd7ooFUFhGukLECnO0N0WUVRvn/KaDTGYAt3YwyuGgL4RK9JEt
         DhSJD7AxQ42YGq3b7zJX1m7oEUrNvUu51oHxOhh13FILvd4G0yAdLJtBjdFpyuI5bRiI
         QhfelCU/wMl10aZXLUb/iFxbs7GxSHBm7wc8LP6nsBdUQlVy1fisE2rCOR0IwOyQIacT
         f3DspRgzcRxu0kfSCG/rTXm8VDFKjdOVvT+iKKZ+hmw0g6y0eMR8gXE/tr+zkmQd0ITO
         5eR4t49bWu/aEschqaGTlhX0G0ZlOGKOJ+7/lr/rD/x84F9USNrw3p8ge8ebE6AWm5m+
         qaYw==
X-Forwarded-Encrypted: i=1; AL+hErEDzDIS9rxuzsq97kJmYTb2/FrtX4bLrqYwgMRrRlDWmMndF8fed7X6HreWqwAav2vg48GUZ+IZ8Sy8@vger.kernel.org
X-Gm-Message-State: APuU4Z/qDcpvyheTeQeeagNJU/XzXRfFD2o3QIYVr9kOLTi5eEu5Mbs6
	F6gWDaUQhQrbx0WAZDzPPciTDIQkAc9i5Z5B5DnLGj0VhMRHyYoEBV0DM5IsMZ+gafA=
X-Gm-Gg: AZFdTZf91lEbcYzBZia4P19TFSjKNRzBWxSY5KdQJyfMnJ9So1Gi8yNmA31X/xWxKAG
	dcbp9KGRw+0q0W2/lDxi/SGSpPtDdjaeaIOAKwSCqVzyFbiS/+2PWZk6+wVTrqhPdKRlRoSsHh+
	MRNBNI+3DfFl0AyYsF4rxEq+7Rl2fNUv4rrsmDS7PGSgMKo2K+6xXYBuqbkl4ixKKtWZxsPn2B1
	tlLf7YX29iaEffnRNkbKdwPDwzLei+F65WCEV8xJuiFKMKhKxHcw6z390SSWhR4nxL0JZktAWLc
	LTnNnBKwMl6kUKsVERcf0WCnRe/P75VdYKrclVJSqe6mLFxuBP4if8gETkJsP+H9j2+PbhV1VlA
	+BTifPF1KzBX7dZUgBsXE9GefwD7AnKnBIAt5Fj93OEi+zE1rgswbglbaAIQaUhbGpcurJMVR/B
	jn8nmJdMdPhVJZylDYdn5p6IcZibYsp8HRpI5sQOLCYSsOsyaWiEIkA2qZ45BJucdi0q4QC0grP
	9bB6sRKdK3IPszs7jiXtzWJ/bVYedYVmqJa2mNlel1sFsF68zCWmnwol9xZdJo3tr3j5PApMcbF
	zq/mnqbx8p5xHIacDElp6nlX
X-Received: by 2002:a05:600c:638f:b0:4bc:3399:c9a6 with SMTP id 5b1f17b1804b1-4bc34d5c851mr120517445e9.16.1797253536035;
        Mon, 14 Dec 2026 05:05:36 -0800 (PST)
Received: from fedora ([2001:1ae9:6617:a200:4752:c78a:bea5:1bc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd819962f1sm74423195e9.4.2026.12.14.05.05.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:05:35 -0800 (PST)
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
	=?UTF-8?q?Petr=20Van=C4=9Bk?= <petr.vanek@e2b.dev>,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH v2 3/8] ext4: restore inline data when converting it to an extent fails
Date: Mon, 14 Dec 2026 14:05:21 +0100
Message-ID: <20261214130526.1892040-4-petr.vanek@e2b.dev>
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

ext4_convert_inline_data_to_extent() drops the inline data before it
maps block 0.  If mapping fails, it truncates the file, but by then the
old bytes are only in the clean folio 0.  A write that starts past
block 0 never maps or dirties block 0, so once the folio is reclaimed
the file's old data is gone.

On a nodelalloc mount this happens whenever such a write fails with
-ENOSPC on a full filesystem:

  mkfs.ext4 -O inline_data /dev/vdb 64M
  mount -o nodelalloc /dev/vdb /mnt
  xfs_io -f -c "pwrite -S 0x61 0 42" /mnt/small
  xfs_io -f -c "falloc 0 64m" /mnt/fill            # ENOSPC, fs is full
  xfs_io -c "pwrite -S 0x62 4096 4096" /mnt/small  # ENOSPC
  umount /mnt; mount -o nodelalloc /dev/vdb /mnt
  od -c /mnt/small                                 # 42 zero bytes, not 'a'

Keep a copy of the inline data and restore it when mapping block 0
fails, as ext4_convert_inline_data_nolock() does.  The -ENOSPC retry
then finds the inline data again and converts it properly, and the
truncate that follows has no block to remove.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/linux-ext4/sashiko-outbox-240817@kernel.org/
Fixes: f19d5870cbf7 ("ext4: add normal write support for inline data")
Cc: stable@vger.kernel.org
Signed-off-by: Petr Vaněk <petr.vanek@e2b.dev>
---
 fs/ext4/inline.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
index 360c06441c8f..c94bfebdb877 100644
--- a/fs/ext4/inline.c
+++ b/fs/ext4/inline.c
@@ -24,6 +24,9 @@
 
 static int ext4_da_convert_inline_data_to_extent(struct address_space *mapping,
 						 struct inode *inode);
+static void ext4_restore_inline_data(handle_t *handle, struct inode *inode,
+				     struct ext4_iloc *iloc,
+				     void *buf, int inline_size);
 
 static int ext4_get_inline_size(struct inode *inode)
 {
@@ -594,6 +597,7 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
 	struct folio *folio = NULL;
 	unsigned from, to;
 	struct ext4_iloc iloc;
+	void *buf = NULL;
 
 	if (!ext4_has_inline_data(inode)) {
 		/*
@@ -643,6 +647,15 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
 			goto out;
 	}
 
+	buf = kmalloc(to, GFP_NOFS);
+	if (!buf) {
+		ret = -ENOMEM;
+		goto out;
+	}
+	ret = ext4_read_inline_data(inode, buf, to, &iloc);
+	if (ret < 0)
+		goto out;
+
 	ext4_fc_track_inode(handle, inode);
 	ret = ext4_destroy_inline_data_nolock(handle, inode);
 	if (ret)
@@ -654,6 +667,13 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
 	} else
 		ret = ext4_block_write_begin(handle, folio, from, to,
 					     ext4_get_block);
+	/*
+	 * Block 0 is not mapped, so put the inline data back: a retry would
+	 * find nothing to convert, and the data would survive only in the
+	 * clean folio.
+	 */
+	if (ret)
+		ext4_restore_inline_data(handle, inode, &iloc, buf, to);
 	clear_buffer_new(folio_buffers(folio));
 
 	if (!ret && ext4_should_journal_data(inode)) {
@@ -680,6 +700,8 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
 		 */
 		if (inode->i_nlink)
 			ext4_orphan_del(NULL, inode);
+		kfree(buf);
+		buf = NULL;
 	}
 
 	if (ret == -ENOSPC && ext4_should_retry_alloc(inode->i_sb, &retries))
@@ -697,6 +719,7 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
 		ext4_write_unlock_xattr(inode, &no_expand);
 	if (handle)
 		ext4_journal_stop(handle);
+	kfree(buf);
 	brelse(iloc.bh);
 	return ret;
 }
-- 
2.56.1

