Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798359385;
	b=wDK9SskcIP6QRfXElxRk7+t0q76QmcVeiDOyoeYQ1SOYWpI2hF8+40ibmqUwrmI5v/RQ
	 Nkr8jYg5LXf2zYszHXHXCaW8Pvivgl6jDyQpPo49GOBqixUnUbJ7dn3P0Byg7kmDhnM0f
	 7IRrqSZxC5OwF5sknOhHyES9PaBoafFI96U9nDTAyf2fO98RjMcZoLEXFjyHd9yjEZWHK
	 m0H3UhqUNPZUy7ZgtaiwvMpIJhTaRlIpbaf0qDjpPQg9p1W2CHFmSWzD1ct+2LdMtWFJN
	 X9mPbmjFxthB4GfIGxg4GTzqNyAbt23Ve2jX0+VUIC8DpfRrcCOatRzWFnqSJs2geQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798359385;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=7kNG0WGxg7kdeTM3JvCl5Chl9umvp+MpyhKXDEwrAO4=;
	b=2ViLkaR50NRF9y3NmGBSnZmp5UW+xCtOIO9j7Wa/FmgWqCKhsMBbUpbphGVytOlKBmLt
	 N/d2hMBVPmY84zDFTP+hS8BauaBlCmhjaVylxDi1XH6n626t/9hsdlpkwetITA/t1A4ME
	 +snZlIMA25TG+nEy9yXcAkyiXf097bXAX3F1m95s+b6Kuj0k03SjZ8wuz7Adi5yaKc/Wh
	 TNkI207boKpqsR5KP67U0ZqV79xZmUzh/262DhYohL2KbHjGax2J0VtJpPx+81td3Op/P
	 4+EfByZw+4k4n8SjMcGXnfnVLDzIL3Bq3iou68b2RR6WPewV7ptuUXk0DEuDE/2WDfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=p+g0w3Va;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71162606A322;
	Sun, 27 Dec 2026 08:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71162606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=p+g0w3Va
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=7k
	NG0WGxg7kdeTM3JvCl5Chl9umvp+MpyhKXDEwrAO4=; b=p+g0w3VaVcIwBYJhth
	jt/j53FH3E3MjOZPgTDOuTkQ7CJbnQQBuXtbV24C2QGApO6V/44bq8hp+AQoYmnh
	887RXB3PEGhcxoPHu0F0F47S1aWvqDWR46r3viBfaxSPKB8Fcq5XA3A0si9XOB1u
	e31ZWG4CLa2JStJQtmT1iZH+c=
Received: from shaos.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgDnx3_6yDBrbkfwMg--.55908S2;
	Sun, 27 Dec 2026 16:14:52 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: brauner@kernel.org
Cc: viro@zeniv.linux.org.uk,
	jack@suse.cz,
	tytso@mit.edu,
	dsterba@suse.com,
	shaggy@kernel.org,
	slava@dubeyko.com,
	glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com,
	miklos@szeredi.hu,
	amir73il@gmail.com,
	linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	almaz.alexandrovich@paragon-software.com,
	linux-fsdevel@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-btrfs@vger.kernel.org,
	jfs-discussion@lists.sourceforge.net,
	linux-unionfs@vger.kernel.org,
	ntfs@lists.linux.dev,
	ntfs3@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] xattr: enforce special inode rules for local handlers
Date: Sun, 27 Dec 2026 08:14:50 +0000
Message-Id: <20261227081450.3016605-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:PCgvCgDnx3_6yDBrbkfwMg--.55908S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxKryftw4UCr4xZF4kZr17Awb_yoWxXry3pa
	ykA3W0kw48JFy0qa92yF40vw129r10k3y7CrZrK347Z3W5XwnaqFy5t34Ykr1UXrWUXFyq
	qF1Yqr18Ar15X3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jk9N3UUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8hxYZmswyPxoIAAA33

The VFS applies its special-inode and sticky-directory ownership
checks only to user.* attributes. Other local xattr handlers can therefore
allow an unprivileged writer to change attributes on a root-owned symlink
or sticky directory, including filesystem policy attributes.

