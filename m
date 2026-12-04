Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366172;
	b=zLpsAUmi7lSwGGS/Hfc2uIcPeN1Gu0B7bfxd74nIOV71b8wTDfBEUqfLE81teMelOdJx
	 VACZPvoNeXTzaXcr8XgON/WKNh4ba8toYdpJrfhjD7/ST4PA1dD3YQspWkjn+A4wY8LTc
	 uLo4JvBEVU+Q9Ynl+FHS5/ev5z79nRBv34S5SylmNSvJ/YHRzDlYRpsQ72FXqniYyL+uv
	 aVdku/qG4A5cXysiPP/wDjrdWOiCl6lZ5FhdY3bmuy2hOinX1wMgEG2dMbDWcZx6EERHJ
	 QLe4ddu63VmkmTnPhVCpEC46S0c+HpcVxPb7INaU0vqabDfvxA6z0jVnfehw9QErurg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KC0QM3NNNmO6KLCQDvSd9hPh7Hq9Cd4asg9szZOd4Rs=;
	b=d4pmYDS+MVtUun20iJzFVmQIJU/XMNwChLtbaoUbZkG7RMnMWZMcrlu9ewvW0Ce2AB8x
	 //v/Gzeedo7J++DKUHPf6Ni9e7KqxY6TJvsdUCEtrIHD8lc1grhHN1cMYQxA/zD3RMnL5
	 dXZ+nRFhM+cYJO/n09pqwLcq4Xosg7IpciXL7AqR7wEFESn+XoisoSWmQ3OSHMHL3QqFJ
	 i2hE26q4pe4Mkoby1bOlmmXO/YXlluRCOoxkBoZeBxup9ZEZwqG8JNr6+0+xHPTtLSRjr
	 ovzlBOGs6vog35Mn4kM4qklGNKvay8s+Xp1UzWKZs4sg2P0UFP8V6U/OhRbdo0/xNMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a39ZB9r0;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3003606A32F
	for <linux-ext4@vger.kernel.org>; Fri,  4 Dec 2026 06:36:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3003606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a39ZB9r0
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-18818daa3e7so1016285c88.0
        for <linux-ext4@vger.kernel.org>; Thu, 03 Dec 2026 22:36:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796366171; x=1796970971; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KC0QM3NNNmO6KLCQDvSd9hPh7Hq9Cd4asg9szZOd4Rs=;
        b=a39ZB9r0xgPR+KUQj0ktuHf6RWtyECu2PAflprp7OYOkVXYCXJm7tcnDokTyWNcUFb
         AzNW3kF8xn1n4fjL54RtgCJTHlIlx5swh2jSelM/dSZlB5cYrc44BeCnJ3sA1QTcuDQE
         uQi+2XCmZjJhxMRO3xyQW3oTqcRhUawWcuhoyaFRDEhLdNwKiPmXwE7RtMAQV/a2ZvHK
         S3NmzjnGB3waJIzjRdOCcgSr1QFKWJfkvis8sB0Vyb+ZFWWdvLNq/KkbQJD+uJwNLqa7
         cmStfrNDpmjYaksjZ/lho0iFU8Rulb1rI9827IyyzdQsLDpuOwylZkE53d93c4cknbbC
         UIJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796366171; x=1796970971;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KC0QM3NNNmO6KLCQDvSd9hPh7Hq9Cd4asg9szZOd4Rs=;
        b=ZCuI+DiNgnjaGrgfcJJP7sCetFLQvnECgVYDxDy+G69yTd9NiHl42eO2DmFW7P2sRS
         ZuUdAQT6J18SDF0YGCfjVPmoxgSvHP2eREEX3LZxRn5xLu08uR9iajHFlL4HqpWVbedk
         vLGASGwkw64YnX5vnyC760fJ4uPN61FODCJN1TEHYvykFpuP4SC/XR5eZWhoH4yvfT3g
         SAFojoR3+s/OIwpnibZmfVEjqUdbzk8OZhn0dhCBuFPj1eRRrKpinQeS6UvrhJJojUuA
         g8wp+nzygMHsKjrRIrtSpNQ10jKRpaW5JQqxNEGKkegKEte11kLRtoTpKt71U0d2tMwm
         Drtw==
