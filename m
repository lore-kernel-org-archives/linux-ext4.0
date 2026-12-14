Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266184;
	b=ur8rZXLXNvOK1ao6+9pgdzif44zOSta7EVJaH8FykjDfvwe7TzCubp1c5LfOnWmXp83e
	 aw7kQhszfqiosPRP4phGSWbFBujISRmIZams8Fk66Jhd97x38Vqx2wjJnAl1D1bjekxbV
	 5L6IqsRtPsKFZnkSpgoWilWelndeXiJG4yZTQ069ZCnHedqpeJTY750btcT7T74xChHqZ
	 RqXiDm9vWeDBNA2XARBH2nGb5QxDL9WAWwcZ667EqrkD36tOI1MEtk1FOVmQgvjAVwEXp
	 IWJHTLg/4OWKjgmMUdS4BkNHk0wLVE/rsXbT1cBIxhTJ0RGP0KABZxLeyyQUy4Og7pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266184;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=W9HxqI001BIUXO+9P0g0vsWQ2GbaoAU/FwqSlBfmeJ4=;
	b=E1zYpf9VrynJ6h/Xu1fu13euresA2CSEl9aTWUqzzDqDHvJSgJ/nuMvnB4pYdtiJUlTg
	 y9xoxFtetFIgUln5cfMnpDZw/L/L8g/DJyFH9tLuWFC8MfAazY3Icqvr54H5K4E5Yz/r4
	 Ff4rO5d21xYvu9/+5YajzmfBGXqtbJ/lnk1MVlIEmfFbr6ImFMhu93E4aNotkepaeGmMa
	 iOK2T0bdy5tTdfgLI8ZrT0GEw0+SLNVOZcptVFReMiMnpuXFzomik9K1JnYssfCGvYXY8
	 K5l6rhBwfvJqjuVTRiRt2aw8EoO5wfl55kV+5eV2D9NQERSq+FKGEd+1rz0tB8rmc2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aEobxnxt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 257FA606A336;
	Mon, 14 Dec 2026 16:36:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aEobxnxt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF9931F01568;
	Mon, 14 Dec 2026 16:36:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266184;
	bh=W9HxqI001BIUXO+9P0g0vsWQ2GbaoAU/FwqSlBfmeJ4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=aEobxnxt9tmzF0PCHKux/sieNAgWKoJ5X+URijXWYGknRUIa/zxxO+lJ0dAhSSp53
	 Pign6VXEFe/e+Ze2yoKjkrQ/JtJnrKgEkQvJHD1/7NH/jFIYhmU/cE3SbzhUjfWCUl
	 tnFE/TAxFuVaDYt6lk2eY3QxuiVVAzfjEDqiukFzJaKerO8nNvUgm2x6ByKl5+PXR3
	 5Gpj60ecYkKY4dlWeE6tlP4A9jODshGd2mMGj7IOv47TQfYBvwCeMpvvFaptrQ+Axz
	 KAJINDGlcSvciKG/mFSPuV2RTRTkl6MijsIyQizG9kR0uLr1UlI4Q3GcAU0iGHPPOY
	 +JpMBPKlT8V+w==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 17:35:44 +0100
Subject: [PATCH 3/9] fs: add vfs_fiemap()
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
Message-Id: <20261214-work-fiemap-kbuf-v1-3-f7b64765130b@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3291; i=brauner@kernel.org;
 h=from:subject:message-id; bh=i8lgFavrfD4daji9t2Z2CUKWwWvNBu0lAjV/k4Axym0=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIBrwuCCcOZpg4tlhLyfk7P0S15YcfvzyUhRr6
 UK31D0uheGJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayAa8AAKCRCOsFbVPuyx
 LWEZEADQ1c/FDsG11NgxGk2zo7eWh2AdUfaA8FHMJyraopT37nElpgwkgSik36EymZKO4ZrtSNp
 QcQnJU7uyxRy8hNcuP0FSRGGpI1GlXefS7aIojC76daaIIx1AwUrl+xtcQLP2Q/i3RpwuzGFKxw
 Gr59O606pzhmAziejXMXxr3L0DwKg7TFzICdwGyv11IuL2d3zJnCPSWEkIL45/tcTEIfF78fTqP
 3tt2RWbUn3wfS3BXZc8YHRsQrNU18574v0FgCHepIXQHFIGI1uPs+FCl5DyKUXtpVGZDsjFq+ec
 DIyh1s6Vg6IhmtVF7F5BK2/Ew50b/2RsltpIiOSavAVERzIM2MtmvoOuIhT2CYFGr554Va+BEEC
 Vf7r84r02qsp2ga/VklfW81uAqkwhE42xRDeLQYxgUNkCTsA13J/dHMskRJ9o1FbG+aOZ0bR6YG
 EG8f9ikixtjl7WNB6DBb0vPYGELB4umPpYdUx34NNih2facGi8+xCM2SHNtw5car5TbenaqGksP
 lOktX2HENAneOj/BRTJCFSpch5dGKbaDuHcYLcoNx7vAznOwMdFoEcOMAz0jOtIO+noGuqKNj58
 i7vwqzD/urJQcWyxDiMOfMn+ah0i/mZhOzfPyt5MpKSlif9K84u/PfwpFLN32xERoXfMw+c/WYy
 1z/qcTAaitC0FFQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Split out vfs_fiemap() from ioctl_fiemap() and let the caller pass the
