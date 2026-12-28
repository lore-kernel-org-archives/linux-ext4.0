Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441529;
	b=18bjKcqEZ9DpiHRX6u24IRYSr7wWzkl4Fo4PqkyYJP22S226qUapeJABpbVdMzBSTZpQ
	 DWtgEbpd2C2EpA0mlujhn6CYz30j+oekrinZiSOw9seQ5MLo4TxDHhvJTS1ZYwcN680ac
	 cZ8avhsZRnpi/N1Buim5y6PCncpczOlzCo9FoZmI541RMcUBMQIxvKLPu0kHuhkNyQPBm
	 0pHPKlDKbJ9bHhjFKSrfGfp4CvTlaEMyfaBdNGFRBHkDF+KgN+OWjJGmGtu9yJ+Y9pSb3
	 yIa57miMcYqykuVyBL7SWa/0pk3KND3t4+bT2z5necbkST84UT8mOe3fV5j8b4esv3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ht+CNdQe/GtIOY18r0M+hoKj8UB1gmos0DLXWfc3i60=;
	b=znBkbzVn9RzCjpwoa6HFdrFijKMBosDQJ0CB5NDbV65KNf/qUscUO+U0wZjZdh7dnx2e
	 oAGHYzQNUs4YDkuU3s/VMyS8u4Q+oDGUWO/5A3f0x2MxjRo+3aUVkwwvf8yEeoc6OzDJg
	 wIDX1XN005hN10QeSYkSUKItN/dWAJixMhcOSvh87W34NpPAt9OBPCWovDxO+E4uzwPip
	 Z0K5OoOpIDjWzi0b4J6egRJTxfhRV4NNdhGLGlw3g1c753dHB96G+VjztLw2jN+jdV8Qs
	 3cEvmD9vFP7GLBQRnWxnQMoNKEVdZqJFeh00WEQJWVN7gjkW4dA+JejUD04ZEXx1NpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J0aWcdgU;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99F99606A697
	for <linux-ext4@vger.kernel.org>; Mon, 28 Dec 2026 07:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99F99606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J0aWcdgU
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8f2ca837d99so350644b3a.3
        for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 23:05:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798441528; x=1799046328; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ht+CNdQe/GtIOY18r0M+hoKj8UB1gmos0DLXWfc3i60=;
        b=J0aWcdgUnp/CVItSxsYzIsqAyIFfXXc2grHmxsbA6F9fBaN70JWCicHe4SBcO7YJo8
         UID1NEAk6rqPcMqZKbIQuORLt6WdEDGzTc5kTUlJIcGflGbdFVzwKJ0UHAMp1X3Lpryf
         ZFmc+l94xzTCGHsyx/smGZibU01/POf8KWRDWqe3iFP5uD4bkEmK45oE9jwxhaNk3x6r
         XODgx5e/UJrfZWchVYFKRYY+rNVBBFdaSkskjEMADxdcpKJGyQY00bZ113ASOD5iGeKd
         PjtXysF5BG7QaaiHH6aqNytCaQPAaxR8gw1nT0xSbJaU60Jhx0OiE8k8w7VdJvpg/ZmG
         2spQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798441528; x=1799046328;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ht+CNdQe/GtIOY18r0M+hoKj8UB1gmos0DLXWfc3i60=;
        b=Js7hS+o5B15CMwSh18FnDXoc2g5tS8V2CGQzSQzu5KCGKHgfpgSpVmorO2h9NuDVfk
         4DFoFmmOy2ypz5tI8BRaKiFNadk/ICBoMpYONRZAVB7Ir98jNqesm+YavlBMPpFrQOxC
         TXUf5AC/Tu7WDEimaP19FkVx3os+rmrhkRIxeWQpJ8pRAW72pKKeMWmLGNI6saU/5WgD
         AHwa0TqqprryLbd4qovQ5d4c1OFHGyNKXVp2TN57Tj5uSbHEzUrL3Vjvouno4pwHRSMb
         vZ2nDshvr54HY8ZMXcSPiIogAuJ1gLqnoEAOIQ+Pr760tHMOrS25/mRWkT7/95hBNxFq
         zI6Q==
X-Forwarded-Encrypted: i=1; AL+hErHjG6lzaZVUmJ7btzgGOmxGFVmPupaBSrxXvjGXIUF37/LvI9399yplbjR4xGn121YTQUBJzhcFa59z@vger.kernel.org
X-Gm-Message-State: AB4q+uFEzpm1/5TetyfLML63oYwkvpnUarj8qm4YXn+e9w4PZjM90iU7
	BxRUazeMKplztntm/FCSfuIVTFzOCk06cutfMparghLH5Szk63ZJdMrz5EftwCPs
