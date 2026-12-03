Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796272393;
	b=2tkMVEJ2aJW5XefxK0M7GuaZ/XKoqp1pbywveDgZEtbJ62DY233ferco+VKJ06G9HOnb
	 SrWxmCvjpFxvJemfTrUl4so8Dlot2rpMSOP+49OlqxLtiYTC6TD50IR8/SNftbiVkhUqm
	 xrS/gMNLq82ByJgyRzhjhmC6wyRoLsBecuRjKBoe31HzaBu6EJoXMpv90yAj7y0KbWVR8
	 mqhmpP+eelsTL/VktvwhUtyclMAeyyBPUvGANhyzXqAYr8UbQrvNAG0KGLIveQDbWTQ1g
	 REnQLI3Wo5CtmZK3Pl6n21mij5JGfGmNn9VJOwWy1Tsf9yDvzhKn8wFCqszcxi8fJeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796272393;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WeSlM6hmAYFeMVJZkNTTnozUbtbZxNwtZ/hYq0bUepQ=;
	b=TiNJ+UgyaHF125cD1f05DE1ogdOaw+Fx9ENl1H9PNJmmMVB29mrDq+pzzysE2r4DFUpr
	 Bk1lGk3J1z+fSquki3I6ipSyr7AOKLDMPIsBFNVAlWN5ba9deY79tzVxpTKyZYboSe0Ix
	 oA03aKbB9IQH6f60xJ8HrcpNsZMSP1ka6GD6pthi6IbO9O+ulQC1YpbJuv3p7dWwpL8Pq
	 4C73QNuYMXPF4u2zHU00bjb0Kx/KLCUJWKGgVTCcT8hgygc7OnAzx2O2WfugdXkdu0osW
	 KSq49aSrqIJ5qRhYmet3yhCL3nXOdTkbRGSZZ5Vv/yHxV0gn5dPmnwH6jPgO2z5WzjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=JJt3E5Z+;
	arc=none smtp.remote-ip=162.62.57.252
Received: from out162-62-57-252.mail.qq.com (out162-62-57-252.mail.qq.com [162.62.57.252])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81C73606A322;
	Thu,  3 Dec 2026 04:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81C73606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=JJt3E5Z+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796272386; bh=WeSlM6hmAYFeMVJZkNTTnozUbtbZxNwtZ/hYq0bUepQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JJt3E5Z+KSOUlwqZ/A2iRzu5OXJGC0r5hQu0rl8RV622xZCka9NTLldii6prLXu9s
	 tUhLpux/ENc1s2O8XYM189FXQRuRoDPzAQb+lsl0EUsSBrPeQNUUs4Xt36weUs28OI
	 HrRDP/NfrrDrcVhV2fNxbqgm89rHZTLycVKaZyPQ=
