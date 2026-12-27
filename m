Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798365956;
	b=IssT0qFiV4h4jZiDwpUoVlTfTMZ5XPbtAHLGJZxxzfYx2AMoDDYterQbcSblZavjh+OB
	 gzwGKuXDgRRRhHZ9/7K34qNSAInFIs3VRral6wcXUaWjmoR19MGG9St1lEOTrm8lqoOdR
	 DNfpJkhgTUnQWHoEv5ShxuZ91nBrbivH32lyORdbnRmVos2H0yuPwilXk4rsMVJ4lGcrv
	 UwSdHAjZOqwdPZrzC98pq241iyJjZnidDvRhMCHEtJSurxlGXB9J2H1zG4KfGhMBVBZ2e
	 1M5HzWLu6ktbR3WskAFFQsIZqSjAIOeT1gfFSyUxs4NLp/RzQyDUtlCRRzZjYI1xFRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798365956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cWBS3EvWxYc3DtiAj0Z+Ye+dL78DQi8STwYnGOHjkBI=;
	b=s0POOat1AsmQRX5mnv0DMta1HMqeCp9bPruaVhxVPv9rpfs8wjDpljC9L+dTjwy0sTd9
	 BJqMliwzxwLoSRyFsYP7V0QZPnG2bA75AmNVhCulfEjICm/Qua+ilUjibSL0xgVbFYoug
	 Uwq8FtGvFwyz1U4lNuYJTutJ0u9/Sk/aUJmUzjbQviVD6ki/Qc/FGvQtOZ2g8JJ/wbqrM
	 mVWV5CK1CN/0tnhLXk+JowV5v6YaVnYqh7g0wcA2jMz6gBxT/J7jGPPXjlYziOnX8UGyR
	 7r/apkh8oOQ7Egp6nJFqd5DqmP1inOGaXtuNLyBFGGzUb74ZGIu93gCI1KP96rOLQ2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jqahXCn4;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55273606A323
	for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 10:05:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55273606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jqahXCn4
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8f22973cad1so2103343b3a.2
        for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 02:05:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1798365956; x=1798970756; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cWBS3EvWxYc3DtiAj0Z+Ye+dL78DQi8STwYnGOHjkBI=;
        b=jqahXCn4Bk2ztlG+wwhssd/b7AoT671+O/QLye00R0mX1iUMuO22mb2mNzYkyoq6dl
         m8spNPwWVIWSty1IGS5AVBGFzDvXUD1YCVYd4in+s/FsLnh7yP0Y8aQG7rdBIxa2zmqY
         NIONwf4poOcxuN6GbEt6+Kfvthx8KynvFpPFpR1PrWl7P7pUFb/8j+9ckSLoMGovw6oy
         g8T8Kz+fACzwetMadz+uzVHvUt8DnjuxFxCvZVeFVy9zCWvD+6QYn3T1HeKvvcPIpi78
         wVZecKkZd7W7VvsOr0LBHtsx6d62xtUNfZPxuTJeF/6sEsvcmH0Py7Q23jVljMwuHVV0
         ghOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798365956; x=1798970756;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cWBS3EvWxYc3DtiAj0Z+Ye+dL78DQi8STwYnGOHjkBI=;
        b=ZbZAM+NQ6qacgDGWXGRMXvv80dqoVYSIBjqUMJX/PhbhyBAgxyKgfqYXoxG5cC5SSR
         GOyN+S5Z5M8WQJdaukPNUAF2Zihn7AVQIZbVfaKf3hksPBg+Rd2G0b7I9HZhINAu25/L
         KRRXmNFQhi0XSp7B50o9vUlT5iTJ49cFszdzLw7+z6yTYebE8Qzyjy4hyu2Q7xNDaKTc
         qy0YJzUJuPiYTDcAZc4kScX/9YQoh9CvnF/P6+PF/UokgQ7oVsDxY40irtd8iZ1jaDSG
         DFxGruRhikzGmVJj8V3XLKrOtG3Z2SyEFv/vU+iUK1RgekCnyZ371u5PtgVsXW3lYhKH
         Bjug==
X-Gm-Message-State: AB4q+uES/0aW8xLPcuGi4kcjCXcfqzGkGhWGGERQi3i0ZYa6fKZMEV+A
	R/ohAi1Iia6L+sgv17Rqu+kONQRLAbhklf4SV3LSLxUk9mrRhplthzvj6NG3CzFRdSETDvW/gcT
	9OE4SpOU=
