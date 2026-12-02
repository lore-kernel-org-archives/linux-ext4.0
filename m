Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221995;
	b=d4dlkvCdm92p2rXUT6swZ0G4RufhTNdd/eAUcX/lOBA9K0PCxsXotujbPZSpKV9gRV5M
	 OhTW0E3oRYsj5EKxnY4+SN7d07Rn7B5Eqi8fOmh3Y1hcN0duxOqvKMxpDbRu1bCXACtPq
	 mwc/KZ6IeUnX3ltyfrTo1RccP0ux0ijQJbUBdwgP8PuBrqIFEmdSes5QcFPSptMvZxFnp
	 +oztgej73LRVpi2qXAvrBaykAfW708Ejqeiy6zMEdS1EjefXK8NFrHPvVP1P4gG61J2YQ
	 p2yGxH4s4cdCRIWLmvGKpTvUBKSywOtbTVa1bw80QcqbUGzJk+3ySuv3SVSXi+evRiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221995;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=VBAyRrozqgyZykICsNYPpfNDoGPJaigd9VeNhH7aFIU=;
	b=yiMUbjYVoHYW7GRZgBfoffWdsI3MzDBGddE/IcJgPuVVmtyaCgsC0u8MmJcHqKUxrmg0
	 MANHYXiEJJ9Ie0zyd7vs1DDpbfC56ZWzqGbDjkKHbdf4+YjxMVv0KYoU2Mjvi6DkA9FRI
	 E3p5oeD/2SBq/dNXmnDMtc9NSLShWtSLMXofgq9Icuiq19b5utNtGTmVwabZgW8HWT8wI
	 8IPirdWDGCh4P0lIupObCgib3HGaEhEcAyIVtqmnSVNdDZfDlfDjK6vvPXj/5HSUQ4MCT
	 Q4qNZJNQezZ7rYn6bNtSnonIg+eWwsXZzheLaNP7CF3+1ubVh6juTTwp+JCKmhoqo6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=pzo9u9la;
	arc=none smtp.remote-ip=162.62.57.49
Received: from out162-62-57-49.mail.qq.com (out162-62-57-49.mail.qq.com [162.62.57.49])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCD1F606A322;
	Wed,  2 Dec 2026 14:33:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCD1F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=pzo9u9la
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796221988; bh=VBAyRrozqgyZykICsNYPpfNDoGPJaigd9VeNhH7aFIU=;
	h=From:To:Cc:Subject:Date;
	b=pzo9u9la2jhfJe8DS1XI6lG8UGyIk+VD6LXghvyIBuaorUyjcJ+P5fclGfzHpRDye
	 mh4mL9sH0+YKYB9XQ/EweYKgywaLbf1IWnl8u6C72PnZdmYU2y5fvJqlg26j+Dgn7k
	 BjbWx8gEATV9/r1sanHi+09hoaKgaQ2zxCtxp6Xw=
Received: from ikun.localdomain ([221.176.157.242])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id 83A0D86D; Wed, 02 Dec 2026 22:32:58 +0800
X-QQ-mid: xmsmtpt1796221978tdd5pmud6
Message-ID: <tencent_D418BD3910B101F7FD61B0E136A583DE8C0A@qq.com>
X-QQ-XMAILINFO: MqswyhUqVe0CsHzib63LbtB5UaLffSg3PAFP2p+qs3UgLfzDF0LPf0ZuSdZSab
	 7x392YM1+JW49YxMxYxmOMnDhYIOv9cD+Vw5uDKJSPlsEVFJCVPVVHM7yeeHKqB/UlWL+/DzsXuL
	 KTAICsrVkhysQVSdDDmvLarVwXAkoy936ljSS6s6TCaclMh07SI/hxUiLAYVf1CZTcBpbJWoYfKK
	 5VHXgZ6oldtrU7lM13b9keOopVDhuRMNp3m0fy1NDfLEZrgLHA0BfTuoacL+bPUYdd+kDu6i7RwX
	 dsb033q40ejzlKx/qGEE7cxl65zFD6enpWHA/K0wT/kMFJKLvUgSTQ48yNOYH5eFSU7VhelBzJtt
	 qBYd/FkTa9nkX9UM2hWDX5MzaQeQMg0eMYOP5nPDUVdCVQ5V52CO4kWqUukm1+ubIYbdDw82fXAE
	 cN4Cto1e/T+Sspj6/oB8gWnRcG2YxCZ5owQIhtrVgsoS7VhlBVdOFNE0Ze6xqdaog1+JsK/0N7qt
	 OQRsnQAD1CQ1vdWGvJ25vtRLHln2htw2GqdGJ2jxikUrgKMcwxUO+w1t61aL8tT04JtwUhHNVOn9
	 ksJTKvqKy9U7Gz08lYgAh3ShgU5mDgyEe5XyTyAjwnbXYe5f5zndsvvIHXnTC0JnT7CR8AfsDiWh
	 uHskKzHeBqbWFT1wNHs8YiT9L/B7nKStMJGU8x2Kdy6lrqR+qotavv6FI4dDMRDxu0l2u97pT6Xx
	 dGODWXpjHJTVG6Dc5kb0dc1bC8rWn44+fXTvvhDmEBB7azgWx9OlyNLNWGNue1MWRzQW8+jK/ecX
	 2XWCl/IVcdgAzT1EIf7lMGONzK5msglVOHp04v/yRdnydyobcWhhhvfo20GQ3ajZ/lFwwtluNeWv
	 lozaEU/dQV12ZZJRpiJhQ/daX9A87rxiMh9198+WoxpcGV/M+fany1iyt/GEp+5kQzMN08QzEI82
	 +Mq6heWJA/RyeeJToxq3dxHcy/vnX+nvq/rJBb95PWkPABxzz7U6PL5qfBzmqtaly9E8atfJzTxo
	 Kzq1cn9whZ5M7mRrIz
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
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
Subject: [PATCH] ext4: restore group extend counters when the bitmap update fails
Date: Wed,  2 Dec 2026 22:32:50 +0800
X-OQ-MSGID: <20261202143250.110348-1-3164729207@qq.com>
X-Mailer: git-send-email 2.53.0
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

