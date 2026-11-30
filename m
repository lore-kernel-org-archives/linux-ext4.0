Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796025900;
	b=Ha1Q1nWuVQuBi6C5NscPSuasbCg94kMVOukjre63hGwJ10pTGMBxgwN5KnHPiGfpM6Nl
	 Ye1IkFUpdo24qpV7vmK6Ul7FqQS+le5F/mzJeCmqzTWCPaZH7v30ImojgjXRl99TQSZEA
	 ABRhwzNmSzkNIGsxbJgdCRhPR+OWlffLzpD/EkXBteQwQtRMHDmMXNS0RX+klmS5sqxZo
	 8a/qwegGdLscMncxU43E3uugnkiSZot32a0/0AtKZ0nqHlPBgRjTDK+j0y0xy1VYMQDdK
	 yxwNilZvIHM5pOcfObi1Mdf8qP0eGadWc4oNa42Wu88kf2RsgXok+OVM9ySREss5ICA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025900;
	h=DMARC-Filter:DKIM-Signature:Cc:X-Original-From:Content-Type:From:
	 Date:Content-Transfer-Encoding:X-Mailer:Mime-Version:To:Subject:
	 Message-Id:X-Lms-Return-Path;
	bh=11uk46K7gT6L1qfu9uEFH2Kk8Oy/kAfRNg4CFDr3cIM=;
	b=V4ViIMWLrSU7oD579ilKCRBdPg2JcAwMt/DNAT3i4xoyMnAV3QBejUf+K+lQCczYFurK
	 hYG7uNZPClb0VweF+lS6/38kDhdVE1FGFP+q0Qs4cjmaroGOMSFHdyTRbxsKLac+azmdu
	 mGjMiQAgr0L3fCnydsZ+vvOO5+EcvogpjDseM4/CToqyMmtYmb3BWFkDlJSK2YDXBGThI
	 j09f6B2YWn/+9OcJyCVqCNKQF7in8ibt+i8VK8fs6g5PQ8HUaUO3K7uRiHfVil4Z5MwXF
	 WtcBHPP2hqrHetGjWEMLc2e/2otH//1ZdwDDXVHT/tBGii/meEeB2nNwN6fqOxnS0WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b="izVE/COG";
	arc=none smtp.remote-ip=209.127.231.115
Received: from va-2-115.ptr.blmpb.com (va-2-115.ptr.blmpb.com [209.127.231.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2938D606A6BD
	for <linux-ext4@vger.kernel.org>; Mon, 30 Nov 2026 08:04:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2938D606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=izVE/COG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796025891; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=11uk46K7gT6L1qfu9uEFH2Kk8Oy/kAfRNg4CFDr3cIM=;
 b=izVE/COGMjAVUfkn6cWLVaSq+HKT2lIwMhhwUXiK6Du8AfAyGxqQEKTPYr9T+JzwF4xhp2
 z/qtPRtZ5anITxs99GKFcC9bBhANqBTHldLlkeGm7eTYM0Kx4aurU64LPb6E0/Jvo1wdvD
 dNOqx4kgZMJrNla2xs75rkzcAhzAs5CKpLU2Q5ozjtc2P8f36OfKWW8Os0zL0cJxry0bz3
 +T518oaNg/3Yswlv27IMdVOd/7IsYoCQHFoCJum/onKI7/uZPXuGAC/VnDDQ+IqHD269jR
 g5fE4+P8qvfQzZlzLN+gHtTqpyK0ZIu2qVre8rqOcuDwRS1UyMNsTBOTbAkXlg==
Cc: <adilger.kernel@dilger.ca>, <libaokun@linux.alibaba.com>, <jack@suse.cz>, 
	<ojaswin@linux.ibm.com>, <ritesh.list@gmail.com>, <yi.zhang@huawei.com>, 
	<linux-ext4@vger.kernel.org>, "Xin Yin" <yinxin.x@bytedance.com>
X-Original-From: Xin Yin <yinxin.x@bytedance.com>
Content-Type: text/plain; charset=UTF-8
From: "Xin Yin" <yinxin.x@bytedance.com>
Date: Mon, 30 Nov 2026 16:04:20 +0800
Content-Transfer-Encoding: 7bit
X-Mailer: git-send-email 2.20.1
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
To: <tytso@mit.edu>
Subject: [PATCH] ext4: mark extent tree block reads as metadata I/O
Message-Id: <20261130080420.797601-1-yinxin.x@bytedance.com>
X-Lms-Return-Path: <lba+26b0d2e21+5ecaf7+vger.kernel.org+yinxin.x@bytedance.com>

Extent tree lookups can issue synchronous reads under i_data_sem.
A writer holding an active journal handle can wait for that lock,
leaving journal commit waiting on I/O queued by blk-throttle under a
low read limit.

Submit extent tree block reads with REQ_META so blk-throttle can dispatch
the metadata promptly while still charging it to the issuing cgroup.

Signed-off-by: Xin Yin <yinxin.x@bytedance.com>
---
 fs/ext4/extents.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
index b65b0261ee5c..ec1ca2b90c7c 100644
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -578,7 +578,7 @@ __read_extent_tree_block(const char *function, unsigned int line,
 
 	if (!bh_uptodate_or_lock(bh)) {
 		trace_ext4_ext_load_extent(inode, pblk, _RET_IP_);
-		err = ext4_read_bh(bh, 0, NULL, false);
+		err = ext4_read_bh(bh, REQ_META, NULL, false);
 		if (err < 0)
 			goto errout;
 	}

base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48
-- 
2.20.1
