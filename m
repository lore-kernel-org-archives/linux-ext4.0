Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027012;
	b=47P1TVrPxA0Gdic0Jl0DxsdlEXgC8rZ2FDUEqkAv2MKeKLQ+gsSQFmGI1hWBdsuCNb32
	 edgy3dGvFz6P8r8mRNs+rQod+A3HaunrDtQ6fo9eekrTBG8lfdFcNk7LlCdsski4TAAnY
	 XFqrDiknW+swPrxRehkP0O+hnu3UAh2jAYG+Q62K05G3MTVljQwSt8ignsEKvm2CpTO8e
	 aKczCllO6qebDI7RjJXBsEnqhU/cJOgGvSKUI16CylwkLiKsW40NewDg6Vn4YN1o21/fc
	 1P0qfZMvQBXxRcssYl+TqVOkSuF6jDEl4hRG0q9W2hiBzcWDpeXRi/JHPBahug8lyJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027012;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=R/QivKj1Nb7VKaOVd0NsWoHK7cA3bWCAWBxsBmsVUSQ=;
	b=PKBkQnUBUnD5cogCEld/yrgmhdHaf5XWsvr9pi2I9GkcdLtCFWvTAKirAyBdn/x9fwwU
	 rT8jW+1XEhYZCRRhPQk84OQvnEZvmWM/2PTYBYXweKNxPlx2HrYZ8WJF+2hPlwjbYQaN+
	 vDZsmy0KuT4BlYmlLw2C+c8LQIcmcZ+a7mzgfjD0abQK6MfEvphdvm4+HpiRFISSIbhti
	 C54p6WfGF20kNLOJGAjSSRm652q0EyGNOavMUdDRAXbaZkuG4nTJ+C7URALuQaXmOKaru
	 A20Z7OcpJzNIMZLPJggH/+Ia2/kVAnCKbJJfKse8i+JjrsaLC5Y7sAozFetE3vV7Etg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.112
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C155460A262C;
	Wed, 23 Dec 2026 11:56:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C155460A262C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.170])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jvVnF5CJzz20dJ;
	Wed, 23 Dec 2026 19:55:45 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id CA8F74056B;
	Wed, 23 Dec 2026 19:56:39 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.87.132])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgDnzpX2titrxW_TCA--.10773S14;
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
Subject: [PATCH v4 10/12] quota: use read-only dquot lookup for quota queries
Date: Wed, 23 Dec 2026 19:56:34 +0800
Message-Id: <20261223115636.275396-11-yebin@huaweicloud.com>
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
X-CM-TRANSID:cCh0CgDnzpX2titrxW_TCA--.10773S14
X-Coremail-Antispam: 1UD129KBjvJXoWxArW3ArWxCrWrXF15Xr43KFg_yoW5Aw4rpr
	4kCFsYgayrGF1q939rJa15Xa4Fvws7uFWDGry0kr1jvryDJr4rGFy2kas0yryjvrZxArn0
	qFWI9as7tw43WrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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
	W5MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Gr0_Xr1lIxAIcVC0I7IYx2IY6xkF
	7I0E14v26r4UJVWxJr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14
	v26r4j6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuY
	vjxUxrcTDUUUU
X-CM-SenderInfo: p1hex046kxt4xhlfz01xgou0bp/

From: Ye Bin <yebin10@huawei.com>

Q_GETQUOTA and Q_GETNEXTQUOTA are read-only queries, but they had to be
treated as write commands because dqget() instantiates a not-yet-cached
dquot, which may allocate a new quota structure and start a transaction.
On a frozen filesystem this deadlocks with thaw_super(): quotactl holds
s_umount for reading while ext4_acquire_dquot() waits for the freeze
protection, which thaw_super() can only drop after taking s_umount for
writing.  The write classification also made quotactl_fd() reject them
with -EROFS on a read-only mount.

Now that dqget_readonly() reads a dquot without instantiating it, use it
for ->get_dqblk() and ->get_nextdqblk() and classify Q_GETQUOTA and
Q_GETNEXTQUOTA as read-only, alongside the Q_XGETQUOTA/Q_XGETNEXTQUOTA
commands that were already handled as reads.  They can be served on a
frozen filesystem without taking write access, and on a read-only
filesystem where quota remains active, matching their documented read-only
semantics.  Filesystems that suspend quotas on remount-ro keep returning
-ESRCH as before.

Signed-off-by: Ye Bin <yebin10@huawei.com>
---
 fs/quota/dquot.c | 9 +++++++--
 fs/quota/quota.c | 8 +++++---
 2 files changed, 12 insertions(+), 5 deletions(-)

diff --git a/fs/quota/dquot.c b/fs/quota/dquot.c
index 9be4206c9271..6c5983924305 100644
--- a/fs/quota/dquot.c
+++ b/fs/quota/dquot.c
@@ -2705,7 +2705,12 @@ int dquot_get_dqblk(struct super_block *sb, struct kqid qid,
 {
 	struct dquot *dquot;
 
-	dquot = dqget(sb, qid);
+	/*
+	 * Queries are read-only operations and may be issued while the
+	 * filesystem is frozen and s_umount is held for reading (quotactl
+	 * holds it), so they must not instantiate the dquot on disk.
+	 */
+	dquot = dqget_readonly(sb, qid);
 	if (IS_ERR(dquot))
 		return PTR_ERR(dquot);
 	do_get_dqblk(dquot, di);
@@ -2726,7 +2731,7 @@ int dquot_get_next_dqblk(struct super_block *sb, struct kqid *qid,
 	err = sb->dq_op->get_next_id(sb, qid);
 	if (err < 0)
 		return err;
-	dquot = dqget(sb, *qid);
+	dquot = dqget_readonly(sb, *qid);
 	if (IS_ERR(dquot))
 		return PTR_ERR(dquot);
 	do_get_dqblk(dquot, di);
diff --git a/fs/quota/quota.c b/fs/quota/quota.c
index 89c3f9f5bb7b..791cb0f766d3 100644
--- a/fs/quota/quota.c
+++ b/fs/quota/quota.c
@@ -767,13 +767,15 @@ static int quota_rmxquota(struct super_block *sb, void __user *addr)
 static int quotactl_cmd_write(int cmd)
 {
 	/*
-	 * We cannot allow Q_GETQUOTA and Q_GETNEXTQUOTA without write access
-	 * as dquot_acquire() may allocate space for new structure and OCFS2
-	 * needs to increment on-disk use count.
+	 * Quota queries read the dquot with dqget_readonly(), which never
+	 * instantiates the structure on disk, so they are safe to run on a
+	 * frozen or read-only filesystem and do not need write access.
 	 */
 	switch (cmd) {
 	case Q_GETFMT:
 	case Q_GETINFO:
+	case Q_GETQUOTA:
+	case Q_GETNEXTQUOTA:
 	case Q_SYNC:
 	case Q_XGETQSTAT:
 	case Q_XGETQSTATV:
-- 
2.34.1