Received: from ikun.localdomain ([221.176.157.242])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 8419D22D; Thu, 03 Dec 2026 12:33:01 +0800
X-QQ-mid: xmsmtpt1796272381ty92njcx4
Message-ID: <tencent_16875A36A63E6B8C6DDCD274A49B38A37D07@qq.com>
X-QQ-XMAILINFO: NnYhxYSyuBnL/MJ+0DOAhxH4LhhL80uJwFeJYYaqEU+Kw9uak9pD0WNW7yU0pw
	 pPI1GCeT4OLeI/JwvqeL8PbweMsaVhUCrevpmX51vpK0lW3PpmytVCwhXgrC27Nlg+aYKnxkKDtZ
	 uz8wZEQ+ZiARdnr1ZiQ2P8k4uTvd3nn/tIZG6q2V0+id73d6Q5hnkBiMtT5Vv7HKoftgC4TqbHC6
	 FfeJuj95baSVsDD/5l9nuvJRJhlkyl/JiexyLxA/kfo0UaocvC+OyX/+Oy0pbLjXCloL0NV13zGB
	 LqDZa59hp85oc8hv+UFRizo0rnixfx1QzAuy+RHt3pFIpCltLBSQCn5dc6BatLv7zIuxSbeLh/VL
	 v9F+rOSSPi5w+5A9NIckviy7eVtgtjSu7q5xJ4UGUFjPXc8z/cG4uXP8uawcdMuKFak4brdCK9Rq
	 wQKNkoM84yuQe6o8J7v8S2Wsl28QUk1pmMxB+eF/wt5nWCztCbFRL3S+hRdxQwUEZhZ+In85qhFd
	 r6JAwlljqoz2bTabnCye/IwGW5INQnj1MQ2hO4EMsupQLgDiiY6A6BvkknpW22YK1AsoYByN71KY
	 1o5d0w24Ft2zKR2VYwmXF11VxYXJKGm61FKUsUsrWDMJWyXOMV3KRV5MNh6nP4uaMUSo27MUZuPA
	 iICjEeClCRofyH8P9i/7tgaGAFeEPEdLfKEoVB2XB+UnBu8wV0oZff88/hDfYE1XIwIfqE36yPP+
	 4Pny8q99Pr0qqCqimlrVmCBYYJhSg7raS6JKEvR13hrpmcwZFYRYN2+pzWXFyOwCzGlTlGzYX6Uo
	 eDvf32S2a1mRMTnp0HpYGE69OZo+xUQz6ifVtjAAjc6S8O7e3Q1glMH+u7kSECrxrNazwiAfiKHu
	 RR9LS9DFUpEanM3Qouux+hO/InuQzZvwFJgDVOwAwMsqhB/bIctwgrbSaLf450jQ6NjAyasiVajw
	 60acpfDN4LMeqHeCuq0SNInamHL5NIg3t1PyPPYYs/ot3I8FBVT1SP1kQ8nPD1c92yiORQJlZe4d
	 ZYARqBNQh39YlTDpGA
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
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
Subject: [PATCH v2] ext4: restore mode precisely when ACL chmod fails
Date: Thu,  3 Dec 2026 12:32:58 +0800
X-OQ-MSGID: <20261203043258.338531-1-3164729207@qq.com>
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

ext4_setattr() dirties the new mode before posix_acl_chmod(). When the ACL
update fails before changing the access ACL, restoring the old mode avoids
leaving the inode mode inconsistent with the ACL.

Restore the complete old mode for a failed mode-only chmod, but do not
revive setid bits cleared for privilege changes. An ACL update may have
partially succeeded before returning an error; this patch restores i_mode
only.

Tested on Linux 7.4-rc3 (d135ab453a7400): ENOSPC chmod and blkdebug
truncate-EIO tests passed; e2fsck -fn passed.

Fixes: ac27a0ec112a ("[PATCH] ext4: initial copy of files from ext3")
Cc: stable@vger.kernel.org
Signed-off-by: Alan <3164729207@qq.com>
---
 fs/ext4/inode.c | 27 ++++++++++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index b4d581aa5ee1ae..ec5fb850c5d409 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -7029,6 +7029,7 @@ int ext4_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 		 struct iattr *attr)
 {
 	struct inode *inode = d_inode(dentry);
+	umode_t old_mode = inode->i_mode;
 	int error, rc = 0;
 	int orphan = 0;
 	const unsigned int ia_valid = attr->ia_valid;
@@ -7173,8 +7174,32 @@ int ext4_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 	if (orphan && inode->i_nlink)
 		ext4_orphan_del(NULL, inode);
 
-	if (!error && (ia_valid & ATTR_MODE))
+	if (!error && (ia_valid & ATTR_MODE)) {
 		rc = posix_acl_chmod(idmap, dentry, inode->i_mode);
+		if (rc) {
+			umode_t new_mode = inode->i_mode;
+
+			/*
+			 * The mode was already copied into the inode and marked
+			 * dirty.  If the ACL update failed, chmod() returns an
+			 * error, so restore the old mode.
+			 *
+			 * Keep setid bits cleared when this setattr also revokes
+			 * privilege.  The VFS reports this through ATTR_KILL_* for
+			 * truncate/chown; NFS SETATTR can combine owner and mode
+			 * changes and clear setid directly in ia_mode instead.
+			 * A failed mode-only change, on the other hand, restores
+			 * the old mode completely.
+			 */
+			inode->i_mode = old_mode;
+			if (ia_valid & (ATTR_UID | ATTR_GID | ATTR_KILL_SUID |
+				ATTR_KILL_SGID))
+				inode->i_mode = (old_mode & ~(S_ISUID | S_ISGID)) |
+					(old_mode & new_mode &
+					 (S_ISUID | S_ISGID));
+			mark_inode_dirty(inode);
+		}
+	}
 
 err_out:
 	if  (error)

base-commit: d135ab453a7400a34930bdda1ef4bdc8acfac80e
-- 
2.53.0

