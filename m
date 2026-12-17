Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500792;
	b=pnGyBGPoi1Xjp5kmABUkRpfYsIKL3LkrinDgUZr6JWPx8HRzu/amlRGtVJJsortoGcV7
	 Yi1YHyW1gMFp7GcavbZJ+iCXQ0v998c5JcB8wXpx4xg9l1L+2jPJS8QadrNor0y5KPv5r
	 GWDsdj0QQiEm7kJYBVAYJUAEMDlGJIqsUAY2na5fu2HH0ac16sdKFAYyPK76CguabqTzm
	 uvakbgOcpWLwR9D0KOpLL6SYScRk3goxNDLoNHQikDM3y0SEA/T7vMIzMXZmAmzBpXZFy
	 Vx8l1alZ4PvxOkX6wouD0CADXlymBNV0cvWVkl8zoYf5dxW4sZKdrOw3JmuWwad57hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+8qQLpYZLNp7jc9c1wLdYVGFcivvgj2NePONmoxRYbA=;
	b=K2K/QFyFQx2IenGlQKplhWJyoePM2R6c4b/UTAxMxyLSG7adWd6lfBwDGVIHHBuPNhbv
	 gHvS6D+zDwy7cv92IzCMd/9dal1jBBk/uuF2zxc5dZ20WF9c36EWXXB5pxq0iiKx55nr+
	 6XF+4NjFcUY6xHLa5stvk1sZAPbzg583b7BgHn27PVzOgeA0hjJ+N16s5dpeFkBnqk9Zt
	 emXINupuC3WN/vcxiK2hrPv3DkEmtctEBJBn12ZeYU5tZK08sT0+EO3VG2Fn8iES+Z0ux
	 s0v1MpJTebogiZAXfOab8twwXYQ0QvbNFJcRVq2JLVIHifn2p4NEpcvT/HeFHWvbbZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CvLr5Qmx;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E92A9606A31D
	for <linux-ext4@vger.kernel.org>; Thu, 17 Dec 2026 09:46:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E92A9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CvLr5Qmx
Received: by mail-pj2-f2.google.com with SMTP id 98e67ed59e1d1-3b8af9b3a7eso299400a91.0
        for <linux-ext4@vger.kernel.org>; Thu, 17 Dec 2026 01:46:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500791; x=1798105591; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+8qQLpYZLNp7jc9c1wLdYVGFcivvgj2NePONmoxRYbA=;
        b=CvLr5QmxfIDVo5E5MDMUgSDh0PAOzo+DQlZbpymqacs5cbF9o0L7WCGXFnscmLP1mA
         zW/tTi1s+b91H1eVF0Jkq4iZhPVYGqRW3UuMjTTWDUcLovykFTF1TeIA9N9qXlFVC3pt
         M8czPZ66bO4cUvrndcEeC7N+J7GcbHDpUC5UotsqGiCoawIQugsql72DWU0mNy43iCsH
         cXvIbnU2aaNnRXdJjydY1W5LNGWiX+lBbTr6FE6sc83xX3SB/MTcFWicaE71xTmvi5c2
         yAnVZqx1oJV5Zf2XMhGDbgEsslVGhdXYkiqmavg+T6yMdY9+sue7FsuCJcMSqm34XGn+
         CD0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500791; x=1798105591;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+8qQLpYZLNp7jc9c1wLdYVGFcivvgj2NePONmoxRYbA=;
        b=y2U/a2cizpWJOyy21xydejkil+LIpxGBq89VHyq+A92q5Su9X6ak+VS3wV3Ft+RTGd
         bFzmVHt+H3F8LJ8aVaBFGUoBDmD/6xo2v12iSJRpeHnpsxj54XimehlL6jZpm8cuNeYA
         9ZjK9vN7GVynr+hMSDbmB6gI7SxNwO+42Rxq6qA6xlaUNP4oud5mBmf30U2Vo1WXTYD5
         j01/HKh71a6Y8fzTwxhwdsWbPUonUXQ5DlDou1IzsPgGqp3W9XZWpgTAzIsBSxj4ewxa
         1S6hIhg7FFjAB8DV7pocR/E2w0TVXDoJFpLGMnYpZ9V/uL81C7gHhMNhDTJMKvCmbyaX
         7w6w==
X-Gm-Message-State: AB4q+uEn3fttSFcFVZJKMAJVCXASz5sYpd/RkMlkluO3BiYCbHH0hKyO
	MVoHePlbZIGmkzZrVj3yQL6Hh7CsTbznSRqStIsCDiHp3ClguzB3U8z63mwgBGtddaxfDw==
