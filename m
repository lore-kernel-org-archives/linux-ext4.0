Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796286853;
	b=o2qq6Dk9FjA5yVPKaE7FrwQqgSdf62VzVTqJZPlXt2/U+1ojFqpOK/2B8YGxXkaFEpQ9
	 js1vMf8pxTJ84v2s9Pr7bvlbdDzlxX1eyY6MMtiPYnRC2oEEhp0b7EHEq3LtDH7nbGBJG
	 qdaUxWMy4W9R5haBIubtC92rodZbCjS66QvYd3vHnQ4S9ibH2k1xT4FApw6z/OVi5bLsq
	 POBCrEhSF+dMxoNMp0oU8nF51Lv2k0uQ+3nu2//Z4NQtJHwkNAK/slMCiFtbnG1Jmx6N0
	 6Ql/5z+YubG6O92eTFrLj9iZ+8twoSUR6sXRm4Z3p7tW9oSEmmTU2jnq3AZfw6kj7kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286853;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j+k8DOzVA1k+/x9NtQtxH2EkgO3jG1iYxEnv+Nc6fG4=;
	b=T9ifaufE0HfeMX0Ii69doI1akqVWF2GbnmKdsV8ci2nPo0q0YN81tPFVpBmMaaaDAbgA
	 X3zwPaxX4vmA5g2EnBDEZR/UPp+rLweH4BaBVKzEi1fi0lXTZjWJDTVKiMmjvrsN0J8lI
	 /PtHnEo92j8fvDQqWIj8qBBnDjn/6a/0Uiyi8o/hB7QU7RS0chtzr9OI/s23rc8a43aBd
	 JAfdxBYlqVAchCl0zxfNH6cBpKdd1Gad02hUJcRwfFSiZnlRUljymPTaDOUIPUGytRLkP
	 lQf+V9CFhDbNbT8gS7AokJaBKEsy8Ft03hgaIRl+rqGVegYRxOU0FZXTkT+JAL82PtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=RA2EeouQ;
	arc=none smtp.remote-ip=162.62.57.87
Received: from out162-62-57-87.mail.qq.com (out162-62-57-87.mail.qq.com [162.62.57.87])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E9E7606A32C;
	Thu,  3 Dec 2026 08:34:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E9E7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=RA2EeouQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796286840; bh=j+k8DOzVA1k+/x9NtQtxH2EkgO3jG1iYxEnv+Nc6fG4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RA2EeouQf7eCnnLXAcbeCewuFdAoDTQTvpjVPx279/vqg7L3nq90KT7kepR4ao6H6
	 ByFhomWUvwtvvNzK1Y93xhH1TuqPDuOr9JcSM9b+3Yg/MhNn78RmC6zeQfPBlJYY0K
	 fo8jfJFIh44u5nmB9LDlcKHBwJyAui1AuvVTV9x0=
