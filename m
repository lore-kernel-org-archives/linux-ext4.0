Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.63.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289730;
	b=MzrymS6lNz0SkoOPHDO59A8UBg8IbxhXulOjd997xy5WKSrdfw/GTIvpzL7UUtg2+EqZ
	 FDNmEXedAftsysHLbQBqtwwa3OgkUqoT5lhU0tP/KREjy8kfEO5iU8VkrBNVyHzLn2MfC
	 M04SHYO3sPSBil1RINiaIzua5kBC7xBuQ7qQAfpgKofpvai6tz5i1dTKl6NS5mcPAlp3+
	 +7yT5PRUAPLqSMdfc5xtAXGjYh7QgRxwW3Tofx5mjmV+dAjiLMIeG0qQu8TOPQ0fM7M4R
	 e13IGlabA4MTlSfWOL9mlutyAkJUYsdmXjEp0PaHch0XdLdmAQ29OVImXS94JSazKSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289730;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KTvHyI7nJc3zxVFcwBehnheuDR1sdBPHdomzFdfB11E=;
	b=hYRH1ZfBXO60wt+IXXKVMzMLoM0sFZzL82aP/aQ3ZQWI8QbjJHDAJu8m5BDSais+pBuv
	 mbSWWcJNCVhfurdLwCYF4Fu6YjDvIs/Lkm+7S5p+bDAmNpe0kkIWQ+duWdS4/FK9yPHC8
	 WFhQIT8TPuDMmbwgLeZ3jntTvrXLHJb5BtMf1wdVMsuZtDjwyGmfmBojW5qyv1iLAUCOA
	 cnZLrODMmVFHroQ7FdFBsb/97GaQPbnVidFQwBVyH5s5KlMPyAlu07nCOlsF88W4ehobC
	 wn9xp0oGlZEyx97ztdIFTKdI5Suwp7uZH6jjxy07BvzC12B6NZzPd+biutS+ySmk+9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Qg4L8zlJ;
	arc=none smtp.remote-ip=162.62.63.194
Received: from out162-62-63-194.mail.qq.com (out162-62-63-194.mail.qq.com [162.62.63.194])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D7FB606A330;
	Thu,  3 Dec 2026 09:22:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D7FB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Qg4L8zlJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796289717; bh=KTvHyI7nJc3zxVFcwBehnheuDR1sdBPHdomzFdfB11E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Qg4L8zlJIDqeGVQwNiXG2MdJqtPC2HF+P2qh/JSZGioABJua6/FxRa1jmFXi6gbdh
	 IQDd7TY0SY6YTlaE1bVxCOkDaoMD6aTUy4aO1e5yszsZRBeG2aW4r/VqTp5/0LON5X
	 JFU16JV8IJv+d/Tpu5ZBniuALjrjbOqwcBx/xFLw=
