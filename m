Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797250783;
	b=g5QBXTFNJIkdaMWhc4kdF699ifRo7wmoKAIyit/09u4uVyggzPL+PDONCzdA8TbyCUWk
	 icl2vaLF/tk3qustXMk1rkYWGT1ZT0MdUVY9IKyivHomBwr14MX6n1vt+WAk1m+8hDa4L
	 1Jz2t2vG31HaL7WnjJYa4BbSYSSSOHoYFoYsOhLop1DtlXOv/6sPDuKFjCupZ7XtbamK+
	 x3R397KKxCigfX4EvBHLpkg9o4vlU8uCvqquJdv324rvpwBVq+pIU4BtsATZf1DcSYzIY
	 8yXMPVe/lmM2Uo/IU1caPRricAXuF9MJxCkgdOqwJyiiW3/SQAk/vo1pN2eFVJ7a8tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 X-Mailer;
	bh=CPRiaAAZFHaNPwfN0ZxYaYpHSIC74rTGOsOK9Mt+XZg=;
	b=l1oewowTbcQjj/xbSi30r2AQRQvCLkKIQvvF4gpXYbdZVr/T5CshQjp0Yaml7uS+21mq
	 Td79sZaMJlQ9MWIl63dymdjEbUSdESMYc0TNe+jAK4MA0cLXGg7fjoD1zMk7FMK4R95ui
	 78AFQtgAgFpJuOlkNE5SYRQPq28p1cmANsAAGLkqqt6S+/ZEjBoREC+FNvAwKH4F7BtzN
	 toRUmyUOdEE9ay2AODbNPiJL//SIppYEROMrsQwAIVHrDE2nw9oyoZfy/70O+efkF76y9
	 1RSMxCoPygZn+y/8U6Xf6/LqDlclTtETEVfTb9xW23r2YD07dUPzCh25F6TU+v+GsPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OO+EAIFC;
	arc=none smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3F4D606A31D
	for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 12:19:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3F4D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OO+EAIFC
Received: by mail-pj2-f9.google.com with SMTP id d9443c01a7336-2f1ae9cd0a2so23305435ad.1
        for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 04:19:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797250782; x=1797855582; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CPRiaAAZFHaNPwfN0ZxYaYpHSIC74rTGOsOK9Mt+XZg=;
        b=OO+EAIFCpcvPOeqETK2mNhssOeREWYz/LIVuBxqDhYKrug0NGk11TIx/kRLe2NqriZ
         nip8ONoAF2HKFQMhG1c4LFD3W+YRLDW/U4btLEZMNXkro56RHJ8wTxJ83sue1rpIhbXw
         NaBxqywbhRlijCAaJoQNXNc6Iftc/Sv+snV0PQLY+MeuMcWfiUG6qil6H0Pabkre7Kzu
         a6+Jt/jYvKu++y71e482vZ6oYGOv4Pil53H1wH2lFXd7LvfffLAtCww8PdpEz96fcYnm
         zJ/JhJ10PsKHz86BZyu0Z92TPyx39ZhjEYwJNf0/qE8Ceq06+w1+mfO8q1UGUTlc2tt7
         YeHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797250782; x=1797855582;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CPRiaAAZFHaNPwfN0ZxYaYpHSIC74rTGOsOK9Mt+XZg=;
        b=paIUtcEUXHl/18e4RqwojhrgWrYLmbv/0Z5b69hfZ1VjiYzGdmPjjT9zjrXr/Q/dke
         UmfwLePceTPBo888XwI2e63Muuc4dZb+EFxpSiKJHjVEeC+0jYZX+KUFOuutSMEWBenG
         CV+WWn1uFx+yTty/nYETMPin2UeSDss3FQlEkBUS6ZDAZ51+6wi0wC/Dwq1CAtTBOsvV
         wavq03P3XLX9V5EFgvw6DNrOg8/c9U0vfBhWiMnW4uweuFaPRkr/aPnjHXJHa2XFVL12
         DD090yjSvC4BOtSuVfw9Ca61T7hMEa/d3gUoG3ZhQqy7WgLvS5pU2jhG34qVtwTDy/DK
         emPw==
