Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392892;
	b=3bwSbXStcOKj+ZP1ctAU2MM/hV9ApGOQmhS22vPsDca04OL1rLRchVQGAg2iYd8MkcIc
	 Pg30s+KEhhT7GT7pMQFUrfPZOnGkqKR9Xp/W5vjWBgO+CGdgzSUU2CVc8Eidy3Qd01vGw
	 knsLzLwUVaxAyZJPsSa3e44cKZEvH1rITdS2QarWCkzqQ02zRJAOhada4BwyToYItFq2y
	 g5ZWZ/sBgBi0rdmpZ4oJ9SUstODZG18BZ1irg3sM0XSXthxQAL+N/ND6TWRfC/teOQ1lA
	 m7+WZ6chbHMVWYj7UoteZqMBfXA48lGWNBekEIlXuR/nPiXez1zr5GtO0kuz6dlJzdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392892;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=6IaIoPYxS2iGE13/ngtrkXa2Nt4/4Nx8I4q/9lGqznw=;
	b=o6FHiRa7bojZSMXi+sLSukFzMy2KbMPJuPl7x+3u06op56/F4KQnU/pA85y2s314dxGt
	 zA2QDymPlI8S6E19gdj8Oo2S6vhAFd6AEAIjgeKW9Rsm+GR+SXeRJnQ+I3bI9uNsAcvnR
	 cS2E6F/oufbzclsnv8RhDley8rdcwL+wPMqv1WY+zofTN3PCivRDPBfSofdP1djhnIO0i
	 aKdY/Kh99wEX2Shfx/BRwC4OxXbei2ghq9AkU+nfxQH18/vMBzhbxxTwDYg+F1TjMeOGB
	 kSuSsEPLACnq099UyMvCtVltJEi2WGkKG6TpOPTLSVUH11HC3O8Ab8XN6cr5Re6YrCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="o/ArYzx9";
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 179D0606A339
	for <linux-ext4@vger.kernel.org>; Fri,  4 Dec 2026 14:01:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 179D0606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=o/ArYzx9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=6I
	aIoPYxS2iGE13/ngtrkXa2Nt4/4Nx8I4q/9lGqznw=; b=o/ArYzx9qIH4KJZJM1
	4DzhxDsASbOZlUwnaNbaHkZi4iYfADufqAaEVEXNNJIaypw0j7c5sXTN0rKBDC4C
	hweg9PSj1gR027xS2VP6zOb12L9+yknq498DBHhIYff83Uv6vglWWj233TMB17FL
	Zwx4we1S09TXg+Iwr7DrVyHJg=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgBXMiqXxxJrk2_7Jw--.21252S2;
	Fri, 04 Dec 2026 22:00:55 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: tytso@mit.edu
Cc: Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	linux-ext4@vger.kernel.org
Subject: [PATCH] ext4: check fsnotify permissions before MOVE_EXT
Date: Fri,  4 Dec 2026 14:00:54 +0000
Message-Id: <20261204140055.832696-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:PigvCgBXMiqXxxJrk2_7Jw--.21252S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tw4rKrWxJF47Jr4UJFyxKrg_yoW8Wr45pr
	90yr1rGFsrX347C3Z29F1IqryfW3yxKr4I9ry2gryUZFy2yrn5tFZFkFyFkF17taykXa4Y
	qw43ur18CayfZFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U_hL5UUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC0Bh3hWsSx5ifZQAA3m

The EXT4_IOC_MOVE_EXT ioctl manipulates file extents directly without
running the permission hooks used by regular reads and writes. Check
read permission on the source and write permission on the donor before
moving extents.

Built and tested on x86-64 QEMU against the base revision.

Fixes: f156524e5d72 ("fsnotify: introduce pre-content permission events")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Additional test information:
HEAD commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
git tree: 194227446ae61b4971eea1b7bed06856fe3cc477
source version: Linux 7.4.0-rc4
compiler: gcc 11.4.0, GNU ld 2.38
A reproducer and positive/control logs are available privately to maintainers.

 fs/ext4/ioctl.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/fs/ext4/ioctl.c b/fs/ext4/ioctl.c
index 83630cd40712c..be272853d1fa7 100644
--- a/fs/ext4/ioctl.c
+++ b/fs/ext4/ioctl.c
@@ -9,6 +9,7 @@
  */
 
 #include <linux/fs.h>
+#include <linux/fsnotify.h>
 #include <linux/capability.h>
 #include <linux/time.h>
 #include <linux/compat.h>
@@ -1687,6 +1688,14 @@ static long __ext4_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
 		if (file_inode(filp)->i_sb != file_inode(fd_file(donor))->i_sb)
 			return -EXDEV;
 
+		/* Extent movement reads the source and overwrites the donor. */
+		err = fsnotify_file_perm(filp, MAY_READ);
+		if (err)
+			return err;
+		err = fsnotify_file_perm(fd_file(donor), MAY_WRITE);
+		if (err)
+			return err;
+
 		err = mnt_want_write_file(filp);
 		if (err)
 			return err;
-- 
2.34.1

