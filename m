Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.94.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027009;
	b=NCR39alb7iFc+kuhTSaxhPdwLk6XG7aCqTVMhFjSiPbdINOScxLp6vVgRkT6amqe6b/Q
	 gIh0+sTKBOPcrWDiIb2Ex+0VRu3WoNvl1CQgLRw3HCEMdD36V6PJ9aK7274x6NXtbrYBA
	 jfGLbFUrcn78eA74A9XYtY/3bSUhi4JCQ2LEjAh5HROoDXD2NdL5iILKJ1hXuftp/17hO
	 lUgQpimwJseWPqAibtSwapGNuGy3y2i7g8DMBF/SQHifydb6Ak1lMexT5qboDIB9R4g49
	 KTc5ycgrnzPoh49jmSvshIIIqIjoB2SiH/zDRq+1dA6AUXE45RQIN/T4ei90eQzT01w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027009;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=I1C8H8zsg1+xUovslIC0ez2HlO3BkrNKxzUA4A8pPUY=;
	b=W1gRVUb+rmsBAFTeIYxF265mHa3RH6FxzTk1agaHFn+QlECqmlzl+teD+zgy9OvpBIU2
	 eOa4yaXa8zyivaPAvAnxl0GKbnx+/91/10DtfETDNmRKNZ4fXcTJTtUqdZXDY8ttVWsb/
	 G2EhZn/pf94QMIPPQzjB8XOuVAFh8bbTNXC0RG9wNUFm39PcGgK2soLQn4uRkAmntrVxB
	 N4lpzlMv8iaM+R8G2kOEIAbeuhWAohabRU80fgxeO3bWFFsJaAwJwpvPTgInU9I957JDL
	 HwWDiVrmtWORbCJOOzTZRUxXSw9AsFaltnjtWJ+fsRDjW8uiQ0qYYb1d7Zt9oq/V87A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.94.104
Received: from dggmsgout13.his.huawei.com (dggmsgout13.his.huawei.com [124.71.94.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 835D8606A33B;
	Wed, 23 Dec 2026 11:56:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 835D8606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.177])
	by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jvVnG0z0Bz1rrrC;
	Wed, 23 Dec 2026 19:55:46 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id E547240B44;
	Wed, 23 Dec 2026 19:56:39 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.87.132])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgDnzpX2titrxW_TCA--.10773S15;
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
Subject: [PATCH v4 11/12] quota: wait for thaw for Q_SYNC
Date: Wed, 23 Dec 2026 19:56:35 +0800
Message-Id: <20261223115636.275396-12-yebin@huaweicloud.com>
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
X-CM-TRANSID:cCh0CgDnzpX2titrxW_TCA--.10773S15
X-Coremail-Antispam: 1UD129KBjvJXoW7uw45uryUAF1xKFW3ZFyxZrb_yoW8Cr4DpF
	srCF4rKFWvkF47uwsrJasxXa4fW3sru3W7Ary5ur12qr98tFW8tFy29345tF18ZrsxAw4r
	XFWFga93Ar1fWrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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

Q_SYNC may write dirty dquots and invoke ->sync_fs() and sync_blockdev().
It was classified as a read-only quota command, so quotactl(2) for a
device and quotactl_fd(2) could run it on a frozen filesystem while holding
s_umount for reading.  If the sync then blocks on the filesystem freeze
(e.g. in a transaction or filesystem specific sync code), thaw_super()
that needs s_umount for writing deadlocks.

Classify Q_SYNC as a write command so quotactl_block() waits for the
filesystem to thaw and quotactl_fd() takes mnt_want_write().  Also skip
frozen superblocks in quota_sync_all() used by Q_SYNC without a device,
since there is no safe way to wait for thaw while iterating superblocks
and a frozen filesystem was already synced before freezing.

Fixes: dcdbed853d9f ("quota: Fix deadlock with suspend and quotas")
Signed-off-by: Ye Bin <yebin10@huawei.com>
---
 fs/quota/quota.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/quota/quota.c b/fs/quota/quota.c
index 791cb0f766d3..60c8476e5f68 100644
--- a/fs/quota/quota.c
+++ b/fs/quota/quota.c
@@ -55,6 +55,13 @@ static void quota_sync_one(struct super_block *sb, void *arg)
 {
 	int type = *(int *)arg;
 
+	/*
+	 * A frozen filesystem was already synced before freezing and must not
+	 * be written to.  There is no way to wait for thaw while iterating
+	 * superblocks with s_umount held for reading.
+	 */
+	if (sb->s_writers.frozen != SB_UNFROZEN)
+		return;
 	if (sb->s_qcop && sb->s_qcop->quota_sync &&
 	    (sb->s_quota_types & (1 << type)))
 		sb->s_qcop->quota_sync(sb, type);
@@ -776,7 +783,6 @@ static int quotactl_cmd_write(int cmd)
 	case Q_GETINFO:
 	case Q_GETQUOTA:
 	case Q_GETNEXTQUOTA:
-	case Q_SYNC:
 	case Q_XGETQSTAT:
 	case Q_XGETQSTATV:
 	case Q_XGETQUOTA:
-- 
2.34.1

