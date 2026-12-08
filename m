Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.94.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796700947;
	b=t3wlQfJ1zziID6ssrhmbzYNZqmiPLedUjIdQ/qPU/phrW0PrnRKo4h+1BC2TRkscIQZd
	 SL9ehF3IvPaVPcqLCQxVy3hkv069MyG5jezYrNXhZYppG69igMa/BZ8f7y27PipllUEtC
	 YlxYFAJR+O7kdiG4GPeww8d+ceDG0PPOjEPFMkGoV7qShiiPR2S5BmWdJHZMyOKIny07O
	 fp8f4LU4/aMwYJ1x4bCQajfMZ+u4qLYNUZj1DMN/yRbwws1BR/od1angUde/KPuL3Fwo+
	 E+lQ/oKuO1UI4OzSCxS1b6JiNTuTNhENslIbJaPsSd9xkQLii7dPx8mWh1Py+PxkXQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796700947;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=1ekJhIQjVNJz4PKuQ3Rgo8ZpYBV/4e3wesvFN69zTkE=;
	b=o/NTciShJA8486Zv7T/qNRL3B5KCeVnEptyrZzgHos69aZ1M4D9RL5LgZrojB1hVXFHT
	 L690JOKSfy5+kQeIWMnNp2AYuu3Co79kkLFVP8dHnLo4ffAw5+M8jiU358SprlSHSgCNr
	 Vu58vMQBm16meHMRxGy3dnJf7hmuD0hJZ0zaf+VrG2WGwUFaXXAwzovavpZhd9vGaVJWR
	 1+arWRSjtxTr+F9+dYVPZBlGS6BBGZS8gzGg0AMbzKaqnyyQsOR6SL+T7Lhi9K/IPYvMi
	 gT0vpR1/TRfyeyjURiOIyNm/if2FS6GlcCDo4vGCo1Y+bC5pW1Wbw6XKNWlfb0fCkPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.94.104
Received: from dggmsgout13.his.huawei.com (dggmsgout13.his.huawei.com [124.71.94.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 383C0606A32D;
	Tue,  8 Dec 2026 03:35:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 383C0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.170])
	by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jk4Nj2FQTz1rrwQ;
	Tue,  8 Dec 2026 11:35:17 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 5FFC840561;
	Tue,  8 Dec 2026 11:35:43 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.85.155])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgDnzpUHexdreWTtAA--.41114S4;
	Tue, 08 Dec 2026 11:35:43 +0800 (CST)
From: Zhang Yi <yi.zhang@huaweicloud.com>
To: linux-ext4@vger.kernel.org
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	jack@suse.cz,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	yi.zhang@huaweicloud.com,
	yizhang089@gmail.com,
	chengzhihao1@huawei.com,
	yangerkun@huawei.com,
	yukuai@fnnas.com
Subject: [PATCH] ext4: clear DISKSIZE_GROW_PENDING on memory failure folio punch
Date: Tue,  8 Dec 2026 11:25:31 +0800
Message-ID: <20261208032531.923720-1-yi.zhang@huaweicloud.com>
X-Mailer: git-send-email 2.52.0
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
X-CM-TRANSID:cCh0CgDnzpUHexdreWTtAA--.41114S4
X-Coremail-Antispam: 1UD129KBjvJXoWxZF1rKF4rZr1DZr4DJr18Krg_yoWrtrWxpa
	yDKwn8Cr4DGrnF9r4SqFW7Xw1Yk3yfXa18AFZ3G3ZxZF15uay7KFW0g3Wj9FWUJa97J3yI
	qr4j9rWkWF1UAFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9F14x267AKxVW5JVWrJwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r4j6ryUM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4U
	JVWxJr1l84ACjcxK6I8E87Iv67AKxVWxJr0_GcWl84ACjcxK6I8E87Iv6xkF7I0E14v26r
	xl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj
	6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr
	0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAGYxC7M4IIrI8v6xkF7I0E
	8cxan2IY04v7MxkF7I0En4kS14v26r1q6r43MxAIw28IcxkI7VAKI48JMxC20s026xCaFV
	Cjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWl
	x4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r
	1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_
	JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcS
	sGvfC2KfnxnUUI43ZEXa7VUbmsjUUUUUU==
X-CM-SenderInfo: d1lo6xhdqjqx5xdzvxpfor3voofrz/

From: Zhang Yi <yi.zhang@huawei.com>

ext4_iomap_mark_disksize_pending() sets EXT4_STATE_DISKSIZE_GROW_PENDING
for the zeroed EOF block which straddles i_disksize. The state is
normally cleared when an ioend covering that block completes, or when
the block is discarded through ext4_iomap_discard_folio(), truncate or
unlink.

