Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797082360;
	b=J9F/hfSMlxm8WNqbFLiTSViQFC87Dc9TyZJoSzixqvyqpVX8aeC2Cd1lOR0TLH8hb1CX
	 kNfoUQWcEtWVtD8+935CaECkFq02/jbm3xj+CTivmpRdsbjUC2RC8kyzHzrA4FLh1fV3o
	 /vNxjhuhJbt8pvcdHexIYp5ugbFdv7NeJ7i8lrfMBo5PPAgd0y9ffkyXOdP84r0bmiyGP
	 09HKAS6t6HndjK7agMbS166zAW/eGEVCK8IyYG1VNxCZxRkXbU3OGezHANw6iQy2PQY2D
	 FGNINpFDOqa8TEF92YJ+ZBk6w93A69DQSxw4ShRxHh4fX+rdwsXRlm2fXpFFhI5gdBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797082360;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=fa2/rqxUE9tuaMVsMhSGvLO98IizuamrLreGqq3CUic=;
	b=XU0Z85/YbMPSOoQ9hDq9zjdn/kLlexXZRyUl88Yq0qeHfKyqemVJaM8WLWL1UvtHQ3ub
	 zLK+3MgvfXcF3IzAmRJfGMYAOJiWWGXS1GNb9E/oWUvPY3nBI6avaoE53noZfvqoZrV7/
	 n5zxzi+701kO5aMHBG9fNfjnCPLGSl+F4QBBjcZVIRSOH+vLZuxbqpwjmv12HF3KZfpNn
	 NTKnA1SKqL5H8iQEx8R//3IpmX7FOttL1R47BK04mTi5yicuo2NX8SNFVTJciaRR5a+jL
	 LxCLRktMJXNKncT0GEoJ55uYPg884ptIg4lp0YlR4tQdMpcJQmqXizMeALt02huIDuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b="bg/t6Msb";
	arc=none smtp.remote-ip=117.135.210.9
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4484B606A329
	for <linux-ext4@vger.kernel.org>; Sat, 12 Dec 2026 13:32:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4484B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=bg/t6Msb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=fa
	2/rqxUE9tuaMVsMhSGvLO98IizuamrLreGqq3CUic=; b=bg/t6MsbdT6jzl6lc/
	vfupc3cW6ndM73ZYkB1d+1j2y77UDI/D4A4yte1yXTF0cFbmTrqawWM7QNG6f/v+
	6KNPGXB1PK5KJf07alfi+7+JwrHUhuZoUTNdB7nE9YTMnL5JuKS3ILfoD3FmVWa7
	Mxm0+z9Y1ni4W+QMpZ25/BJlA=
Received: from pbo.. (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3V46STB1r2C93FA--.15247S2;
	Sat, 12 Dec 2026 21:30:59 +0800 (CST)
From: Zizhen Liu <pointerliu@126.com>
To: Theodore Ts'o <tytso@mit.edu>
Cc: Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	Tahsin Erdogan <tahsin@google.com>,
	Zhao Gongyi <zhaogongyi@bytedance.com>,
	linux-ext4@vger.kernel.org,
	Zizhen Liu <pointerliu@126.com>
Subject: [PATCH] ext4: reject removal of a missing xattr entry in ext4_xattr_set_entry
Date: Sat, 12 Dec 2026 21:30:57 +0800
Message-Id: <20261212133057.1514128-1-pointerliu@126.com>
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
X-CM-TRANSID:_____wD3V46STB1r2C93FA--.15247S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCw47tFyrAr1UGFWDCw1DGFg_yoW5AFWkpF
	43Kr15Kr4kJF17Wryay3WxCa4Y9w1kuw4Uur9rG34UAr45GrWxtFyFq3W5GFyYkrWvkr4q
	qw4ktFn5Cay3u3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zEuyIOUUUUU=
X-CM-SenderInfo: hsrl035huox3a6rslhhfrp/xtbBlxRa4WsdTJQLGgAA3H

When removing an extended attribute (!i->value), ext4_xattr_set_entry()
should only shift the entry list when s->here points to a valid found
entry that ends at or before the list terminator.

Commit e290c77088e6 ("ext4: fix OOB memmove in ext4_xattr_set_entry")
currently validates the value offset before the value-removal memmove()
when !s->not_found && here->e_value_size && !here->e_value_inum, but
leaves the subsequent name-removal memmove() unguarded. When
ext4_xattr_ibody_find() skips searching the in-inode xattr space because
EXT4_STATE_XATTR is clear, it returns 0 and leaves is->s.not_found at
the caller's initializer (0 in ext4_destroy_inline_data_nolock()), so
ext4_xattr_set_entry() treats the insertion point s->here == last as a
found entry. If the bytes at s->here carry e_value_size == 0 or a
non-zero e_value_inum, the value-removal guard is bypassed and execution
reaches the name-removal memmove().

Subtracting EXT4_XATTR_LEN(name_len) from last then underflows the
(void *)last - (void *)here + sizeof(__u32) length calculation in
size_t, causing memmove() to overrun the buffer and crash the kernel on
a crafted or corrupted inline-data ext4 filesystem image.

Require every removal to be backed by a found entry (!s->not_found) that
ends at or before last before executing either removal memmove(), and
otherwise report EXT4_ERROR_INODE() and return -EFSCORRUPTED.

Discovered by an LLM-driven Linux kernel vulnerability discovery tool
developed for academic research, and verified in QEMU on mainline v7.4-rc6.

Fixes: dec214d00e0d ("ext4: xattr inode deduplication")
Fixes: e290c77088e6 ("ext4: fix OOB memmove in ext4_xattr_set_entry")
Cc: stable@vger.kernel.org
Signed-off-by: Zizhen Liu <pointerliu@126.com>
---
 fs/ext4/xattr.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/fs/ext4/xattr.c b/fs/ext4/xattr.c
index 277731c424a0..14524181f03d 100644
--- a/fs/ext4/xattr.c
+++ b/fs/ext4/xattr.c
@@ -1741,6 +1741,25 @@ static int ext4_xattr_set_entry(struct ext4_xattr_info *i,
 		}
 	}
 
+	/*
+	 * Removing an entry shifts the tail of the entry list left by
+	 * EXT4_XATTR_LEN(name_len), starting at s->here.  That is only
+	 * well defined when s->here is a real entry that ends at or
+	 * before the list terminator.  A stale search state (see
+	 * ext4_xattr_ibody_find() returning without searching when
+	 * EXT4_STATE_XATTR is clear) can leave s->here at the insertion
+	 * point, which makes the subtraction in the removal path wrap to
+	 * a huge size_t and memmove() run out of bounds.
+	 */
+	if (!i->value &&
+	    (s->not_found ||
+	     (void *)last < (void *)here + EXT4_XATTR_LEN(name_len))) {
+		EXT4_ERROR_INODE(inode,
+				 "corrupted xattr: invalid entry removal");
+		ret = -EFSCORRUPTED;
+		goto out;
+	}
+
 	/*
 	 * Getting access to old and new ea inodes is subject to failures.
 	 * Finish that work before doing any modifications to the xattr data.
-- 
2.43.0

