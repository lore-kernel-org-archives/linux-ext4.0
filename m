Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266189;
	b=ocpk1FHCqyGR6SqwJ+Ett311QStOSLGOGm7NgowsaSehaM7Y3dvcEgKB2Xk815Cda4kg
	 U5jujVE5rEO5liMHUmGBkX+4rGd8UtAbimyHHLT1iMJDnEwpEFCxZeUD2hGKiJU+dDMNo
	 dAyZ5eH3l4/BPavDTSVj+CeX40YOaRo8MzsRTNkkmWG8Y+2CJY3Hd5zuTFbwUOuFQutJj
	 eeg9wBLaVpGsjN3rDbJZKArXNFkOUh6bbcAqQdBQs/1UWYz14OKtcKfehwMYVPXavE6Do
	 A6WSHGFDmhy9Gq07+9QY2panuISXcW3ep2ifPKW1n2nEWy8z3/dal65gEl8HZZs1xyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266189;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=F3S4lc5vVvITaqFYHzfgP6L/k1IRzB7EWZz2NL/cEtk=;
	b=ZVvAus20neJQNBfkps4I6ydnZH7xMG/5yzdBILeBofpk2sP03gj87iW+YmNqlUBLmsNC
	 O9prq9d0IvNjoz84uyN0uV34R6xZRfrI2rEPeeCD41oUMw0PvIkRXA1uHTmv6lHuMuZOr
	 s/aN+TCIJd05bciy86BRxM7a9fQvLpB29eocSs6fssQlYUy6WDZArWhNzLl5QmJ+ntlxy
	 b5kyY/GpZa4oWFS3YhQGuAFe75EWdY2hyS0rF8gVe2B7yZYj1ShXf4g5uKH+0UQjSbUbp
	 sPhMPGjDZ6c7vumAjYDvi3k+rppHPKuvIgvvcINLvl9Pd08LqHDwljU18fjIPXqo3dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZbWw6yNb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF83D60A2607;
	Mon, 14 Dec 2026 16:36:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZbWw6yNb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 491A81F0156B;
	Mon, 14 Dec 2026 16:36:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266189;
	bh=F3S4lc5vVvITaqFYHzfgP6L/k1IRzB7EWZz2NL/cEtk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ZbWw6yNbbnjrCUPmofOF+jAHqWGr+YRgobtSxpJhl01WHjIY3mMxjEwMAVq9Oj7V3
	 MOK1zwBbiyD7bzUgqvx2cc/fubRj3ti/YqfbYOceMxCP91N3GrC0wkB3LiOiX6Rohp
	 bDQaZWtZRYOfS+uhoQzltwHB5r985oG3oFjdyrx+q2gn2iLqJ1dlUDZ1MsMOE3BwUt
	 TUZR3iAJLcsRw9opF6janzxcs68TLsNLeivhqIEUiojFxce18K6yl1M2GzGdLTT9eI
	 ykRQ9KRNceaO9Xjv5nO4mbRo/hmcCLnzILBuJmI1YpuzMvOm6+6M0Tkn/2unWfxAUT
	 jQ9GDLiC0183A==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 17:35:46 +0100
