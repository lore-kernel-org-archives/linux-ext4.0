Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298741;
	b=VW+QQbIlVlvo892o3YdG8iLM41eBRVMBURBu5VbZHobC9j8HmH5BMcpGok94DexRb+Jj
	 57vVdsUE8CNY9riegG0NPHMnPRGU1rXBn/PAvwxaXk4JghHmMgGsq+oNzjd9Jov5xwdeX
	 J2pbRtnv3v4xaT9l5RPueHmS9y6hyc+IMVcRHcJMO8MKMb2OlqpIP+NgnJiKsWYqszKAA
	 B593no/IO2lAYitgj3Q86lQ6k3Qe7+PxkXS53vosgg3JnNgvgnmclN5otBNv9T7lQRIzV
	 LSw1AUHXy48Ln7aSCrgliJ7Af9r61ayt4aJ8+XVF2vANH3FKP//29VakvVYup4wgJkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jfBX3rYlZ1IPDXtJ1NB70Zb00ZVrDsV4r12sY6UKNeo=;
	b=A0vTEfiPMkfyZzQED5HbZ/HSkVPkLwAaIKNWv54Ohu1aNhOlzs2w9skW6MEZCod+chTa
	 CwLLTvk9KaAqUnS0MR1UUXgKyzbZO7VNLMYA9r3vcsAzkcvKBx3/oPgf5Ku3Is1gA7XO4
	 AHGZNZ5BS61eQtEXOjBaytRm6BNYW+Wipzx+KmwfmB8TqeGaIIEcsWzw48b1APRHXpjcU
	 eNd54FD5meuN8sMCG8/Lxk3Be2EA9ovZEHah8FHXLTA1gofMKqNyiSuem/Cu26FfBqtzR
	 2Tgo1nZEpA7qhk5uAgv1LLQj05iQSHkaA9k3eSjcKkgYHou1JugTJ5Tzr2UzB5fcalQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x43kbllY;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF519606A33A
	for <linux-ext4@vger.kernel.org>; Thu,  3 Dec 2026 11:52:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF519606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x43kbllY
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so4224861a91.1
        for <linux-ext4@vger.kernel.org>; Thu, 03 Dec 2026 03:52:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796298740; x=1796903540; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jfBX3rYlZ1IPDXtJ1NB70Zb00ZVrDsV4r12sY6UKNeo=;
        b=x43kbllYDea4AAtHykoPX7AyysyCyVwQsmGZXXrNKpKDqRMkFgtAbYoWxu5ESck6ep
         PYatXoHj3RXsoKoTJkK6MKTXpNy3/8S6i+pE5iydCy7fVDL/ncmxP/XGKaoQ3y7D1coR
         2zlNj/M+RIkN8hjbcirpC2EHqZtSh45lopfubqt9wDgFgEljkx7tPRJxayqy2uiB+FUm
         I2q601OGux/mBEOy/NYG/BgW+BzsZtGVckrLinYoNb7JbdunuBE+JxnWrD5fPTYQBKVR
         8ygIFE7nqqbg8XgzFZgVuwJRkbXwAWNhGJnV3DIso70EIc6KSYPGGkJt3xEMB/gERbUl
         TbxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298740; x=1796903540;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jfBX3rYlZ1IPDXtJ1NB70Zb00ZVrDsV4r12sY6UKNeo=;
        b=AVaaGC2pfJO1S+KgRzmYTT6YsPJ3HDgOk4fThegjO69GyDtSpD9XvYp9i5IQ46oH4G
         tC5SKnRm8gWDe8fmerK10dsUe8XkErCJ+/bLOyHrAKv/9h7+TgFVoAwAdRA2H9aYPqij
         sK5iVTvJ9gAa+zY1lFOE1wAfSpZ+w+MZnCZYVxgkdfevwk+DZfZsWO5cgo2u/K5ASuM9
         WyRY3UqfEGKTYiWct0SJVoAzanEtgABujelzeU773MIGmnNMjokHiAj2jNjzjPYAIMOv
         b1YmM/dzqb2mZSxIQbhSFXk11L/cJLU65IYGBnWrxCr6xEIdbkQWhC6SYzoBckZzeyZn
         LIaQ==
X-Forwarded-Encrypted: i=1; AL+hErEWGpG91iyeDkt9A7usHMdFvtBFKdHB0so410cd4mAv5lvTXIe0kaqb9UCcu6aslX8vtyKXLzSPnKmX@vger.kernel.org
X-Gm-Message-State: APuU4Z9pDNuv00COg0Kc/sL62gWLs4/P2ooa7pcuBt+aW9AJ0Q9nV+q3
	va3IIfUFPx3eri+RArNu7KFHuAdzUrEqS/y2rIYJHeV3qN4J+noSju3Z90m0bA==
