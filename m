Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798836620;
	b=WbMnaSqNmWOWnHmlM8YJNyW6qxP+Qpw6wFRrXFq3DTOVXyCV3uBV0tHsyfmjjFfO04pk
	 duluOO0K4r7ywvkIsGQCWduObPNRwXae6ohnMDP7TCfdRBGY/iAuO3ywLgUU2hP/Psr+F
	 RMNS1ooysdrQi2jG5423ujDS9XwlS3Ju3Lzc/vo2zh5xT6jR2Wu94+WjSLfll/i+plAB7
	 Qx2/bH8krT7kD53q8xZSoQof6eqoN4+g99EHZVfpeeRUG5xse2UYeZCovEqxoCmyOeSKv
	 IMn7y2/8BUu5cEoFCB/+0UR6HL63ixBImW57j2a+Qw7afDn0q5ApZDdNrKctoUEQkmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798836620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=AlVkqWwPQLuCy5iQK3dTEM6ERZ7POF46hzJwEFK6d6o=;
	b=gfpLFnRxU91F4O4holgLATQt8py8cC+ilGBymquzzpXu+qcGtIBuN+H/mqswdpW1oojV
	 eVxAFqeoPojTOnB/ZIzJ0/ATzLejNW8O/gA9/E2zpCbqajB7Ek3Nzh6f3t7I01yMKjR2i
	 uVbMmLv5anONFhF1MFiQfvzUREs44TafZoA+SF4YB3bx7WPSHgdufiYtmHIzRkUT6cpty
	 ocFXk0iy4twys4moeFZsY3kBGldrJ2MpHO3oKAuL9mXbIDrp0Y78R2D4LEiahodZjUKIB
	 ojAv09hXgYPhOhpg8P0J7aZo9yoPj2gXpfjb7H/7D2wwJ8sIyByiN5WSKH3hw+jmdfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kboHMzC2;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65CBF606A31F
	for <linux-ext4@vger.kernel.org>; Fri,  1 Jan 2027 20:50:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65CBF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kboHMzC2
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so64364335e9.0
        for <linux-ext4@vger.kernel.org>; Fri, 01 Jan 2027 12:50:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798836619; x=1799441419; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AlVkqWwPQLuCy5iQK3dTEM6ERZ7POF46hzJwEFK6d6o=;
        b=kboHMzC2ZXmC//f+Fj+YTsuhTxsr8Yl6kIlcLIKusg3E/Aw7PTgS8hUSsq5MB/prA9
         ALle+k6FQVdJUYiiR2Ehi0kmyqIgrs5g1cMWjdZC+WD7KoBMs3T0UHWSnIvHKKKmomMS
         AlWAFBUWA/KoGSMq4vQGbQmoZsnn0byaiSFRxOHJJ5ZkQRJNtXsCKW9pXIL3E/UTQblA
         IpLc/OzGv/itXqAHChM62QMpt9ticbkHF4anj+XsKrb/ECxdf5vTqzZDhQNcx8GGW5BI
         UtdXrAesJNnZj/EDh3cbFEG3BpVbUwfEBbL4MMB6gjqZEMtZ6iyRhEyrUT0bQfTp1UTS
         ypLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798836619; x=1799441419;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AlVkqWwPQLuCy5iQK3dTEM6ERZ7POF46hzJwEFK6d6o=;
        b=lq0IXtj+FcAZXdH7X8hsDoamj2spSbNwee7hra3mWSdNI7QtTc1+6hr5NhZ/hLi+SZ
         TLP1zBjzDkzLhTwWFSksACjzOrJKnm5UoHJZ0uNuVP8K89RO5xObktZoYQQVE/UP4gZV
         bYQHKKqOciPLoTz7AVO1xA+Q9Wod7fluJUnilH8jzgZ5bNxn6Y8jcHkf22rJQ/rt+/Uf
         z9bvqoqfXD1NDD7l7O2ZyvS3Hbq65o471SmdGZxTVNlUeCIRiK17TVq5v2eeKP+wcEMy
         t+xSDmGBZf9chFCvdIwI9rGtSA/BD06h9nRy/HmBrp7Sa/SymRejsMrUaqaV00WYMSVM
         k2aA==
X-Gm-Message-State: AB4q+uF+z3aDc9CIk9G2GbtxIT42QYS7NtOh0JZLDzDf0kuMfm9VD42Z
	MaYJ7NdDd6SQGfBVmapnAmkmu34/97bN+DBqmjFFBLkv3D2wdozQBTeI
