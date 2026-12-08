Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796714762;
	b=DVycOoMWIW7O2AYZ/OXubLwUgE3x1owB+w3k4ZIWZnssUQb0E5nX5tdcxPCgtLWu0Y8X
	 bEtxzIHUM8ynUWsOuXF+8IDi+NUTTpE3DNlRmMwhshit1qFyZawGwhwSuoYGIXVEk/Eiq
	 qUAFpbDr0JjxelVzxhcfzQPOJCvF4+8smwPG9R/wjecqpksSY6ycwluBF6uo0HNSVtTqk
	 MZTtjOaUcot9Xl43fF5zba2EgFq2f0Ct3roAnfxVnEFIEUrVQBgyv+yOsgsFAuYts+brG
	 fM0RSB2bq0GlWD1gQl+cQev6SRZE5FnnG92lk5+AFuMVErE55jLmp/OIVS244id/OlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=EILlnbkOwgSTGJVSsLKonGk9BcDnzoiyIgeNNjOUkwI=;
	b=rDgzHOL6ArN2CNLHpNWWgQwGDJjvWyGBs74JnPQwzXys82xL59Atk1rtL6YL5nBbiGEj
	 +ELHlAe61altsHzhjb/oumQvx2YOLynxzGAho1SqpalQrfmiO69QPyLcSYhqmayEtn7jr
	 GxYddZiRE2G74+ye0SogNulYzkQLptFteTdNEGYdVx7Z8E7TIsVTK8HPh25d3UsVbY4bE
	 NMsFVtVpeh9e/eZsoOQy9QA5TJmnUMfLyFQRIO7ilvBUpqLxY8nfY19YvYSIA7FCzeWYc
	 lnmNep1lji9SCeM+5lgW4+YoRn+fxgtzO3+hkc8LVVEoduKmqDg9gVxr/zlCS0e1u2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=NpugNnhg;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 191A2606A31D
	for <linux-ext4@vger.kernel.org>; Tue,  8 Dec 2026 07:26:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 191A2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=NpugNnhg
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f04b676219so26600425ad.0
        for <linux-ext4@vger.kernel.org>; Mon, 07 Dec 2026 23:26:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796714761; x=1797319561; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EILlnbkOwgSTGJVSsLKonGk9BcDnzoiyIgeNNjOUkwI=;
        b=NpugNnhgY0HKH297YF7n8TwqFRtR5Y66hkUuw9mcUKeLNY7aP4d1Zf5JtLyQEwVSQl
         7dfhS7ZkwUD305AezZQboRf5iC8bjt6rEaDx8LRsZccNQhH2aRyEJj7hGifaam8ihwW2
         /VIwkah7eFWfiay2o7isVpOSmV9GNWqAlnFbT1DDehUimQzdUeBt2J4tMUlcd2QQ4tku
         7wuHdiIvsru9KMVcsyWTRBwcmLvP7NxR7CRshnJ4xhekKgioTv/Xkc5HZedpnsel14e4
         dQTOwgfZAjwKfeviTt7q7kF3pNXa1zdSXgQiIqlt2H0zzLsusp5osNVwoanNZ97hbSEk
         dwmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796714761; x=1797319561;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EILlnbkOwgSTGJVSsLKonGk9BcDnzoiyIgeNNjOUkwI=;
        b=FHLl86pOEBEZIRjNtOgQQJBtO2yIduY03HCtAOe2gXCb9KhROdltsARee1QwMXr59v
         6swLL0CvyBu+z+o8r88e/B8RWbWE7/76hEl0TSdCBNQ4fsrk4nflsoSn41IW7J+wC7Fz
         swvIEDQup7doSy4XkjPJsrPCEaH1qnqhIs7/3sQXpTHEntVEpFpfOqiihDWvi8mC7F7a
         Y91vxIpiyucR/t/huQ0QODPa4AjHQH7d0t32X4o6vNxTkT8HiBrsifBX9lWJlwBi9iPa
         cNCSlX7XZEgMPcjx3e7Q+isAvpQrzMjxGXxVArSzUwwjHeD2C/CCkfLzdQ7mxficHyfn
         KswQ==