A dirty folio containing the pending block can also be removed from the
page cache without writeback by the memory failure handling
(generic_error_remove_folio() -> truncate_inode_folio()), which does not
go through any of these paths. The bit then stays set forever, since no
ioend will ever cover the pending block and later writeback of data
beyond it waits for the bit indefinitely, hanging umount in
ext4_sync_fs().

Implement ->error_remove_folio for the iomap address space operations
and clear the state when the removed folio covers the pending range.
Clear it before the folio is removed, while it is still attached to the
mapping and locked, so a concurrent
ext4_iomap_mark_disksize_pending() cannot re-arm the state for this
folio.

Note that the trade-off is that once we clear the pending state,
i_disksize may move forward without the zeroed data being written back.
This could expose stale data on disk. However, this is consistent with
the old buffer_head data=ordered path. Since this is a hardware-level
error, only best-effort handling is attempted. If necessary, it can
later be handled the same way as DATA_ERR_ABORT, because the mapping
has already been marked with -EIO.

Reported-by: syzbot+dff60cf055441c35f817@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/linux-ext4/6b15c535.5bcce40b.3b9993.0091.GAE@google.com/
Fixes: 2309d96c93ce ("ext4: clear DISKSIZE_GROW_PENDING on truncate or error")
Signed-off-by: Zhang Yi <yi.zhang@huawei.com>
---
 fs/ext4/inode.c | 37 ++++++++++++++++++++++++++++++++-----
 1 file changed, 32 insertions(+), 5 deletions(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 07a62d8569d31..c477ffa6a16cb 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -4445,11 +4445,26 @@ static int ext4_iomap_map_writeback_range(struct iomap_writepage_ctx *wpc,
 	return 0;
 }
 
+/*
+ * Clear the disksize-grow-pending state if the discarded part of @folio,
+ * i.e. [@pos, folio_next_pos(folio)), covers the zeroed EOF block which
+ * straddles i_disksize.  The pending block is going away without being
+ * written back, so no ioend can cover it anymore.
+ */
+static void ext4_iomap_clear_disksize_pending_folio(struct inode *inode,
+		struct folio *folio, loff_t pos)
+{
+	loff_t pstart, plen;
+
+	plen = ext4_iomap_get_disksize_pending_range(inode, &pstart);
+	if (plen && pos <= pstart && folio_next_pos(folio) >= pstart + plen)
+		ext4_iomap_clear_disksize_pending(inode);
+}
+
 static void ext4_iomap_discard_folio(struct folio *folio, loff_t pos)
 {
 	struct inode *inode = folio->mapping->host;
 	loff_t length = folio_pos(folio) + folio_size(folio) - pos;
-	loff_t pstart, plen;
 
 	ext4_iomap_punch_delalloc(inode, pos, length, NULL);
 
@@ -4457,9 +4472,21 @@ static void ext4_iomap_discard_folio(struct folio *folio, loff_t pos)
 	 * Clear the disksize-grow-pending state if the zeroed EOF block
 	 * fails to write back and is discarded.
 	 */
-	plen = ext4_iomap_get_disksize_pending_range(inode, &pstart);
-	if (plen && pos <= pstart && folio_next_pos(folio) >= pstart + plen)
-		ext4_iomap_clear_disksize_pending(inode);
+	ext4_iomap_clear_disksize_pending_folio(inode, folio, pos);
+}
+
+static int ext4_iomap_error_remove_folio(struct address_space *mapping,
+					 struct folio *folio)
+{
+	/*
+	 * The zeroed EOF block that straddles i_disksize can also be
+	 * removed from the page cache without writeback.  Clear the
+	 * pending i_disksize state here, in case no ioend covering the
+	 * pending range is ever submitted.
+	 */
+	ext4_iomap_clear_disksize_pending_folio(mapping->host, folio,
+						folio_pos(folio));
+	return generic_error_remove_folio(mapping, folio);
 }
 
 static ssize_t ext4_iomap_writeback_range(struct iomap_writepage_ctx *wpc,
@@ -4699,7 +4726,7 @@ static const struct address_space_operations ext4_iomap_aops = {
 	.release_folio		= iomap_release_folio,
 	.migrate_folio		= filemap_migrate_folio,
 	.is_partially_uptodate  = iomap_is_partially_uptodate,
-	.error_remove_folio	= generic_error_remove_folio,
+	.error_remove_folio	= ext4_iomap_error_remove_folio,
 	.swap_activate		= ext4_iomap_swap_activate,
 };
 
-- 
2.52.0

