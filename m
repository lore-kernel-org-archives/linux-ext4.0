Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798906524;
	b=M2nmKaYTJiY42Z2hLZwn3uISKTmrrj2rJMR5/scrFPAtsUMDY0BrGRZhAMHGfp05sMHR
	 xR73eAn4cIjm/L8MCz1auxrBuGvx/KHDNImci3EWx5fJCszRqkDHBc3/ufaX/cBQo9pcD
	 Mqs/5cUymnqEngdlyd9pkxgwhshK4/Ild1bKKQGeh3z1oTgn8z9uuQ8cfk6WqgnkQHJRj
	 V98XiImZ0/8MvLTWxzN90QWMZQBpyZIHj91iqcuUrd7nZkCq1ywCimixGvaWWrbPWcUb+
	 M87miB2Ib+78VNPo1zZBlEWAyA60S3Uk6Ndi6W4Uib541fni13Jg/2ILgdw6XBA98Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798906524;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=GWBreU1umEAHrjTkGrCFxAHrZMdFyQ2Kqxpv+HRMvgI=;
	b=zl16zgwue5edeFFiG4JeUGC0D5a3VPYd2s59TBPINt6K7teEK8d6YdgNLPI+q4zy5tgc
	 +Ec1jxR9roiDZ9JTBWdlc2KkNsvV77/GzKTcQ9uXmFl7o6XgRgVeF59g3Cn1LgDjHtVfx
	 7Sw1QuCln/OuRcP+dAbdZ5Gq9Lmf0E7aKPQ/YMHTgDzVYgAtQBNOX/bGbu7xb3FYUbPlz
	 w+kbx+Yiv8nKVUW6ZqT2jtEF4ly2EYsc69UlAQuGNgLqg9E4as4d2hR7EwIt/6TYYmS0E
	 qUvLXmZTTliq/7VyP3p9V8AFhrfJlT3nQZzgxtCu/Mfu/5LnE1vAOT/o4qSg9YIFtNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XzfOQaY2;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDEA0606A68D;
	Sat,  2 Jan 2027 16:15:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDEA0606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XzfOQaY2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version:
	Content-Type; bh=GWBreU1umEAHrjTkGrCFxAHrZMdFyQ2Kqxpv+HRMvgI=;
	b=XzfOQaY2KiYR/KwWUQN+fHrLy7kGJuZn2B2RdLVzbl51fMfAlOuojqswI86dk6
	a3NiIekKrdk+oU2WekfqhwAW76L42Tgij25SCW19/vdkDDuuXsuKZpV8yVKpeT01
	VltJoDpONnuQIn5kj4d1PWZpdfDuo00ku1rg8PnX2xGys=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wB3Ps51IjlrKqQfSw--.40551S2;
	Sun, 03 Jan 2027 00:14:46 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: tytso@mit.edu
Cc: ebiggers@kernel.org,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	jack@suse.cz,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	linux-ext4@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] ext4: reject casefold changes on encrypted indexed directories
Date: Sat,  2 Jan 2027 16:14:45 +0000
Message-Id: <20261231052805.59d533c85f53486d@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229002849.GO2550@sol>
References: <20261228140618.3605718-1-shawnq1@163.com> <20261229002849.GO2550@sol>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wB3Ps51IjlrKqQfSw--.40551S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxuFyUAF4DtF4kJw4kKrW5GFg_yoWrAw1fpF
	45KrWIqr9YqFyxurZ7CF1xZry3uaySga15GFWjy34Uuay5Cw18KayIkF1j9FyUArs8XrWj
	qa1SqF1jv34qy3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jjOJ5UUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzxbO3Gs5InaFqAAA3g

An indexed casefolded directory can be indexed with a hash format that
does not match the SIPHASH format required after encryption. An empty
directory can retain EXT4_INODE_INDEX after its entries are removed, so
checking only whether the directory currently has entries is insufficient.

The same mismatch occurs when EXT4_CASEFOLD_FL is set or cleared on an
encrypted indexed directory. Reject encryption-context installation on an
already indexed casefolded directory and reject both casefold flag changes
on an encrypted indexed directory. Rebuilding even an empty htree would
require rewriting its on-disk hash format. These ioctl paths do not
rebuild the htree.
Document the additional EINVAL case for FS_IOC_SET_ENCRYPTION_POLICY.

