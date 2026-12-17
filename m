Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502425;
	b=QM/ASRcdGY3b1Lf1/CgbQmbAtbtsrPz0SEA8M6Zo50FyMnKN6/0mNb8Mebag9JiDIYfi
	 0fH6AMcamy8of1e7hx7QkVymoEtgnt8SYEBalnS4YlGq7bHeKfYmMFNkuNeCl++fqnkJS
	 bIRindRvL+uF7rgEFhMWPQ19c3g2IGIJp+vtuxIJ6ctrdNxKl1NZ4aBD6qYZiUw6L++b9
	 67FfXlCNgQzCVzSa0YsBOkEYtAo76o8DbvoCHSSXWYvbZuOLdxwOo89YGBoqiZ2UsGtYk
	 fUqOXLnrHWFnrRLqLKJRK/s8yKWXDQ2pOdHuYCMoM/fPLoni1L2MrRvZzNbXHfnSyow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502425;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=KVFXjsrIHNdYY/BFN3j9CnVKwaDBvDAb2/1+o8HYiYM=;
	b=24P/gki0js5klDugozx87+yVZHzXFJ0dUufmxMmVnuaF5VhF7fsySULt5QPecbx0CcfF
	 p2ynvSFcE9KfHPCV1WEP5nw1KwosEZnzglryB/JbtcVAbnyTiEDD1uZ+/TIeps1EhWoHu
	 IQHxE5O8JxIWoBCY600OtPwkKefpcQ3mLVFLKjAJ69/XPAAuBFv3vGJrkBAw3MZ+qZhFB
	 nPOJtJC5TLGqqJaobnCzS+eCe9+bss0mFQ4kt+sl5XK8rSA56FlJtymyp4NKO5CW/7Fi+
	 PbBtUK09W3UOpZVE3ihmqtCgwxSzaARNNGHNCE+T1RF1mpfhUTQPcCbGK9tai8+U+eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cP8dRkB3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1524D606A31D;
	Thu, 17 Dec 2026 10:13:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cP8dRkB3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0F551F01565;
	Thu, 17 Dec 2026 10:13:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502424;
	bh=KVFXjsrIHNdYY/BFN3j9CnVKwaDBvDAb2/1+o8HYiYM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=cP8dRkB3M0bq5mhzAtxrGEQ+8pg8D274ExafVa8z0bewLL3jwtfE4Nssqj6AXx1bE
	 US6shD6JGabDTNU3jJ4ArIUiJnrjnU84Ig2q8U1BSBgfqqwq8Zs0DTcbbejJPHlaA5
	 1wO0SKj3sxs1AwHBT41EUiM4dUP0Fq7PBCd8SWtdPeGOP8CnnqVyXuN1LcqhQTRJPg
	 wfwjC1lyw/12r51/4LRgvol8skX/dFkVNeWEYW+gVEygkSNp++d8fvBQy27fwV0oe9
	 cqaQXVmya2tjgJm+OSpmUoby68hvAFaepauYaNqofP3TT6LN7OrH38IFH74GQKay7A
	 3OcT7lcH4twSg==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 17 Dec 2026 11:12:43 +0100
Subject: [PATCH v2 09/12] fs: let ->fiemap() keep state across calls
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
Message-Id: <20261217-work-fiemap-kbuf-v2-9-2ee947d01c84@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4395; i=brauner@kernel.org;
 h=from:subject:message-id; bh=ZoC13RmTF41VO/SCi8hZrFBaQo+RZk9ztQPrwVihf4U=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrI7W1Nh9KNPB5whcy8pABXOLgqCrJsGfQAFUVc
 RnBcAPaWFeJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayO1tQAKCRCOsFbVPuyx
 LQ6gEACg45sH2g02pBpKbJBYAWmY+YQzDV/GVJ2Sj3spo0eHusdeZbaUexEPkxmOYB1yz4UuWQf
 gDvan2yx7s36xlaTHGxYzdZv1O49qZCB7YUJ0jsvrwtYZW93AuS45B6kLY1Bg9Z0I5WUs+1S8oP
 jKMhxQ+OHAd8CNHap3Bn8h3XKTPhtwCUpTtAIV+ujI2uWoFpW33FtXHQ96MVkdcoeWfyGExlbUz
 rlUmh6jEFskb+LJY9UGtNxDr+n4GT/USGYHMYh6C3+Y05bjAgAokQZTx8k+gQx12lJ7h/MtV49n
 XNZEN+b8WIZJGACiR2mO4aRkkYAFAnqDeXEweTKxsFtVRLyU5LfkJm4z3nntz1JtdsshiX1NO6W
 ooRC56ymByiFIdf3jZr4ZxQGLV5JjijB/1LKEWBvek83NMVo4/yr5SAjjWUiRanX7o7CrjwRKT+
 8IvlsfxhLimCyGpglLKRPyEklYt+3/0SIGwbvi4QT+aAW7sBCJHD4hQQuyApFbKUoLlABUWaTF3
 A1Ab1p8kaKFxhGkS/RtEnEdQ0kkBPTqqowh9mSmrL+6PpYL6mwGmdZ9+3lCL7Y676OAFCcS85uj
 0WX+2h1uKK3dkfyUdWYYt+p15ctaVL9qrfe6CE5aIC2A+wrL6I62FzgfNKpAM2mB8VZ950D0IdU
 YmD81aCQ6FRMDSA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

