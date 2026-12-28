Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466806;
	b=n3iculEwcO2esrNG1o5X+OnVTNvEnrKgenz0b/Eaf3PP3sIhxKrPIEiVDhYe68u/KJt1
	 xnFFsRoWmo8xuIELql8tw1Ilq6zmq96vBXRVALoS7iA7/9tkO77CyAIV7zzzI3171tB44
	 PegJ6AJiv0J8vrPpE8VEglNNpK00vXfeL28ErCX9R8DpsBOwxqUpgdIV7pzgZczXxzjQv
	 SfCiE9CcRLt/mGjyaTa1JfnEywrJss+oHTwai55dRQAwBXUVFNeT1aIMjXw+Cx/fxT2eG
	 BN271IXqxRBDO46ZtaboP/POhsdKqW3OiyDg7wV67bVzqJLcuIAHYJ3Fu+cBpGsuVJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466806;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=ENbvnq3RcMHb3JoVHdnH5Cs6kHz44Pf8enr5sEW3/oM=;
	b=IlMUpKuI3d6Eiukb/pUNH1slNmNFCFf7yJ2muUObKAqpJmyvSlhhXtn3drtQ4qyPJTio
	 S6LBttsRD/HhdM7SJju8R7gUWPxV8T4T32RN2mkDd1suIBtsB5Xfn/Vja82eP4Sd8/6KK
	 8fyudowCLmiNJcAQ2LfySxdL9cUA/12invfNTPcbzI74Y8d+kcHQlE+9ZIWCHXWcMtAbA
	 vhawpzbBqS/lAINpMaEd5Z+/LU1v0OSHWsxPpawFO9PR7x8EpqlaVw6wz08xDQbpX91h+
	 O/7oLkfbd1aemLceQ4Ryf6LCk9ScIlghXGRcvLDBHLeEIUtA2Ada3JKnSH6IgoeOXrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hUmuabJv;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E983606A68D;
	Mon, 28 Dec 2026 14:06:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E983606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hUmuabJv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=EN
	bvnq3RcMHb3JoVHdnH5Cs6kHz44Pf8enr5sEW3/oM=; b=hUmuabJvAa8bkJklXV
	Tgh0uEcm9hwWv6HFofVV4NTP0UwT6tgoIa6qSJQBtIdRXebKkNaMQfNu52UYq/Bj
	8U7LmDiirgArqzR2b6JcmUsrurXY0Cu8MkdqIiQb4Tecs9kk84dD41p6Kbu+UVSH
	3+LV/pRaNk5xI0+icI3CrH2FQ=
Received: from shaos.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgDnt63ZbDJrtSWoOQ--.57143S2;
	Mon, 28 Dec 2026 22:06:17 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: tytso@mit.edu
Cc: adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	jack@suse.cz,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	linux-ext4@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ext4: strip setgid bit for unprivileged GRPID creates
Date: Mon, 28 Dec 2026 14:06:16 +0000
Message-Id: <20261228140616.3605700-1-shawnq1@163.com>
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
X-CM-TRANSID:QCgvCgDnt63ZbDJrtSWoOQ--.57143S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tFW8Ww4xXr4rCw45Xr4xJFb_yoW8AFW3pr
	Z3Kr1rKrZ0qryY93Z7Xrn2qF1rAw13Gr43WrW8Cr1vvF9xur10gFyxKa45W3W2yrZ3XF4j
	vrs8Ar9rZrZ8G3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j5HUDUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC0Bm4xmsybNlltQAA3L

When ext4 is mounted with the GRPID option, __ext4_new_inode() assigns
new inodes the group of their parent directory.  Unlike the usual
inode_init_owner() path, this branch copies the requested mode without
checking whether the caller may retain S_ISGID.

The VFS strips S_ISGID in mode_strip_sgid() only when the parent
directory itself has S_ISGID set.  Consequently, on a writable GRPID
directory without that bit, an unprivileged caller can create an
executable file with S_ISGID set and have it owned by the directory's
group.  This can expose the privileges of a group the caller does not
belong to.

Apply the same group-or-CAP_FSETID check used for setgid handling to the
group inherited by the new inode.  Only clear S_ISGID when the requested
mode also has S_IXGRP, as required for the setgid execution semantics.
This leaves directory creation, privileged callers, and callers already
in the inherited group unchanged.

Fixes: ac27a0ec112a ("[PATCH] ext4: initial copy of files from ext3")
Cc: stable@vger.kernel.org

Tested: build of fs/ext4/ialloc.o.
Signed-off-by: Shawn Shao <shawnq1@163.com>

---
fs/ext4/ialloc.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/ext4/ialloc.c b/fs/ext4/ialloc.c
index 3f24063d50e80..8c193c16d857e 100644
--- a/fs/ext4/ialloc.c
+++ b/fs/ext4/ialloc.c
@@ -1053,6 +1053,11 @@ struct inode *__ext4_new_inode(const struct mnt_idmap *idmap,
 		i_uid_write(inode, owner[0]);
 		i_gid_write(inode, owner[1]);
 	} else if (test_opt(sb, GRPID)) {
+		if ((mode & (02000 | 0010)) == (02000 | 0010) &&
+		    !in_group_or_capable(idmap, dir,
+					 i_gid_into_vfsgid(idmap, dir)))
+			mode &= ~S_ISGID;
+
 		inode->i_mode = mode;
 		inode_fsuid_set(inode, idmap);
 		inode->i_gid = dir->i_gid;
-- 
2.47.1

