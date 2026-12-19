Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797650071;
	b=VZ7CE5/NvArfjw57xs8/tNseiixde7XZq0/qArCIqM2ErLwjKHziPY9Wl0WBQbpc35yR
	 EBz4HXfMy8fzeBRoYcm+sHw/zQdd/cMNvh+JaOB2OMNANbndFmXIXd0U75JbduJxP1sHM
	 E7lV89iKc4LCYLfRawOnKotFzUpol7bal8e9B6RVdRVhtCVkkFNDZEEP4mMLLCTswCENJ
	 8MdTIagHyYCSn4gj4HjVK6caOhIp0XlDPxjjFquGbiqVaZgdmusBLC74EBGxSmWp5iVlB
	 prSPDGS12Eg0uAPMnlj9ABGt5BUYk1iyJLIgGTR9CFn7+AG1sjW4C/vNpc5q65+tqoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797650071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VZeniQJ8d6aHe0i2CZp/hU9gJOkkoxVxoA/jBm4Tyjs=;
	b=rphYhnIt8zjJsLe45GL9b+sJaW4sIOpjiM9QrohVGOhiMXzLd5aSuBIhxkR4cl9751gy
	 8EQSfF4eaERAb0MCqzDRFADvvR8xY7AOopf0GcAXQrHROENLxX2hGJPN6YInLUFpNuFH2
	 iNtutQdxlBdaBDQTtukaakBSaFRuE1Yk/G1/ObefU1FIHqFTw45ktzFdEL/hRZrtZYrpA
	 sZa0hlGEX0AN/WgXRmRIEskFjyz3pnpCn1rvpYKIlteJHa3OM9kmWdp+8nXiFb/fqPJQP
	 m7nkLbiPr7ls+2KhJWsB7ViW8jZAK2s5mIrxZBkuyUvMEW3lrOCIopdx2NDg2Cu+8qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="j/KX75qp";
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A231606A32F
	for <linux-ext4@vger.kernel.org>; Sat, 19 Dec 2026 03:14:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A231606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j/KX75qp
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386ab9ab619so4465440eec.1
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 19:14:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797650071; x=1798254871; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VZeniQJ8d6aHe0i2CZp/hU9gJOkkoxVxoA/jBm4Tyjs=;
        b=j/KX75qpYuIyUhNyx+0GUEBIisFMaV0dUWELk6Di4ZpdHyaaT31OnmnCdfvR8Br76W
         05fEOtr6kAvOXzSHnn9yXP+iFaBFB4Wl9Fh8GsLlIhgCljyKpl5BbFtuLIrg/eR9C1xC
         2l1RHGDRuFp3B+hdvbs6RKSuZL5imekLZgYQzlCS97W/gRxaL5ATbB1JVcCNmOvnXjhG
         /tHe9U8lecoEQj7NgjYm8ZTUi05HvtIxzRyclhdedq8NGLdejPZFS5/wfKqLTaWlB7Ch
         ItBLe3aBCwT/7jN4aZMNmlYiRcmWXSgu1UNKv+INxocDeNAqLmNC9r6+TzFT7WFtjGjr
         wmGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797650071; x=1798254871;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VZeniQJ8d6aHe0i2CZp/hU9gJOkkoxVxoA/jBm4Tyjs=;
        b=v7BR8pmicpApAGzDG+BamJ9rQnYCCcaIYQ7aM1KUfs0PI/8f8TatLoO64nFsL7ufBJ
         9CjPE0gveG1UenvWLXvU+CJfMePPji21NSLknaRTn96tN7anfed/7M6eftwD7M2EcKuE
         uK4I57qma1sguyzXjLirShZ5gj5nbI0Nr4TSJHPb6BU+qji38vVhBYAQn50zY/1vXNah
         2DV/mUsnc+1RcxbpiDEKtPWGxBQFwhvWce3lywq9hErQjP09DJh0PDDcfVjalWClj9Fq
         6MUP4bCXpOLompgsojrwFrM4uI4HA5/SFbAr/FxE5pWYsaQ/bAFSAhHCaX3W33/NWoRh
         eWeQ==
X-Forwarded-Encrypted: i=1; AL+hErGIqgsioKfyqslZE4x1g0YMMRVkCCrU9sdBRwk+EdHZDWGwXVpj5OI5EoAJYIRcrEngyGgeZtBqnOiT@vger.kernel.org
X-Gm-Message-State: AB4q+uHFOtwDw5nnIiW9M7/kMGMlGomS0LNbOx4c9y2NWs05QjmCbAYw
	l/ximut80HT9np+FnK4UXcVQsYNOWMy6zQaSS3q9fsE//kPBGWIpHAxe