Received: from ikun.localdomain ([221.176.157.242])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 56433031; Thu, 03 Dec 2026 17:21:36 +0800
X-QQ-mid: xmsmtpt1796289696tuezezhix
Message-ID: <tencent_DEB80DE95137BB46140E9E6CB67DE0180008@qq.com>
X-QQ-XMAILINFO: NrOg/jLXzivdMtNrZ2mO2eUOLvlFpwwl0k0vNq/hULGz0G6Gzv9hnGKXQVJPIK
	 2atGPY/ChV+NMcrMsssCP1Thygd4iUcCgSEt2iR+XMYwZo+kpuKUILkfyyBNHOpJUAULVvmu29Oq
	 zeWuFmhGm8zJRYZPCv/7kDv5xFHwunPBMazQE4duRXnLzNcH7rpAdYe58mRw8wTGLs5YbtBK2Y31
	 M5QTmru7tjt20wk37U46BeuBEu9TkgvWn5jH9cjE7RW4gntOfNbCvOJ8ePx1boP/C7vXdpB9pwOe
	 x3EgkB7BQVdQeRgULhAQpMuveF+Iz6GPQ06BooYgjJiRZcIO1qX4B3jfa5dhku3VaoN3lAaa+J22
	 s25pAlVhHJN7Pwodno3snYStvb+lHcNoShB3/X3jz+XFw+oliZfnMgw322cukXxK2xHXEp9HLDnF
	 T64S8uhLruIu4EBogTUmJ91/pmD57gqv7FQw/FD/WpzP0kr5lOD2654TCk47KizQ2PNxjKAR3ffs
	 M0mrYAUKSntClSr80XRTUVdSDH20Pv0TVJtuq3xYQStcnXJXWUY1vp4rrx879WG5+SWXEkG/QhDw
	 huCnww7CEC5Pglpqa0MlTlQlNuqQXKLjIBrn/9qmL+2weRKgMK33nlxi8IqcOul4POCfOFzeviyZ
	 d9vgr1KTRJ6dL5QBIc1LSMqINR3BGPF7I0ZaQP9YF6ck8BmyegE4UKG8DHZ4s7V0CweKqmQO4cg3
	 OXnhRMljXiESdVEQV5xZPsXxpBDrlhzNJqnuulflrZMpQaG3teKTCGQnK9boWzIuPx9bZyclK2jN
	 YpbwZTvViIBq+2V76euz8be3QiTQIoh4J8edX/eetasWOdSzSu7DSe2K+/HCac/s8dAaF/yV2Fqe
	 wGYXYT1xL9GrORekYz2XVSM4AsjaulsejgmFioKPhAkzRinatn4H4dhPjttmUfab/kQK69FBFY8v
	 eDTXZNtsovbuNGF9OimGH6hr4r9bA+WuBfJewxHHCY05OG9D44KtQ+haPDNFNWN1MPS0kircCgGy
	 qHAp8qpxNn4BUtyXQKvIk7Bnpn5bIndvNdU/wdbCA7ne0p4HZi8TvrGdqBICO6s0LwLAwSicpxSe
	 oWGL4g9Kmc/31Dk8hnbRmQXJmJxtY5QzyNxte/BraYQ5HCxmRG5nmzfj/LAg==
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Alan <3164729207@qq.com>
To: tytso@mit.edu
Cc: adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	jack@suse.cz,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	linux-ext4@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Alan <3164729207@qq.com>
Subject: [PATCH v4] ext4: restore mode precisely when ACL chmod fails
Date: Thu,  3 Dec 2026 17:21:33 +0800
X-OQ-MSGID: <20261203092133.487261-1-3164729207@qq.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <tencent_9DB0E32EA413DD3419E9397CB335F565620A@qq.com>
References: <tencent_9DB0E32EA413DD3419E9397CB335F565620A@qq.com>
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

ext4_setattr() copies the new mode into the inode and marks it dirty
before calling posix_acl_chmod().  If the ACL update fails, chmod() returns
an error but the new mode is already dirty; on disk it can disagree with
the old access ACL.

Update the access ACL before changing the inode mode.  Add
ext4_acl_chmod() so the ACL can be updated with an explicit mode without
temporarily writing inode->i_mode; the xattr path can dirty the inode while
the ACL is being updated, and it must not observe a mode whose ACL update
may still fail.

Only after the ACL update succeeds does ext4_setattr() call setattr_copy()
and mark_inode_dirty().  If the ACL update fails, a failed mode-only chmod
leaves mode and ctime untouched.  A chown or truncate may already have
committed an ownership change or a setid drop, so persist that resulting
mode and freshness state.  Preserve VFS's setid clearing rules, including
directories keeping S_ISGID.  Do not let setattr_copy() rewind the ctime
advanced by the ACL transaction.

Tested with an ENOSPC chmod and blkdebug ACL-block EIO during truncate;
e2fsck -fn passes in both cases.

Fixes: ac27a0ec112a ("[PATCH] ext4: initial copy of files from ext3")
Cc: stable@vger.kernel.org
Signed-off-by: Alan <3164729207@qq.com>
---
 fs/ext4/acl.c   | 69 +++++++++++++++++++++++++++++++++++++++++
 fs/ext4/acl.h   |  9 ++++++
 fs/ext4/inode.c | 82 +++++++++++++++++++++++++++++++++++++++++++------
 3 files changed, 151 insertions(+), 9 deletions(-)

