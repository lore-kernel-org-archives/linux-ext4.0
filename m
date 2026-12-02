Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200907;
	b=oD3GAFoN2St6YagqagpdM8lzs56dT64bX24bQyC6OtsSLruO1pAUH4Gvo/8YZOfbI+E/
	 P1PhlUAEXCsS9xPuOq1dZT85quWwI0iTTLYvEg3fz9sApU768iJCU5vBylROFmGQr7K3w
	 DwtEsCsRtKtzlFGQ04jROLvZlSHvov7T9UW183r28RCfW0Utt81hKG0Z8ACkkk9yP7L0H
	 5ZjSN2rk1r3gcwc+l94teJMXKHUj3chqDvV2KLmWdbbzjpGlq6n4uckuBq6sWuX3KkbM/
	 9sag4rCentTzVe1mp/OHmr8/86x1u4PsHmcagzVdcv1ENHyshDh25nHKrBF5Wh8JQFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=o9d+TGY4OXMxDqXnIF20akWFJwTtftQ8HQaWwMsxUMY=;
	b=tIZ0Br9eiAoZSa23DBnwwraQBNktLQXJDcIU1Svfz9pCoBhqI9V5L+s8GRumM39lWoXs
	 M9bd2DkeT0Ysd7Wi66XACmFK7t43Uz61XhMxo/peVtJTmmF6A8siZb3Rpx9BCSkNN/gRQ
	 LnXX02wsZEyuuzatWfJBHx5bM6u36cYzeUg5Qwb+2zUBZnFyH8HSTLHWBOZ7FJNVyLT2K
	 h1PyeWjBE1tDrYW9SRu/WueBcQhQhrEa4fZpG9Fz8KVI3ApOsFXpL/3kJzHk5jtQj8d54
	 6VFhqHx1ea5gQcfM3LFqeNyAKf7KVP3JquEcnLwKrEDOs6LtBqyEKuUi8uieN6oidyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ZcaWCqXs;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A9F9606A31A
	for <linux-ext4@vger.kernel.org>; Wed,  2 Dec 2026 08:41:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A9F9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ZcaWCqXs
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so1978781a91.0
        for <linux-ext4@vger.kernel.org>; Wed, 02 Dec 2026 00:41:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796200906; x=1796805706; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=o9d+TGY4OXMxDqXnIF20akWFJwTtftQ8HQaWwMsxUMY=;
        b=ZcaWCqXs1SXZWby9LBX1+z927vAVBq3Mnxrqc1vvzuRU98fawo3Nh6IesY8qAl2n0F
         TYMrdfzbG59lshXDy9GnMNZ4R80CCtfJ97aBuJDyxmilEu6u7qzOJiTrPKz9uZeG783E
         kpLm2T9cUiJ67ciVnOZTiThWk0lVSBpqipJG/MiH9Fo8e8+tJkhbmuH0vrXlEi9KdN0Z
         TTlmnxIhUP+YHqTB76An6bxNte5jlIJSTVn/ZgE71uE+FWcpik/P/4IIt6e5pTD9cSVz
         0ZA69jlxJN330Dem+PTBx0Hvlf7Tcpc9ZevL1gYj2hWcY4rIfpMf2+GXJdwYZPhL13tD
         6Waw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200906; x=1796805706;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o9d+TGY4OXMxDqXnIF20akWFJwTtftQ8HQaWwMsxUMY=;
        b=EHPeN8JFZA9+PRo+vrYcQuoazkQ0/t32BGd/T4ApM5l1KiZuIZ3nPeTD64WxnP4WDY
         z2dDRhejqpDKUPblnhu7OKG1JV8uTcLnTRxKsKi4c6RPyTnHisiWRhZ0B+Eg4r8WOpOT
         jarwvfsMsQ6394PCD4ZBQLf4p/vNZ2YH83HMyKUucErv4BYFRt2j+flkuxnRQ56vjvIx
         PxBDf7wL6Rd61bc93LR9gY5F20tH2gFUGs41X73SE8/uDS0rzxgtvTy0iddcBJCOPUk4
         hZoBjSO0t/xLRr0IZkbFy/LVrjkKa7OgzxaGSrgfKtYg5/VyMU+Dgvh7ENHJP73SA+NO
         Hcww==
X-Gm-Message-State: APuU4Z+oaYiCm+40RxfAtCiXrMuha0Yjtr6AsWrxYPJWp/PzfQEEFbUb
	3uVQmNqOiskkwik1+NG9qvDStzfF51ROFQ9Hx+8iHQ/NNZCUyQeGWs0eotJXiJkcXl53xrHeKi2
	cy8/5kLQ=