X-Gm-Gg: AZFdTZeNxqjR8GnpaGssSL+HoSzFQDkc11twh/r3q0SFRCCjuL2YWIuPpKe/LYLVbSx
	o7yICMQiYFCW29JZgFt6ilrFhpvjXIDlRZ8JYl9uYJl5fYTakACb9jT3ke6riC5OA1UswKRkxjO
	t6btRYhA5lT+w9+Z3Rkgay8NFaRn+dWvypvugfQUF+Dk9Ujvy2DZQV865Ws7phOty5/CesOfnnq
	nYlheauXAfrrBhIUmAZxqhDsKBbhXmMlxwDeAPhDvfM2EF/bfy8laLqAhuzrBehDV19pqJ4rgDJ
	L8Q3dwsLOtiT29eLT0aWj1u3s26vDlpeSe3lDxtmuLBe476RKZ7uZQUG1bUNYCyYbxq4y/FABGn
	18XgNytmjjPOqVdQQtwfsf9Bcir5QCpDIabteiMflSGnUbX/610SsQqxSdzUpSOeUyDRhy4p5fN
	ta8v7IyAjWTstDi+31U5B/35t2GDH7svaJ9v5JhGPX+LRpEbrj/YNxGnSVBu9bOZ1jdH+GJSk3t
	fvXFQgsA9D0YYqi23+8fGU2ZwD1wXmOzK4hsHaKKLUtJ3cp5q8jOCrctFMbTRHJePIo0bIwEUyV
	aGfzM0CsS3Wcugjj/HLv8ObtHQrnyMEEPnGhATxk90mVQz9dchlZsAAblBCiiDbf4JeAh93tNNM
	eWYW/ByZj1TnKq2zuuxuKLG8fQY+pNZorage8/eyQqcuSkrusDhI3Sf23WirHaLsG
X-Received: by 2002:a05:600c:3509:b0:4bf:3937:a92 with SMTP id 5b1f17b1804b1-4bf39370bc8mr250577635e9.9.1798836618617;
        Fri, 01 Jan 2027 12:50:18 -0800 (PST)
Received: from msi.lan ([31.223.77.75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm668923375e9.9.2027.01.01.12.50.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:50:18 -0800 (PST)
From: Abolfazl Abbasi <abbasiabolfazlit@gmail.com>
To: tytso@mit.edu
Cc: linux-ext4@vger.kernel.org,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	jack@suse.cz,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	Abolfazl Abbasi <abbasiabolfazlit@gmail.com>
Subject: [PATCH] ext4: honor write streams of direct writes
Date: Fri,  1 Jan 2027 23:50:09 +0300
Message-ID: <20270101205009.1428532-1-abbasiabolfazlit@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Commit 02040353f4fe ("io_uring: enable per-io write streams") lets
applications pass a write stream for a single write in sqe->write_stream.
File operations without support for write streams ignore it, and ext4 is
one of them.  Block devices and f2fs support it for direct I/O, and return
-EINVAL if the device does not have that stream.

Do the same in ext4: pass the stream on to the bios of direct writes, and
refuse streams that the device does not have.  Buffered writes still ignore
the stream, because it is a property of the request and not of the data in
the page cache.

Signed-off-by: Abolfazl Abbasi <abbasiabolfazlit@gmail.com>
---
The code, the changelog and the test were written with an AI coding
assistant (Claude Code).  It found this gap while I used it to work on data
placement for FDP devices.

Tested in QEMU with an emulated FDP device and with a device without
streams: a valid stream reaches the NVMe write command, and an invalid one
fails with -EINVAL.  Without the patch both writes succeed and the stream is
dropped.  A stress test with about 6 million concurrent io_uring writes, a
quarter of them with a valid stream, showed no wrong data and no KASAN, lockdep or
kmemleak reports, and e2fsck found no errors.  Not tested on real FDP
hardware, and I did not run xfstests.

 fs/ext4/file.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/file.c b/fs/ext4/file.c
index 1957311b5..04258729a 100644
--- a/fs/ext4/file.c
+++ b/fs/ext4/file.c
@@ -30,6 +30,7 @@
 #include <linux/uio.h>
 #include <linux/mman.h>
 #include <linux/backing-dev.h>
+#include <linux/blk-crypto.h>
 #include "ext4.h"
 #include "ext4_jbd2.h"
 #include "xattr.h"
@@ -519,8 +520,18 @@ static int ext4_dio_write_end_io(struct kiocb *iocb, ssize_t size,
 	return error < 0 ? error : 0;
 }
 
+static void ext4_dio_write_submit_io(const struct iomap_iter *iter,
+				     struct bio *bio, loff_t file_offset)
+{
+	const struct kiocb *iocb = iter->private;
+
+	bio->bi_write_stream = iocb->ki_write_stream;
+	blk_crypto_submit_bio(bio);
+}
+
 static const struct iomap_dio_ops ext4_dio_write_ops = {
 	.end_io = ext4_dio_write_end_io,
+	.submit_io = ext4_dio_write_submit_io,
 };
 
 /*
@@ -644,6 +655,10 @@ static ssize_t ext4_dio_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	bool ilock_shared = true;
 	int dio_flags = 0;
 
+	if (iocb->ki_write_stream >
+	    bdev_max_write_streams(inode->i_sb->s_bdev))
+		return -EINVAL;
+
 	/*
 	 * Quick check here without any i_rwsem lock to see if it is extending
 	 * IO. A more reliable check is done in ext4_dio_write_checks() with
@@ -707,7 +722,7 @@ static ssize_t ext4_dio_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	}
 
 	ret = iomap_dio_rw(iocb, from, ext4_iomap_next, &ext4_dio_write_ops,
-			   dio_flags, NULL, 0);
+			   dio_flags, iocb, 0);
 	if (ret == -ENOTBLK)
 		ret = 0;
 	if (extend) {
-- 
2.53.0

