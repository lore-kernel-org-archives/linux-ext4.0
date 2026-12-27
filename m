Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798359314;
	b=ChYjadKIqveKZTR8HbsMjvpAgskL0LmFCbYy02Yla9p+eKpnAknUn2SPOF2xm+6qpCqS
	 qiVDtuQW/5nyZavf8InntIedyDLYuQtwQLIHlsA9p/Bms6uf2XHe72zpY/5YUA47Usj82
	 yH4qXbi9o9HS3D72XZqikzyyqPVZYoGcWxH1bLKXNFKroJdX2LpZ+UGZLgJyMR0LglTrM
	 /odMyJxEF644vsvuo3pEaz6BmvY8PEhW4XY3yMbvbUsMfWd9j6r4w9Rx5A+W+XCVi1zdn
	 v6sGGHgjIH0obE9n7UxyPAmq3i7IVO8f0g2css/FghLskghu1Yvx/dsrwL41pY8L1ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798359314;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=VG7CNnP9q6tBPT1APCX4XcAqXY+WUAz/W574vsfBjdM=;
	b=UpVFNEzRmcfrzWWXCKjJtQC9zRsPx9LYlXOSJIQTMEz5zCYkQUSIp4b66omYUgdBoTTi
	 pePODwwSJMkmfjcwmX+nsd5L8itX8MvjCoQsDXZtUgpbuK5LqoEQ/AF4ooa1CrsftaN7d
	 MpaEoNmNdCpp00xo6Yqc8P7MfsOE1Bevh3FSNe15e59+9KTmspqWp1QmXXgGKtHRFwH2+
	 BficSkbOw9IMdzoL9PtFH+E9/Tb52b4blnD6oUZVCE9wAw3SwDtlQ9dAgIbAYuT0d2tpP
	 p/iFtTO2amczVgGNiOF1PhCZvO5+tz+MF10BwzEBPsNpgQmQtsG9n97CDQCMqEPSsgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=oYIsaJ5K;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0363606A31A;
	Sun, 27 Dec 2026 08:15:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0363606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=oYIsaJ5K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=VG
	7CNnP9q6tBPT1APCX4XcAqXY+WUAz/W574vsfBjdM=; b=oYIsaJ5KEo7ulv2tGj
	8tz0+bdCzDzSYHdZM9t4j8jeLZNLvsRyy2QUn5mUJ8EykEw5rsQcoAZNhQzUe1Of
	XyefJbANJ1QcQarOSV4K9hyzLIQ2/QGmKRR+NtiPX+6W+P1X5gY1pNEEfkGv1vAH
	LVZnypMt3RwJmRnvUasdidu6I=
Received: from shaos.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgDHZiXzyDBrVFSPOQ--.47934S2;
	Sun, 27 Dec 2026 16:14:43 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: tytso@mit.edu
Cc: adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	jack@suse.cz,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	linux-ext4@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ext4: validate htree root info before probing
Date: Sun, 27 Dec 2026 08:14:43 +0000
Message-Id: <20261227081443.3016490-1-shawnq1@163.com>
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
X-CM-TRANSID:PigvCgDHZiXzyDBrVFSPOQ--.47934S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uF13Zr1xWw48AF15Gw1rZwb_yoW8JFy7pF
	9xKF18ArWxursF9w4agw47Ar4Y93y7ur17GrnxGw1jvry2qryfWasF9r10vFy5tFWfCr48
	tFs8K34UZrZ8JrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j-2-5UUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC0BRWZGswyPTrfgAA3E

dx_probe() uses root->info.info_length to locate the dx_entry
array without first checking the root header. A short length can make
entry updates overlap and overwrite the htree root fields during a split.

Validate the reserved field and exact root-info length before calculating
the entries pointer. Keep the existing ERR_BAD_DX_DIR result so lookup and
readdir can fall back, and so insertion retains its existing linear
fallback when metadata checksums are disabled.

Fixes: ac27a0ec112a ("[PATCH] ext4: initial copy of files from ext3")
Cc: stable@vger.kernel.org

Tested: build of fs/ext4/namei.o.
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
 fs/ext4/namei.c |    8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/ext4/namei.c b/fs/ext4/namei.c
index f4f73fa242811..f2cfcf118d563 100644
--- a/fs/ext4/namei.c
+++ b/fs/ext4/namei.c
@@ -693,6 +693,14 @@ dx_probe(struct ext4_filename *fname, struct inode *dir,
 		goto fail;
 	}
 
+	if (root->info.reserved_zero ||
+	    root->info.info_length != sizeof(root->info)) {
+		ext4_warning_inode(dir,
+				   "dx root: invalid info length %u or reserved field",
+				   root->info.info_length);
+		goto fail;
+	}
+
 	entries = (struct dx_entry *)(((char *)&root->info) +
 				      root->info.info_length);
 

