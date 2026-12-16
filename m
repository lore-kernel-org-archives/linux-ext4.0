Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433670;
	b=BtloHQpy9mNpTiZp3rQGbFUjz+d8gAxTnIoUrLk40SsS1ToOArB0wkVToZ6F+YjUB46M
	 vkcvN/DOBKxn4X9zNkGnXbc5CmwCEihnrkne5IYp8AB7QVvvfsKb35X9rH31B8gBTNNZw
	 QyAgxOhG6VWQZS1QI7PYQuWlYTbo0kTtlxDAgdPLEziJbrAkWOmzStpeFvDkfnaO2tFzO
	 BY4CX5lKjDS505hFC0m4npCjhWIz36REzcoPaqXm53uHNP5piU1fN6xHh3ewQIFfhRGqo
	 wuKPNAYMV+LEOBL/A5ZFoFnTpIdha/gzKU2fwhhqxOuMSGoxfrYf868XFIHNKxKNFFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
	b=fJ+RUZE5708XLslWym9BYJdfJ8wAdhyp07tPkeT3IOoIhpbksYAEFoaTQIA1nXSAP+m2
	 WDE05J2hp56buJoDZjIqDCe8CiV+FfelR2U+aUBfbCmytODpUhvDRQCTdMTnZBTKa7ZW+
	 zwjlFZtch1+nkL1tC7Sa8p4twwodaUq6rTxMRTQRdWN6fmwqLFSZgNAmDJG+PfWdp2SXz
	 MiSoX+brrzr7ICbykoxOh8QJIn3QBKCIgu2QsztkoAQ/7jfwcawE0NcFwOJG4Hzp6ktjQ
	 hpa/IzEhWCl0KxnwmjJwKEhZiR12+tLvIM6likMt2wSOJfi0/LzRvugfPfI0CPWVTtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FfTTTxCb;
	arc=none smtp.remote-ip=74.125.229.139
