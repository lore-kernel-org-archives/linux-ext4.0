Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797080701;
	b=TG94Rzf4U9nqwY42wCXMG8V+70wRKWl12EO/VdAJe39YIobETRnqoo8n49ke1u7dsEgu
	 m/8O3lluJR4b+cSpeMp55gqxbdOeKbNWsw46Qgmae+cmmHAf1rc6D1B16SQXXjWfbD7qq
	 qkW6Capx1o60Dj8evmdze/ua9q0PJ0hLApNSKW2dJzlUqATUpteU7bY01zmpdz0jpgQcF
	 9ub2S8P0pyEasA1aGgANPj2jzzDfgAkjELWqEWtt+2+ltImtpjlKFMxv/8teykY5LNxcF
	 5c9G4iukIskYwM9W36BVPSo0drszAW+7ALcFWT9HnNAVEiS+ziYgvkTfCU46k7WD9Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080701;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=w+MOzOr9oNJn5Q+YSzg011aXKt014ix+89S7HODpCzA=;
	b=lRASdrdTvzVftE47W21flORWNVoL3l7L5HpuyuOHYPwB+kxdAse10ahXW5HU5tlt+/3W
	 jIePXmVoL3IAAdJRKtG1hBYkZ8AXLsZ1uJlN2xSk8pJMFOTATDPAX78v/1ib0KG8Cg5r6
	 SAuHLxMIrxz5yCCSj/YR56GzJ6W7sajunz4C+C1nyOVKDC2rb1hr3si6Ym4ERcNL7ZXHs
	 jZBOj5WD7iNFVxItVhLDNDhSCEGo71OiXkWoVrVS+NuO4Z/P7qBiGSkaZ58/AgHFiARgk
	 YqivnRj0g+41zR5TZzhkwj+YXs4LJBf2t1pZeYZB82Xnv2Px6tZNk5ZbzIrBsuWM+yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b="UTP+R/QB";
	arc=none smtp.remote-ip=117.135.210.7
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6031606A31A;
	Sat, 12 Dec 2026 13:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6031606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=UTP+R/QB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=w+
	MOzOr9oNJn5Q+YSzg011aXKt014ix+89S7HODpCzA=; b=UTP+R/QBw1n5h4MD2L
	dNgImyvam0cX+9QU06zClKLH7C2DmVTt7zuAqayUDTT3u4gSDtArXKQHTGfRXse4
	rNOKDKg5QhvplGC/hRJzWek/FEvi1m6w2d88tbM9u24s1tVpKF+bwSwU1yt18x5i
	W7mpwfUANgsly6iz1oq330oSM=
Received: from pbo.. (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3Nw5rRh1ry_CyFA--.30354S2;
	Sat, 12 Dec 2026 21:04:44 +0800 (CST)
From: Zizhen Liu <pointerliu@126.com>
To: Jan Kara <jack@suse.cz>
Cc: Ritesh Harjani <ritesh.list@gmail.com>,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zizhen Liu <pointerliu@126.com>
Subject: [PATCH] ext2: don't trace the kiocb after direct I/O was queued
Date: Sat, 12 Dec 2026 21:04:42 +0800
Message-Id: <20261212130442.1494142-1-pointerliu@126.com>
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
X-CM-TRANSID:_____wD3Nw5rRh1ry_CyFA--.30354S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ww4Duw47WryrCF45uFyUWrg_yoW8uFykpr
	98CF9rWr4kJrWS9FyDGa1UG342ya4kA3y5Xr10vw4YvFWUAwn8G3WxtF1Yyw45ZrZrZ3yY
	vF4vkr98Ar10vrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0ziYL9UUUUUU=
X-CM-SenderInfo: hsrl035huox3a6rslhhfrp/xtbBqwzOVmsdRmwdeAAA3G

ext2_dio_read_iter() and ext2_dio_write_iter() should not dereference iocb
after iomap_dio_rw() has queued asynchronous direct I/O and returned
-EIOCBQUEUED.

Currently, ext2_dio_read_iter() and ext2_dio_write_iter() unconditionally
call trace_ext2_dio_read_end(iocb, ...) and
trace_ext2_dio_write_end(iocb, ...) even when ret == -EIOCBQUEUED. Once
iomap_dio_rw() queues asynchronous I/O, the completion handler owns iocb
and callers such as the LIO fileio backend may free the object embedding
iocb inside ->ki_complete() before iomap_dio_rw() returns. When either end
tracepoint is enabled, ext2_dio_class TP_fast_assign dereferences
iocb->ki_filp, iocb->ki_pos, and iocb->ki_flags on freed slab memory,
matching the bug class fixed in commit a63f17c4caca ("ext4: don't use
the kiocb after a direct read was queued").

Skip trace_ext2_dio_read_end() and trace_ext2_dio_write_end() when
iomap_dio_rw() returns -EIOCBQUEUED.

Discovered by an LLM-driven Linux kernel vulnerability discovery tool
developed for academic research, and verified in QEMU on mainline v7.4-rc6.

Fixes: 6e335cd789be ("ext2: Add direct-io trace points")
Cc: stable@vger.kernel.org
Signed-off-by: Zizhen Liu <pointerliu@126.com>
---
 fs/ext2/file.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/ext2/file.c b/fs/ext2/file.c
index f4607a039b0b..39a5ebe17f25 100644
--- a/fs/ext2/file.c
+++ b/fs/ext2/file.c
@@ -57,7 +57,8 @@ static ssize_t ext2_dio_read_iter(struct kiocb *iocb, struct iov_iter *to)
 	inode_lock_shared(inode);
 	ret = iomap_dio_rw(iocb, to, ext2_iomap_next, NULL, 0, NULL, 0);
 	inode_unlock_shared(inode);
-	trace_ext2_dio_read_end(iocb, to, ret);
+	if (ret != -EIOCBQUEUED)
+		trace_ext2_dio_read_end(iocb, to, ret);
 
 	return ret;
 }
@@ -169,7 +170,8 @@ out_unlock:
 	inode_unlock(inode);
 	if (status)
 		trace_ext2_dio_write_buff_end(iocb, from, status);
-	trace_ext2_dio_write_end(iocb, from, ret);
+	if (ret != -EIOCBQUEUED)
+		trace_ext2_dio_write_end(iocb, from, ret);
 	return ret;
 }
 
-- 
2.43.0

