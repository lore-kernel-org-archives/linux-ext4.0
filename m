Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546230;
	b=CZc+cxGDtx1FhfGc+on1Ef4cyJv1JjKSV/oKgcQ6eUo3L5ogNh23TaQFCIxJFgeePjVi
	 G43bjD6k2I40Bqyvgb03LD0DUvZmFNKgQlHffyvhZyr66/0SV/RdRO9Ahf38o28mZv0Ne
	 1t/7KFN42QKAOlM2iZl3U6gEmd8Ru3jFV7wN/IP4Rpl8BEKNUoLwEzzHj3DoEzreOcqn0
	 am9tr8l84oQSarRHvsVgkCwJJRwelg6emIFjmSCkmaguP8GfsCrBM66uuNyZjmKgQkCxQ
	 bu9IpR+bkIuAVlLFnW1NCMl7icPjEQyvJ/G0Bs/h2uJ+x2LU5ySHu5FuOej6vISqcZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546230;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=gS81Y9qeOBfG4+OmeGixhPakClSjFDMzU3zObhSdroQ=;
	b=znr7Y1UboeiTCyGUcp82FdKNQzTcP9DmUbReSI4vGPVpiHDVmARUJ30apmH7x8iVasXp
	 HDnOmmCQK+blXF3Ie7K7+sHC1wbX0yoq7fM+TDyW4gR0dj9rAQuBSKtMs9RQBnPiHR3lU
	 9Gom1cpSKowmezcx+vOMfBh0ZF9pSharGs6p/eC2pxkrl7ebtp3Xm4Mb4xEZGRq/MpNV0
	 bl2Jl1f5+XuWbZfxd+7k+zGyCqREhu143JYHqRY0kwDTNWKJFBQpriCkdg7j3zY4+F6tw
	 T6aTkFKQ+z0Dz3E2KT6ELYkVgUaeZPpr5C6N9NiAhEghStg2CPYq5Jd8E6bkJgD7nDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AVk5hbPX;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88BA6606A31F;
	Tue, 29 Dec 2026 12:10:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88BA6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AVk5hbPX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=gS
	81Y9qeOBfG4+OmeGixhPakClSjFDMzU3zObhSdroQ=; b=AVk5hbPXOP/EoNFl5c
	z+pqTsrZqsvV6+soXeyZNfQxNmtDJhhGJwSYkIIDoH4CrgKVQmPK6rzhs2Szr5mV
	/6sYdOFDM+3lR0tfoaEsBCjAn3D2Lw4IWRShQ9ba8dnaq41Aj+Qqxq/CQD31AMnI
	4uw5TvBPt2KrAGwZqezNACdM8=
Received: from user-ThinkStation-P920.. (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wDXH8ANozNrCxBlRw--.16552S2;
	Tue, 29 Dec 2026 20:09:50 +0800 (CST)
From: Forest Huang <foresthhys@163.com>
To: Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>
Cc: Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	Oleg Kiselev <okiselev@amazon.com>,
	linux-ext4@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ext4: reject resizing bigalloc filesystems with partial clusters
Date: Tue, 29 Dec 2026 20:09:48 +0800
Message-ID: <20261229120948.3499384-1-foresthhys@163.com>
X-Mailer: git-send-email 2.45.2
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
X-CM-TRANSID:_____wDXH8ANozNrCxBlRw--.16552S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Zr1Dur1ruw47Gw48GrykZrb_yoW5JF4kpF
	Z8AF15KrWSgF18uanFkw17X3y8uw1UCF45WFWkGw1YyryDJ3WftrnrtFyrZF4j9rs3Zrn0
	qrn0gryj9ryDWa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jKMKAUUUUU=
X-CM-SenderInfo: 5iruv25wkk52i6rwjhhfrp/xtbCzw6Tmmszow6HOAAA3C

ext4_resize_fs() rounds the requested filesystem size down to a
cluster boundary when bigalloc is enabled, but assumes that the
current filesystem size is already cluster-aligned.  ext4_fill_super()
does not enforce that assumption, so a filesystem with a partial last
cluster can be mounted.

When such a filesystem is grown past its current group, the resize
code may extend the group starting at the unaligned block count.  The
group-add path converts that block number to a cluster number and can
therefore free the cluster already containing live filesystem blocks.
The subsequent flex-group setup also requires the old block count to
be at a group boundary and hits BUG_ON(last).  Thus a resize can
corrupt allocation metadata or panic the kernel.

Reject online resizing when a bigalloc filesystem's existing block
count is not cluster-aligned.  Do this before changing filesystem
metadata so that the unsupported geometry fails safely without freeing
an active cluster.  Filesystems with a valid cluster-aligned size, and
the existing rounding of the requested size, are unaffected.

Fixes: d77147ff443b ("ext4: add support for online resizing with bigalloc")
Cc: stable@vger.kernel.org
Signed-off-by: Forest Huang <foresthhys@163.com>
---

Environment:
- Base commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24.
- Kernel: Linux 7.4.0-rc7, x86-64, KASAN-enabled VM build.
- Compiler: GCC 14.2.0, Ubuntu LLD 19.1.1.

Testing:
- Unmodified kernel: The ioctl accepted a resize from 65535 to 65536
  blocks; ext4 reported block 65534 already freed and diagnosed a
  corrupt block bitmap.
- Patched kernel: The resize was rejected with EINVAL and ext4
  reported that the filesystem has an unaligned block count.

Reproducer and logs:
https://gist.github.com/ForestHYS/96ef630df598499896113e09a84ad12c

diff --git a/fs/ext4/resize.c b/fs/ext4/resize.c
index 8bc79819ef16..4ae059a510c1 100644
--- a/fs/ext4/resize.c
+++ b/fs/ext4/resize.c
@@ -2036,6 +2036,12 @@ int ext4_resize_fs(struct super_block *sb, ext4_fsblk_t n_blocks_count)
 retry:
 	o_blocks_count = ext4_blocks_count(es);
 
+	if (ext4_has_feature_bigalloc(sb) &&
+	    (o_blocks_count & ((1 << EXT4_CLUSTER_BITS(sb)) - 1))) {
+		ext4_warning(sb, "can't resize filesystem with unaligned block count");
+		return -EINVAL;
+	}
+
 	ext4_msg(sb, KERN_INFO, "resizing filesystem from %llu "
 		 "to %llu blocks", o_blocks_count, n_blocks_count);
 
-- 
2.47.1