function that maps the extents. ext4 has a copy of ioctl_fiemap() for
EXT4_IOC_GET_ES_CACHE and can use the helper instead.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/ioctl.c             | 34 +++++++++++++++++++++++++++-------
 include/linux/fiemap.h |  4 ++++
 2 files changed, 31 insertions(+), 7 deletions(-)

diff --git a/fs/ioctl.c b/fs/ioctl.c
index 1c152c2b1b67..c52d900fbe73 100644
--- a/fs/ioctl.c
+++ b/fs/ioctl.c
@@ -196,16 +196,26 @@ int fiemap_prep(struct inode *inode, struct fiemap_extent_info *fieinfo,
 }
 EXPORT_SYMBOL(fiemap_prep);
 
-static int ioctl_fiemap(struct file *filp, struct fiemap __user *ufiemap)
+/**
+ * vfs_fiemap - handle a fiemap request from userspace
+ * @inode:	Inode to operate on
+ * @ufiemap:	Fiemap request of the caller
+ * @fiemap_fn:	Function that maps the extents of @inode
+ *
+ * Read the request from @ufiemap, have @fiemap_fn map the extents and
+ * write the result back to @ufiemap. @fiemap_fn is called like ->fiemap().
+ *
+ * Returns 0 on success, or a negative error on failure.
+ */
+int vfs_fiemap(struct inode *inode, struct fiemap __user *ufiemap,
+	       int (*fiemap_fn)(struct inode *inode,
+				struct fiemap_extent_info *fieinfo,
+				u64 start, u64 len))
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
 
@@ -216,8 +226,7 @@ static int ioctl_fiemap(struct file *filp, struct fiemap __user *ufiemap)
 	fieinfo.fi_extents_max = fiemap.fm_extent_count;
 	fieinfo.fi_extents_start = ufiemap->fm_extents;
 
-	error = inode->i_op->fiemap(inode, &fieinfo, fiemap.fm_start,
-			fiemap.fm_length);
+	error = fiemap_fn(inode, &fieinfo, fiemap.fm_start, fiemap.fm_length);
 
 	fiemap.fm_flags = fieinfo.fi_flags;
 	fiemap.fm_mapped_extents = fieinfo.fi_extents_mapped;
@@ -226,6 +235,17 @@ static int ioctl_fiemap(struct file *filp, struct fiemap __user *ufiemap)
 
 	return error;
 }
+EXPORT_SYMBOL(vfs_fiemap);
+
+static int ioctl_fiemap(struct file *filp, struct fiemap __user *ufiemap)
+{
+	struct inode *inode = file_inode(filp);
+
+	if (!inode->i_op->fiemap)
+		return -EOPNOTSUPP;
+
+	return vfs_fiemap(inode, ufiemap, inode->i_op->fiemap);
+}
 
 static int ioctl_file_clone(struct file *dst_file, unsigned long srcfd,
 			    u64 off, u64 olen, u64 destoff)
diff --git a/include/linux/fiemap.h b/include/linux/fiemap.h
index 966092ffa89a..d36346a9f05e 100644
--- a/include/linux/fiemap.h
+++ b/include/linux/fiemap.h
@@ -23,5 +23,9 @@ int fiemap_prep(struct inode *inode, struct fiemap_extent_info *fieinfo,
 		u64 start, u64 *len, u32 supported_flags);
 int fiemap_fill_next_extent(struct fiemap_extent_info *info, u64 logical,
 			    u64 phys, u64 len, u32 flags);
+int vfs_fiemap(struct inode *inode, struct fiemap __user *ufiemap,
+	       int (*fiemap_fn)(struct inode *inode,
+				struct fiemap_extent_info *fieinfo,
+				u64 start, u64 len));
 
 #endif /* _LINUX_FIEMAP_H 1 */

-- 
2.53.0

