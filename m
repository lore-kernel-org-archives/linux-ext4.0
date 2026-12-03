Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796297366;
	b=vb0VGbYG0X5EeF9jEBgvPCfe6SLCXt5NUMBu0IFtyZcDFhDMHm3HreifVruAwVAa4I3r
	 K15WjCFax96TO/W5pgcQ7ZYoEY3mFKlmdIcrJ/QSBALZUZ+3x3Rq9KQZOK2cFCxCDeBAW
	 uOEWS5wj41U7DotcByVA8fSygGR/6ExQlqB1M36My0fPvQHUKLhejw0LkQKPJ5KFPCI+s
	 H6WxPIO+Jz2h1K9RMa7iWDu17D2wne3rVDYOH2zU0ZvRtG7QXEiC8Sa9E/oZilmY4c4sx
	 aWs2xEonsTfga+u9i6IOQQlqclTwzWRuer5PTf/HuhPFxK+waQNAe/R3olvqTW5p4Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297366;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uRJeRbeFaFNjyr29AX0dL5w3zlPbwsXlp/zxdK39uSc=;
	b=y1678/fgI7XwWS/Z+dH+vCA9tyaEfdYZHqMXs9QsTL9n4Xc7f7F8sIVyeA3XQevl76L+
	 xhV1ZCcfKkWcYNWfeqO0bOAgl8W+NKu0VXqnxr+/m2xyveWMwC/QhAxS+FT5nCI7BnScj
	 5ATvSKAGepMBlNMAtxUeqRajfUXiOza+QXRUeBKCYJVEc47dGmT1T5n2Q33juhsPqBB/J
	 r9AzX14MAKP/17Yy32fVxyFJz+n340tX1qV2X9Hgo1qslNa0LpYuidaEEYJo7zKY5WSLj
	 DQe3Hi8ZqlYPC/WVKXj2bBZmu6OxRis1In20FYhT8p1lQlHIAv++YijEyDEG+s0S9vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=kL4lr8eK;
	arc=none smtp.remote-ip=203.205.221.252
Received: from out203-205-221-252.mail.qq.com (out203-205-221-252.mail.qq.com [203.205.221.252])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD23C606A322;
	Thu,  3 Dec 2026 11:29:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD23C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=kL4lr8eK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796297357; bh=uRJeRbeFaFNjyr29AX0dL5w3zlPbwsXlp/zxdK39uSc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kL4lr8eKADYXt5wBZEtClDOY7/3KxN1SI64gj51pQg8k25I72VCv0zLoVyQn/FAV3
	 DUCAnLvJJsHkQraHMiZCl4S5UNQlPZnYML1WJpWHc355xooIOrRUcVuNvgq05CprpY
	 i+cTxIGXJStoIBUT4r6cviKWtsjCXTfHMJoGx9SM=
Received: from ikun.localdomain ([221.176.157.242])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 747BF89C; Thu, 03 Dec 2026 19:29:07 +0800
X-QQ-mid: xmsmtpt1796297347tv69d9fwe
Message-ID: <tencent_A4888D4A1C88D882FA54300E719FD3396E09@qq.com>
X-QQ-XMAILINFO: NvLEZg9r/nOVGUhBh7L1eXiw6EaN6S8rpTUjA0O3no6zFC0kvAaUUn5JT39ZOI
	 tPFV6rnpT1rAfG1sCzRHUw8iDHTuRpvxIfHg7a7Z/NJGVqgNZxxzLF2GBVkDpCewcedk4o+5tw5D
	 9esfbgXJ19StAorJnjtftkRHUth+wT/wvx9rTIXw6qvWOk6lyxlcS7CfiEkYj6ENGCM05EcBqbYi
	 d12kBuvixjxe29GYClDAl8AfcYStOLDecG3ZRCQ3pmxt2e2unoav7TiO4DLTnEE9vMc2RTy98TJg
	 kLyWpgEaf3019CKPeDVmP6IEtTkBV+RZhUbm/ox6GIpnhmBkVutAQ05bZNb0ocQJBKqTXj5HTdFX
	 PuiGsvjc9rpH0fBdQ9j795ilvqaN1J+Ej1g2v3O9kNO9TOBWZGX7b9ToqRDKzJQJA/2gBvyuHG0A
	 EK6kOAypbONA3NeUlCEhzShs2YFufOj3jJko5MFyRpJSc+ad6Er5VyK4p3X6V8DXHsyamcZoEpJz
	 VjiEw1NnmfZv+clrOGXFS8c2m6AWOSAtJo8RwuPZRsS/tBJSuwtS7NUhtG2w5WzYGZOiEQphUI32
	 ZwRSqfZsrv6P9s63MLnPeJydpdZZLQzuodzSdPSpQt2DLk2DmBFjBtq0xYaPSxwAA4kO7Okkzu4W
	 nW46Hee//A/T/O8TU+QueOgowxwTJSs3RtqpwFO+W15tPkvMOLT9vJa4h+gb3qcLeYnKgcPQXyDB
	 R1lt8L/vuXCTdD7MfDjxJlFzHm0qlNdi8Q6VxutJmtcms1JARWvGq/IVQDfYBEfGjCFYryusmLYY
	 r8XDBOWDt3YDrTXsiHWMufpbV53t3Q9SWQc+i+YruxxS1euqmtI3sfPehKVXYwpK96apyJexuOsb
	 aJgof+KiRobe9nKrcibl7cCNj5+dMmrG6owflQkhfUVxc2lAekXhA/dqz1wAkLYGPOwxKisWpt0Y
	 UZf2lOAY1G5ergFllHW+/lLJ4cvg6+vJFSc9h8SHX15s8QWzBto0QeddqxCCkxXs4o9N7C3op4G/
	 5IG4XOI2s4TbfnpeESHEYoUfmhDb3vRWp7pvaRKaeAbh+xqCF/xs+qS3iIb7APGP+VTepO/ZgKzl
	 avpOm4kbDGpU3lzWvNJdBTNMTEug==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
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
Subject: [PATCH v5] ext4: restore mode precisely when ACL chmod fails
Date: Thu,  3 Dec 2026 19:29:04 +0800
X-OQ-MSGID: <20261203112904.625746-1-3164729207@qq.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <tencent_DEB80DE95137BB46140E9E6CB67DE0180008@qq.com>
References: <tencent_DEB80DE95137BB46140E9E6CB67DE0180008@qq.com>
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

