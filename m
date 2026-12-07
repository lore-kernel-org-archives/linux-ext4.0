Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652857;
	b=ndfMxYUQgjq+EF5T7PaNSOXw0iUaGd+ip/5flUIgfFrz5lTInfRx2ZfVOWx/Rh7da5eE
	 10H97HGADzj5hOuhOUl1lu4+Pbca1oVPyb7/q8hDhW3CWtBSAfuU4TOpol6wuW5AxTV2N
	 cooDYnvzBSdCR3yk3Kt5kIVYJCpKPglgaUwECu81B8uDT2orKI2/XqyoFskpswbKGjdp3
	 GOvhgoPf81Clv/fMwwwGImcQtDn3++nevIIZsjJVU+mJ70Y9RvYzd0SF3K/y4lpY+BZ4m
	 taAYjSVkQJU/KvwCj7fKiw8ERn24fNEnQSy9/oyrO2lzyoKLbX2ivyGQUBf9SOYFwOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DQ/N0wEUzX/lebLB1bNGuGBPxPe2JVoC9RUD8qGjG7Y=;
	b=q1HcETt8pbFHrjoJA4ILQjK4IVKXlgY65kxmEFiYUG4jvj0WpMvqeYddqXaKFzoxVeWG
	 hjaaRUdufArqyglaYtxxId7n3+7XKPcb15NyDb0WCdDVPgk2rrVZFD0j8GmzI8vvx63G8
	 5Ia5xxLRLTuTirutmQFeOGBYc/8gePMjH68lKyyZ7auG6JmOoGvDGLwPSi8FRZ0iI8I08
	 2wfv69IFM+Ky8XROu97gcnHmg/M+RcfzI3utTczyCD9+uacz9pmo+rqXqArBcVy7sGKTL
	 BE1PugBgHO2jfy53he/Rgr8kXqQ5MZYoEpe4uVxwnicNY3fcGIxwbi0CrzD//CjLqDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ypdQza6g;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54AD7606A324
	for <linux-ext4@vger.kernel.org>; Mon,  7 Dec 2026 14:14:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54AD7606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ypdQza6g
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f045b921caso23143865ad.3
        for <linux-ext4@vger.kernel.org>; Mon, 07 Dec 2026 06:14:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796652856; x=1797257656; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DQ/N0wEUzX/lebLB1bNGuGBPxPe2JVoC9RUD8qGjG7Y=;
        b=ypdQza6gRTW9Otu1BxCMQj71E5uz7x5IY3pSTKQGZ4hTTL0jOovSQmkoKtgMd5sXct
         D6ujGApjxitRiVh94bw5dvrYKy3DaFeQOtYkvBoW5H2r4WatItAWt4Mm6+iktmnPWj+B
         avS40PPG0PjmUZeFQ4w86lz6Fn/xpHpyi4nzTQjuu2EIlh4i+CrGwqV+/xkz1DNf3LA1
         sduXn6AEN2GNix7E8iifA+rosQVl7Dw5XOYAcdcbmg6oudqfb+N3P6rXtnVzCB6UT4Je
         uCpjTrSkDQgMDN7oL4Wx180fU1Z1nvRSD+sjFswjue1uV9CHq2M/2lJ7RFPck1svtPj1
         sT5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652856; x=1797257656;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DQ/N0wEUzX/lebLB1bNGuGBPxPe2JVoC9RUD8qGjG7Y=;
        b=OcDfRiT/iLoXkBPRqvEEk2WB8Aih0Y125P4qWmVbujDQ+ex1EsKOa3R4H2ZlheTP3k
         HrfWJ6eRseHCivqhCuMVGdXF539bGvQup8rPzSBYcxYDN0ElcRj5sZTmWUhD4GGO2wqI
         hWApSeVpn6t2wbWoiwQcal43nCssXWQu18A4f924tnMAEQ7HIpuvea5MZypvnUm4uf0Z
         JdxEF5xMTU1rpNt1YuqlO1JMYIXWYaLCxGlN7QsH7BBlRXCHuLCHyY/itkKtfc1N7Ei2
         Xr5BJ0pvIfy5UkEWLGlOpUofPihYEC8wsZH7OyRs+RSsj7TJHxLevvj9WnnsFzBpMMyd
         aOzw==
X-Forwarded-Encrypted: i=1; AL+hErFEpEDBzWHtACu0AXijfKN5jy+iykSQZxX4o52vm8mnn2NZt9TICJB/PAEzw/82fmK/tQfzzR1U4upy@vger.kernel.org
X-Gm-Message-State: AB4q+uGCT5pN0QHwOFd3GWvDcQMzim4h2tBttXgcPLuP7GLYQdl9pEFF
	46cGYFugcIqPhazqxUdT8bURFS+BnWfP7eEcICcPUMcuce9UNPk6g2Jk
X-Gm-Gg: AZFdTZdM1ADuXGgxTHMPlLgGt3g93ImX2djE+JNxMEU+TcSvT/E8lznCl+513xsY3HU
	lfGdDlsK7Oo3jrMKUaAhP7ddWMasSBpJUxoS5LEGXnDqjpuH9bvPMu6m6GdXGj67PlS3qz/+xFf
	acsBGDgJSO/+ilVgVW3LF9cjPh9AGDqF7XD/g1M+xiiaL1d1cda2N2Vt3erY94Ztypo1/mcWZAS
	pxas4E8nOJFdTiW5DcaWVZ9oaUMWhLjQkz7Sxeg6i9QdHmNclcSJN69IPzOs3py3cnZIZaonS5O
	fTQgm8u0Lkf/Yi34e+gQ9iWwxDuli/v0dyuVQyX6kbzu0EM/dSwTt420BYYH5UAhpZLJgV+zdX0
	2hjZu/JcMXtVOWCXYOiESgH77fA3bb/9d1tYQMAuSwKRx2zMZT1s9m8hfiNigZ2cAd8aGvbcpoT
	PvIqs0CB2fD8YEtAJvtD8aR1C9CugJUtdHGNvQDJtQH1qDy6OF6BMJyDOmMUr/3vEK/iAxemtH3
	U8+EU4MNfuS4EqAsmZO6h3I33p9FWNFFZd8bx7rM5Ogm1vK+IFDV/V+ZwtI4eU0VZtC9juXhkoy
	LbUh6EsqVLLc+jYstmDtxv1eTBZ4YQaWSYz4xjKpyr/Nt/SnwXb26NWl
X-Received: by 2002:a17:902:f543:b0:2e5:4604:c375 with SMTP id d9443c01a7336-2f1ba1c9df0mr97793175ad.48.1796652856537;
        Mon, 07 Dec 2026 06:14:16 -0800 (PST)
Received: from tmp.slrk3D6hjd ([110.180.128.73])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7960dc9sm52888305ad.58.2026.12.07.06.14.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:14:16 -0800 (PST)
From: Diangang Li <diangangli@gmail.com>
To: viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	tytso@mit.edu
Cc: linux-fsdevel@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	Diangang Li <lidiangang@bytedance.com>
Subject: [PATCH 2/2] ext4: use wakeup_flusher_threads_bdi() in ext4_nonda_switch()
Date: Mon,  7 Dec 2026 22:12:50 +0800
Message-Id: <20261207141250.120253-3-diangangli@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261207141250.120253-1-diangangli@gmail.com>
References: <20261207141250.120253-1-diangangli@gmail.com>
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
Signed-off-by: Diangang Li <lidiangang@bytedance.com>
---
 fs/ext4/inode.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 07a62d8569d3..76822cb159b9 100644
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