X-Gm-Gg: AZFdTZeGDvF8AR3DyAqtViYZAZWgO5e6n/pBDtWJS8zXLyKPndx3myDkW8v/0xgOzx1
	unrfRB860+lNqOejYwJEaT5Ln8wAJaTWTr9DcKQiNlrE3/Rp7e/4H6MvBxYbFyCJi339qNvjnyu
	6T6cXp8fOrngdfEzeBlnIabv0UVNbK0Px36fuMkKaPKETN1G8Bh1/jz25dq7KhuSoqJWNi0eIi4
	hE1ndNhXRCaIO4pd+iKNdW1a7QcnnepEmg2+kRgWLBMWUWPcmujSUAew5Cfidz0Z55j+vU8kYME
	y1xUBu5FY0GnG1M+OoFNINLjQh30YlbBo8D6C7ceo3wLjlykiMJDY64JBouySmmknbVKHt8V5VF
	nnLlZIFUj/1cOUc4DyY4Bz2kRoKWenC0f2dnsQ0fB4W8DEIu7cTgVV0g0iadCiqVf90N6I7xO2a
	zst22r2Z6yEWTCCafS3b2BXdIcebTRfW4Fq/OxxpR9k0N3eQBC23p1NN//cpay/dlyJ57ZsBfwC
	e4vFeauRZ8qRM9DrlJ8M17HazTcUcMR/kp5OYdGDgekh+6l72HZieLkh6gilmDAnbBIb4PITWqc
	ngdIwwY9hB3htdTziUlhvtMpIinzE7KbUTPLyvk=
X-Received: by 2002:a17:90b:6ce:b0:3b5:cf2c:be2 with SMTP id 98e67ed59e1d1-3b5cf2c0d89mr1191397a91.28.1796298740132;
        Thu, 03 Dec 2026 03:52:20 -0800 (PST)
Received: from localhost.localdomain ([64.118.140.61])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d486efsm4026470a91.9.2026.12.03.03.52.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 03:52:19 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: tytso@mit.edu,
	adilger.kernel@dilger.ca
Cc: jack@suse.cz,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	hughd@google.com,
	david@fromorbit.com,
	linux-ext4@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] ext4: fix the fast commit range of a punched hole
Date: Thu,  3 Dec 2026 19:52:00 +0800
Message-ID: <20261203115201.48810-2-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261203115201.48810-1-dingf3ng@gmail.com>
References: <20261203115201.48810-1-dingf3ng@gmail.com>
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

ext4_fc_track_range() takes an inclusive end block: __track_range()
records end - start + 1 blocks. ext4_punch_hole() passes end_lblk, the
first block after the hole, so fast commit tracks one block more than
the punch removed, and it is called even when the hole covers no whole
block.

The extra block also wraps the length: with huge_file, s_maxbytes is
0xffffffff blocks, so a hole from block 0 to s_maxbytes records a
length of 0, which ext4_fc_snapshot_inode_data() reads as no change to
the file's blocks. Today the hole stops at the block that holds i_size,
so only a file that large gets there; the next patch lets the hole run
to s_maxbytes on any file.

Track [start_lblk, end_lblk - 1], and only when blocks were removed.
Keep queueing the inode for every punch, which the call at the end did
for a hole within one block, by tracking the inode before the removal.

Fixes: aa75f4d3daae ("ext4: main fast-commit commit path")
Signed-off-by: Ding Feng <dingf3ng@gmail.com>
---
 fs/ext4/inode.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 07a62d856..26cf00ff8 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -5426,10 +5426,10 @@ int ext4_punch_hole(struct file *file, loff_t offset, loff_t length)
 	start_lblk = EXT4_B_TO_LBLK(inode, offset);
 	end_lblk = end >> inode->i_blkbits;
 
+	ext4_fc_track_inode(handle, inode);
 	if (end_lblk > start_lblk) {
 		ext4_lblk_t hole_len = end_lblk - start_lblk;
 
-		ext4_fc_track_inode(handle, inode);
 		ext4_check_map_extents_env(inode);
 		down_write(&EXT4_I(inode)->i_data_sem);
 		ext4_discard_preallocations(inode);
@@ -5450,8 +5450,8 @@ int ext4_punch_hole(struct file *file, loff_t offset, loff_t length)
 		ext4_es_insert_extent(inode, start_lblk, hole_len, ~0,
 				      EXTENT_STATUS_HOLE, 0);
 		up_write(&EXT4_I(inode)->i_data_sem);
+		ext4_fc_track_range(handle, inode, start_lblk, end_lblk - 1);
 	}
-	ext4_fc_track_range(handle, inode, start_lblk, end_lblk);
 
 	ret = ext4_mark_inode_dirty(handle, inode);
 	if (unlikely(ret))
-- 
2.39.5