X-Gm-Gg: AZFdTZdRfC5cTuOc/kQ2pA74UnLXnLsXf6KMsCWi4tghkjzqphEGgwobr2Nrgfdpr0A
	JALnRnY7LUQh6CgiR1tSv8eiEZQRonGW6bzQvnUl1C5LfzTXT9fi4ceVsTFSGGk3ZauQe916hNT
	57d2Hfk0eOdkvHnQOk5iXDJ47FZTzXi6Zw13B71/5dn3OU2GOfG0hvR8iQIInmuIMeawwvURCtf
	NO63aQWbc/fUouEmBCTg8eVDNFWdrbTzBduR/keZZL5XSHUJtytU5c1iKNy4rxLTuuuf0FiQIHR
	VZY4ig70L1ipViHipa/hsTVRmw7t46iixIDZQlKZXuexNax1EVi+i7WejyZ8S5K9+eV/KPOhYdZ
	cnY1RZSO+dHvy1hlT3+eCd5hS+9OehZLVDQk6FPMuch96kHkEnkA9Lm11icWtHXrIHe+m6hbpkN
	j0zruhf64TRI0Ukoi7mPgAA3LQSVpYjo9jY3lvRF5ThIubYZoH9LTtGLzFLF30i2uTh2ayAFBTH
	I23ypw3s90ZchGe2f10XBg1lM1wTE+s6A5khdhObh4tG/WkoUf9Wad4wox3T35BRs4mLU2blCWL
	rZ91V3wHcFoFaVkGryEQd1svq+kYHEPwupYePp8lZl4DuS/fDCVmVBDplaynYXLGbDGEwJeGmLc
	4Wh4qy7Z4VhCaC5a5VvFypXTT144=
X-Received: by 2002:a05:7300:5381:b0:387:4ec4:82ab with SMTP id 5a478bee46e88-38a9cd890d3mr503661eec.3.1797650070486;
        Fri, 18 Dec 2026 19:14:30 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fe9dfesm1507554eec.2.2026.12.18.19.14.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 19:14:29 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>
Cc: Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	linux-ext4@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ext4: sync pending zeroed EOF block before extending direct I/O
Date: Sat, 19 Dec 2026 11:14:19 +0800
Message-Id: <20261219031419.24008-1-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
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

In the iomap buffered I/O path, zeroing an unaligned EOF partial block
(e.g., during truncate or fallocate) sets
EXT4_STATE_DISKSIZE_GROW_PENDING so that ext4_update_inode_size() and
ext4_update_i_disksize() defer advancing i_disksize until the zeroed
EOF block has been written back.  Operations that create or shift
written extents past i_disksize (such as collapse_range and
insert_range) must therefore flush and wait for the pending zeroed EOF
block first via ext4_iomap_sync_zeroed_eof().

Extending direct I/O in ext4_dio_write_iter() currently misses this
synchronization.  iomap_dio_rw() only writes back and waits on the DIO
range [offset, end), so a pending zeroed EOF block outside that range
is not awaited (even if writeback asynchronously submits it via
ext4_iomap_wb_submit_zeroed_eof()).  The direct I/O mapping path in
ext4_iomap_alloc() may allocate initialized extents beyond EOF, or
ext4_dio_write_end_io() may convert unwritten extents to written.  If
the pending EOF bio has not yet completed, ext4_handle_inode_extension()
sees EXT4_STATE_DISKSIZE_GROW_PENDING set, leaves i_disksize unchanged,
and still removes the inode from the orphan list.

After a journal commit and crash recovery, the inode has an initialized
extent beyond i_size (reported by e2fsck as an i_size mismatch), and a
subsequent extending truncate exposes those bytes instead of zeros.  For
O_DIRECT|O_SYNC writes, the syscall also returns before i_disksize is
updated on disk, losing the extended file size across a crash.

Fix this by calling ext4_iomap_sync_zeroed_eof(inode, 0, LLONG_MAX) in
ext4_dio_write_iter() when extend is true, before starting the orphan
transaction.  At that point exclusive inode_lock() is already held, no
journal handle is active, and IOCB_NOWAIT has already been rejected in
ext4_dio_write_checks().

Fixes: ee6539fc9eb0 ("ext4: defer i_disksize update while DISKSIZE_GROW_PENDING is set")
Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
---
 fs/ext4/file.c  | 10 ++++++++++
 fs/ext4/inode.c |  2 +-
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/file.c b/fs/ext4/file.c
index fbe55721f..42809646e 100644
--- a/fs/ext4/file.c
+++ b/fs/ext4/file.c
@@ -661,6 +661,16 @@ static ssize_t ext4_dio_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	count = ret;
 
 	if (extend) {
+		/*
+		 * Persist any pending zeroed EOF block before allocating or
+		 * converting written extents past i_disksize, so that
+		 * ext4_handle_inode_extension() can advance i_disksize before
+		 * removing the inode from the orphan list.
+		 */
+		ret = ext4_iomap_sync_zeroed_eof(inode, 0, LLONG_MAX);
+		if (ret)
+			goto out;
+
 		handle = ext4_journal_start(inode, EXT4_HT_INODE, 2);
 		if (IS_ERR(handle)) {
 			ret = PTR_ERR(handle);
diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 07a62d856..1e43d4177 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -4973,7 +4973,7 @@ static int ext4_block_zero_range(struct inode *inode,
  *    Defer the update. The file size will be updated to i_size by the
  *    end_io handler once the ongoing pending I/O completes.
  *
- *  - Insert range and collapse range operations:
+ *  - Insert range, collapse range, and extending direct I/O operations:
  *    Wait synchronously for the relevant I/O to complete before updating
  *    i_disksize.
  */
-- 
2.53.0