X-Forwarded-Encrypted: i=1; AL+hErFy4KQnvNIU81pzAS2w2rB58mhLXMxIm5HJmG+7ifsj9C0pIUDratWb1eayTX6ZqQojIrGZVzrS7kuE@vger.kernel.org
X-Gm-Message-State: APuU4Z9sUeeg2S6H54mHjs/I+we+bpP9Mv3S9gTxrvIrvs2v2pCa4ksn
	k63+bRFYxSjG1tqaK0LCq4HM+MsKYKR4kO4W0XlMkh9VRz+zuoxq9+RR
X-Gm-Gg: AZFdTZexqMLixhJonrESSg12/K8Fsqecq5vT+9czmGT3RE7ooMVia7f8uQ/czUWdd3Z
	w5HXULr3Og8N/rLi2z42i2jK4652GY+pr5u8sSrXOD17m/ZepJy1Vr2goMzzHBzIE2OBQVDtojo
	zt13IhW4FMdXwvhzbMayMn6wHl4sz5jKJKtExRMoSCqtbZA0LjEC411OdbKpRkvg5eEa5QPYLxq
	7O0/TVyrLwp+gaIzhlp/YA67rvGty/XAVYCpHm/+VEkybZ1sSzbIQA3dBPWoYf/sz/71cJv6kjg
	ZdNygMRjVZ8uIK5Yv0iEPMluenkbOCrMhmBnO+Vmaf4U583TLKRTo7t8vI4gUv4EMhQfs9IjC64
	HN/PFl14F5SS/fnoiJbwe2zK8/DCw1xsDJ2XUJQUHBrkbAraSV18DpkBcfFo0jWmViLBWVjDeMh
	79+2Vw9qpWGKtncCW31hwd+6c2StXmZ+n3Ai4iGjMxs7is6PAAGekcYIE7GQU14/F/m6QxW8MSJ
	wOPYhoUPZ7sVk6+BFTis86C/42Rhmdz47NkYCMUPpiQbtDZfpY5kpiHfUN6Id8JhM7zyu91GaVR
	XsNq75Ay0VVWupFl3Dxkel+xVk3eqlz6/mIsGkzYSeixgBfO2b73zAJH2URfLjeTJBY=
X-Received: by 2002:a05:701b:2718:b0:1b5:4d7b:9ea8 with SMTP id a92af1059eb24-1b5d710e5aamr1237525c88.20.1796366170771;
        Thu, 03 Dec 2026 22:36:10 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644109esm4815278c88.8.2026.12.03.22.36.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:36:10 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
To: Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>
Cc: Jan Kara <jack@suse.cz>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	linux-ext4@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ext4: validate dot entry before reading dotdot in htree readdir
Date: Fri,  4 Dec 2026 15:36:06 +0900
Message-ID: <179636470936.1110822.11479118660789833770@gmail.com>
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

ext4_htree_fill_tree() locates the dotdot entry by advancing over the
dot entry according to its on-disk record length. A corrupt record length
can make that advance land outside the dx root block before the code reads
the resulting entry.

Require the advance to land at the fixed dotdot position in struct
dx_root. This check only runs while the root entries are emitted by
readdir and adds no work to indexed lookups.

Fixes: ac27a0ec112a ("[PATCH] ext4: initial copy of files from ext3")
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
---
Report: https://lore.kernel.org/all/179485814813.2717208.11773019866458970526@gmail.com/

While testing v7.4-rc3 with an LLM-guided test generator that we are
developing as a research prototype, we found this issue.

A reproducer is available on request.

 fs/ext4/namei.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/ext4/namei.c b/fs/ext4/namei.c
index b2753daad49f..6b3d82d220a5 100644
--- a/fs/ext4/namei.c
+++ b/fs/ext4/namei.c
@@ -1054,6 +1054,13 @@ int ext4_htree_fill_tree(struct file *dir_file, __u32 start_hash,
 	}
 	if (start_hash < 2 || (start_hash ==2 && start_minor_hash==0)) {
 		de = (struct ext4_dir_entry_2 *) frames[0].bh->b_data;
+		if (unlikely(ext4_rec_len_from_disk(de->rec_len,
+						    dir->i_sb->s_blocksize) !=
+			     offsetof(struct dx_root, dotdot))) {
+			EXT4_ERROR_INODE(dir, "Corrupt dir, invalid rec_len for '.'");
+			err = -EFSCORRUPTED;
+			goto errout;
+		}
 		de = ext4_next_entry(de, dir->i_sb->s_blocksize);
 		tmp_str.name = de->name;
 		tmp_str.len = de->name_len;
-- 
2.43.0

