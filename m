Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502417;
	b=nfnzYTjF68/A7SqEtAoODYp8uqUERZV17ts9fAg7Ri8WmeH0YrW2CVEe3tVBZPYTNmP6
	 tc41z2k/E4MOOIDM/tJo9id6T+H0HwGS78FJDbUZWpQz6ZWhGhO037gWqOR3mRPAB91P9
	 hoqyAqiSATwUTMsR54Qp320ysl8lSrS4bbcuAVa5GRkwBFGLJHF0DgrKZd3c1eKowB3FI
	 MIbMHk1nJsrD96zuDX7zBIGilv0cL/ENoX8k7pfAyeQQi/e2jGBrZmqNYm3JS/kDWgzxD
	 W1CBXCwX7g1yE3Nx3SGaWOkCLRLE1ftqBMzClPh4GY62DWxyY4UnexKVL9p6VBMsnJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502417;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6CMVM0Qqh3h3aw4mQ7QYIdsI9Ach8ju/4xDU7kv1RfA=;
	b=D5TESnSiPkDSeZfOMnamvKEmqgiCFZ3VKNC/NkF+ea3yrP1+H8k0X0GRNJN/rTHX2HLp
	 42kVTdjIh5U/rmH6YmKcuLqpJkiWMOABFVEttuTCiBqZO4f0clhodU7bD478o9q8PvzdB
	 KB+B4FmlR9hJp9S8hKDMEKpKm81yfoCw7V8rODS7+5nwtsMp4Fbj7yfOXtDKiiXpkbm+h
	 YA4XphupPkIdflaVA4DYJ4KKwArH7V9KpFsVRANb+WT30d5vRwQD1iBnHGBospNZz2wHV
	 nU9nT+fiKethGoFJy0WgjOeozUqpJIcZlH8AAvX3S9RKk8VMLZ6pu7lxt6ap4egiiRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nBOFxVq6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBCBE606A32D;
	Thu, 17 Dec 2026 10:13:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nBOFxVq6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9397F1F01564;
	Thu, 17 Dec 2026 10:13:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502416;
	bh=6CMVM0Qqh3h3aw4mQ7QYIdsI9Ach8ju/4xDU7kv1RfA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=nBOFxVq6qI+af8TK/zWz8jwhXmIeg44pzwRsKtPqdP225WCYFMv6lMwLF2caR4ZLJ
	 P0UzNxHepM+pS3rJDm/vlbIz3T5cSQIzSloQniQayYRTWR9Gm1ly6RX/rBgOJqr4uj
	 XItd4208vtuJH2KMIkT4L4QidbgMxQvZZ4zu/8HmD+Kc/OEH6YQkYJZ9nJWSdiYStc
	 wodeX/got829A/UT9xlTF8X3B/O9Oybp3ZsiOIG2m4mSFz/sdoE+HJZai9UaU9Zajv
	 vIBJEfANDcFRZ6eAH/Vqy50qMdUsPWlClxUDKdTe5PZqmCDweEDZRm/nteuCDCITsI
	 UYnnUTxTnlsVg==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 17 Dec 2026 11:12:40 +0100
Subject: [PATCH v2 06/12] fs: add fiemap_ioctl()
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
Message-Id: <20261217-work-fiemap-kbuf-v2-6-2ee947d01c84@kernel.org>
References: <20261217-work-fiemap-kbuf-v2-0-2ee947d01c84@kernel.org>
In-Reply-To: <20261217-work-fiemap-kbuf-v2-0-2ee947d01c84@kernel.org>
To: Jan Kara <jack@suse.cz>, Christoph Hellwig <hch@lst.de>, 
 linux-fsdevel@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
 Alexander Viro <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev, 
 ocfs2-devel@lists.linux.dev, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=3348; i=brauner@kernel.org;
 h=from:subject:message-id; bh=4dukQJaMjDsoE4yANZGx0I7dBu05vDzBOAbb7F3blqc=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrI7WwEUAlWGNjuGyYheZ/n1bWEUo2Gwgm13goF
 zQIKWclc7KJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayO1sAAKCRCOsFbVPuyx
 LejzEADb9/E3P/Van3sce68Kux+jeCo8pBIm6Pin3OqKjc3/Zg/5J+BtARZYEufijv8OoJ8Nzxu
 xwU3rXXus7SwzNrmvGJVsqnkW/evKDNPyeqQ5vju1PiTaWuIikelOpRtJl7ByefyBtip7v81jQK
 q3fwDeYz1W9xpQvhn3KsaSnMXdSNrS5gtUQmmYYyzFDZusUSc/TlYNzTSFmfcCx5FoVZ8iPA6gg
 xGYVQ9kXvwEoSHpinhEe5K8Of+LBPuOKhR7ewk9EK3gRqSCojAWV0pLXZvYpnPa/S/hFu2Ti6v1
 JTnaEHLq7nni06XrxvrbYhMnv3tWkz+0J3rCL68+LmJcxC0MajWSA58UjDnNEzZwh7tZZ7Rb9BA
 wqq7JGN/RXiBcgjWgAc5mYzfjWV70Pj6I9Z83WPlyoohZBem0yMcKxNHy7vrUyiokaTvNq0NTI5
 YlxPq6ItZbPxMhXJ0grYu/EdJrUnwf3UZfdokfyKS6YXoHtnd6ZF35TKZi45txQCK+CpeD+qjZ2
 qayg2fKVq0+CYgn/I2+lgDQP6xAp0eSLUrCmO5SObjLhtVOC/c2FzLTcR1jGCHNh+Eh7y3NpVUV
 g1+Pxs31nhJJdNBXmP6puI5zjdOLeSiu3n4GyzBX/veq6lIW9dEpANY7iBAsW+GNyHYcW3T5PSM
 271mds7aYA20Q5Q==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Split fiemap_ioctl() out of ioctl_fiemap() and let the caller pass the
