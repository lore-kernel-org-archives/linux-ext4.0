Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027009;
	b=g0vbWyj122RWyux5k9AnjEAr+wi8mjKdGzAkMQcMoiNTKty8930RE03/VxBVUtj466aR
	 xs7+jps9cbhtaW40OFALhrt+anbIk4LueLI995MZmpyLjR7+Xa4hYvRPNQHhd+G2R51nA
	 x3ES+3K7aFrN6/N+gmmt7taXBsIgD19fMtENXHgOKVoy6gVXcxWZcHhhvzDwPVJf2K6I4
	 uGk6XcJQQPvvXNYGOEkuGvGq5ex5V2/L72IvqllMjyY5HzeVf0XtCF2x/55BZfHC47L0X
	 WKVPQB+OMaKpNTsS1oE+pTIN7WPDJPBztK+7MRsQxP0lw4GHf0zu3Quubqq26cUWsZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027009;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=7ZGBPD4iRKWNz+I+4R0yxFLnfdAMt/ikqdfPJyPsTRA=;
	b=gUIS4ZQVsKICzESBagzrBtCF3FxCWefPwdnYC30X3qFpVTCn0L3Xm31bKtp0QszJ/of0
	 4/BEbzn6a/h/VTiXy2xC9b3RX+KrBWyF/6sBGyoEayPEcwgKNS7kOYgIKOpL+KF49U9X5
	 37OEuKSijXxzUuqC22EyxPannuwB/4/XHOO6Vb7sLmwIX1xo6uhOOXtBYg73iDXp1XrkJ
	 sYitunPGkyxIXxEU57CfJpRMRW6ITfB1iaGeN+oRMo8qHuaPRU0teqk+O5bpLryJy54M7
	 QPSYfrllpscWA1iN9BxoKkWdObccPDiycZK7Kl1RcV11ErBPydJMlMLHzgVToMeyWKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.112
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB0A0606A680;
	Wed, 23 Dec 2026 11:56:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB0A0606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.198])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jvVnF00T7z20JK;
	Wed, 23 Dec 2026 19:55:44 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 1403140574;
	Wed, 23 Dec 2026 19:56:39 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.87.132])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgDnzpX2titrxW_TCA--.10773S7;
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
Subject: [PATCH v4 03/12] ext4: use read-only dquot lookup in ext4_statfs_project()
Date: Wed, 23 Dec 2026 19:56:27 +0800
Message-Id: <20261223115636.275396-4-yebin@huaweicloud.com>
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
X-CM-TRANSID:cCh0CgDnzpX2titrxW_TCA--.10773S7
X-Coremail-Antispam: 1UD129KBjvJXoW7ur4ruw1rtw18Zw17Zr4UCFg_yoW8GF1Dp3
	ykCF4fGF95ur1xuw4xGan7XryDKw4xWF9rWrWF9w18XFy7X34furyUta4YvFW8XrWfWrnY
	qF4UtryYy3yfK3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUP2b4IE77IF4wAFF20E14v26rWj6s0DM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI8067AKxVWUWw
	A2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxS
	w2x7M28EF7xvwVC0I7IYx2IY67AKxVW8JVW5JwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxV
	W8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I0E14v2
	6rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMc
	Ij6xIIjxv20xvE14v26r106r15McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_
	Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AFwI
	0_GFv_Wryl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG
	67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r4a6rW5MI
	IYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E
	14v26F4j6r4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr
	0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU8Ru
	WJUUUUU==
X-CM-SenderInfo: p1hex046kxt4xhlfz01xgou0bp/

From: Ye Bin <yebin10@huawei.com>

ext4_statfs() can be reached from ustat(2), which holds s_umount for
reading.  Instantiating a not-yet-cached project dquot through
ext4_statfs_project() starts a transaction and deadlocks with
thaw_super(), which needs s_umount for writing.

Make statfs a truly read-only operation: use dqget_readonly(), which reads
the dquot from the quota file but never instantiates it on disk.  This
removes the deadlock; the reported limits come either from the quota file
or from an already active cached dquot, so the result may still reflect
in-memory changes of an active dquot.

Signed-off-by: Ye Bin <yebin10@huawei.com>
---
 fs/ext4/super.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/super.c b/fs/ext4/super.c
index 8f2046ba1514..e639e51e28df 100644
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -7063,7 +7063,12 @@ static int ext4_statfs_project(struct super_block *sb,
 	u64 curblock;
 
 	qid = make_kqid_projid(projid);
-	dquot = dqget(sb, qid);
+	/*
+	 * statfs() can run with s_umount held for reading (ustat(2)) and on a
+	 * frozen filesystem, so it must not instantiate (and thus write to) the
+	 * quota file.  Use a read-only dquot lookup instead.
+	 */
+	dquot = dqget_readonly(sb, qid);
 	if (IS_ERR(dquot))
 		return PTR_ERR(dquot);
 	spin_lock(&dquot->dq_dqb_lock);
-- 
2.34.1

