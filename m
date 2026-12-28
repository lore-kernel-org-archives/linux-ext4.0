Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441539;
	b=uc0PHe/MzJsy3EMwOKUCc8kcAwzQhm4WrssQ3tS8s6v0WUwCKYAFd1HKDp+BZh4/h0jW
	 ryJR63GzLVxUVa1q9dbot4RIN/d9VStZ3geMDG/yvqIddsij9s0G/9tLEHANLg168EJFI
	 SK1QASMBci8/zG/vpZnsVlxciLrYRiqwO2LmJInap1nLABCcIiLfy72hzOne9Tvf5hiWb
	 oYjz3rZSFVYXjnO1FUIm+bHBYhqYcOvQ1kqatGN7RQVZFyJ8uGuqkStOTlV6wZLGHAfdu
	 7PdTvVFKNVaFm8quldUKtIBZkIxpH5XiisHF4u1x8nhU3450jemV3qNCLd+wDDR2b3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FJCapfvB+CTn3q7if6GnAI2NNbus23KZEs09H0PvuPI=;
	b=QZlr3JU6WRn4/oZfldWR3DWk+AWnYIeQStZRPW9SbHI63+D0Lp3S6MAh44mg294/9CDX
	 Q/CVuKc27Icm+K6/T0hCoRxBtCpvsI+kbYYxGQnVyuvHPiOF4PRhVw7tSRWK+45nypIfA
	 5gzr6BgxiRvxe8mP2HOET+jYyHuOv2+jDy1RUTJor7So0rMJwW6WwfCgu7bkSzOf1OAQV
	 vwkO86977nxZJ8X3bbml6oYGDDqXsqmT9LZcmLlWW8FmY55LSK14QBejVy7g0hGtG8eWi
	 LpL1NEXZV+H1cRvmmrj20YtWPFaYEL3bnYN1pNRceFmJu1K3QNbkFVQw6uFXLIy8a7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mjDvyrKe;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D4AC606A682
	for <linux-ext4@vger.kernel.org>; Mon, 28 Dec 2026 07:05:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D4AC606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mjDvyrKe
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3bb73499772so3199341a91.0
        for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 23:05:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798441537; x=1799046337; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FJCapfvB+CTn3q7if6GnAI2NNbus23KZEs09H0PvuPI=;
        b=mjDvyrKeTV0sjf5ZrWiVDIlXSlgtz9rk+Dw4h94oG79sM1/cFp5atjx/I8jEgjXrfB
         ctVYWsiCywf6Pth4u0f2kpKC2s3x//Nl42WIOqskktjane3mN1xik9QLp7tc4lAWIxds
         sODRZbvYVfraxEJMFhqIK+fdbCjEaWLQrzHp8nfzLWn2Rao12/XlXtZ+H7BudlIm930E
         a6jPYdgSBCHUJ1Bie4pyD7cnFSVnyLMT6JF9FRwT+XhVHA8SzsMzwSiIIUulZzR6I673
         IK8Q2XmzsfNKpttIZU87wU83sPZ6GTnXyjGKR1135Gij5IqWnWVO1AJhfKSQFna0zVnF
         RUmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798441537; x=1799046337;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FJCapfvB+CTn3q7if6GnAI2NNbus23KZEs09H0PvuPI=;
        b=u0heGEjbsF/VW4XlU7U0Ete0rdu0dBv6ZywqhAezP7LDzfqt2Bq9Qtm7SUFjfunsEa
         y4EexaQl3k7/dpcTufVcvle7B9Qk0TOcmdP4XwllG4ukwRcl69smu8GVhPxj7fwNHHk2
         7tYttB5C1JhFu/hYN8hh4YiQuyiNHj2AdriUo56RiVdUXN8RVCBHiS4Lqn412kyoeSYt
         di6iJdZ44rJV0++eRd14OBIbE0JL54CZUB2cwIvDYylpwR6ChZHw3YBDcraHqPX2+wOY
         zEtoVv9XDcSHlueLI0moOneuscTTXuOxpbG/aknwIuJOJUjckcfradDtLteE5IcbuLbt
         RydA==
X-Forwarded-Encrypted: i=1; AL+hErE/51h2wulDEW6GZiGVY6Izp23mI8bU4E+ltdyCHI2ZWxy9Ht9kU/xgTF2tOapJpyieGBvOtHcU+UfU@vger.kernel.org
X-Gm-Message-State: AB4q+uF8S5S5XfcdayUGAbXffPmKDTZsh3exco1UParFWx9Sho2QR2ey
	jxDZHxqtGYnyaSQMzZsomAC/0/4Xzg96efJMPpiBU6ZS0MrHslbKnPr8RqDlpsO/
