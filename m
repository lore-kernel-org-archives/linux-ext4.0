Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466805;
	b=j+qPK+aDqWT4R3rfDVngHf1L0+TH7NpSAWoq4Li9+xEzmqVAFFuoJRhqll2EUMQ4IPi2
	 McZI5xs4s2VUthZo/AtwoqsnyFrIq6kkkyZz79GfznyfuWVslCGs7fRclNlrE+jmHcRWy
	 McV9ieU3CnGzixowwltrWB2egPj7a+n2ZZEKjsg0e7Cutm+IB4EohXHl9G70Vq6YhA+CD
	 blx4yxK11zwZfjx3J8QSxifSvO+RoJyAACXbhqdtSR8Kg2Pmn+u1e1VagbP23ALWatgiQ
	 Sx+ZENpmgY0bQilQUfz/dYhVJ/5J9nAd6xfGRuW/IFxNzgzAWoOBHE2Vcf/f7O8frOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466805;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=yDaTlz4gqAE7f1TCKlTR5xDN4yQ8DhVNBAVU92BltpA=;
	b=l2HttOF/mVuyctDwuGjut6nwJvnp8oVJRRtLvMCXFxPzV1ClDTKhz9WR1jalkVumLLoN
	 Jb7UB9oATJ3ni2aT9PphqfcxnAOfNdbhNHBQYoDicHRLBbOaSW845VAfXtZDvvmJUQJvv
	 mxiec9KankgL+C3S/gg9kaDs6IBY6uUqXvBHG8bxVofvWC3Q9QpbrNuVHnbo5O6yo1Uis
	 wLs3Mu116Vs4qjkwUc+b1yGGx7sH2fjCjuWYFi5hXfWAKt+yvcb407C/GvSMhHmAmyyxm
	 Ld22eK6SX/9vbRxBcSOM6bycRfTwekF2/xRzOsFh0f/RqXzqKZfTKYgNerqPcDyiurw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="p2/iewYk";
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1F98606A683;
	Mon, 28 Dec 2026 14:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1F98606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=p2/iewYk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=yD
	aTlz4gqAE7f1TCKlTR5xDN4yQ8DhVNBAVU92BltpA=; b=p2/iewYk2+/W820O6d
	hdbMciJTH5f5B8fjRfgE/Jq5FsURkL2k9ARK5RCl7GZfe7Hadj8op43ckm9FVReh
	cj1+8uqmOXAisB3ROH7xV3SxQOL8YJDEnNypItCKd8GuknvYPA2vKQnpvfc14ywb
	WubKnQS0284DJtXObe6rg1xJQ=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wDXTqLXbDJr9bCKRg--.50325S2;
	Mon, 28 Dec 2026 22:06:16 +0800 (CST)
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
Subject: [PATCH] ext4: avoid evicting an unlinked reserved inode
Date: Mon, 28 Dec 2026 14:06:15 +0000
Message-Id: <20261228140615.3605677-1-shawnq1@163.com>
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
X-CM-TRANSID:_____wDXTqLXbDJr9bCKRg--.50325S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7urWxCFyfAw4Dur4kKFykXwb_yoW8uFW7pF
	y3JF1fGry8uFy29aykKa17Xw1F9a4xKw4UGrZ5Gw1jvFyUX3WfKFnIqF10qFy7trWakF4j
	vF45Aa97ua1UJFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jY2NtUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8hi4xmsybNgB2wAA3j

When block_validity is enabled, ext4_setup_system_zone() loads the
journal inode to add its blocks to the system zone.  ext4_iget() permits
EXT4_BOOT_LOADER_INO to have zero links, since that inode can be unused
on a newly created filesystem.  However, if the inode has a mode and
allocated blocks, iput() in ext4_protect_reserved_inode() treats it as a
last reference to a deleted inode and evicts it.

This is particularly problematic with noload, where the normal journal
inode validation is skipped.  During initial mount, eviction can run
before the block allocator is initialized, causing block freeing to be
skipped and inode freeing to report an error.  During remount, blocks
can be returned to the allocator before they are published as reserved
system-zone blocks.

Reject an unlinked inode before inspecting its mappings.  Mark it bad
before dropping the reference so that iput() cannot evict it, matching
the handling in ext4_get_journal_inode().  This preserves the inode and
its blocks and reports the corrupt filesystem to the caller.

The check is safe for linked reserved inodes and only changes handling
of an inode that cannot be validly used as a journal inode.

Fixes: 345c0dbf3a30 ("ext4: protect journal inode's blocks using block_validity")
Cc: stable@vger.kernel.org

Tested: build of fs/ext4/block_validity.o.
Signed-off-by: Shawn Shao <shawnq1@163.com>

---
fs/ext4/block_validity.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/ext4/block_validity.c b/fs/ext4/block_validity.c
index 34468932e461d..ab79561e65c5e 100644
--- a/fs/ext4/block_validity.c
+++ b/fs/ext4/block_validity.c
@@ -164,6 +164,12 @@ static int ext4_protect_reserved_inode(struct super_block *sb,
 	inode = ext4_iget(sb, ino, EXT4_IGET_SPECIAL);
 	if (IS_ERR(inode))
 		return PTR_ERR(inode);
+	if (!inode->i_nlink) {
+		make_bad_inode(inode);
+		iput(inode);
+		ext4_msg(sb, KERN_ERR, "reserved inode %u is deleted", ino);
+		return -EFSCORRUPTED;
+	}
 	num = (inode->i_size + sb->s_blocksize - 1) >> sb->s_blocksize_bits;
 	while (i < num) {
 		cond_resched();
-- 
2.47.1

