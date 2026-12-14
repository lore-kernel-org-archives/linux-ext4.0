Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266187;
	b=GXmrSlklBXYHoUtGte3MXrPAd/c9HS7fOS3g4Vdlafmi6tGk0vUvqjUGQnPpyIdzXZa9
	 QIEls9qTM+Y1J46dWDXlV2P373KCNazq7Zi2eLdYrN+3lE8e+kzHQcOABrGFlg0ZoWT9e
	 PjYvhfVnQoU40eI0ZsiKJIYZc5c6fd12iMMgtO3h8U+++1H7CbiZc4vanohaOTxDXPpa6
	 9E2jQo6I4EmHc5GYPmwbG4JxXxSQ5FC/sXOnpnzsqB/38jX96Z1jlE4DhXF+C+0pT1WYg
	 upUgpqMj/Arlu2A/frFCm/sWYiJUUrra1n8xhlYtSZEw4Wawmhp9jD7bk9ErVllLjsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266187;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=yIn9Dsnensuiq8R0Gt8VHiBx2cIRg74ToAEZPkqsX7I=;
	b=YjQ6AgsoTTq9rfAciHz5T43cBgDJhqyp+aoAGVdqf2vGaey9Yws4hGZCxfjmzJcUyimX
	 5KgxOuD/EDHmFRyltHadS2rbTxHC6p6hk/WCNyCblKTsLDGh6WzQEDHfclaUxRAvAJJVt
	 hA9u3qloSguB0ItmLgwOi0bKzRGZ00JBsxfykHEdr8bu0NaSELvARsCruMlMTJuG03SsZ
	 whybmhQBq/uSnD2h+poZsdlrU02iwit7rAxGhJ4nlOXACyy6VRa9c/WtGs2OqyfCvDbDc
	 8QYop19uqHYhzUT2Od3HRQITE4jCSg0NinlyRi1dujnFrsPpwhS7yCVwbzAN3G+1WnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hsHSKVSv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E793D606A6A2;
	Mon, 14 Dec 2026 16:36:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hsHSKVSv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F7E21F01564;
	Mon, 14 Dec 2026 16:36:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266186;
	bh=yIn9Dsnensuiq8R0Gt8VHiBx2cIRg74ToAEZPkqsX7I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=hsHSKVSvR7IKRJnMZ2cwbC3k6GFYFkFfDZ+4Gjytb9dTX8sQaIKE+nhV3GLBSCasc
	 iK72oO9Uylsvay7dnmIejVA/XBvrdMlS1DgVqJHPIMyDA9YvgaBZMIDAiy4R3wwz5N
	 wLSJBwpAIj39ZUJMqktyqz5Wk1cBW+Uykimmw2TfvZTrvgr7aSMS6+mxuNcal7no35
	 mmz+12UOFaEjmyPPAz6sKIagi0Luw1J8UnrRxDmHZGWQpa9pnvZdnqJwFj5o/sBAHq
	 CyBwvfB6jUdk1QdQbNzoyZfF6FMcOTMjGMwkZoXjMbBFfuRN5rV3xI9lBbBrma0wl7
	 MLY/CUaz48YLw==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 17:35:45 +0100
