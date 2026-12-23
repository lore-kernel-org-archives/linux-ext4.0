Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027009;
	b=H7pYBoQVk9mNULGztVaN64hRjtq4BLtLvYajQZKBm4RG04J2/eE9XahdXI11r6iBl+bK
	 viubmhLkbpBS0qIeUUeKv530RSsU8gVDNmpCc7nXj7dL/JqQAQ9oFPpfAKhotYqez2O0Q
	 0+qIN/R/6+GDD3ZipAf3sV3rz2YoCSed5Slf62O6wnj4YylAh5OE9X1s6+alPrzCHy8fe
	 hFFp+14IipxEjeWwIfpZtOaYFouauKXS4EiBrmlztAMSJhtdw/2QGb0vIGnqkaRKAWQBm
	 qTrAOYwr9Zm2gv18rlVYQWIgr+pq/MIk/jUkH1fWYtJj5ErIV+r3E58aESAymK7eH1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027009;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=KPKC7t6C4xmQeg1vo8+dPa8jekv31Gqjdavm6+BFcuQ=;
	b=boMiHtjZKy0xaMFqI9ZnBB2BSIPZ2nB+J9c2I6DMzHuGI/P8VGioteH60scL9is5osgP
	 xMfZYh00E65IH1Vr+5oBaONPLSB6lplMWzT/vA/NPY9oUyYU0xx7705tda97MHDnIZPQg
	 tfi00f82Tnv8ct9C4PyeZIqpMAy2mQduMz+JZGBNpflWNi3UeOQvOyn8V7KFs8YYJZtO4
	 /1p6Y3Sa0OsW7bvHo65YmwftC5gqKiq7Z7LC++kdQcu/AHBCUwQ0I7WdX6a5sw1440tVR
	 KDoU9qUxtRtLmFrTWtG+kUDFIE2Ilol9HCcr7aNPX4zBjuyMrRLY2f0Z3FsvAl2ljtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.99
Received: from dggmsgout11.his.huawei.com (dggmsgout11.his.huawei.com [124.71.93.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91E46606A33C;
	Wed, 23 Dec 2026 11:56:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91E46606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.198])
	by dggmsgout11.his.huawei.com (SkyGuard) with ESMTP id 4jvVnC4l1Sz1c1pG;
	Wed, 23 Dec 2026 19:55:43 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 40B3C40574;
	Wed, 23 Dec 2026 19:56:39 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.87.132])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgDnzpX2titrxW_TCA--.10773S9;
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
Subject: [PATCH v4 05/12] f2fs: protect dquot acquisition against freezing
Date: Wed, 23 Dec 2026 19:56:29 +0800
Message-Id: <20261223115636.275396-6-yebin@huaweicloud.com>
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
X-CM-TRANSID:cCh0CgDnzpX2titrxW_TCA--.10773S9
X-Coremail-Antispam: 1UD129KBjvJXoW7Kw43Cry5Aw4xGw18Zry7Wrg_yoW8Cr17pr
	Z3Ca98KFWDGrW8uws3Kan5A3s5trW8W3Z8Gr4S9F1jqw1UXF1rta1ft34Fvry8Cr9Ivrn0
	qF4jkrWrGFW7A3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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
write the quota file through f2fs_quota_write(), which can dirty quota
file pages after the filesystem reached SB_FREEZE_COMPLETE and violate
the freeze snapshot.

Take sb_start_intwrite() around the writable acquisition in
f2fs_dquot_acquire() before taking quota_sem and dquot->dq_lock, matching
the freeze protection used by other write operations.  Read-only lookups
do not write the quota file and skip the protection.  Also do not mark the
quota file as needing repair when a read-only lookup fails, since such a
lookup cannot modify the quota file.

Fixes: 907f4554e252 ("dquot: move dquot initialization responsibility into the filesystem")
Signed-off-by: Ye Bin <yebin10@huawei.com>
---
 fs/f2fs/super.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index f3e2088d8e17..d6b94ecc2daf 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -3729,11 +3729,20 @@ static int f2fs_dquot_acquire(struct dquot *dquot, bool readonly)
 	struct f2fs_sb_info *sbi = F2FS_SB(dquot->dq_sb);
 	int ret;
 
+	/*
+	 * Writable open can reach quota acquisition without freeze
+	 * protection.  Take it before quota_sem and dq_lock so writing the
+	 * quota file cannot race with freezing.
+	 */
+	if (!readonly)
+		sb_start_intwrite(dquot->dq_sb);
 	f2fs_down_read(&sbi->quota_sem);
 	ret = dquot_acquire(dquot, readonly);
-	if (ret < 0)
+	if (ret < 0 && !readonly)
 		set_sbi_flag(sbi, SBI_QUOTA_NEED_REPAIR);
 	f2fs_up_read(&sbi->quota_sem);
+	if (!readonly)
+		sb_end_intwrite(dquot->dq_sb);
 	return ret;
 }
 
-- 
2.34.1