A request with a large extent array now calls ->fiemap() once for
every 73 extents. So whatever a filesystem sets up in ->fiemap() is set
up again for each call. For btrfs that's the cache it uses to figure out
whether an extent is shared and that's expensive for a file that shares
its extents with a snapshot.

Add fi_private and fi_release to struct fiemap_extent_info. A filesystem
can stash state for all calls of a request in fi_private and set
fi_release to free it. fiemap_ioctl() calls fi_release after the last
call. The filesystem's locks are dropped between two calls so the state
must not rely on them.

overlayfs calls into ->fiemap() of the underlying inode and after a copy
up that can be a different inode in the next call. So release the state
after each call there.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 Documentation/filesystems/fiemap.rst |  6 ++++++
 fs/ioctl.c                           |  2 ++
 fs/overlayfs/inode.c                 |  7 ++++++-
 include/linux/fiemap.h               | 15 +++++++++++++++
 4 files changed, 29 insertions(+), 1 deletion(-)

diff --git a/Documentation/filesystems/fiemap.rst b/Documentation/filesystems/fiemap.rst
index 77ee03ca5693..f06c9804e42d 100644
--- a/Documentation/filesystems/fiemap.rst
+++ b/Documentation/filesystems/fiemap.rst
@@ -228,3 +228,9 @@ error or reported an extent with FIEMAP_EXTENT_LAST, or the end of the
 last extent is outside of the requested range or at or past the maximum
 file size. FIEMAP_FLAG_SYNC and FIEMAP_FLAG_CACHE are only passed to
 the first call.
+
+A file system that wants to keep state across all calls of a request can
+store it in fieinfo->fi_private and set fieinfo->fi_release.
+fiemap_ioctl() calls fi_release with fi_private after the last call. The
+file system's locks are dropped between two calls so the state must not
+rely on them.
diff --git a/fs/ioctl.c b/fs/ioctl.c
index a374fd54326b..b4c3abd31d3f 100644
--- a/fs/ioctl.c
+++ b/fs/ioctl.c
@@ -314,6 +314,8 @@ int fiemap_ioctl(struct inode *inode, struct fiemap __user *ufiemap,
 		flags &= ~(FIEMAP_FLAG_SYNC | FIEMAP_FLAG_CACHE);
 	}
 
+	fiemap_release(&fieinfo);
+
 	if (copy_to_user(ufiemap, &fiemap, sizeof(fiemap)))
 		error = -EFAULT;
 
diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
index f1c6df39d0ae..bd7ba0e25ff7 100644
--- a/fs/overlayfs/inode.c
+++ b/fs/overlayfs/inode.c
@@ -596,6 +596,7 @@ static int ovl_fiemap(struct inode *inode, struct fiemap_extent_info *fieinfo,
 		      u64 start, u64 len)
 {
 	struct inode *realinode = ovl_inode_realdata(inode);
+	int ret;
 
 	if (!realinode)
 		return -EIO;
@@ -604,7 +605,11 @@ static int ovl_fiemap(struct inode *inode, struct fiemap_extent_info *fieinfo,
 		return -EOPNOTSUPP;
 
 	with_ovl_creds(inode->i_sb)
-		return realinode->i_op->fiemap(realinode, fieinfo, start, len);
+		ret = realinode->i_op->fiemap(realinode, fieinfo, start, len);
+
+	/* A copy up can change the real inode before the next call. */
+	fiemap_release(fieinfo);
+	return ret;
 }
 
 /*
diff --git a/include/linux/fiemap.h b/include/linux/fiemap.h
index b9044bd47a39..6f0004a7325c 100644
--- a/include/linux/fiemap.h
+++ b/include/linux/fiemap.h
@@ -11,14 +11,29 @@
  * @fi_extents_mapped:	Number of mapped extents
  * @fi_extents_max:	Size of fiemap_extent array
  * @fi_extents_start:	Start of fiemap_extent array, a kernel buffer
+ * @fi_private:		Filesystem state for all ->fiemap calls of one request,
+ *			NULL in the first call
+ * @fi_release:		Releases @fi_private after the last ->fiemap call of
+ *			the request
  */
 struct fiemap_extent_info {
 	unsigned int fi_flags;
 	unsigned int fi_extents_mapped;
 	unsigned int fi_extents_max;
 	struct fiemap_extent *fi_extents_start;
+	void *fi_private;
+	void (*fi_release)(void *private);
 };
 
+/* Release the state the filesystem stashed in @fi_private. */
+static inline void fiemap_release(struct fiemap_extent_info *fieinfo)
+{
+	if (fieinfo->fi_release)
+		fieinfo->fi_release(fieinfo->fi_private);
+	fieinfo->fi_private = NULL;
+	fieinfo->fi_release = NULL;
+}
+
 int fiemap_prep(struct inode *inode, struct fiemap_extent_info *fieinfo,
 		u64 start, u64 *len, u32 supported_flags);
 int fiemap_fill_next_extent(struct fiemap_extent_info *info, u64 logical,

-- 
2.53.0