Subject: [PATCH 5/9] fs: copy fiemap extents to userspace after ->fiemap()
 returned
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
Message-Id: <20261214-work-fiemap-kbuf-v1-5-f7b64765130b@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=12265; i=brauner@kernel.org;
 h=from:subject:message-id; bh=NDJwhyQ2FZMTffd4leYZy3qGo+yNv/EzsEwZVrxngls=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIBrzLaPUS4EmpyjwhzpdMvG6sk9/SpGA5Z4NQ
 wAlB83qz4mJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayAa8wAKCRCOsFbVPuyx
 LQuWD/9hifdyOx0KaJYv/AVxH4kgnHqDjsBoZLQdSsIsMVE45VcFHQbtQ+/99sBlsaogG9rryu1
 eaLn5yoTWNJGUMG1SuJyyfizqrwjQNp47itzRUjqzMuQnizB75KWuoahT65WXNypG66nackNkTF
 ak1kec18MA/n6VzsC2XknVg9+e1+fh4SfMCC/lMh/cdW7GfRylhSP1spMUzWhP7Su2IPVY+VOft
 q3ikc+gBJKzpXNoIMIDbSIO3ByNwRd4fUoCDmEpKhSa2JhXvZ6Nol4rC6Zf2p9zGC6YrpdMzkCQ
 A5PZYZjKQSiSY+thGDuGVkqpFMRcbU2IVYU0gvtMsMsQ8M97by3KY1oReBlv5/+VwHa+8npezYZ
 HptoeWCvkgBFuEy8wqBc+R1Ho2evaGO/VjuUavMfV10cU/7MU57u/FFb87BetOTi9Qm83FbwDGC
 rF9wz4a2pp3ocnDy/nc5yoqmLpJuf7kkjzyYRIAIfFCpoBslMTuByYmaIftT3UucyWE/uc2jokv
 frY5fJJvSQPSK82fD+pZ4udxzbp+kkjuCgPmYHdfTkd0L3xqn6BfEFdkQANnEkOMyRGMMO+1iwG
 qMUaMZuyrT+AMtjNPMMNmiz3hEJhUgzbD1S0wLPd499RliCkW3SLuipg/q2h+AgwvQonxG9WchF
 uDGTkRjS9IeQ6HA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

FS_IOC_FIEMAP passes the caller's extent array to the filesystem and
fiemap_fill_next_extent() copies each extent to userspace from inside
->fiemap(). So the copy runs under whatever the filesystem holds at that
point. ext4 holds inode_lock_shared(), xfs holds the iolock, nilfs2
holds inode_lock(). And ext4, f2fs, nilfs2 and gfs2 support fiemap on
directories so there it is the i_rwsem of the directory. A page fault in
the extent array holds that lock for as long as the fault takes. With
userfaultfd a fiemap on an ext4 directory blocks every create in that
directory and, once a create is waiting, every lookup of an uncached
name until the fault is resolved:

  handle_userfault
  __handle_mm_fault
  handle_mm_fault
  do_user_addr_fault
  exc_page_fault
  asm_exc_page_fault
  _copy_to_user
  fiemap_fill_next_extent
  iomap_fiemap
  ext4_fiemap
  do_vfs_ioctl
  __x64_sys_ioctl

The extent array can also be a mapping of the file that is being mapped.
btrfs, ocfs2 and gfs2 all deadlocked that way and all three have their
own workaround. btrfs collects the extents in a buffer first, ocfs2
drops ip_alloc_sem around the copy and gfs2 disables page faults and
retries.

Fix this in the VFS for all filesystems. Let fiemap_fill_next_extent()
store the extents in a kernel buffer and copy them to userspace after
->fiemap() returned when the filesystem doesn't hold any locks anymore.
The buffer is a single page, same as the buffer btrfs uses. If the
caller's array has room for more extents than fit into the page and the
filesystem stopped because the page was full we call ->fiemap() again
for the range behind the last extent. That is what userspace has to do
when its array is too small and what btrfs and cifs already do
internally so filesystems have to deal with it already. FIEMAP_FLAG_SYNC
and FIEMAP_FLAG_CACHE are only passed to the first call. A request that
only counts extents doesn't need a buffer and nothing changes for it.

Note that a caller with a large array could rely on most filesystems
mapping all extents without dropping i_rwsem so far. Now it is dropped
after each page of extents, i.e., after 73 extents with 4k pages, and
the file can change in between just like it can change between two
calls. Also, if the extent array is bad we only notice after a page of
extents has been mapped and not at the first extent.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 Documentation/filesystems/fiemap.rst |  17 +++--
 fs/ioctl.c                           | 131 +++++++++++++++++++++++++++++------
 include/linux/fiemap.h               |   4 +-
 3 files changed, 123 insertions(+), 29 deletions(-)