diff --git a/fs/ext4/acl.c b/fs/ext4/acl.c
index 59fac55a242610..26ae3c60091d63 100644
--- a/fs/ext4/acl.c
+++ b/fs/ext4/acl.c
@@ -269,6 +269,75 @@ ext4_set_acl(const struct mnt_idmap *idmap, struct dentry *dentry,
 	return error;
 }
 
+/*
+ * Update the access ACL for a mode change without touching inode->i_mode.
+ * ext4_setattr() uses this so a failed ACL update cannot persist the new
+ * mode through an unrelated mark_inode_dirty() from the xattr path.
+ */
+int
+ext4_acl_chmod(const struct mnt_idmap *idmap, struct dentry *dentry,
+	       umode_t mode)
+{
+	struct inode *inode = d_inode(dentry);
+	struct posix_acl *acl;
+	handle_t *handle;
+	int error, credits, retries = 0;
+
+	if (!IS_POSIXACL(inode))
+		return 0;
+	if (!inode->i_op->set_acl)
+		return -EOPNOTSUPP;
+
+	acl = get_inode_acl(inode, ACL_TYPE_ACCESS);
+	if (IS_ERR_OR_NULL(acl)) {
+		if (acl == ERR_PTR(-EOPNOTSUPP))
+			return 0;
+		return PTR_ERR(acl);
+	}
+
+	error = __posix_acl_chmod(&acl, GFP_KERNEL, mode);
+	if (error)
+		goto out;
+
+	/*
+	 * Match posix_acl_update_mode()'s decision whether the ACL is fully
+	 * represented by mode, but leave i_mode to ext4_setattr().
+	 */
+	error = posix_acl_equiv_mode(acl, &mode);
+	if (error < 0)
+		goto out;
+	if (error == 0) {
+		posix_acl_release(acl);
+		acl = NULL;
+	}
+
+	error = dquot_initialize(inode);
+	if (error)
+		goto out;
+
+retry:
+	error = ext4_xattr_set_credits(inode,
+			acl ? ext4_acl_size(acl->a_count) : 0,
+			false /* is_create */, &credits);
+	if (error)
+		goto out;
+
+	handle = ext4_journal_start(inode, EXT4_HT_XATTR, credits);
+	if (IS_ERR(handle)) {
+		error = PTR_ERR(handle);
+		goto out;
+	}
+
+	error = __ext4_set_acl(handle, inode, ACL_TYPE_ACCESS, acl,
+			       0 /* xattr_flags */);
+	ext4_journal_stop(handle);
+	if (error == -ENOSPC && ext4_should_retry_alloc(inode->i_sb, &retries))
+		goto retry;
+out:
+	posix_acl_release(acl);
+	return error;
+}
+
 /*
  * Initialize the ACLs of a new inode. Called from ext4_new_inode.
  *
diff --git a/fs/ext4/acl.h b/fs/ext4/acl.h
index a14838c5bc42d8..bc4c9d842d6df6 100644
--- a/fs/ext4/acl.h
+++ b/fs/ext4/acl.h
@@ -58,6 +58,8 @@ static inline int ext4_acl_count(size_t size)
 struct posix_acl *ext4_get_acl(struct inode *inode, int type, bool rcu);
 int ext4_set_acl(const struct mnt_idmap *idmap, struct dentry *dentry,
 		 struct posix_acl *acl, int type);
+int ext4_acl_chmod(const struct mnt_idmap *idmap, struct dentry *dentry,
+		   umode_t mode);
 extern int ext4_init_acl(handle_t *, struct inode *, struct inode *);
 
 #else  /* CONFIG_EXT4_FS_POSIX_ACL */
@@ -70,5 +72,12 @@ ext4_init_acl(handle_t *handle, struct inode *inode, struct inode *dir)
 {
 	return 0;
 }
+
+static inline int
+ext4_acl_chmod(const struct mnt_idmap *idmap, struct dentry *dentry,
+	       umode_t mode)
+{
+	return 0;
+}
 #endif  /* CONFIG_EXT4_FS_POSIX_ACL */
 
diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index b4d581aa5ee1ae..4869ca72d22e2f 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -7029,6 +7029,8 @@ int ext4_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 		 struct iattr *attr)
 {
 	struct inode *inode = d_inode(dentry);
+	umode_t old_mode = inode->i_mode;
+	int kill_sgid = 0;
 	int error, rc = 0;
 	int orphan = 0;
 	const unsigned int ia_valid = attr->ia_valid;
@@ -7096,6 +7098,16 @@ int ext4_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 		}
 	}
 