Subject: [PATCH 4/9] ext4: use vfs_fiemap() for EXT4_IOC_GET_ES_CACHE
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-work-fiemap-kbuf-v1-4-f7b64765130b@kernel.org>
References: <20261214-work-fiemap-kbuf-v1-0-f7b64765130b@kernel.org>
In-Reply-To: <20261214-work-fiemap-kbuf-v1-0-f7b64765130b@kernel.org>
To: Jan Kara <jack@suse.cz>, Christoph Hellwig <hch@lst.de>, 
 linux-fsdevel@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
 Alexander Viro <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev, 
 ocfs2-devel@lists.linux.dev, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=1771; i=brauner@kernel.org;
 h=from:subject:message-id; bh=KfiWBU7UlDxDFNQss8yoB3QVjqDare3kCkFGDf6Dgrk=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIBrxw4im4QuEuguR+dVBIKMtTXBqNQtVVwu5h
 LR+afK7qhCJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayAa8QAKCRCOsFbVPuyx
 LYSZD/9UjrJRK+INxh1+0eWrbsMIG42N3CyjUSzT9iiBD/d2kKgymFCevKcIDQW+5wVeToPfInU
 75Q0EcP4BNidI+wgIuU69jMTIszc0U+JlbjVgGhQr2t+7win2wPZBoI84BkjYNSDw9AGLdsJ2Wa
 C/LFbiqbdcYS523PKrbQK40IScr0OuzbPLpf6pO45JT1U3ZXkjbkXVO/Nuwgo+9dxPfnkmZ3PWs
 0pq14957k9pLMjI3hm8izpk138oX5B428DyQnGbOUgsynKyC7au3QK4vbmiKT2iWKyjA2IfAWM0
 Tv2iy7M4+4w+eH63W38ieJFNzV9k0Ozoo4/2FivJCCgxg84RmlkC0GnKHFe+NVaUIu2VYoGbHPL
 YOM/cK62r4Y0f5/O99xjbJZo7YYy4+kpAuWXXpayDu9P+ck4DWnV7nR78nMOC/TEzHxD+xsdfaq
 4eH5DzZbCkSbzrL8uQ6BbeGv3yBMzpMXC/aH+2xfnX9+ws5Sv//iWAMScLTCL3PwTSKBGHpDhnm
 +5AXuKE8v+1x/b4dIREVOCY27FlkyD+TTBkar+EzVNf5OvMsVtRywO+aB8XxVcbo8zCtO1Mk1La
 OjvVc37M+iL1rgHE06BOE1uxzbr7wYkjFG3I0H5/QZr10i8iBrLBkuKJO7dwaCvOMkxLPEIsz+T
 G+mW309OYU9q1EA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

ext4_ioctl_get_es_cache() is a copy of ioctl_fiemap() that calls
ext4_get_es_cache() instead of ->fiemap(). Use vfs_fiemap() instead.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/ext4/ioctl.c | 29 ++---------------------------
 1 file changed, 2 insertions(+), 27 deletions(-)

diff --git a/fs/ext4/ioctl.c b/fs/ext4/ioctl.c
index e8e579498c99..d50e0fc4c83a 100644
--- a/fs/ext4/ioctl.c
+++ b/fs/ext4/ioctl.c
@@ -1038,35 +1038,10 @@ int ext4_fileattr_set(const struct mnt_idmap *idmap,
 	return err;
 }
 
-/* So that the fiemap access checks can't overflow on 32 bit machines. */
-#define FIEMAP_MAX_EXTENTS	(UINT_MAX / sizeof(struct fiemap_extent))
-
 static int ext4_ioctl_get_es_cache(struct file *filp, unsigned long arg)
 {
-	struct fiemap fiemap;
-	struct fiemap __user *ufiemap = (struct fiemap __user *) arg;
-	struct fiemap_extent_info fieinfo = { 0, };
-	struct inode *inode = file_inode(filp);
-	int error;
-
-	if (copy_from_user(&fiemap, ufiemap, sizeof(fiemap)))
-		return -EFAULT;
-
-	if (fiemap.fm_extent_count > FIEMAP_MAX_EXTENTS)
-		return -EINVAL;
-
-	fieinfo.fi_flags = fiemap.fm_flags;
-	fieinfo.fi_extents_max = fiemap.fm_extent_count;
-	fieinfo.fi_extents_start = ufiemap->fm_extents;
-
-	error = ext4_get_es_cache(inode, &fieinfo, fiemap.fm_start,
-			fiemap.fm_length);
-	fiemap.fm_flags = fieinfo.fi_flags;
-	fiemap.fm_mapped_extents = fieinfo.fi_extents_mapped;
-	if (copy_to_user(ufiemap, &fiemap, sizeof(fiemap)))
-		error = -EFAULT;
-
-	return error;
+	return vfs_fiemap(file_inode(filp), (struct fiemap __user *)arg,
+			  ext4_get_es_cache);
 }
 
 static int ext4_ioctl_checkpoint(struct file *filp, unsigned long arg)

-- 
2.53.0