X-Gm-Message-State: AB4q+uGTslo5K+iwPgww2gA4LyShdk0delxaSwOxj8C/v7fHuAGSvQMR
	zAEevsRpMDOK8j780FiFZUKJOEtAjDWe78G9LjIHTKuMc+jAisSAmBkLttt5xNWLEBGrD/8DBDa
	GtxbKEYM=
X-Gm-Gg: AZFdTZfvZtLWzmZL9me0JbYBQ/C4YylKM9BPUjQ1CV4fZqvIG80ui2eTF/uRaWoVaoT
	G25+qJoYwCtkQa1fB1wpayi4mTcHN9OdU2/N9poMv67VGyyETGfUfXYM+d4OJVh33sRRoE4biKq
	4rdlVJTEq2folxGI3gN8nJqHrmpcMtXnrEr2aUcAtrZpRinLfsVp9P/TEdvl9Q+tdB/dzNRNjFD
	BiErmoyjfSx1Iv30c4eTNXYqmYiLKpG+7z7Y/hV1l4Dx3b6/s7CNz4oM3VmOPv86DAqg0VKLJw8
	0y0fSQt74Z0PW2GJK5UYxMwrhIxQKExa1z5geEXdmUZVpIf9ybpczsjSrJhSaw+2JGYo9iQyipa
	/y+enpQOkmc7kQ61afvyuDJ6hPjvfZPvP0stjImM6p+eaTB1t24OSttFJB+egJUUONjp3M1Nrdl
	GpQYPMqzUVC7qMaP2ycJ+QO7NEud5DT4z5k/OXBS/LPo1oTtVMXAD+GHNerFiY4AtpQH6j+JXqu
	UL7tk7RF2fJykB2gNtAT8AduSRqkRyA9dkojjcyJxGuHcdFuoBKZsXquonmzTYX4cMfAwcXC8mW
	ZsZgzutqjX/57WtDDRGmQR0yL2Bfh5+9J3I=
X-Received: by 2002:a17:902:e547:b0:2f0:3d6d:a089 with SMTP id d9443c01a7336-2f1b9e64444mr128008685ad.1.1796714761211;
        Mon, 07 Dec 2026 23:26:01 -0800 (PST)
Received: from localhost ([116.132.239.227])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b75a2a84sm61511655ad.0.2026.12.07.23.25.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 23:26:00 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	jack@suse.cz,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	harshadshirwadkar@gmail.com
Subject: [PATCH] ext4: account buddy cache as kernel file
Date: Tue,  8 Dec 2026 15:25:45 +0800
Message-Id: <20261208072545.672340-1-sunjunchao@bytedance.com>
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

ext4 stores its multiblock allocator's buddy bitmaps in a per-superblock
internal inode (sbi->s_buddy_cache). This cache is shared across the
filesystem, bounded by two blocks per block group, and consists of clean,
reclaimable folios.

Currently its folios are charged to whichever memcg happens to load a
block group first, inflating that cgroup's memory usage and risking
unnecessary memcg reclaim or -ENOMEM under a tight memory.max limit.

Mark sbi->s_buddy_cache->i_mapping with AS_KERNEL_FILE when creating it
in ext4_mb_init_backend() so its folios are charged to root_mem_cgroup
and accounted in NR_KERNEL_FILE_PAGES.

Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
---
 fs/ext4/mballoc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/ext4/mballoc.c b/fs/ext4/mballoc.c
index 81a4f45906d3..d91c122e587b 100644
--- a/fs/ext4/mballoc.c
+++ b/fs/ext4/mballoc.c
@@ -3526,6 +3526,7 @@ static int ext4_mb_init_backend(struct super_block *sb)
 	sbi->s_buddy_cache->i_ino = EXT4_BAD_INO;
 	EXT4_I(sbi->s_buddy_cache)->i_disksize = 0;
 	ext4_set_inode_mapping_order(sbi->s_buddy_cache);
+	set_bit(AS_KERNEL_FILE, &sbi->s_buddy_cache->i_mapping->flags);
 
 	for (i = 0; i < ngroups; i++) {
 		cond_resched();
-- 
2.39.5