diff --git a/Documentation/filesystems/fiemap.rst b/Documentation/filesystems/fiemap.rst
index 23b3ed229e49..e8237bd867be 100644
--- a/Documentation/filesystems/fiemap.rst
+++ b/Documentation/filesystems/fiemap.rst
@@ -192,12 +192,12 @@ fiemap_prep() helper::
   int fiemap_prep(struct inode *inode, struct fiemap_extent_info *fieinfo,
 		  u64 start, u64 *len, u32 supported_flags);
 
-The struct fieinfo should be passed in as received from ioctl_fiemap(). The
+The struct fieinfo should be passed in as received from vfs_fiemap(). The
 set of fiemap flags which the fs understands should be passed via fs_flags. If
 fiemap_prep finds invalid user flags, it will place the bad values in
 fieinfo->fi_flags and return -EBADR. If the file system gets -EBADR, from
 fiemap_prep(), it should immediately exit, returning that error back to
-ioctl_fiemap().  Additionally the range is validate against the supported
+vfs_fiemap().  Additionally the range is validate against the supported
 maximum file size.
 
 
@@ -213,5 +213,14 @@ automatically be set from specific flags on behalf of the calling file
 system so that the userspace API is not broken.
 
 fiemap_fill_next_extent() returns 0 on success, and 1 when the
-user-supplied fm_extents array is full. If an error is encountered
-while copying the extent to user memory, -EFAULT will be returned.
+extent array is full.
+
+The extents are not written to user memory while ->fiemap runs. They are
+collected in a kernel buffer of one page and copied to the user-supplied
+fm_extents array after ->fiemap returned, so a page fault in that array
+never happens under the locks of the file system. If the user-supplied
+array is larger than the kernel buffer, ->fiemap is called again for the
+range behind the last extent it reported until the array is full, the
+range is exhausted or an extent with FIEMAP_EXTENT_LAST was reported.
+FIEMAP_FLAG_SYNC and FIEMAP_FLAG_CACHE are only passed to the first call.
+An extent can't be changed once it was passed to fiemap_fill_next_extent().
diff --git a/fs/ioctl.c b/fs/ioctl.c
index c52d900fbe73..0b6b2a682b46 100644
--- a/fs/ioctl.c
+++ b/fs/ioctl.c
@@ -30,6 +30,9 @@
 /* So that the fiemap access checks can't overflow on 32 bit machines. */
 #define FIEMAP_MAX_EXTENTS	(UINT_MAX / sizeof(struct fiemap_extent))
 
