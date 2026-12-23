Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027009;
	b=KXe7hBJ3h79oa5coFIj9jQYpNMV3kbEzDF3NmvbETylZfUHnqrTYwKkPEgMKAKMLG4Ov
	 3twyZ7LrmywAnOCxSKgnQO4XYlLj3S6rVJMRV1LbJ9zseY9ElIs55V378P+Xt1xNgFWiH
	 nv13KVCxF2qMmMDJLSxFIGc9QX2qb5yE2lFAtgyhar5JBfdUDCtcqeXkXAQMR/ma5tvYB
	 2RtrNK9EQkoBLZkPv3RuTLdiCAjeVqyJCAnpDXWl3x8odGNdEx+lFlO2Y70IBq+ia0ttl
	 rlieOicXZhTtI84G9TogsiOJE47O6sPk9q193mOy+yAX1VNin/ISj5a9LZhpfHMUvYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027009;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=aw6NR7gCfwFKvMrRLcAB5h9FE9gwPp9S+laFBQuvpME=;
	b=jEkwxOYytttvIoBbtqyi8Wv0kJ21OTtwQeckwGzWB9N3SmR/oXJ3i1rsdYZJ9S2DTEoj
	 JlU+g2jQ3SVRi0TW2eaiTTklTF4p1yQjl3R6jXlnXhLH4uMz3iRI3HvzWffHiHH6REef8
	 2lKKeTv+8rztOS123KHKvwbEC1kQjwdYK66RvQrTz9NTpmjMBtKVYIlIPrGBANFb5Ay5P
	 wM1D0uqfwPlH+T6EccR5lv+HSqXHKOgX6HyRNNt9G8J80jPjr3NbA02YGVYzZu0OPfjvw
	 zQw0oYTc9ZxE/jAPkNTJLY6g3eNwG0XaejLSskr7dWnOOm1rW0PzlL+juniqkvs8ISg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.99
Received: from dggmsgout11.his.huawei.com (dggmsgout11.his.huawei.com [124.71.93.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A3C606A33D;
	Wed, 23 Dec 2026 11:56:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92A3C606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.198])
	by dggmsgout11.his.huawei.com (SkyGuard) with ESMTP id 4jvVnD0mHqz1c1qk;
	Wed, 23 Dec 2026 19:55:44 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id AB6EF40576;
	Wed, 23 Dec 2026 19:56:39 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.87.132])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgDnzpX2titrxW_TCA--.10773S13;
	Wed, 23 Dec 2026 19:56:39 +0800 (CST)
From: Ye Bin <yebin@huaweicloud.com>
To: Jan Kara <jack@suse.cz>,
	Theodore Ts'o <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>,
	Mark Fasheh <mark@fasheh.com>,
	Joseph Qi <joseph.qi@linux.alibaba.com>,
	Dave Kleikamp <shaggy@kernel.org>,
	Hugh Dickins <hughd@google.com>
Cc: linux-ext4@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-fsdevel@vger.kernel.org,
	ocfs2-devel@lists.linux.dev,
	linux-mm@kvack.org,
	jfs-discussion@lists.sourceforge.net,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Joel Becker <jlbec@evilplan.org>,
	Heming Zhao <heming.zhao@suse.com>,
	David Hildenbrand <david@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Christoph Hellwig <hch@infradead.org>,
	Al Viro <viro@zeniv.linux.org.uk>
