Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798132517;
	b=KN8qUkTLXmkmSXNJvnJc0WqSZ132XMi8V6y2LmnwyMdRHnQCkcT5QMWCEh9cevHJ0sB3
	 uEjR/iN+dZetsFZsGVLZFt/zN2dKAuRfrYqwot7I2y/eBqZoWUXcisVhNti89AZ/okP2N
	 dD/zwDXUbgTjT3h46xg9YKZZWYRPZbWCY5Z0h0pkt7UQ2TsbUu7vImk9oHd98eFAH+4tz
	 HoCjTtSQKjZm2N7Y/Cq5TMLHkwVc7djpWMq/Gg49lv1nyd5oJsp0m3PN8IGwRzr+AUZFH
	 YYF9wHrZdS7DEhZo597EHmiIMkyhe1bl5HJwXYa9pXMLBZEWsH16FJUiDX/8SzGzxiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798132517;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=J800jD/8sjWL8suQUzu3JYzaVCrw+giGR+bOcyERui4=;
	b=i1rCUtGMPe/S/aO6UdFmgrTFOhtbgPfITtm22R2xMRYByqt3b1ESh4q0FijtUjuAnwpn
	 QsZgieC4eHGG0PF22XMRVS8YwcIkI+lteKEi5N4sGyVHwuKxOyxPEQQrLyUegp0r7ez92
	 tdD+b9q7JIcY2ZXJQshvxqTvrf6HajrdDEER2NDfQ4LjmpMCpAyqtajTOqzNWVTzPQdW9
	 oxMYqGTMjqqSTvJxaNli+uW3RL7KyhbWaE3VMghF9Vvcxz9eG6NxHW787ciK2ft8rBoCc
	 KI9Q+u5/Tne9wFn6bBnxSz99uLRih3cslUEDWw+75QA6+i8Q/lQ8dLQ9FuOMAvxq56g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Um9ml41w;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A94F606A31A;
	Thu, 24 Dec 2026 17:15:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A94F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Um9ml41w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=J8
	00jD/8sjWL8suQUzu3JYzaVCrw+giGR+bOcyERui4=; b=Um9ml41wpHfwsmnJZW
	s3M/FZ8Xy+2uVCNliluP/DAxYbmsCJxYjfeieowmkuM7omnfEXgzdz240DWN2tpk
	j47HruAN9x4uSB2ZxtwWp+y9R+Hzu93Y8iXmVoC03/Ccn+kw56iEhor3k3DBGvLY
	91emSsvSa0cs4gVYwRI6L2mGs=
Received: from user-ThinkStation-P920.. (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3P7r_Ui1rCE8PQw--.57721S2;
	Fri, 25 Dec 2026 01:14:40 +0800 (CST)
From: Forest Huang <foresthhys@163.com>
To: Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>
Cc: Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	linux-ext4@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ext4: reserve credits for large file feature updates
Date: Fri, 25 Dec 2026 01:14:38 +0800
Message-ID: <20261224171438.2773401-1-foresthhys@163.com>
X-Mailer: git-send-email 2.45.2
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
X-CM-TRANSID:_____wD3P7r_Ui1rCE8PQw--.57721S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAr45Zw1DCry5Gw4DJw1fZwb_yoW5AFWfpr
	y5CFnYkw1q9F1vgr4v9r4jvFWjva93Cw47Gr95Gry0qa1DWr1IyF1rKr1YvFWUGrWDWw4a
	qFWUu3s8W3yjyrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07bU9N3UUUUU=
X-CM-SenderInfo: 5iruv25wkk52i6rwjhhfrp/xtbCzwD6AmstUwBtuQAA32

ext4: reserve credits for large file feature updates

When ext4 persists an inode with i_disksize above 2 GiB on a
filesystem without the LARGE_FILE feature, ext4_do_update_inode() also
updates the superblock to set that feature.  Thus, dirtying the inode
can modify two metadata buffers: the inode table block and the
superblock.

Two callers reserve only one journal credit for
ext4_mark_inode_dirty(). If neither buffer has already been modified
in the transaction, journaling the inode consumes the only credit and
journaling the superblock then fails with -ENOSPC.
ext4_handle_dirty_metadata() treats this as a journal error, which can
abort the journal and shut down the filesystem.

Reserve two credits in the delayed write end and punch-hole i_disksize
update paths.  Both can persist an inode whose size crosses the
LARGE_FILE threshold.  Two credits cover the inode table and
superblock buffers and match the requirement of ext4_dirty_inode().
The additional credit only reserves transaction capacity; it does not
cause another buffer to be dirtied.

Fixes: 011278485ecc ("ext4: fix races of writeback with punch hole and zero range")
Fixes: 3f60efd65412 ("ext4: zero post-EOF partial block before appending write")
Cc: stable@vger.kernel.org
Signed-off-by: Forest Huang <foresthhys@163.com>
---

Environment:
- Base commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24.
- Kernel: Linux 7.4.0-rc7, x86-64, KASAN-enabled VM build.
- Compiler: GCC 14.2.0, Ubuntu LLD 19.1.1.

Testing:
- Unpatched: An unprivileged punch reached ext4_do_update_inode() with
  one journal credit, triggering JBD2 WARNINGs and ext4 errors.
- Patched: The punch completed and the filesystem remained writable,
  with no JBD2 or ext4 diagnostic.
- Patched: A delayed-write reproducer persisted an inode above 2 GiB
  through ext4_da_do_write_end(); pwrite completed and the filesystem
  remained writable, with no JBD2, ext4, or KASAN diagnostic.

Reproducer and logs:
https://gist.github.com/ForestHYS/bc785b057b88403073ab5910d4029589

The patch was prepared with assistance from AI.

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 07a62d8569d3..445b8ebfe6c3 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -3504,7 +3504,7 @@ static int ext4_da_do_write_end(struct address_space *mapping,
 	if (!disksize_changed)
 		return copied;
 
-	handle = ext4_journal_start(inode, EXT4_HT_INODE, 1);
+	handle = ext4_journal_start(inode, EXT4_HT_INODE, 2);
 	if (IS_ERR(handle))
 		return PTR_ERR(handle);
 	ext4_mark_inode_dirty(handle, inode);
@@ -5248,7 +5248,7 @@ int ext4_update_disksize_before_punch(struct inode *inode, loff_t offset,
 	if (EXT4_I(inode)->i_disksize >= size)
 		return 0;
 
-	handle = ext4_journal_start(inode, EXT4_HT_MISC, 1);
+	handle = ext4_journal_start(inode, EXT4_HT_MISC, 2);
 	if (IS_ERR(handle))
 		return PTR_ERR(handle);
 	ext4_update_i_disksize(inode, size);

