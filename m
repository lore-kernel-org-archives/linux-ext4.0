Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027009;
	b=R3wkn8/i3B9xL+iBAwtpUY2GRfNkLkhiXchwBH0pX5QKuTQuIsYlQ5Rora2gdMPrPsuR
	 xHKUIOIgFw9U+rN5Vso6DsIDvePZ27aBLFmrD90xEEQdtuqXyEsQrqqIxxN9MUCaTgvHY
	 ecXx3o9gRcVkcwOxuyAN7bA2HxduzZw2lGtCZfds8+HVAlmSD8v9/1N6R8m0vB/KIkChl
	 XEbEIKe6u3CWzR7E2jCXvv1JjTYgPQPQ6jk0zgiLDKG4WdkXnYVUTctt+s4c5MzP5j9MF
	 8XjwxXNmMgTr/P1n9dJUISigAJS7hoPTFeQdMiGFewZLMgZl2CpvKchsTfhJtves//w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027009;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=sHvQFYCpm10UMJLUhaQ5TZLvy9zP/CXSpP/Eiho7vjI=;
	b=3CDsp2sW18hYp4VYBvz06cCsbqHA9vCjrla4E9LrLhUSDGNGei3qfbOhjk3k+nomkkDY
	 BySqc0vliJX9hPLlDAwm1AKZtgc9VwcD5kpGyAWJQyBAb9CiWQz4xzXp8GDxt2DmJbwtF
	 O2qYAUSkWqRq83VY7WPhibOGM2VH/03VBKsvfWvf79IJb45hl74pdkeFV7mfRRd6RVOrM
	 kTes8tnHz01V06PyrNvnbH8VajEY4iNfLKOBf1z967wyCI/l0btKZuKBGRSGjAxI/2+ad
	 sbCtUpJ6nyUAcI6TauJaDflFTvg9nnkgkcNq4DssCEMg4INi34XDtk53QpeXbnTwQdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.112
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70308606A338;
	Wed, 23 Dec 2026 11:56:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70308606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.177])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jvVnF0N9Zz20MK;
	Wed, 23 Dec 2026 19:55:45 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 23F4F40A1F;
	Wed, 23 Dec 2026 19:56:39 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.87.132])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgDnzpX2titrxW_TCA--.10773S8;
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
Subject: [PATCH v4 04/12] f2fs: use read-only dquot lookup in f2fs_statfs_project()
Date: Wed, 23 Dec 2026 19:56:28 +0800
Message-Id: <20261223115636.275396-5-yebin@huaweicloud.com>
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
X-CM-TRANSID:cCh0CgDnzpX2titrxW_TCA--.10773S8
X-Coremail-Antispam: 1UD129KBjvdXoWrZr17Gw1UKryrCry5tF13urg_yoWkZrcE9w
	4S9FW093yfAF1Sgw47Kr4UX392gw4SvF1DWr1ayF15Jr4YqFWfXF4qq3sxWr15WFW5J398
	GwnFqFW0gFy8WjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbgxYFVCjjxCrM7AC8VAFwI0_Wr0E3s1l1xkIjI8I6I8E6xAIw20E
	Y4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l82xGYIkIc2x26280x7IE14v26r126s
	0DM28IrcIa0xkI8VCY1x0267AKxVW5JVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xG
	Y2AK021l84ACjcxK6xIIjxv20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14
	v26r4UJVWxJr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAF
	wI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2
	WlYx0E2Ix0cI8IcVAFwI0_JrI_JrylYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkE
	bVWUJVW8JwACjcxG0xvY0x0EwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kKe7
	AKxVW8ZVWrXwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02
	F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_GFv_Wr
	ylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7Cj
	xVAFwI0_Gr1j6F4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI
	0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVjvjDU0xZFpf9x
	07j7GYLUUUUU=
X-CM-SenderInfo: p1hex046kxt4xhlfz01xgou0bp/

From: Ye Bin <yebin10@huawei.com>

Like ext4, f2fs_statfs() can be reached from ustat(2) with s_umount held
for reading.  Instantiating a not-yet-cached project dquot via dqget()
writes to the quota file and can deadlock with thaw_super().

Use dqget_readonly() so statfs never instantiates dquots on disk and reads
limits either from the quota file or from an already active cached dquot.

Signed-off-by: Ye Bin <yebin10@huawei.com>
---
 fs/f2fs/super.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index c7eb784b9656..f3e2088d8e17 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -2229,7 +2229,12 @@ static int f2fs_statfs_project(struct super_block *sb,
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