Add a VFS handler flag for namespaces that use local inode DAC and apply
the same special-inode checks to writes through those handlers. Mark the
local ext4, btrfs, JFS, HFS+, OverlayFS, NTFS, and NTFS3 handlers that need
the rule. Server-mediated handlers keep their existing authorization
path. Unknown names and unsupported handlers retain their existing
dispatch errors.

Fixes: e0ad7b073eb7 ("[PATCH] move xattr permission checks into the VFS")
Cc: stable@vger.kernel.org

Tested: build of fs/xattr.o and the affected xattr handler objects.
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
 fs/btrfs/xattr.c      |    1 +
 fs/ext4/xattr_hurd.c  |    1 +
 fs/hfsplus/xattr.c    |    1 +
 fs/jfs/xattr.c        |    1 +
 fs/ntfs/ea.c          |    1 +
 fs/ntfs3/xattr.c      |    1 +
 fs/overlayfs/xattrs.c |    1 +
 fs/xattr.c            |   21 +++++++++++++++++----
 include/linux/xattr.h |    3 +++
 9 files changed, 27 insertions(+), 4 deletions(-)

diff --git a/fs/btrfs/xattr.c b/fs/btrfs/xattr.c
index 3df0e7be4e8a7..5d6ebd8accc83 100644
--- a/fs/btrfs/xattr.c
+++ b/fs/btrfs/xattr.c
@@ -481,6 +481,7 @@ static const struct xattr_handler btrfs_btrfs_xattr_handler = {
 	.prefix = XATTR_BTRFS_PREFIX,
 	.get = btrfs_xattr_handler_get,
 	.set = btrfs_xattr_handler_set_prop,
+	.vfs_flags = XATTR_HANDLER_RESTRICT_SPECIAL_INODE,
 };
 
 const struct xattr_handler * const btrfs_xattr_handlers[] = {
diff --git a/fs/ext4/xattr_hurd.c b/fs/ext4/xattr_hurd.c
index 9cd42f6546b5a..3829702ac6fa9 100644
--- a/fs/ext4/xattr_hurd.c
+++ b/fs/ext4/xattr_hurd.c
@@ -49,6 +49,7 @@ const struct xattr_handler ext4_xattr_hurd_handler = {
 	.list	= ext4_xattr_hurd_list,
 	.get	= ext4_xattr_hurd_get,
 	.set	= ext4_xattr_hurd_set,
+	.vfs_flags = XATTR_HANDLER_RESTRICT_SPECIAL_INODE,
 };
 
 #if IS_ENABLED(CONFIG_EXT4_KUNIT_TESTS)
diff --git a/fs/hfsplus/xattr.c b/fs/hfsplus/xattr.c
index 37e04fa253dd4..c5c36e028ee8d 100644
--- a/fs/hfsplus/xattr.c
+++ b/fs/hfsplus/xattr.c
@@ -1189,4 +1189,5 @@ const struct xattr_handler hfsplus_xattr_osx_handler = {
 	.prefix	= XATTR_MAC_OSX_PREFIX,
 	.get	= hfsplus_osx_getxattr,
 	.set	= hfsplus_osx_setxattr,
+	.vfs_flags = XATTR_HANDLER_RESTRICT_SPECIAL_INODE,
 };
diff --git a/fs/jfs/xattr.c b/fs/jfs/xattr.c
index c3216a34fc662..5f2e1c78869cd 100644
--- a/fs/jfs/xattr.c
+++ b/fs/jfs/xattr.c
@@ -998,6 +998,7 @@ static const struct xattr_handler jfs_os2_xattr_handler = {
 	.prefix = XATTR_OS2_PREFIX,
 	.get = jfs_xattr_get_os2,
 	.set = jfs_xattr_set_os2,
+	.vfs_flags = XATTR_HANDLER_RESTRICT_SPECIAL_INODE,
 };
 
 static const struct xattr_handler jfs_security_xattr_handler = {
diff --git a/fs/ntfs/ea.c b/fs/ntfs/ea.c
index c3066941f37ce..6499429534458 100644
--- a/fs/ntfs/ea.c
+++ b/fs/ntfs/ea.c
@@ -1014,6 +1014,7 @@ static const struct xattr_handler ntfs_other_xattr_handler = {
 	.prefix	= "",
 	.get	= ntfs_getxattr,
 	.set	= ntfs_setxattr,
+	.vfs_flags = XATTR_HANDLER_RESTRICT_SPECIAL_INODE,
 	.list	= ntfs_xattr_user_list,
 };
 
diff --git a/fs/ntfs3/xattr.c b/fs/ntfs3/xattr.c
index 7a138e7d0be72..82145d199f655 100644
--- a/fs/ntfs3/xattr.c
+++ b/fs/ntfs3/xattr.c
@@ -1077,6 +1077,7 @@ static const struct xattr_handler ntfs_other_xattr_handler = {
 	.prefix	= "",
 	.get	= ntfs_getxattr,
 	.set	= ntfs_setxattr,
+	.vfs_flags = XATTR_HANDLER_RESTRICT_SPECIAL_INODE,
 	.list	= ntfs_xattr_user_list,
 };
 
diff --git a/fs/overlayfs/xattrs.c b/fs/overlayfs/xattrs.c
index 8f3d3f51fbeeb..a483c9f299347 100644
--- a/fs/overlayfs/xattrs.c
+++ b/fs/overlayfs/xattrs.c
@@ -249,6 +249,7 @@ static const struct xattr_handler ovl_other_xattr_handler = {
 	.prefix	= "", /* catch all */
 	.get = ovl_other_xattr_get,
 	.set = ovl_other_xattr_set,
+	.vfs_flags = XATTR_HANDLER_RESTRICT_SPECIAL_INODE,
 };
 
 static const struct xattr_handler * const ovl_trusted_xattr_handlers[] = {
diff --git a/fs/xattr.c b/fs/xattr.c
index 53cb7a7270492..b4cb070425bf1 100644
--- a/fs/xattr.c
+++ b/fs/xattr.c
@@ -118,6 +118,16 @@ static inline int xattr_permission_error(int mask)
 	return -ENODATA;
 }
 
+static bool xattr_handler_restrict_special_inode(struct inode *inode,
+						 const char *name)
+{
+	const struct xattr_handler *handler;
+
+	handler = xattr_resolve_name(inode, &name);
+	return !IS_ERR(handler) &&
+		(handler->vfs_flags & XATTR_HANDLER_RESTRICT_SPECIAL_INODE);
+}
+
 /*
  * Check permissions for extended attribute access.  This is a bit complicated
  * because different namespaces have very different rules.
@@ -152,11 +162,14 @@ xattr_permission(const struct mnt_idmap *idmap, struct inode *inode,
 	}
 
 	/*
-	 * In the user.* namespace, only regular files, directories, and
-	 * sockets can have extended attributes. For sticky directories and
-	 * sockets, only the owner and privileged users can write attributes.
+	 * In the user.* namespace, and in namespaces whose handlers request
+	 * these checks, only regular files, directories, and sockets can have
+	 * extended attributes. For sticky directories and sockets, only the
+	 * owner and privileged users can write attributes.
 	 */
-	if (!strncmp(name, XATTR_USER_PREFIX, XATTR_USER_PREFIX_LEN)) {
+	if (!strncmp(name, XATTR_USER_PREFIX, XATTR_USER_PREFIX_LEN) ||
+	    ((mask & MAY_WRITE) &&
+	     xattr_handler_restrict_special_inode(inode, name))) {
 		switch (inode->i_mode & S_IFMT) {
 		case S_IFREG:
 			break;
diff --git a/include/linux/xattr.h b/include/linux/xattr.h
index 4cc4257de084e..2a5c4ffe433dd 100644
--- a/include/linux/xattr.h
+++ b/include/linux/xattr.h
@@ -50,8 +50,11 @@ struct xattr_handler {
 		   const struct mnt_idmap *idmap, struct dentry *dentry,
 		   struct inode *inode, const char *name, const void *buffer,
 		   size_t size, int flags);
+	unsigned int vfs_flags;
 };
 
+#define XATTR_HANDLER_RESTRICT_SPECIAL_INODE	BIT(0)
+
 /**
  * xattr_handler_can_list - check whether xattr can be listed
  * @handler: handler for this type of xattr