X-Gm-Gg: AZFdTZc1fZnG+L8Y2Ey6X6g6SrOSV2salF0nVxFkIxekOASme8gmpuYotTsEDCYkR71
	oXHKVG/MfFP/wmJVl1tfVzpMM5IWLA10LiOL+s/AIws5MmyTWEyPUwJCOEjBRABqwIgD3TMbGYN
	JJnEHDI120VOEdwXN5UwKZrSUnqXxlOPcL+TLZqrmvdSN1t1/+iXN2qqr5V1arXCaQs0l1OakfP
	Z09zLbmTqIs1/PtcM5NlvC71dSl5rUiTwum2YIkGHtIGXgq2tIcnlGp9l6xeXy52/9m58jV8JyG
	M4pKAARa01qYDf+iYbMN6gt1dc9GVqp968ajfjjbAPk9+Z5ptZ+sNcOUL/ASGEtUbSDQ9Y18wLH
	htatvCFlioxii0jAnvjU8P5koKADyZh13mOP+VBbRsuBsjojsm3tsTbf9aPNMJ1nxob430Q6upt
	4aL12M/vbUXpHEokYmeEyS/cUa0u1TLyeykTDg4wESCOyxK8aQq+zQx+51HlK3UicT0ANDibeMD
	R/EfsYGJ07k4kcZrIJG8CSP3MCzIBInBpTUKNdJld9cZZP1bW2yfg+/AjdbX3m72tMTL1pWwlbn
	nHUJanSPyAKSCG/9RkV4+bg9lNtFK9skT8coEJZ0PY+r/mgw6S9qFudA8uGXN22guzSWoESiiqW
	ADdZinko5qPuQLyo=
X-Received: by 2002:a05:6a00:27a1:b0:8f2:4aa7:fc1a with SMTP id d2e1a72fcca58-8f274dc1d0bmr14238702b3a.41.1798365955771;
        Sun, 27 Dec 2026 02:05:55 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbafsm17802871b3a.53.2026.12.27.02.05.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:05:55 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	jack@suse.cz,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com
Subject: [RFC PATCH v2 11/12] ext4: declare the credits of rename
Date: Sun, 27 Dec 2026 03:03:21 -0700
Message-ID: <20261227100543.692846-12-adilger@dilger.ca>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227100543.692846-1-adilger@dilger.ca>
References: <20261227100543.692846-1-adilger@dilger.ca>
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

Start the rename and RENAME_EXCHANGE handles with declared credits.
A rename removes the old entry, adds the new one, updates ".." of a
directory moved to another parent, and puts a replaced inode on the
orphan list.  The whiteout inode of RENAME_WHITEOUT is declared by
__ext4_new_inode(), once even if the rename is retried after ENOSPC.
RENAME_EXCHANGE rewrites both entries in place.

Credits requested and blocks dirtied, measured as for chown, with the
files created in an earlier transaction:

  handle                 before   after   dirtied
  ------                 ------   -----   -------
  rename                     69      28         3
  rename to another dir      69      28         4
  rename over a file         69      29         4
  RENAME_EXCHANGE            81       6         3
    across directories       81       8         6

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 fs/ext4/namei.c | 55 +++++++++++++++++++++++++++++++++----------------
 1 file changed, 37 insertions(+), 18 deletions(-)