X-Gm-Message-State: AB4q+uEHjUyw+7XG5rr1uewKuL5rcvlkDUAI1s7DK39NLIL+3kQ+CjBQ
	v+QUBSJObEXcNeGUjnlbyBv5e5M2qda16ZN4Wf9jKEvPyOXfigVA9uOE
X-Gm-Gg: AZFdTZcydETi5VR1L4Gw8ZgeG9qCwQTviPAZlQ+BdXH90D4FdLWPFkk6NbfD2aLFGLz
	S4tvMKkeVJ+PQ/vtuxA2MFRKzjMXOY+8zhuUm9eMx/W3iRefGU9W1A7hbXBarIjd9mt6je24HS6
	HbsUN5S+afJZBsqm3N6dhdmOLVRr/r+52VBtHcjxFd1GkkOE6MoOZDs9+b3BIeIAALw1xcdjSxz
	Cqxauexn+U3heEEBr6xfKkanndXPRT1X9cyONgkQZq5DZxvwYg/YNzjweOvdIfpOQpy2YG9IqRu
	jvjY1O1VNtQvPvLp+ZwrkrJNnrbepOPZcBiSLYFwfcIvc1Bkh3eQ4S+tdTG9z6NrpoRiRNF5AZ2
	8T7MSd+2AuZTfRLpctwgsWZRHJJlK9bXlfZS0g5v/B232eRndFDgYWdMcVsIm71zC+J8RYKoDe/
	yuKSerlvKIXQE9NVKgcuUfg8LASUVgH7sD9NFVoRmi2D7IZoLGJKmru+4I7N4lbrfrqF23EOOvB
	b9Hj+snAf0PkP0m15Ych95sn0srwO5sssegw8kMavs7Osui4+4Aedb0B40S9Tcoog1o38V/vk/u
	weCJwacDzPqckoSvhn2DHQ==
X-Received: by 2002:a17:903:4b2b:b0:2e9:8505:5471 with SMTP id d9443c01a7336-2f4a91f5997mr49662175ad.7.1797250781786;
        Mon, 14 Dec 2026 04:19:41 -0800 (PST)
Received: from hhost ([2409:8a55:3160:60f0:9ec:2c0b:294c:c469])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b2d6138csm42438795ad.8.2026.12.14.04.19.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:19:40 -0800 (PST)
Date: Mon, 14 Dec 2026 20:19:01 +0800
From: Xingyuan Mo <hdthky0@gmail.com>
To: Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>
Cc: "open list:EXT4 FILE SYSTEM" <linux-ext4@vger.kernel.org>,
	Xingyuan Mo <hdthky0@gmail.com>, stable@vger.kernel.org
Subject: [PATCH v3] ext4: set DQUOT_NOLIST_DIRTY at mount and remount
Message-ID: <20261214121858.3245940-1-hdthky0@gmail.com>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Mailer: git-send-email 2.43.0

ext4_quota_on() sets or clears the per-superblock DQUOT_NOLIST_DIRTY
flag from s_qf_names[type] before dquot_quota_on() runs, so a Q_QUOTAON
that fails afterwards (-EACCES for a directory, -EBUSY for a type that
is already loaded) still flips the flag. With usrjquota= mounted and
user quota active, root can therefore toggle the flag at will by
alternating Q_QUOTAON(USRQUOTA) and Q_QUOTAON(GRPQUOTA).

The quota core reads that flag without any locking in
dquot_mark_dquot_dirty() and clear_dquot_dirty(). If the flag changes
between a dquot's mark and its clear, which are separated by the
sleeping ext4_journal_start() in ext4_write_dquot(), the clear takes
the bit-only path and leaves the dquot linked on dqi_dirty_list with
DQ_MOD_B clear. dquot_writeback_dquots() then spins forever on it, and
once the dquot drops to refcount 0 and is moved to free_dquots,
dqcache_shrink_scan() frees it while it is still linked. The next
list_add() of any other dquot then reads and writes the freed object.

The flag has to match ext4_is_quota_journalled(), which is what
ext4_mark_dquot_dirty() tests, and that only changes with the quota
options. ext4_check_quota_consistency() does not allow those to change
while any quota is loaded, so the value is stable whenever a dquot can
be dirty. Set it from the options at mount and remount time, next to
where quotas get enabled, and leave ext4_quota_on() alone.