Fixes: 471fbbea7ff7 ("ext4: handle casefolding with encryption")
Cc: stable@vger.kernel.org
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Changes in v2:
- Reject enabling and clearing casefold on encrypted indexed directories.
- Explain why an empty htree is rejected instead of converted in place.
- Document the additional EINVAL result in fscrypt.rst.

Tested: in x86_64 QEMU, enabling and clearing CASEFOLD on encrypted indexed
directories each returned EINVAL and left the flag unchanged. Setting an
encryption policy on an already indexed casefold directory also returned
EINVAL.

 Documentation/filesystems/fscrypt.rst |  7 +++++--
 fs/ext4/crypto.c                      |  9 +++++++++
 fs/ext4/ioctl.c                       | 11 +++++++++++
 3 files changed, 25 insertions(+), 2 deletions(-)

diff --git a/Documentation/filesystems/fscrypt.rst b/Documentation/filesystems/fscrypt.rst
index c8b3bd85a2dbd..660f57b0bd6f0 100644
--- a/Documentation/filesystems/fscrypt.rst
+++ b/Documentation/filesystems/fscrypt.rst
@@ -715,9 +715,12 @@ FS_IOC_SET_ENCRYPTION_POLICY can fail with the following errors:
 - ``EEXIST``: the file is already encrypted with an encryption policy
   different from the one specified
 - ``EINVAL``: an invalid encryption policy was specified (invalid
-  version, mode(s), or flags; or reserved bits were set); or a v1
+  version, mode(s), or flags; or reserved bits were set); a v1
   encryption policy was specified but the directory has the casefold
-  flag enabled (casefolding is incompatible with v1 policies).
+  flag enabled (casefolding is incompatible with v1 policies); or an
+  indexed casefolded ext4 directory was given an encryption policy, since
+  its existing htree cannot be safely converted to the SIPHASH hash format
+  required for encrypted casefolded directories.
 - ``ENOKEY``: a v2 encryption policy was specified, but the key with
   the specified ``master_key_identifier`` has not been added, nor does
   the process have the CAP_FOWNER capability in the initial user
diff --git a/fs/ext4/crypto.c b/fs/ext4/crypto.c
index 002ba8837d33a..61fc9d84aacad 100644
--- a/fs/ext4/crypto.c
+++ b/fs/ext4/crypto.c
@@ -168,6 +168,15 @@ static int ext4_set_context(struct inode *inode, const void *ctx, size_t len,
 	if (inode->i_sb->s_blocksize > PAGE_SIZE)
 		return -EOPNOTSUPP;
 
+	/*
+	 * Encrypted casefolded directories require SIPHASH, while an existing
+	 * htree may use a different hash.  Rebuilding even an empty htree here
+	 * would require changing its on-disk hash format, so reject this state.
+	 */
+	if (IS_CASEFOLDED(inode) &&
+	    ext4_test_inode_flag(inode, EXT4_INODE_INDEX))
+		return -EINVAL;
+
 	res = ext4_convert_inline_data(inode);
 	if (res)
 		return res;
diff --git a/fs/ext4/ioctl.c b/fs/ext4/ioctl.c
index d60a48bf77070..8f3d3a7607647 100644
--- a/fs/ext4/ioctl.c
+++ b/fs/ext4/ioctl.c
@@ -629,6 +629,17 @@ static int ext4_ioctl_setflags(struct inode *inode,
 		migrate = 1;
 
 	if ((flags ^ oldflags) & EXT4_CASEFOLD_FL) {
+		/*
+		 * Changing EXT4_CASEFOLD_FL changes the hash used by an encrypted
+		 * directory's htree.  Even an empty index cannot be reinterpreted
+		 * safely, so reject both enabling and clearing the flag.
+		 */
+		if (IS_ENCRYPTED(inode) &&
+		    ext4_test_inode_flag(inode, EXT4_INODE_INDEX)) {
+			err = -EINVAL;
+			goto flags_out;
+		}
+
 		if (!ext4_has_feature_casefold(sb)) {
 			err = -EOPNOTSUPP;
 			goto flags_out;