Received: from mail-dl2-f11.google.com (mail-dl2-f11.google.com [74.125.229.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9537360A380C
	for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 15:07:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9537360A380C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FfTTTxCb
Received: by mail-dl2-f11.google.com with SMTP id a92af1059eb24-1b61ec6e4e4so428901c88.0
        for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 07:07:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797433670; x=1798038470; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
        b=FfTTTxCb8wK37GPLfIY/aoPFbBySuho4fuWr5Q35OmnkkYL+BZY1RonrCzjyypB1BG
         R8imAqEGEYPLMr2+qEl907pomfBSTpUV4jW0x+TCDRsRmApCUUm1UnFv4K7ay9SSzneC
         xLiskT+wZkxMoQmEMcjnCVoLsgm71HbqM1rD4XGyFkVwToLxi0ityXDDnwnAdyFODvkq
         BWuWXHEkM87SpXmcYDpb2QxJLNdKe5yvdeUwgP1q4vh4pwHJDB/zXXgfj/EzmwJCiL+b
         IFT6b5oelDEGhb3GR3pSUOSgXKy6NkcEnkfO2zUjivYRGViz53tkmMXupqu5n9Bgrdyp
         ig6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433670; x=1798038470;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
        b=g0Q8/jvK/g0RXWNHhoX1vq9D9HGOo6ADXhKWln7Em+CaYaoo+4uc2hYzBDxbMzyBvP
         vJu4bYAWcDqrj4NZHVjpUkB9ETPhuLxjN800DquSNA1kTcZda3/DvLvoTzHuc8dPzHtA
         cQD3WlqMuLpbNoc9XwP860hiZQT+uFcrQWzGqpVMk0cn+qEs7muFLViFYFDYQsgbImMf
         V7TKR/gtNOzG6Nikxu8ShyqMHVfuup1BvuWtQA92tJON2CLL1As+h/B9ah2VwOxMYlms
         FXMTh0uwv5XAgOHwbYIEeEwx6HyK085MFiAcn4VzHypYvNemeDTmdCbBlDjHOSVfH5EI
         cQow==
X-Forwarded-Encrypted: i=1; AL+hErFNpNbk+6Xdi4llXrPexdQ0N1OMt0SeG6Vi0Z0gSp85muL8sz6IYLz8v/WSyNDkNokluz2Urz+RhM/s@vger.kernel.org
X-Gm-Message-State: AB4q+uEotUQLWQ+wXZyJpmSNXOGam8JbBEfFMxnem6DL3PEBWLv8uCYX
	NxKmvDCCgPzyhJVeE+lX9HHHSKBSznE4KqzWVmnvmXI7J4a+moJ/h6m2
X-Gm-Gg: AZFdTZcIqGTxS1wCMC84qOonevsjlirF7qkW7Vl8+g/lGqBO3s7RjoQ5dolDN7HgBMT
	9BG/8iY61a+Jt9DuC//VnzqYfL3XvEdSEpcibTFlTboNCVSzjO+OknIskIJveaGrUBzLJ2r1ypt
	WTOfSLpRces+fZg6Zo8ltmTwCJoKY+VnT5pqaP03m4o8LdQQ7ic3BNjR3pbqgYwQoNf+IWYmndk
	eOp3o+biQEwEzuaVm13DQxSxpUgDLe8+D8hytZBQeKsUTzcdyUk4qLgA+c3rwcM5u2gNp8KYM2C
	VQmpaelWHKry/aKBbQymfqyMICHLzc4jjsSeab7x9likoiCKXS4+4xI0e986uOyNFYVsTvYfxjw
	zIJ00OO9565z90pr/w7+Uz/B/2VpLZASZQSL+a000Z1R4QHiobAfTNQWoLnseQmLBVpHQ3VTzzu
	b58PNCuAo25oTlZqHTFR0/ia/461IpdxEH8Xy95FbBWMhY5Pz2iUS3Kq2gw2GqGS30bcXgLmZiZ
	rhdxMYpQIWPOE4DflK/uDxsgA+3RZiz5vzbyBWaXTewvgzw1MKozn3NSOQUVQm/Q0uCRsRwZdRN
	EKk1rnQKaevMbm2QHaRbAj45EUvcZDw99lu99BqM3eK+ZAQ3WeNZSB5xHjGqBjYIw/13F3bnTFJ
	Ipbi++DGO/HMaRkNzQs9KvV9mnBvlIGP2OJnRTJE6HPJitEDleCcmf7Q9/SbD
X-Received: by 2002:a05:7300:72cd:b0:36a:1f4f:3e9 with SMTP id 5a478bee46e88-38a542e7b44mr4916948eec.20.1797433669644;
        Wed, 16 Dec 2026 07:07:49 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm273477eec.23.2026.12.16.07.07.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:07:49 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jlayton@kernel.org
Cc: cel@kernel.org,
	alex.aring@gmail.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	neil@brown.name,
	okorniev@redhat.com,
	dai.ngo@oracle.com,
	tom@talpey.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	mjguzik@gmail.com,
	zhaogongyi@bytedance.com,
	hi@tychen.cc,
	linux-fsdevel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v6 07/10] ext2: use inode_set_generation() for EXT2_IOC_SETVERSION
Date: Wed, 16 Dec 2026 15:07:27 +0000
Message-ID: <20261216150730.96063-8-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216150730.96063-1-dennylin0707@gmail.com>
References: <20261216150730.96063-1-dennylin0707@gmail.com>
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

EXT2_IOC_SETVERSION lets the owner of a file change i_generation, which
is part of the key of the delegation bloom filters. Set it with
inode_set_generation(), so that an inode that is blocked from new
delegations after a recall stays blocked under its new generation.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/ext2/ioctl.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ext2/ioctl.c b/fs/ext2/ioctl.c
index f2218455fa47..13011533399e 100644
--- a/fs/ext2/ioctl.c
+++ b/fs/ext2/ioctl.c
@@ -17,6 +17,7 @@
 #include <asm/current.h>
 #include <linux/uaccess.h>
 #include <linux/fileattr.h>
+#include <linux/filelock.h>
 
 int ext2_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 {
@@ -78,7 +79,7 @@ long ext2_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
 
 		inode_lock(inode);
 		inode_set_ctime_current(inode);
-		inode->i_generation = generation;
+		inode_set_generation(inode, generation);
 		inode_unlock(inode);
 
 		mark_inode_dirty(inode);
-- 
2.43.0