ext4_group_extend_no_check() publishes the new block and free block counts
in the superblock before ext4_group_add_blocks() has marked the new blocks
free in the block bitmap.  If that call fails (for example, because the
block bitmap cannot be read), the error path returns without restoring the
counts.  The modified in-memory superblock is written by
ext4_commit_super() on unmount, so the filesystem ends up claiming
capacity that the bitmap does not have; e2fsck reports block bitmap
differences for the new blocks.

The new block count still has to be published before
ext4_group_add_blocks() because ext4_sb_block_valid() validates the new
range against it.  Restore the original block and free block counts if
ext4_group_add_blocks() or ext4_handle_dirty_metadata() fails, so a failed
resize leaves the filesystem at its old capacity.

Tested on Linux 7.4-rc3 (d135ab453a7400) with QEMU blkdebug: a
guest-visible EIO on the group 1 block bitmap made
EXT4_IOC_GROUP_EXTEND return EIO.  Before the change, a normal unmount
left a superblock block count of 16000 and e2fsck reported block bitmap
differences for the new blocks.  After the change, the block count is
restored to 12000 and e2fsck -fn returns 0 with no block bitmap
differences.  The no-fault control extends the filesystem to 16000 and
passes e2fsck -fn.

Fixes: 18e3143848f1 ("ext4: add a function which extends a group without checking parameters")
Cc: stable@vger.kernel.org
Signed-off-by: Alan <3164729207@qq.com>
---
 fs/ext4/resize.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/fs/ext4/resize.c b/fs/ext4/resize.c
index 5e3ad8393cf833..0a99ce4d1c2baf 100644
--- a/fs/ext4/resize.c
+++ b/fs/ext4/resize.c
@@ -1774,6 +1774,7 @@ static int ext4_group_extend_no_check(struct super_block *sb,
 				      ext4_fsblk_t o_blocks_count, ext4_grpblk_t add)
 {
 	struct ext4_super_block *es = EXT4_SB(sb)->s_es;
+	ext4_fsblk_t o_free_blocks_count = ext4_free_blocks_count(es);
 	handle_t *handle;
 	int err = 0, err2;
 
@@ -1805,10 +1806,20 @@ static int ext4_group_extend_no_check(struct super_block *sb,
 	/* We add the blocks to the bitmap and set the group need init bit */
 	err = ext4_group_add_blocks(handle, sb, o_blocks_count, add);
 	if (err)
-		goto errout;
-	ext4_handle_dirty_metadata(handle, NULL, EXT4_SB(sb)->s_sbh);
+		goto rollback;
+	err = ext4_handle_dirty_metadata(handle, NULL, EXT4_SB(sb)->s_sbh);
+	if (err)
+		goto rollback;
 	ext4_debug("freed blocks %llu through %llu\n", o_blocks_count,
 		   o_blocks_count + add);
+	goto errout;
+
+rollback:
+	lock_buffer(EXT4_SB(sb)->s_sbh);
+	ext4_blocks_count_set(es, o_blocks_count);
+	ext4_free_blocks_count_set(es, o_free_blocks_count);
+	ext4_superblock_csum_set(sb);
+	unlock_buffer(EXT4_SB(sb)->s_sbh);
 errout:
 	err2 = ext4_journal_stop(handle);
 	if (err2 && !err)

base-commit: d135ab453a7400a34930bdda1ef4bdc8acfac80e
-- 
2.53.0