X-Gm-Gg: AZFdTZc/fnSqcdzyjs5qwrWbYZuI8vD64ZmM6WhF3l31KYjkg/YgUL1gGE6mcFnTDC5
	qmg9oZ9X+QEZ9fm2Ge66JByC2UW6Uwh37GW1mxXNFdP363Ras7yL2Y8/y0jLUvu7PtBrBuJQjR2
	P8RHq508yZcskb7EEb6FAXBXCN/9ptUUFJXSnPt6vJ5u5OooCdGKXBtNLNRn0uxffWSn7jvVlFH
	6lS9c3n0zhRxwYhsul3y+dFgC9Y6JrtCkRQ+TPmu3lLEiKF/lCyIKRmqJR29EkKZRTQDOESSLrk
	rQECL2v0lVEEnwZpK5FEChY/K3Dp2mPtLsfPfpHjrIeOyyfY5dmOsIaKtBpyLnX35AyDgToB7p1
	TKNCyrS9cTwxyDsdA6051O4wlB7Y7ekj6jqKPsJHuCK9GuL2A4LcfyE1h1MgcW7/7jkqGXzgGxK
	DA3xJinryRIomG/aEL3bXEzPtNkjkqw7Eh7/vz90K9t+xi6jJZHlu6POGmBxxYiF2v+j1YXdV2O
	14l8jrsyVV0FMgiGhi6IuMpaAO6BP7sIOqJYnuaDpM81o9+8/jAISIqL6JcpIVc0FCWi9cYvBBo
	0PG+HvWdMrwJuKSHVnzC9dtT+hxdmA0WoFVCz1/iXE/W/a9zqDTssFOoxY1Mad4nOH44BPhC
X-Received: by 2002:a05:6a20:3c8e:b0:423:e77a:845e with SMTP id adf61e73a8af0-429e8f8ddc2mr1598468637.21.1797500791188;
        Thu, 17 Dec 2026 01:46:31 -0800 (PST)
Received: from yifei-server.wingtecher.com ([166.111.80.238])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da80e873sm5813164a12.2.2026.12.17.01.46.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:46:30 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: linux-ext4@vger.kernel.org
Cc: Theodore Ts'o <tytso@mit.edu>,
	Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	hongao <hongao@uniontech.com>,
	Yifei Chu <yifeichu24@gmail.com>
Subject: [PATCH v2] ext4: fix use-after-free in ext4_seq_es_shrinker_info_show()
Date: Thu, 17 Dec 2026 09:46:25 +0000
Message-Id: <20261217094625.872977-1-yifeichu24@gmail.com>
X-Mailer: git-send-email 2.25.1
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

ext4_seq_es_shrinker_info_show() records a pointer to the inode with the
largest number of extent status objects while walking sbi->s_es_list
under s_es_lock, but dereferences it after dropping the lock.  The inode
can be evicted and freed in the meantime, resulting in a
slab-use-after-free read.

Sample the inode number and extent status counts under s_es_lock and
print only the samples after dropping the lock.  Use the same sampled
all-object count for both choosing the inode and printing it, and clamp
the separately sampled reclaimable count to the all-object count.

Fixes: eb68d0e2fc5a ("ext4: track extent status tree shrinker delay statictics")
Signed-off-by: Yifei Chu <yifeichu24@gmail.com>
---
Changes in v2:
 - add Fixes trailer

Tested on 7.4.0-rc7 with KASAN in QEMU, using a 512 MB image created with
"-O ^has_journal -b 1024".  The reproducer repeatedly allocates and
unlinks files with many extents while eight threads read
/proc/fs/ext4/vda/es_shrinker_info.

Before: KASAN slab-use-after-free in ext4_seq_es_shrinker_info_show().
After: the run completes without a report and the reproducer exits 0.

 fs/ext4/extents_status.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/fs/ext4/extents_status.c b/fs/ext4/extents_status.c
index b7fb8502f..bf856f925 100644
--- a/fs/ext4/extents_status.c
+++ b/fs/ext4/extents_status.c
@@ -1816,6 +1816,10 @@ int ext4_seq_es_shrinker_info_show(struct seq_file *seq, void *v)
 	struct ext4_es_stats *es_stats = &sbi->s_es_stats;
 	struct ext4_inode_info *ei, *max = NULL;
 	unsigned int inode_cnt = 0;
+	unsigned int all_nr;
+	unsigned long long max_ino = 0;
+	unsigned int max_all_nr = 0;
+	unsigned int max_shk_nr = 0;
 
 	if (v != SEQ_START_TOKEN)
 		return 0;
@@ -1824,10 +1828,13 @@ int ext4_seq_es_shrinker_info_show(struct seq_file *seq, void *v)
 	spin_lock(&sbi->s_es_lock);
 	list_for_each_entry(ei, &sbi->s_es_list, i_es_list) {
 		inode_cnt++;
-		if (max && max->i_es_all_nr < ei->i_es_all_nr)
-			max = ei;
-		else if (!max)
+		all_nr = READ_ONCE(ei->i_es_all_nr);
+		if (!max || max_all_nr < all_nr) {
 			max = ei;
+			max_ino = ei->vfs_inode.i_ino;
+			max_all_nr = all_nr;
+			max_shk_nr = min(READ_ONCE(ei->i_es_shk_nr), all_nr);
+		}
 	}
 	spin_unlock(&sbi->s_es_lock);
 
@@ -1847,7 +1854,7 @@ int ext4_seq_es_shrinker_info_show(struct seq_file *seq, void *v)
 		seq_printf(seq,
 		    "maximum:\n  %llu inode (%u objects, %u reclaimable)\n"
 		    "  %llu us max scan time\n",
-		    max->vfs_inode.i_ino, max->i_es_all_nr, max->i_es_shk_nr,
+		    max_ino, max_all_nr, max_shk_nr,
 		    div_u64(es_stats->es_stats_max_scan_time, 1000));
 
 	return 0;
-- 
2.25.1