Subject: [PATCH v4 09/12] ext2: protect dquot acquisition against freezing
Date: Wed, 23 Dec 2026 19:56:33 +0800
Message-Id: <20261223115636.275396-10-yebin@huaweicloud.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223115636.275396-1-yebin@huaweicloud.com>
References: <20261223115636.275396-1-yebin@huaweicloud.com>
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
X-CM-TRANSID:cCh0CgDnzpX2titrxW_TCA--.10773S13
X-Coremail-Antispam: 1UD129KBjvJXoW7Kw43Cry5Aw4xGw15JF13urg_yoW5JFyfpr
	Zxu3W5GFWUJr17u39xGa18Cw1rK34vgay7Jr4I9r1Yqr1UXw18KF1UK3sYvry8Jr9xXrnY
	qF4Utry7KF42krDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPvb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI8067AKxVWUAV
	Cq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0
	rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8IcVCY1x0267
	AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I0E
	14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7
	xfMcIj6xIIjxv20xvE14v26r106r15McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Y
	z7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2
	AFwI0_GFv_Wryl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAq
	x4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r4a6r
	W5MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7IYx2IY6xkF
	7I0E14v26r4UJVWxJr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14
	v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuY
	vjxUxrcTDUUUU
X-CM-SenderInfo: p1hex046kxt4xhlfz01xgou0bp/

From: Ye Bin <yebin10@huawei.com>

Writable open reaches dquot_initialize() through dquot_file_open() without
holding any superblock write (freeze) protection.  Quota acquisition may
write the quota file through ext2_quota_write(), which can dirty quota file
buffers after the filesystem reached SB_FREEZE_COMPLETE and violate the
freeze snapshot.

Add ext2-specific dquot_operations with ext2_acquire_dquot() that takes
sb_start_intwrite() before dquot_acquire() takes dquot->dq_lock for
non-read-only acquisitions, matching the freeze protection used by other
write operations.  Read-only lookups do not write the quota file and skip
the protection.

Fixes: 907f4554e252 ("dquot: move dquot initialization responsibility into the filesystem")
Signed-off-by: Ye Bin <yebin10@huawei.com>
---
 fs/ext2/super.c | 31 ++++++++++++++++++++++++++++++-
 1 file changed, 30 insertions(+), 1 deletion(-)

diff --git a/fs/ext2/super.c b/fs/ext2/super.c
index fa688e89ddf4..04dc5a846f7b 100644
--- a/fs/ext2/super.c
+++ b/fs/ext2/super.c
@@ -349,6 +349,35 @@ static struct dquot __rcu **ext2_get_dquots(struct inode *inode)
 	return EXT2_I(inode)->i_dquot;
 }
 
+static int ext2_acquire_dquot(struct dquot *dquot, bool readonly)
+{
+	int ret;
+
+	if (readonly)
+		return dquot_acquire(dquot, true);
+
+	/*
+	 * Writable open can reach quota acquisition without freeze
+	 * protection.  Take it before dq_lock so writing the quota file
+	 * cannot race with freezing.
+	 */
+	sb_start_intwrite(dquot->dq_sb);
+	ret = dquot_acquire(dquot, false);
+	sb_end_intwrite(dquot->dq_sb);
+	return ret;
+}
+
+static const struct dquot_operations ext2_dquot_operations = {
+	.write_dquot	= dquot_commit,
+	.alloc_dquot	= dquot_alloc,
+	.destroy_dquot	= dquot_destroy,
+	.acquire_dquot	= ext2_acquire_dquot,
+	.release_dquot	= dquot_release,
+	.mark_dirty	= dquot_mark_dquot_dirty,
+	.write_info	= dquot_commit_info,
+	.get_next_id	= dquot_get_next_id,
+};
+
 static const struct quotactl_ops ext2_quotactl_ops = {
 	.quota_on	= ext2_quota_on,
 	.quota_off	= ext2_quota_off,
@@ -1190,7 +1219,7 @@ static int ext2_fill_super(struct super_block *sb, struct fs_context *fc)
 	sb->s_xattr = ext2_xattr_handlers;
 
 #ifdef CONFIG_QUOTA
-	sb->dq_op = &dquot_operations;
+	sb->dq_op = &ext2_dquot_operations;
 	sb->s_qcop = &ext2_quotactl_ops;
 	sb->s_quota_types = QTYPE_MASK_USR | QTYPE_MASK_GRP;
 #endif
-- 
2.34.1