KASAN report:

  BUG: KASAN: slab-use-after-free in __list_add_valid_or_report+0x2f/0x110
  Read of size 8 at addr ffff88801c1dfdf8 by task poc-q1/343

  CPU: 0 UID: 0 PID: 343 Comm: poc-q1 Tainted: G W
  7.4.0-rc4-00571-g9437ee8b6cf6 #1 PREEMPT(lazy)
  Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS
  1.13.0-1ubuntu1.1 04/01/2014
  Call Trace:
   <TASK>
   dump_stack_lvl+0x74/0xb0
   print_report+0xce/0x5f0
   kasan_report+0xd6/0x110
   __asan_load8+0x82/0xb0
   __list_add_valid_or_report+0x2f/0x110
   dquot_mark_dquot_dirty+0x15d/0x1a0
   ext4_mark_dquot_dirty+0x77/0xc0
   dquot_set_dqblk+0x306/0x830
   quota_setquota+0x305/0x390
   do_quotactl+0x750/0xb60
   __x64_sys_quotactl+0x113/0x280
   x64_sys_call+0x183a/0x21d0
   do_syscall_64+0x11a/0x620
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
   </TASK>

Fixes: 91389240a252 ("ext4: Disable dirty list tracking of dquots when journalling quotas")
Cc: stable@vger.kernel.org
Suggested-by: Jan Kara <jack@suse.cz>
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Xingyuan Mo <hdthky0@gmail.com>
---
v3: https://lore.kernel.org/linux-ext4/20261211080303.2732824-1-hdthky0@gmail.com/
- trim the KASAN splat per Jan Kara's review, no code change.

v2: https://lore.kernel.org/linux-ext4/20261203173240.2282734-1-hdthky0@gmail.com/
- Set DQUOT_NOLIST_DIRTY in ext4_fill_super() and ext4_remount() instead of
  ext4_quota_on(), as suggested by Jan Kara, and drop the flag handling from
  ext4_quota_on() entirely so a failing Q_QUOTAON cannot flip it.
- Use ext4_is_quota_journalled(sb) instead of s_qf_names[type] so the order in
  which quota types are enabled cannot leave the flag clear, as pointed out by
  Sashiko. Quota options cannot change while quotas are loaded, so the value
  set at mount and remount stays valid for as long as dquots are live.

 fs/ext4/super.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/fs/ext4/super.c b/fs/ext4/super.c
index 880f664d6c04b..0dd8d0be57229 100644
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -5803,6 +5803,8 @@ static int __ext4_fill_super(struct fs_context *fc, struct super_block *sb)
 		goto failed_mount7;
 #ifdef CONFIG_QUOTA
 	/* Enable quota usage during mount. */
+	if (ext4_is_quota_journalled(sb))
+		sb_dqopt(sb)->flags |= DQUOT_NOLIST_DIRTY;
 	if (ext4_has_feature_quota(sb) && !sb_rdonly(sb)) {
 		err = ext4_enable_quotas(sb);
 		if (err)
@@ -6943,6 +6945,10 @@ static int __ext4_remount(struct fs_context *fc, struct super_block *sb)
 	}
 
 #ifdef CONFIG_QUOTA
+	if (ext4_is_quota_journalled(sb))
+		sb_dqopt(sb)->flags |= DQUOT_NOLIST_DIRTY;
+	else
+		sb_dqopt(sb)->flags &= ~DQUOT_NOLIST_DIRTY;
 	if (enable_quota) {
 		if (sb_any_quota_suspended(sb))
 			dquot_resume(sb, -1);
@@ -7292,13 +7298,6 @@ static int ext4_quota_on(struct super_block *sb, int type, int format_id,
 			ext4_msg(sb, KERN_WARNING,
 				"Quota file not on filesystem root. "
 				"Journaled quota will not work");
-		sb_dqopt(sb)->flags |= DQUOT_NOLIST_DIRTY;
-	} else {
-		/*
-		 * Clear the flag just in case mount options changed since
-		 * last time.
-		 */
-		sb_dqopt(sb)->flags &= ~DQUOT_NOLIST_DIRTY;
 	}
 
 	lockdep_set_quota_inode(path->dentry->d_inode, I_DATA_SEM_QUOTA);
-- 
2.43.0