X-Gm-Gg: AZFdTZdKBPiIsMmmBNCEZeJJtGs6RBobtv9Kzz6cOkCtxa1jW6QyJtAv3c7VR2dObE+
	s5OaUZ3YPdMx9sejNs1lpIse0rbIKUPNngPCi2MLVdGmmfcv1JSYs8LEFtgkRxU+Jyf43HHWr/H
	BDq0dTOvUfM2IsMfo5xc4zItrc5CA7t47ITmiQdiDdsD17ugDmaioK2m/JPo56aH9p54XtzC24O
	JiKMfzfvWhoL6btz7nOIvl5gR5hTqbKHJCVwcjOkZD5hcVnOt9nmj9436hYDbiEL2aUeEMt1Sgi
	lhAzb+jSGW38IeYxRUrhyNHVu47xocQft2du5zlbTVHxHqXkONze9hVbiGlGK4Hyetm2s+2N9or
	GPbTLnKgbvHVn5dT2DM1IRkgk2DWKsEKmAr/a+WV6TIlo8AH5RrapCKM9KJCJg123ojf/ZMI2QO
	qZwORwKmFHETtM7xPi3rgaJtaCVW1TUqa0SAz5t1+qiAD+ojAlgmfo4phnL7l9JrZMoubbi86c0
	Q+Ttteguk0Tex19yyWt3baVTffFmsd6vIRbr4OqmpF/gp2B5T2RFSZ1BkZ8uRSHPcLMl305LwRG
	XwoiMZR+cc+kz5Ry9CrOg0qeACrWN/AmNxx+M3emCashXd6Rj9i70g8z
X-Received: by 2002:a17:90b:5109:b0:39e:6a7e:ee18 with SMTP id 98e67ed59e1d1-3b41c9157acmr39246844a91.36.1796200905655;
        Wed, 02 Dec 2026 00:41:45 -0800 (PST)
Received: from localhost ([116.132.239.131])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b6fe711sm28274071a91.1.2026.12.02.00.41.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:41:45 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	jack@suse.cz,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com
Subject: [PATCH] ext4: submit pending IO before restarting writeback handle
Date: Wed,  2 Dec 2026 16:41:38 +0800
Message-Id: <20261202084138.3973158-1-sunjunchao@bytedance.com>
X-Mailer: git-send-email 2.39.5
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

In data=journal mode, mpage_prepare_extent_to_map() can deadlock with
jbd2 commit when restarting the handle while holding an unsubmitted bio:

  Writeback worker            jbd2 commit thread
  ----------------            ------------------
  mpage_submit_folio()
    set folio writeback
    queue bio in io_bio
  mpage_journal_page_buffers()
    redirty folio
  ext4_journal_ensure_credits()
    jbd2__journal_restart()
      wait for commit ------> ext4_journalled_submit_inode_data_buffers()
                                folio_wait_writeback()
  <---------------------------    (blocked on unsubmitted bio)

Submitting the pending bio alone is not enough. With data_err=abort, a
failed bio does not call folio_end_writeback() immediately; it defers
completion until the last reference to mpd->io_submit.io_end is dropped.
Since ext4_do_writepages() holds that reference until
mpage_prepare_extent_to_map() returns, keeping the same io_end across a
handle restart can still deadlock.

Fix this by using ext4_journal_ensure_credits_fn() with a callback that
submits any pending bio, drops the current reference to the old io_end,
and replaces it with a new one before restarting the handle. This only
runs when a restart is actually needed, so normal bio merging is
unaffected.

This deadlock was caught by syzbot; with this patch applied, the
reproducer no longer hangs.

Fixes: 3f079114bf52 ("ext4: Convert data=journal writeback to use ext4_writepages()")
Reported-by: syzbot+2cc28770f99213896a7c@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=2cc28770f99213896a7c
Cc: stable@vger.kernel.org
Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
---
 fs/ext4/inode.c | 27 +++++++++++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index e3129353d4ed..998ff0eaba50 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -2712,6 +2712,20 @@ static int mpage_journal_page_buffers(handle_t *handle,
 	return ext4_journal_folio_buffers(handle, folio, len);
 }
 
+static int mpage_io_restart_fn(struct mpage_da_data *mpd)
+{
+	ext4_io_end_t *new_io_end;
+
+	ext4_io_submit(&mpd->io_submit);
+	new_io_end = ext4_init_io_end(mpd->inode, GFP_KERNEL);
+	if (!new_io_end)
+		return -ENOMEM;
+
+	ext4_put_io_end_defer(mpd->io_submit.io_end);
+	mpd->io_submit.io_end = new_io_end;
+	return 0;
+}
+
 /*
  * mpage_prepare_extent_to_map - find & lock contiguous range of dirty pages
  * 				 needing mapping, submit mapped pages
@@ -2785,8 +2799,17 @@ static int mpage_prepare_extent_to_map(struct mpage_da_data *mpd)
 				goto out;
 
 			if (handle) {
-				err = ext4_journal_ensure_credits(handle, bpp,
-								  0);
+				/*
+				 * Restarting the handle may wait for a commit,
+				 * which can wait for writeback of folios in our
+				 * pending bio or deferred io_end completion.
+				 * Submit pending bios and rotate io_end before
+				 * restarting so writeback can complete.
+				 */
+				err = ext4_journal_ensure_credits_fn(handle,
+								     bpp, bpp,
+								     0,
+								     mpage_io_restart_fn(mpd));
 				if (err < 0)
 					goto out;
 			}
-- 