X-Gm-Gg: AZFdTZfdzhkU4/xMvQlBU+vke4p2SgrYAdhZtMgrJ6Kzaqrw3nCMlQ9UV3iW209gsYQ
	8+hKImMfRZc5pb8A1iCCO43CGbzamJmNo566pgPSiVswVK7Ln3gZ8p55l/KMfYo4b9Tdp7ojckt
	L/CbifsWLxdWLd2OMH0Wp6GKZ20Zfr3miHTmRu/mSZLtuKoSpJdOA/a90FAVfhV9Fkg2LCs2OK4
	PBzq2+FStvUr8sqhUmdpd8u6Hi9/mLeYs8owa9bHQxsqblA/EihnU0xClCE4cysOjmeBvZmzPGv
	fM+63G8nb5Ef4gHP0zu0sOthu56C8+DzHPSlRfZpGIj97CydKWS7HYkLW+sFMg2i0iB7CKHuv5H
	SBZl40Hit+E5WtkCNoiT5tvVoc1cGEV4CQlqKVNxQfhM9DQecn6xVO+7WBzrZx8ztvoAQsfq3ZA
	oWazGjvHa5912eS+XZgObpb7001ABsLYtsBHS1CsG5it8vUsdkfNQ1yQB91AEkUjbaRLjRrlC2D
	60V/Z4ai2X9VLcfmeChHrddy+Zut7DKOccTJdBbx+zhg+B6mF4vG3f8pMXHfbK1s63XukxlS6c8
	+cCKSuo2/aco90kwR33E+Vm/CzZw8KqUItsunplq8EeOkgLMvW7rwYBlHw==
X-Received: by 2002:a17:90a:a115:b0:3b9:b6a7:5e93 with SMTP id 98e67ed59e1d1-3bbbb8e34a0mr11266195a91.59.1798441537506;
        Sun, 27 Dec 2026 23:05:37 -0800 (PST)
Received: from tmp.d9fsUt57dl ([221.194.165.155])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm40860706a91.5.2026.12.27.23.05.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:05:37 -0800 (PST)
From: Diangang Li <diangangli@gmail.com>
To: tytso@mit.edu,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	adilger.kernel@dilger.ca
Cc: dlemoal@kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Diangang Li <lidiangang@bytedance.com>
Subject: [PATCH v2 2/2] ext4: use wakeup_flusher_threads_bdi() in ext4_nonda_switch()
Date: Mon, 28 Dec 2026 15:05:09 +0800
Message-Id: <20261228070509.2988045-3-diangangli@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261228070509.2988045-1-diangangli@gmail.com>
References: <20261228070509.2988045-1-diangangli@gmail.com>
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

From: Diangang Li <lidiangang@bytedance.com>

On nearly full ext4 filesystems, buffered writers can block for minutes
(300s to >3000s) in ext4_nonda_switch() while holding inode->i_rwsem,
which also blocks unlink() on the same file:

  INFO: task Executor task l:4184830 blocked for more than 327 seconds.
  Call Trace:
   <TASK>
   __schedule+0x9f9/0x10e0
   schedule+0x51/0xd0
   wb_wait_for_completion+0x52/0x80
   __writeback_inodes_sb_nr+0xa1/0xc0
   try_to_writeback_inodes_sb+0x4d/0x70
   ext4_nonda_switch+0x7b/0x80 [ext4]
   ext4_da_write_begin+0x6f/0x2f0 [ext4]
   generic_perform_write+0xfe/0x1d0
   ext4_buffered_write_iter+0x73/0xf0 [ext4]
   ext4_file_write_iter+0x6e/0x6a0 [ext4]
   new_sync_write+0x119/0x1a0
   vfs_write+0x181/0x260
   ksys_write+0x59/0xd0
   </TASK>

  INFO: task Thread-2:96674 blocked for more than 327 seconds.
  Call Trace:
   <TASK>
   __schedule+0x9f9/0x10e0
   schedule+0x51/0xd0
   rwsem_down_write_slowpath+0x293/0x520
   vfs_unlink+0x48/0x280
   do_unlinkat+0x22e/0x2d0
   __x64_sys_unlink+0x1f/0x30
   </TASK>

Commit c8afb44682fc ("ext4: flush delalloc blocks when space is low")
originally added writeback_inodes_sb_if_idle() to kick async writeback
when free space got low.  Later commit 3c4d716538f3
("writeback: queue work on stack in writeback_inodes_sb") and
commit 6e6938b6d313 ("writeback: introduce .tagged_writepages for the
WB_SYNC_NONE sync stage") made writeback_inodes_sb() wait synchronously
with tagged_writepages=1.

With tagged_writepages=1, writeback_sb_inodes() sets write_chunk to
LONG_MAX, so flushing a single large dirty file on a nearly full disk
can keep writepages() busy for minutes before waking waiters.  Since
commit 71d4f7d03214 ("ext4: remove metadata reservation checks") already
dropped per-extent metadata over-reservation, and ext4_nonda_switch()
still switches callers to non-delalloc mode below the watermark, there
is no need to wait synchronously here.

Switch ext4_nonda_switch() to wakeup_flusher_threads_bdi() so it only
kicks async writeback without blocking writers or taking s_umount.

Fixes: 3c4d716538f3 ("writeback: queue work on stack in writeback_inodes_sb")
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Diangang Li <lidiangang@bytedance.com>
---
 fs/ext4/inode.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index e15b4b001e57..f3e0ecadec87 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -3323,7 +3323,7 @@ int ext4_nonda_switch(struct super_block *sb)
 	 * Start pushing delalloc when 1/2 of free blocks are dirty.
 	 */
 	if (dirty_clusters && (free_clusters < 2 * dirty_clusters))
-		try_to_writeback_inodes_sb(sb, WB_REASON_FS_FREE_SPACE);
+		wakeup_flusher_threads_bdi(sb->s_bdi, WB_REASON_FS_FREE_SPACE);
 
 	if (2 * free_clusters < 3 * dirty_clusters ||
 	    free_clusters < (dirty_clusters + EXT4_FREECLUSTERS_WATERMARK)) {
-- 
2.39.5