Received: from ikun.localdomain ([221.176.157.242])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 85FAC4A6; Thu, 03 Dec 2026 16:33:31 +0800
X-QQ-mid: xmsmtpt1796286811tqef1lndc
Message-ID: <tencent_9DB0E32EA413DD3419E9397CB335F565620A@qq.com>
X-QQ-XMAILINFO: MDbayGdXPuoe1GEfMlNpkhz3G42WpoOQ/RlkQIVSzLu8vMtwXoB3CcnxQY355e
	 c4EF7chDnaCGoPOfYCJrXlvZy5UG9TtqT9E0cH6jp6tFOfVdyXXWhRJ7lksPEhYLi/oeWbj1b/UU
	 oquM/YQKPJa23ioxVJBXa2nsNz4xfWM8cdDktOKSSuObUMflJf3LpLo8hPnerb7yosd8rLnj6D9u
	 GwbJlA6WBH9XPvlnflVnJL4/iQ5V9yHB6DKjz2Kli4kC1zzEQCv256p5UscZxCc0oBmYmRI+r6jW
	 B9kwzp0dFLGIv4UBmntjnLwNRCfFN8jKy4JY+LT++18ZlThQacRr8kibgVrNFE1CPqQUysOg8/Vd
	 Iv+NA5VvgQD79aGQuP74TyfEhp31fWCKE4fvQ2s0MWnm8QZYbix5j8IsHk7zpF32vPBCAnszXBIB
	 T29sThztjHLESDWLNaxxyiNe6qIBgmrJzqPrXpIejUcrt8lNxs9IG2s+ypG/pGSpxj5ofO3h48W4
	 BokxmyW9n074uKhp9w9pHLwwoIhwgPWl/d5Ze9qaPiT3ElcIa61CVHRsJLy/N4SXIB9OjgWWwHkW
	 sUEevY2mOBug4nPPJlt547aPIZ4t5HQNlf4oXtsYi/QRjm4ekFpCDKuLuySb6kIPyQsMCoGkn5qv
	 GYW1tdoHnt66htzPrjOmasXxKEk6TG76mxioZ6lGBGjTyvxOCc1XMLBQTKoe9ioUR6Qhmfvbb23+
	 /zcEQOx5vAq6TZ/ghQ8Me+d+bxkk8qHxGskYY2SjZll8ttD1cvPRxC009kidwbNdIc3L8V7r9lMv
	 sJL2OQ7vFASVbfGeNnIAAkbO2AQrF6HbTvS0i0Hmm92JROQm1DKHRjPq52L5yo6LxPNzraSJiPoC
	 UiTRWSqIYB9mtjlDno2lP8taApMUTOB3JrZ3yuWj6DyI8ZlSAxyjdLOjaH2zALsS/42wrS6WnGCc
	 xX55/qekXpVKsJPjl0GicICi77PHFjHhQXYG3Fx3XULFu+mDmj/8ePkCvofuzhZrqQzGWthnCGNs
	 G/P9RzBQ==
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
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
	stable@vger.kernel.org
Subject: [PATCH v3] ext4: restore mode precisely when ACL chmod fails
Date: Thu,  3 Dec 2026 16:33:28 +0800
X-OQ-MSGID: <20261203083328.478585-1-3164729207@qq.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <tencent_9246D288C7818FCDAA2F130315D73AFDEE05@qq.com>
References: <tencent_9246D288C7818FCDAA2F130315D73AFDEE05@qq.com>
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

Update the access ACL before dirtying the mode.  If the ACL update fails,
restore the old mode in memory without persisting the new one.  Preserve
setid bits that VFS required to be cleared for chown or truncate, and
persist those clears even on failure.  Advance i_version and ctime after
restoring the old mode so concurrent statx() and NFSv4 readers cannot keep
the transiently visible new mode cached.

Tested with an ENOSPC chmod and blkdebug ACL-block EIO during truncate;
e2fsck -fn passes in both cases.

Fixes: ac27a0ec112a ("[PATCH] ext4: initial copy of files from ext3")
Cc: stable@vger.kernel.org
Signed-off-by: Alan <3164729207@qq.com>
---
 fs/ext4/inode.c | 69 ++++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 60 insertions(+), 9 deletions(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index b4d581aa5ee1ae..24d04ee94a37b7 100644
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
@@ -7173,8 +7178,54 @@ int ext4_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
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
+		 * Update the ACL before dirtying the new mode.  If the ACL
+		 * update fails, the old mode is still the one on disk, so we
+		 * only need to restore the in-memory mode and invalidate any
+		 * cached attributes.
+		 */
+		inode->i_mode = new_mode;
+		rc = posix_acl_chmod(idmap, dentry, new_mode);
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
+			inode->i_mode = restore;
+			inode_inc_iversion(inode);
+			inode_set_ctime_current(inode);
+			/*
+			 * A failed mode-only chmod leaves the on-disk mode
+			 * untouched.  If VFS nevertheless required setid bits
+			 * to be dropped (chown/truncate), persist that part.
+			 */
+			if (restore != old_mode)
+				mark_inode_dirty(inode);
+		}
+	}
+
+	if (!error && !rc) {
+		if (inc_ivers)
+			inode_inc_iversion(inode);
+		setattr_copy(idmap, inode, attr);
+		mark_inode_dirty(inode);
+	}
 
 err_out:
 	if  (error)

base-commit: d135ab453a7400a34930bdda1ef4bdc8acfac80e
-- 
2.53.0