function that maps the extents. ext4 has a copy of ioctl_fiemap() for
EXT4_IOC_GET_ES_CACHE and can use the helper instead. We only export it
for ext4.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/ioctl.c             | 34 +++++++++++++++++++++++++++-------
 include/linux/fiemap.h |  4 ++++
 2 files changed, 31 insertions(+), 7 deletions(-)

diff --git a/fs/ioctl.c b/fs/ioctl.c
index ecc2a4cfe610..036801b57e49 100644
--- a/fs/ioctl.c
+++ b/fs/ioctl.c
@@ -197,16 +197,26 @@ int fiemap_prep(struct inode *inode, struct fiemap_extent_info *fieinfo,
 }
 EXPORT_SYMBOL(fiemap_prep);
 
-static int ioctl_fiemap(struct file *filp, struct fiemap __user *ufiemap)
+/**
+ * fiemap_ioctl - handle a fiemap request from userspace
+ * @inode:	Inode to operate on
+ * @ufiemap:	Fiemap request of the caller
+ * @fiemap_fn:	Function that maps the extents of @inode
+ *
+ * Read the request from @ufiemap, have @fiemap_fn map the extents and
+ * write the result back to @ufiemap. @fiemap_fn is called like ->fiemap().
+ *
+ * Return: 0 on success, or a negative error on failure.
+ */
+int fiemap_ioctl(struct inode *inode, struct fiemap __user *ufiemap,
+		 int (*fiemap_fn)(struct inode *inode,
+				  struct fiemap_extent_info *fieinfo,
+				  u64 start, u64 len))
 {
 	struct fiemap fiemap;
 	struct fiemap_extent_info fieinfo = { 0, };
-	struct inode *inode = file_inode(filp);
 	int error;
 
-	if (!inode->i_op->fiemap)
-		return -EOPNOTSUPP;
-
 	if (copy_from_user(&fiemap, ufiemap, sizeof(fiemap)))
 		return -EFAULT;
 
@@ -217,8 +227,7 @@ static int ioctl_fiemap(struct file *filp, struct fiemap __user *ufiemap)
 	fieinfo.fi_extents_max = fiemap.fm_extent_count;
 	fieinfo.fi_extents_start = ufiemap->fm_extents;
 
-	error = inode->i_op->fiemap(inode, &fieinfo, fiemap.fm_start,
-			fiemap.fm_length);
+	error = fiemap_fn(inode, &fieinfo, fiemap.fm_start, fiemap.fm_length);
 
 	fiemap.fm_flags = fieinfo.fi_flags;
 	fiemap.fm_mapped_extents = fieinfo.fi_extents_mapped;
@@ -227,6 +236,17 @@ static int ioctl_fiemap(struct file *filp, struct fiemap __user *ufiemap)
 
 	return error;
 }
+EXPORT_SYMBOL_FOR_MODULES(fiemap_ioctl, "ext4");
+
+static int ioctl_fiemap(struct file *filp, struct fiemap __user *ufiemap)
+{
+	struct inode *inode = file_inode(filp);
+
+	if (!inode->i_op->fiemap)
+		return -EOPNOTSUPP;
+
+	return fiemap_ioctl(inode, ufiemap, inode->i_op->fiemap);
+}
 
 static int ioctl_file_clone(struct file *dst_file, unsigned long srcfd,
 			    u64 off, u64 olen, u64 destoff)
diff --git a/include/linux/fiemap.h b/include/linux/fiemap.h
index 966092ffa89a..7c19d09e953b 100644
--- a/include/linux/fiemap.h
+++ b/include/linux/fiemap.h
@@ -23,5 +23,9 @@ int fiemap_prep(struct inode *inode, struct fiemap_extent_info *fieinfo,
 		u64 start, u64 *len, u32 supported_flags);
 int fiemap_fill_next_extent(struct fiemap_extent_info *info, u64 logical,
 			    u64 phys, u64 len, u32 flags);
+int fiemap_ioctl(struct inode *inode, struct fiemap __user *ufiemap,
+		 int (*fiemap_fn)(struct inode *inode,
+				  struct fiemap_extent_info *fieinfo,
+				  u64 start, u64 len));
 
 #endif /* _LINUX_FIEMAP_H 1 */

-- 
2.53.0

