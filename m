Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027009;
	b=40Oerr8lneVeibunzOSj97Ngohhg2ZQr4HjUmn80UGCmMznz1+7znILmzLLEEnrjGeI3
	 b25TJtdUELdVwWgHYilUyCNi4RpfPW3/cvpos4YQPNCxO3/Y6+Es2yDKAMN534SxhfGM4
	 shw6s6UO+ku7zN8aDeAj2NwqD009mA8b+4lMUvZIXRkVyOO90H2JnuLOaFLZGqJKtMn0w
	 6g1dOaD+xM1x/4HLl6vIY6mvFCcFjaucl4tyK8GpmRX0wAAGX+rgIlK64WjvsKm+K16Se
	 yB4IgnJuRqMkygRjIm0Cz1YeRjpc15bb9Ka/GV9JUGpA/BaKXCgov+1+d+jasiVHqrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027009;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=pLQKXhK7RZ1ZzsK37QTtDR4BR1nmXag1QrXAYtherEU=;
	b=h/8gD3Y4ZxciG2Y8agMNIUeZh80QjUeCsUANttHtkTW1w6GHe8+w8I7Jw2K1CKwsnapw
	 fN8+i8/cfIWEkOqlPZbE+5VwpXZnWTly+/GLIa5PiYqTb5O5+7tUadQY+t7w3cY0A+7g7
	 ZOPsozBq2448jxdHVhC0Q4XF5Ho1URjEveKYyiatMy4rE+VrYYKGa/YQOmC0CMhDR+83t
	 kkJBk4115SZEjJS42C5nup1CoOP33rT8IbO85jDtE3PdukZnKA6XL/i8XbQX4DQ7K5Yyl
	 UoEQiW1rhE9gEmnobCr1vK4N5Im2HdH4vubMJLLleXIPfCXcD95PHgTThjub3UBPgcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.99
Received: from dggmsgout11.his.huawei.com (dggmsgout11.his.huawei.com [124.71.93.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9354B606A33E;
	Wed, 23 Dec 2026 11:56:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9354B606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.198])
	by dggmsgout11.his.huawei.com (SkyGuard) with ESMTP id 4jvVnC6MRtz1c1rZ;
	Wed, 23 Dec 2026 19:55:43 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 7852040577;
	Wed, 23 Dec 2026 19:56:39 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.87.132])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgDnzpX2titrxW_TCA--.10773S11;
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
Subject: [PATCH v4 07/12] ocfs2: support read-only dquot lookup in ->acquire_dquot()
Date: Wed, 23 Dec 2026 19:56:31 +0800
Message-Id: <20261223115636.275396-8-yebin@huaweicloud.com>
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
X-CM-TRANSID:cCh0CgDnzpX2titrxW_TCA--.10773S11
X-Coremail-Antispam: 1UD129KBjvJXoWxGFWUWry3JFykWw1DXw1xAFb_yoW5Cr1kp3
	95Ca1YyF1kJF17uryfJw48u34S9w4vgF9rZrn7A34fJF1UKwnYqrn5t3WYqFW5t3yfAFn8
	XF1jqry5Wan7CrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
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

The VFS read-only dquot lookup now passes the read-only flag to the
filesystem's ->acquire_dquot() callback so each filesystem can handle its
own locking and on-disk state.  OCFS2 only implements acquire/release
operations and currently returns -EOPNOTSUPP for read-only lookups, which
would make quota queries fail.

Handle the read-only case in ocfs2_acquire_dquot(): read the structure from
the global quota file under the shared global quota file lock and the qinfo
lock, exactly like the read part of the normal acquire path but without
updating the on-disk use count or instantiating anything.  Drop the cached
offset before reading because another node may have deleted or relocated
the entry while the dquot sat on the free list.  Since the dquot stays
inactive, ocfs2_release_dquot() will not run to clear dq_off, so reset it
again before returning; a later normal acquire will then search for the
entry from scratch as well.

Signed-off-by: Ye Bin <yebin10@huawei.com>
---
 fs/ocfs2/quota_global.c | 33 ++++++++++++++++++++++++++++++---
 1 file changed, 30 insertions(+), 3 deletions(-)

diff --git a/fs/ocfs2/quota_global.c b/fs/ocfs2/quota_global.c
index 3ac33ce14aeb..bcfacf42e795 100644
--- a/fs/ocfs2/quota_global.c
+++ b/fs/ocfs2/quota_global.c
@@ -818,7 +818,9 @@ static int ocfs2_release_dquot(struct dquot *dquot)
 /*
  * Read global dquot structure from disk or create it if it does
  * not exist. Also update use count of the global structure and
- * create structure in node-local quota file.
+ * create structure in node-local quota file.  When @readonly is true, only
+ * read the structure without updating the on-disk use count or instantiating
+ * anything.
  */
 static int ocfs2_acquire_dquot(struct dquot *dquot, bool readonly)
 {
@@ -834,9 +836,34 @@ static int ocfs2_acquire_dquot(struct dquot *dquot, bool readonly)
 
 	trace_ocfs2_acquire_dquot(from_kqid(&init_user_ns, dquot->dq_id),
 				  type);
-	if (readonly)
-		return -EOPNOTSUPP;
 	mutex_lock(&dquot->dq_lock);
+	if (readonly) {
+		status = ocfs2_lock_global_qf(info, 0);
+		if (status < 0)
+			goto out;
+		status = ocfs2_qinfo_lock(info, 0);
+		if (status < 0)
+			goto out_global_ro;
+		/*
+		 * The global quota structure may have been deleted or relocated
+		 * by another node while this dquot sat on the free list.  Drop
+		 * the cached offset so qtree_read_dquot() searches for the entry
+		 * again instead of trusting a stale offset.
+		 */
+		dquot->dq_off = 0;
+		status = qtree_read_dquot(&info->dqi_gi, dquot);
+		/*
+		 * The dquot stays inactive, so ocfs2_release_dquot() will not
+		 * clear the cached offset.  Reset it so a later normal acquire
+		 * searches for the entry again instead of trusting a stale
+		 * offset.
+		 */
+		dquot->dq_off = 0;
+		ocfs2_qinfo_unlock(info, 0);
+out_global_ro:
+		ocfs2_unlock_global_qf(info, 0);
+		goto out;
+	}
 	/*
 	 * We need an exclusive lock, because we're going to update use count
 	 * and instantiate possibly new dquot structure
-- 
2.34.1