+	/*
+	 * When ownership changes, setgid must be cleared for non-directories
+	 * according to the same rules as setattr_copy().  Evaluate this after
+	 * the new i_gid has been installed but before i_mode changes; an ACL
+	 * failure may need to restore the old permission bits without reviving
+	 * setid.
+	 */
+	if (!S_ISDIR(inode->i_mode) && (ia_valid & (ATTR_UID | ATTR_GID)))
+		kill_sgid = setattr_should_drop_sgid(idmap, inode);
+
 	if (attr->ia_valid & ATTR_SIZE) {
 		loff_t oldsize = inode->i_size;
 		int shrink = (attr->ia_size < inode->i_size);
@@ -7159,13 +7171,6 @@ int ext4_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 		filemap_invalidate_unlock(inode->i_mapping);
 	}
 
-	if (!error) {
-		if (inc_ivers)
-			inode_inc_iversion(inode);
-		setattr_copy(idmap, inode, attr);
-		mark_inode_dirty(inode);
-	}
-
 	/*
 	 * If the call to ext4_truncate failed to get a transaction handle at
 	 * all, we need to clean up the in-core orphan list manually.
@@ -7173,8 +7178,67 @@ int ext4_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 	if (orphan && inode->i_nlink)
 		ext4_orphan_del(NULL, inode);
 
-	if (!error && (ia_valid & ATTR_MODE))
-		rc = posix_acl_chmod(idmap, dentry, inode->i_mode);
+	if (!error && (ia_valid & ATTR_MODE)) {
+		umode_t new_mode = attr->ia_mode;
+
+		if (!in_group_or_capable(idmap, inode,
+					 i_gid_into_vfsgid(idmap, inode)))
+			new_mode &= ~S_ISGID;
+
+		/*
+		 * Update the ACL without touching inode->i_mode.  The xattr
+		 * path can dirty the inode (for example through dquot) while
+		 * this runs; changing i_mode here would let that write persist
+		 * a mode whose ACL update later fails.
+		 */
+		rc = ext4_acl_chmod(idmap, dentry, new_mode);
+		if (rc) {
+			umode_t restore = old_mode;
+
+			if (ia_valid & ATTR_KILL_SUID)
+				restore &= ~S_ISUID;
+			if (ia_valid & ATTR_KILL_SGID)
+				restore &= ~S_ISGID;
+			if (!S_ISDIR(old_mode) &&
+			    (ia_valid & (ATTR_UID | ATTR_GID))) {
+				restore &= ~S_ISUID;
+				if (kill_sgid)
+					restore &= ~S_ISGID;
+			}
+
+			/*
+			 * Mode-only chmod failed: leave both mode and ctime
+			 * alone.  A failed chown/truncate still committed the
+			 * ownership change and/or setid drop, so persist the
+			 * resulting mode and freshness state.
+			 */
+			if (restore != old_mode ||
+			    (ia_valid & (ATTR_UID | ATTR_GID))) {
+				inode->i_mode = restore;
+				if (ia_valid & ATTR_CTIME_SET)
+					inode_set_ctime_to_ts(inode,
+							      attr->ia_ctime);
+				else
+					inode_set_ctime_current(inode);
+				inode_inc_iversion(inode);
+				mark_inode_dirty(inode);
+			}
+		}
+	}
+
+	if (!error && !rc) {
+		if (inc_ivers)
+			inode_inc_iversion(inode);
+		setattr_copy(idmap, inode, attr);
+		/*
+		 * ext4_xattr_set_handle() advanced ctime while updating the
+		 * ACL.  Do not let setattr_copy() rewind it to the timestamp
+		 * snapshotted before the ACL transaction.
+		 */
+		if ((ia_valid & ATTR_MODE) && !(ia_valid & ATTR_CTIME_SET))
+			inode_set_ctime_current(inode);
+		mark_inode_dirty(inode);
+	}
 
 err_out:
 	if  (error)

base-commit: d135ab453a7400a34930bdda1ef4bdc8acfac80e
-- 
2.53.0