+/* A page of extents is mapped at a time and then copied to userspace. */
+#define FIEMAP_BATCH_EXTENTS	(PAGE_SIZE / sizeof(struct fiemap_extent))
+
 /**
  * vfs_ioctl - call filesystem specific ioctl methods
  * @filp:	open file to invoke ioctl method on
@@ -102,17 +105,18 @@ static int ioctl_fibmap(struct file *filp, int __user *p)
  * @flags:	FIEMAP_EXTENT flags that describe this extent
  *
  * Called from file system ->fiemap callback. Will populate extent
- * info as passed in via arguments and copy to user memory. On
- * success, extent count on fieinfo is incremented.
+ * info as passed in via arguments and store it in the extent array of
+ * @fieinfo. The extent count on fieinfo is incremented. The extent is
+ * final once it has been passed in. It will be copied to user memory
+ * after ->fiemap returned.
  *
- * Returns 0 on success, -errno on error, 1 if this was the last
- * extent that will fit in user array.
+ * Returns 0 on success, 1 if this was the last extent that will fit
+ * in the extent array.
  */
 int fiemap_fill_next_extent(struct fiemap_extent_info *fieinfo, u64 logical,
 			    u64 phys, u64 len, u32 flags)
 {
-	struct fiemap_extent extent;
-	struct fiemap_extent __user *dest = fieinfo->fi_extents_start;
+	struct fiemap_extent *extent;
 
 	/* only count the extents */
 	if (fieinfo->fi_extents_max == 0) {
@@ -134,17 +138,13 @@ int fiemap_fill_next_extent(struct fiemap_extent_info *fieinfo, u64 logical,
 	if (flags & SET_NOT_ALIGNED_FLAGS)
 		flags |= FIEMAP_EXTENT_NOT_ALIGNED;
 
-	memset(&extent, 0, sizeof(extent));
-	extent.fe_logical = logical;
-	extent.fe_physical = phys;
-	extent.fe_length = len;
-	extent.fe_flags = flags;
-
-	dest += fieinfo->fi_extents_mapped;
-	if (copy_to_user(dest, &extent, sizeof(extent)))
-		return -EFAULT;
+	extent = &fieinfo->fi_extents_start[fieinfo->fi_extents_mapped++];
+	memset(extent, 0, sizeof(*extent));
+	extent->fe_logical = logical;
+	extent->fe_physical = phys;
+	extent->fe_length = len;
+	extent->fe_flags = flags;
 
-	fieinfo->fi_extents_mapped++;
 	if (fieinfo->fi_extents_mapped == fieinfo->fi_extents_max)
 		return 1;
 	return (flags & FIEMAP_EXTENT_LAST) ? 1 : 0;
@@ -196,6 +196,39 @@ int fiemap_prep(struct inode *inode, struct fiemap_extent_info *fieinfo,
 }
 EXPORT_SYMBOL(fiemap_prep);
 
+/*
+ * The filesystem returned from ->fiemap(). Figure out whether it stopped
+ * because the kernel buffer is full and where it has to continue.
+ */
+static bool fiemap_next_range(const struct inode *inode,
+			      const struct fiemap_extent_info *fieinfo,
+			      u64 *start, u64 *len)
+{
+	const struct fiemap_extent *last;
+	u64 next;
+
+	if (fieinfo->fi_extents_mapped < fieinfo->fi_extents_max)
+		return false;
+
+	last = &fieinfo->fi_extents_start[fieinfo->fi_extents_mapped - 1];
+	if (last->fe_flags & FIEMAP_EXTENT_LAST)
+		return false;
+
+	if (check_add_overflow(last->fe_logical, last->fe_length, &next))
+		return false;
+
+	if (next <= *start || next - *start >= *len)
+		return false;
+
+	/* fiemap_prep() fails a request that starts here. */
+	if (next >= inode->i_sb->s_maxbytes)
+		return false;
+
+	*len -= next - *start;
+	*start = next;
+	return true;
+}
+
 /**
  * vfs_fiemap - handle a fiemap request from userspace
  * @inode:	Inode to operate on
@@ -205,6 +238,12 @@ EXPORT_SYMBOL(fiemap_prep);
  * Read the request from @ufiemap, have @fiemap_fn map the extents and
  * write the result back to @ufiemap. @fiemap_fn is called like ->fiemap().
  *
+ * The extents are mapped into a kernel buffer and copied to userspace
+ * after @fiemap_fn returned so that a page fault in the caller's extent
+ * array can't happen under the locks of the filesystem. If the caller's
+ * extent array is larger than the kernel buffer @fiemap_fn is called
+ * again for the range behind the last extent it mapped.
+ *
  * Returns 0 on success, or a negative error on failure.
  */
 int vfs_fiemap(struct inode *inode, struct fiemap __user *ufiemap,
@@ -212,8 +251,11 @@ int vfs_fiemap(struct inode *inode, struct fiemap __user *ufiemap,
 				struct fiemap_extent_info *fieinfo,
 				u64 start, u64 len))
 {
-	struct fiemap fiemap;
+	struct fiemap_extent *extents __free(kfree) = NULL;
 	struct fiemap_extent_info fieinfo = { 0, };
+	struct fiemap fiemap;
+	unsigned int flags, left;
+	u64 start, len;
 	int error;
 
 	if (copy_from_user(&fiemap, ufiemap, sizeof(fiemap)))
@@ -222,14 +264,57 @@ int vfs_fiemap(struct inode *inode, struct fiemap __user *ufiemap,
 	if (fiemap.fm_extent_count > FIEMAP_MAX_EXTENTS)
 		return -EINVAL;
 
-	fieinfo.fi_flags = fiemap.fm_flags;
-	fieinfo.fi_extents_max = fiemap.fm_extent_count;
-	fieinfo.fi_extents_start = ufiemap->fm_extents;
+	if (fiemap.fm_extent_count) {
+		extents = kmalloc_objs(struct fiemap_extent,
+				       FIEMAP_BATCH_EXTENTS);
+		if (!extents)
+			return -ENOMEM;
+	}
+
+	start = fiemap.fm_start;
+	len = fiemap.fm_length;
+	flags = fiemap.fm_flags;
+	left = fiemap.fm_extent_count;
+	fiemap.fm_mapped_extents = 0;
+	fieinfo.fi_extents_start = extents;
+
+	for (;;) {
+		fieinfo.fi_flags = flags;
+		fieinfo.fi_extents_mapped = 0;
+		fieinfo.fi_extents_max = min_t(unsigned int, left,
+					       FIEMAP_BATCH_EXTENTS);
+
+		error = fiemap_fn(inode, &fieinfo, start, len);
+
+		/* The caller gets the flags of the first pass. */
+		if (!fiemap.fm_mapped_extents)
+			fiemap.fm_flags = fieinfo.fi_flags;
+
+		/* Only count the extents. */
+		if (!extents) {
+			fiemap.fm_mapped_extents = fieinfo.fi_extents_mapped;
+			break;
+		}
 
-	error = fiemap_fn(inode, &fieinfo, fiemap.fm_start, fiemap.fm_length);
+		if (copy_to_user(&ufiemap->fm_extents[fiemap.fm_mapped_extents],
+				 extents, array_size(fieinfo.fi_extents_mapped,
+						     sizeof(*extents)))) {
+			error = -EFAULT;
+			break;
+		}
+		fiemap.fm_mapped_extents += fieinfo.fi_extents_mapped;
+		left -= fieinfo.fi_extents_mapped;
+
+		if (error || !left)
+			break;
+
+		if (!fiemap_next_range(inode, &fieinfo, &start, &len))
+			break;
+
+		/* Sync and precache once. */
+		flags &= ~(FIEMAP_FLAG_SYNC | FIEMAP_FLAG_CACHE);
+	}
 
-	fiemap.fm_flags = fieinfo.fi_flags;
-	fiemap.fm_mapped_extents = fieinfo.fi_extents_mapped;
 	if (copy_to_user(ufiemap, &fiemap, sizeof(fiemap)))
 		error = -EFAULT;
 
diff --git a/include/linux/fiemap.h b/include/linux/fiemap.h
index d36346a9f05e..75ced4c9369f 100644
--- a/include/linux/fiemap.h
+++ b/include/linux/fiemap.h
@@ -10,13 +10,13 @@
  * @fi_flags:		Flags as passed from user
  * @fi_extents_mapped:	Number of mapped extents
  * @fi_extents_max:	Size of fiemap_extent array
- * @fi_extents_start:	Start of fiemap_extent array
+ * @fi_extents_start:	Start of fiemap_extent array, a kernel buffer
  */
 struct fiemap_extent_info {
 	unsigned int fi_flags;
 	unsigned int fi_extents_mapped;
 	unsigned int fi_extents_max;
-	struct fiemap_extent __user *fi_extents_start;
+	struct fiemap_extent *fi_extents_start;
 };
 
 int fiemap_prep(struct inode *inode, struct fiemap_extent_info *fieinfo,

-- 
2.53.0

