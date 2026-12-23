Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027008;
	b=muTRWB1KnVphHDbTF2rAUYxlRXiJEvCzPtLZP/Xu5KR/ZGZYJQAUcuV0vyze8nhtLYDa
	 vICgQ3EO/xKOKXjrDiyCVzZ3mOZz4i8GQLoXf4Yr5U7+/W3oo6JV6QOWIxep3iUriHYcb
	 iSgF1rsw6TVyqHOz2o5Wql6aVIeEGT4qKYJ9TFziDJjzdDctsuneAomHNGLHUEyT9TXS2
	 RMXS/ZEUACAuOti6IjDuXIZDjUa9ZFe0cbFOsUIqiZa0lXUI93/78EeHQhfYAx5B73wKy
	 2w1cOt551EJD8yJgDXMDBqylviI+rmf2vaZvkx45bKDOkb8UPB2ddbjg2cK/7HCc75A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027008;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=VuwfwwXhkOKqVu2brL16Y4A2IfUS+WoqhFFJ5gNqkcQ=;
	b=HUQmDktlev5bY6abFwqKs2T5kZVS5xSnfrmQLq48/wxcAhA6dLHx9uDPsaJiAxwhPs/i
	 cjCGtAzYhLW7of9OZwNw55lM47RkBzqbKEwxYRO00O/ZvNICsN7vEoeMFxzoX8UvYQDFb
	 RkvKZhPDPu0OW3+0dH6Tn41W3SK2Hov/HOgsBEY2E3Y8h8npJ0qKSmjMTyqrOb2k74k1i
	 jkl6gLxxA1AMG0BGqIaQPhukzpUOYXmtTncaZ5rchsHUIXRR/UE9RDd0CmSLT0ltrBzFU
	 dP+knQU1jvGugwjPMX7yKXaVJGn2YZgGKCHgEP8w4C2FQfa0CGJbr0kRqf0lBbJQsDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.99
Received: from dggmsgout11.his.huawei.com (dggmsgout11.his.huawei.com [124.71.93.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A88D7606A33F;
	Wed, 23 Dec 2026 11:56:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A88D7606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.198])
	by dggmsgout11.his.huawei.com (SkyGuard) with ESMTP id 4jvVnC5fKkz1c1pG;
	Wed, 23 Dec 2026 19:55:43 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 631AC40579;
	Wed, 23 Dec 2026 19:56:39 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.87.132])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgDnzpX2titrxW_TCA--.10773S10;
	Wed, 23 Dec 2026 19:56:38 +0800 (CST)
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
Subject: [PATCH v4 06/12] quota: serialize dq_dqb initialization in qtree_read_dquot()
Date: Wed, 23 Dec 2026 19:56:30 +0800
Message-Id: <20261223115636.275396-7-yebin@huaweicloud.com>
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
X-CM-TRANSID:cCh0CgDnzpX2titrxW_TCA--.10773S10
X-Coremail-Antispam: 1UD129KBjvJXoW7tFyDXw1xAFyDJr4xZFW7twb_yoW8Zw1xpr
	n0yFZ5JFyUJryUZan5Jw4rZFy7K392ga1jqr95Cay7Xr1aqrn5XryYya4Yqr48Kry3ZFs3
	WF4Dta4kJrnxGrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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

qtree_read_dquot() clears dquot->dq_dqb when a quota entry does not exist
or when reading it from the quota file fails.  These two paths update
DQ_FAKE_B and zero dq_dqb without holding dquot->dq_dqb_lock, unlike the
successful read path which performs disk2mem_dqblk() under the lock.

Readers such as dquot_get_dqblk() only take dq_dqb_lock, not the dquot's
dq_lock, to copy dq_dqb.  Read-only dquot lookups keep the dquot inactive,
so a concurrent lookup can call qtree_read_dquot() again on a dquot that
another task is already reading.  The acquire-side locks only serialize
qtree_read_dquot() against other quota file operations, so the unlocked
writes can race with the reader.

Protect the absent-entry and read-error paths with dq_dqb_lock just like
the successful read path.

Fixes: 1ccd14b9c271 ("quota: Split off quota tree handling into a separate file")
Signed-off-by: Ye Bin <yebin10@huawei.com>
---
 fs/quota/quota_tree.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/quota/quota_tree.c b/fs/quota/quota_tree.c
index afceef3ddfaa..415896b0363f 100644
--- a/fs/quota/quota_tree.c
+++ b/fs/quota/quota_tree.c
@@ -741,8 +741,10 @@ int qtree_read_dquot(struct qtree_mem_dqinfo *info, struct dquot *dquot)
 					    from_kqid(&init_user_ns,
 						      dquot->dq_id));
 			dquot->dq_off = 0;
+			spin_lock(&dquot->dq_dqb_lock);
 			set_bit(DQ_FAKE_B, &dquot->dq_flags);
 			memset(&dquot->dq_dqb, 0, sizeof(struct mem_dqblk));
+			spin_unlock(&dquot->dq_dqb_lock);
 			ret = offset;
 			goto out;
 		}
@@ -758,8 +760,10 @@ int qtree_read_dquot(struct qtree_mem_dqinfo *info, struct dquot *dquot)
 			ret = -EIO;
 		quota_error(sb, "Error while reading quota structure for id %u",
 			    from_kqid(&init_user_ns, dquot->dq_id));
+		spin_lock(&dquot->dq_dqb_lock);
 		set_bit(DQ_FAKE_B, &dquot->dq_flags);
 		memset(&dquot->dq_dqb, 0, sizeof(struct mem_dqblk));
+		spin_unlock(&dquot->dq_dqb_lock);
 		kfree(ddquot);
 		goto out;
 	}
-- 
2.34.1