diff --git a/fs/ext4/namei.c b/fs/ext4/namei.c
index ed70238583..3d307252b7 100644
--- a/fs/ext4/namei.c
+++ b/fs/ext4/namei.c
@@ -3654,23 +3654,20 @@ static void ext4_update_dir_count(handle_t *handle, struct ext4_renament *ent)
 
 static struct inode *ext4_whiteout_for_rename(const struct mnt_idmap *idmap,
 					      struct ext4_renament *ent,
-					      int credits, handle_t **h)
+					      handle_t **h,
+					      struct ext4_tcred *tc)
 {
 	struct inode *wh;
 	handle_t *handle;
 	int retries = 0;
 
-	/*
-	 * for inode block, sb block, group summaries,
-	 * and inode bitmap
-	 */
-	credits += (EXT4_MAXQUOTAS_TRANS_BLOCKS(ent->dir->i_sb) +
-		    EXT4_XATTR_TRANS_BLOCKS + 4);
+	/* __ext4_new_inode() declares the whiteout inode, once */
+	tc->etc_new_key = ent->dentry;
 retry:
-	wh = ext4_new_inode_start_handle(idmap, ent->dir,
-					 S_IFCHR | WHITEOUT_MODE,
-					 &ent->dentry->d_name, 0, NULL,
-					 EXT4_HT_DIR, credits);
+	wh = ext4_new_inode_start_handle_tc(idmap, ent->dir,
+					    S_IFCHR | WHITEOUT_MODE,
+					    &ent->dentry->d_name,
+					    EXT4_HT_DIR, tc);
 
 	handle = ext4_journal_current_handle();
 	if (IS_ERR(wh)) {
@@ -3713,7 +3710,7 @@ static int ext4_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 	int force_reread;
 	int retval;
 	struct inode *whiteout = NULL;
-	int credits;
+	struct ext4_tcred tc;
 	u8 old_file_type;
 
 	if (new.inode && new.inode->i_nlink == 0) {
@@ -3776,16 +3773,26 @@ static int ext4_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 	if (new.inode && !test_opt(new.dir->i_sb, NO_AUTO_DA_ALLOC))
 		ext4_alloc_da_blocks(old.inode);
 
-	credits = (2 * EXT4_DATA_TRANS_BLOCKS(old.dir->i_sb) +
-		   EXT4_INDEX_EXTRA_TRANS_BLOCKS + 2);
+	ext4_tcred_init(&tc, old.dir->i_sb);
+	ext4_tcred_dir_del(&tc, NULL, old.dir);
+	ext4_tcred_dir_add(&tc, NULL, new.dir);
+	ext4_tcred_inode(&tc, NULL, old.inode);
+	/* ".." of a directory moved to another parent */
+	if (S_ISDIR(old.inode->i_mode))
+		ext4_tcred_map(&tc, NULL, old.inode, 0, 0, 1);
+	if (new.inode)
+		ext4_tcred_orphan(&tc, NULL, new.inode);
 	if (!(flags & RENAME_WHITEOUT)) {
-		handle = ext4_journal_start(old.dir, EXT4_HT_DIR, credits);
+		handle = ext4_journal_start(old.dir, EXT4_HT_DIR,
+					    ext4_tcred_total(&tc));
+		ext4_tcred_fini(&tc);
 		if (IS_ERR(handle)) {
 			retval = PTR_ERR(handle);
 			goto release_bh;
 		}
 	} else {
-		whiteout = ext4_whiteout_for_rename(idmap, &old, credits, &handle);
+		whiteout = ext4_whiteout_for_rename(idmap, &old, &handle, &tc);
+		ext4_tcred_fini(&tc);
 		if (IS_ERR(whiteout)) {
 			retval = PTR_ERR(whiteout);
 			goto release_bh;
@@ -3963,6 +3970,7 @@ static int ext4_cross_rename(struct inode *old_dir, struct dentry *old_dentry,
 		.dentry = new_dentry,
 		.inode = d_inode(new_dentry),
 	};
+	struct ext4_tcred tc;
 	u8 new_file_type;
 	int retval;
 
@@ -4007,9 +4015,20 @@ static int ext4_cross_rename(struct inode *old_dir, struct dentry *old_dentry,
 	if (!new.bh || le32_to_cpu(new.de->inode) != new.inode->i_ino)
 		goto end_rename;
 
+	/* both entries are rewritten in place */
+	ext4_tcred_init(&tc, old.dir->i_sb);
+	ext4_tcred_dir_del(&tc, NULL, old.dir);
+	ext4_tcred_dir_del(&tc, NULL, new.dir);
+	ext4_tcred_inode(&tc, NULL, old.inode);
+	ext4_tcred_inode(&tc, NULL, new.inode);
+	/* ".." of a directory moved to another parent */
+	if (S_ISDIR(old.inode->i_mode))
+		ext4_tcred_map(&tc, NULL, old.inode, 0, 0, 1);
+	if (S_ISDIR(new.inode->i_mode))
+		ext4_tcred_map(&tc, NULL, new.inode, 0, 0, 1);
 	handle = ext4_journal_start(old.dir, EXT4_HT_DIR,
-		(2 * EXT4_DATA_TRANS_BLOCKS(old.dir->i_sb) +
-		 2 * EXT4_INDEX_EXTRA_TRANS_BLOCKS + 2));
+				    ext4_tcred_total(&tc));
+	ext4_tcred_fini(&tc);
 	if (IS_ERR(handle)) {
 		retval = PTR_ERR(handle);
 		handle = NULL;
-- 
2.43.0