X-Gm-Gg: AZFdTZetE/WegDAKviobewMthIjj5qCRSd40Kf6sYGyPTtwFTk9iGaKYBjR4Df37r1A
	yJe85K4aKrySiqchWrC6BvwlZkHbpSLE7dxDY1rbDNDHNa8YMmaB+Hcoh8SLrkoKF3qXplsJTDm
	a29cp1Y1vsa2/8Qita7WSZAjEDrj40y2OM/GgIP41W2i8h0jJZxEHmVHv1ws60jmwCIxarDwify
	THIKlbO017KzSVM5bZYYF7JDK7DGQxseAYvjTiZ5FqzCxOES+k6SP5yplAzfxz/1qfRTROfKg6T
	VQvePmIeFV4XmRt9qS1/gBVOqbvh0aoBBdMWUxaMblZnGX9nFBpNH7w2FVRq6vUPMnVwGJdtbm8
	WfBynIdLLldOzNLZlHO2d38Nw0Wt8NY99Cg9OzjbaimaRtOlHMhF7oQBt5uC1H3k6iwaGhRaO3f
	C7RcyEyOKFu5vE3XyJVFr6pbuzDqGpRBo0EaXplC6LtRYsfVobcYWvY0bcWsZkBxTOqlTqo2wrS
	dMhM/IFqdgDS7AaX2akZdNZb2rTTZJGRxLZoZX51wxE9nQXmvSCXhDlUmZXyCYbcsUl/9Mh0yFg
	Y7mT1QYApq3wl7x2sXgUHQsWCpUEmgg95i5PfFsoQ7V4X3Rn7jTgda0u
X-Received: by 2002:a05:6a00:4386:b0:8f2:42b5:6a40 with SMTP id d2e1a72fcca58-8f274d78cd8mr15036806b3a.22.1798441527906;
        Sun, 27 Dec 2026 23:05:27 -0800 (PST)
Received: from tmp.wYsmGWlk34 ([121.30.148.183])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628b576sm19759230b3a.44.2026.12.27.23.05.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:05:27 -0800 (PST)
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
Subject: [PATCH v2 1/2] writeback: export wakeup_flusher_threads_bdi()
Date: Mon, 28 Dec 2026 15:05:08 +0800
Message-Id: <20261228070509.2988045-2-diangangli@gmail.com>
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

Commit 611f5f2bdc22 ("fs: change wakeup_flusher_threads_bdi() to a static
function") made wakeup_flusher_threads_bdi() static because it had no
callers outside fs/fs-writeback.c.

Ext4 now needs to kick asynchronous writeback on its backing_dev_info
from ext4_nonda_switch() without waiting on try_to_writeback_inodes_sb().
Make wakeup_flusher_threads_bdi() non-static again, restore its
declaration in include/linux/writeback.h, and export it with
EXPORT_SYMBOL_GPL().

Signed-off-by: Diangang Li <lidiangang@bytedance.com>
---
 fs/fs-writeback.c         | 5 +++--
 include/linux/writeback.h | 2 ++
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/fs/fs-writeback.c b/fs/fs-writeback.c
index e94a4f894343..6056320a1383 100644
--- a/fs/fs-writeback.c
+++ b/fs/fs-writeback.c
@@ -2658,13 +2658,14 @@ static void __wakeup_flusher_threads_bdi(struct backing_dev_info *bdi,
 		wb_start_writeback(wb, reason);
 }
 
-static void wakeup_flusher_threads_bdi(struct backing_dev_info *bdi,
-				       enum wb_reason reason)
+void wakeup_flusher_threads_bdi(struct backing_dev_info *bdi,
+				enum wb_reason reason)
 {
 	rcu_read_lock();
 	__wakeup_flusher_threads_bdi(bdi, reason);
 	rcu_read_unlock();
 }
+EXPORT_SYMBOL_GPL(wakeup_flusher_threads_bdi);
 
 /**
  * filemap_dontcache_kick_writeback - kick flusher for IOCB_DONTCACHE writes
diff --git a/include/linux/writeback.h b/include/linux/writeback.h
index 9e3788a01a47..72671e5459c9 100644
--- a/include/linux/writeback.h
+++ b/include/linux/writeback.h
@@ -184,6 +184,8 @@ void writeback_inodes_sb_nr(struct super_block *, unsigned long nr,
 void try_to_writeback_inodes_sb(struct super_block *sb, enum wb_reason reason);
 void sync_inodes_sb(struct super_block *);
 void wakeup_flusher_threads(enum wb_reason reason);
+void wakeup_flusher_threads_bdi(struct backing_dev_info *bdi,
+				enum wb_reason reason);
 void inode_wait_for_writeback(struct inode *inode);
 int writeback_inode(struct inode *inode);
 void inode_io_list_del(struct inode *inode);
-- 
2.39.5


