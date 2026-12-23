Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027010;
	b=5qhZxG/w8Edvgoz/aHQOmnZaoOxVAIaSwowlUuwf5TabMUYp7YQwoIjHkj2UQsh7oZO4
	 bo57zmIVJRmA1PNJEJ3++6rQ/kedYcypcXLn3AxnboKuN8CkshOJrPQR2iK792VCYS4Rr
	 f9nhg9WLJAd8rG56DFmsqaRWQmsMvYDVKhknwCrLrzvSiYhSUtlqjGNXP/3m74M5PfYDh
	 eLJsoG/FPICe5CVY28Wjqn0ZWdgm59OeJ6S2pia3AGWa4uCoFvA3C95cpznrKQ8OnMdEI
	 XaOY1XNT1ze9HvhYu1KENz5BZDgbPNF+VuwPPMQn7CggdgM8DXM/ePjUdrHEask3kWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027010;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=KNx3iNB6Avp6hToKwgpQy+toRiAYslODMiAkXiigTCg=;
	b=KB24BA/pYqyXqmlQ1h6ozdtjy+kJtqTFHmCZ7AL/7veIcnf5kpsBT+18ORPrStG0liUD
	 uf2jm2VNqJOsaJ7OOWwEL5TveEYLlFnbOK1CM52U+Hhd9N7q8i8CbpKgm17rjV6aZ3Mqf
	 fJCROj/URD7JThCpSGWdpiqd8DopnFrY4WSmAcaPgw0Oho3eV/rIajHFMxGzUPvW2p2qg
	 NCBr41qHDoM2Z1oQX99oZblE2rWqOODhxuGZYCHh5RAMyC5xidD8b0a70T3pgW2UjnzkT
	 zUb5Huccdi4XBoiO01a7lKYzsxprOLCoFpnrM6uE6H3qi12v3lUz6yPOHF0jbBu6UfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.112
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72E24606A6AD;
	Wed, 23 Dec 2026 11:56:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72E24606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.177])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jvVnF6cvbz20c3;
	Wed, 23 Dec 2026 19:55:45 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 05E8940B44;
	Wed, 23 Dec 2026 19:56:40 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.87.132])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgDnzpX2titrxW_TCA--.10773S16;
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
Subject: [PATCH v4 12/12] ext4: protect ext4_acquire_dquot against freezing
Date: Wed, 23 Dec 2026 19:56:36 +0800
Message-Id: <20261223115636.275396-13-yebin@huaweicloud.com>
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
X-CM-TRANSID:cCh0CgDnzpX2titrxW_TCA--.10773S16
X-Coremail-Antispam: 1UD129KBjvJXoWxuFy8GryUZr4UKry5JF4rGrg_yoW5Xry5pr
	ZrCFn8tFW0934xu3y7Ga1rA34rJw1v9a43Jr9agryDJan8X3W8tFyxt34FvFyUJrWagFn8
	XF4jkryDGw42yrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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

A writable open of a regular file reaches ext4_file_open() ->
dquot_file_open() -> dquot_initialize() without holding any superblock
write (freeze) protection, but dquot acquisition may need to write the
quota file.  If the filesystem reaches SB_FREEZE_COMPLETE in that window,
ext4_acquire_dquot() -> ext4_journal_start() hits

        WARN_ON(sb->s_writers.frozen == SB_FREEZE_COMPLETE);

in ext4_journal_check_start() and then sleeps in jbd2 until the filesystem
is thawed.

Take sb_start_intwrite() around the quota transaction when no transaction
is already running.  Running transactions are already protected against
freezing and taking sb_start_intwrite() inside one can deadlock.

This is safe now that statfs() and the quota query commands pass the
read-only flag to ->acquire_dquot() and return before taking this freeze
protection; otherwise it could deadlock with thaw_super() that needs
s_umount for writing.

Fixes: 907f4554e252 ("dquot: move dquot initialization responsibility into the filesystem")
Signed-off-by: Ye Bin <yebin10@huawei.com>
---
 fs/ext4/super.c | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/super.c b/fs/ext4/super.c
index e639e51e28df..7015a2b2137f 100644
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -7182,14 +7182,31 @@ static int ext4_acquire_dquot(struct dquot *dquot, bool readonly)
 {
 	int ret, err;
 	handle_t *handle;
+	bool freeze_protected = false;
 
 	if (readonly)
 		return dquot_acquire(dquot, true);
 
+	/*
+	 * A writable open reaches dquot_initialize() and thus dquot
+	 * acquisition without any freeze protection.  Take it here so that
+	 * opening a file does not start a transaction on an already frozen
+	 * filesystem (which warns and then blocks in jbd2).  Running
+	 * transactions are already protected from freezing and taking
+	 * sb_start_intwrite() inside one can deadlock.
+	 */
+	if (!ext4_journal_current_handle()) {
+		sb_start_intwrite(dquot->dq_sb);
+		freeze_protected = true;
+	}
+
 	handle = ext4_journal_start(dquot_to_inode(dquot), EXT4_HT_QUOTA,
 				    EXT4_QUOTA_INIT_BLOCKS(dquot->dq_sb));
-	if (IS_ERR(handle))
+	if (IS_ERR(handle)) {
+		if (freeze_protected)
+			sb_end_intwrite(dquot->dq_sb);
 		return PTR_ERR(handle);
+	}
 	ret = dquot_acquire(dquot, false);
 	if (ret < 0)
 		ext4_error_err(dquot->dq_sb, -ret,
@@ -7198,6 +7215,10 @@ static int ext4_acquire_dquot(struct dquot *dquot, bool readonly)
 	err = ext4_journal_stop(handle);
 	if (!ret)
 		ret = err;
+
+	if (freeze_protected)
+		sb_end_intwrite(dquot->dq_sb);
+
 	return ret;
 }
 
-- 
2.34.1