ext4_setattr() applies setattr_copy() and mark_inode_dirty() before
posix_acl_chmod().  When chmod() only changes the mode, the new mode is
already dirty when the ACL update fails (for example with ENOSPC).  The
syscall returns an error, but the inode mode is persisted while the access
ACL still describes the old mode.

Restore the old permission bits when posix_acl_chmod() fails.  Do not
revive setid bits that VFS cleared for chown or truncate: honor
ATTR_KILL_SUID and ATTR_KILL_SGID, and for a non-directory ownership change
clear S_ISUID and, when setattr_should_drop_sgid() says so, S_ISGID.
Directories keep S_ISGID because it controls group inheritance.  A failed
mode-only chmod restores the complete old mode.

Tested on Linux 7.4-rc3 and 6.12.1 with ENOSPC chmod, setuid/setgid plus
blkdebug ACL-block EIO during truncate, and successful chmod; e2fsck -fn
passes in all cases.

Fixes: ac27a0ec112a ("[PATCH] ext4: initial copy of files from ext3")
Cc: stable@vger.kernel.org
Signed-off-by: Alan <3164729207@qq.com>
---
 fs/ext4/inode.c | 34 +++++++++++++++++++++++++++++++++-
 1 file changed, 33 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index b4d581aa5ee1ae..76f23c8be5291d 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -7029,10 +7029,13 @@ int ext4_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 		 struct iattr *attr)
 {
 	struct inode *inode = d_inode(dentry);
+	umode_t old_mode = inode->i_mode;
+	int kill_sgid = 0;
 	int error, rc = 0;
 	int orphan = 0;
 	const unsigned int ia_valid = attr->ia_valid;
 	bool inc_ivers = true;
+	bool owner_changed;
 
 	error = ext4_emergency_state(inode->i_sb);
 	if (unlikely(error))
@@ -7050,6 +7053,9 @@ int ext4_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 	if (error)
 		return error;
 
+	owner_changed = i_uid_needs_update(idmap, attr, inode) ||
+			i_gid_needs_update(idmap, attr, inode);
+
 	error = fscrypt_prepare_setattr(dentry, attr);
 	if (error)
 		return error;
@@ -7096,6 +7102,9 @@ int ext4_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 		}
 	}
 
+	if (owner_changed && !S_ISDIR(inode->i_mode))
+		kill_sgid = setattr_should_drop_sgid(idmap, inode);
+
 	if (attr->ia_valid & ATTR_SIZE) {
 		loff_t oldsize = inode->i_size;
 		int shrink = (attr->ia_size < inode->i_size);
@@ -7173,8 +7182,31 @@ int ext4_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 	if (orphan && inode->i_nlink)
 		ext4_orphan_del(NULL, inode);
 
-	if (!error && (ia_valid & ATTR_MODE))
+	if (!error && (ia_valid & ATTR_MODE)) {
 		rc = posix_acl_chmod(idmap, dentry, inode->i_mode);
+		if (rc) {
+			umode_t restore = old_mode;
+
+			/*
+			 * The mode was already copied into the inode and marked
+			 * dirty.  If the ACL update failed, restore the old
+			 * permission bits, but do not revive setid bits that
+			 * VFS cleared for chown or truncate.
+			 */
+			if (ia_valid & ATTR_KILL_SUID)
+				restore &= ~S_ISUID;
+			if (ia_valid & ATTR_KILL_SGID)
+				restore &= ~S_ISGID;
+			if (owner_changed && !S_ISDIR(old_mode)) {
+				restore &= ~S_ISUID;
+				if (kill_sgid)
+					restore &= ~S_ISGID;
+			}
+
+			inode->i_mode = restore;
+			mark_inode_dirty(inode);
+		}
+	}
 
 err_out:
 	if  (error)

base-commit: d135ab453a7400a34930bdda1ef4bdc8acfac80e
-- 
2.53.0

