Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798826187;
	b=bvxF4eU41ZcbsrvZtr+ABso/OlQGB63EWtc3lJ2PgIUJqaK7waLHzfcjHRVT0WaNWUhv
	 oSyFQN3KFklqUHQGTm2ffp3/J1kXT5+we8jSXY24/yXwnqaHfIoJFiBGs2jacnGnPzyql
	 LG8IKKloCaB2GDBxqCY4bKrzFr2yZX6qjMdtw6SYgt0F7K67k51IZ51/8qAKHuPnxBbVb
	 cJgZeHPeJFu6/jzo4xzjWTKr2okrgRjMIo+zoq5ixFwNlHJ8Z0l1m1D7TtgORsNQR6o9T
	 /Bn+LQpv9j3lRE0onlCdhBD5huSHlOOuITufkipr1KdMzj+g8W5ys+RUs0Mr8jJyiHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798826187;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=yml3G59wmikHRe5TpEhNMXf/869bvRhH4JjIipPvYj8=;
	b=jIBdhMm5Tg5Uc474HswoTYtqLKQl+vSX9h/eEzJilLsvDrq1MMJnzwjemxVjULM870Jg
	 y2/dR13UUc0DpRcoVxQgeNsatjTyB0drvjJ4fFfpqtpfmIXb1eEeIrC84rRiu+zLvzNIS
	 v9vNtxt6YJkk4DZgmmA0TFM4Nudo+JW75A30MDlfwV4KztSBT2UJqSH66ktF+Tj6/7fpR
	 z+CbHPCCoNu7/IWbubVvKd5tc8JxqWy53I517Lp7OqKLCuh3wSu13u8cLcM/91AdXCCNy
	 /YMFIm6j4XjfjMc8A5X27o+H5pg9Rj/LR06rQolYuX4n75kv+GTeBHkYAwPHsJlMlKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Y8jSWmZ1;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAA83606A31F;
	Fri,  1 Jan 2027 17:56:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAA83606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Y8jSWmZ1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ym
	l3G59wmikHRe5TpEhNMXf/869bvRhH4JjIipPvYj8=; b=Y8jSWmZ1WMfoJQXAZ/
	4zlrIcIadvzFHAjExFfrxO9GQbSeX326YICdS1lIKO5zEu/HT+OuMIU1n9HphLwO
	ifZTb/ND75fcTDK2vGe/FdhZPcQWSQpbdyzaCv9IZAaQJngqyrQB3KK9VrzFb+kM
	1jYOE+9fRpx8oFnvtkxwRngQc=
Received: from user-ThinkStation-P920.. (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wDnz5GV6DdrxZIaTQ--.21140S2;
	Sat, 02 Jan 2027 01:55:35 +0800 (CST)
From: Forest Huang <foresthhys@163.com>
To: Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger@dilger.ca>
Cc: Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	linux-ext4@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] ext4: reserve credits for large file feature updates
Date: Sat,  2 Jan 2027 01:55:33 +0800
Message-ID: <20270101175533.2049923-1-foresthhys@163.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <d8f0b4ba-d23b-4bae-880e-76e61e70c74e@linux.dev>
References: <20261224171438.2773401-1-foresthhys@163.com> <d8f0b4ba-d23b-4bae-880e-76e61e70c74e@linux.dev>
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
X-CM-TRANSID:_____wDnz5GV6DdrxZIaTQ--.21140S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAr45Zw1DCry5Gw4DJw1fZwb_yoW5CF43pr
	y5KFnYkw1q9F10gr4v9r4jvFWj9a95Cw47Wr95Gry0qa1DWr1SyF1fKw1YvFyUGrWDWa1a
	vFyUu398WayjyrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07bUBMNUUUUU=
X-CM-SenderInfo: 5iruv25wkk52i6rwjhhfrp/xtbC0BcID2s36Jf-EQAA3N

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
Reviewed-by: Baokun Li <libaokun@linux.alibaba.com>
Signed-off-by: Forest Huang <foresthhys@163.com>
---

Changes in v2:
- Drop the duplicated patch title from the email body.
- Add Reviewed-by tag.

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

