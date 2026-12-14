Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242546;
	b=0CPCHowQ8fQXQi5yZ//NB/NOF+kW+jQAVW/wZLxT0lHM4FrAZ3XDK9pvlrLQWW9PQUvf
	 rSbP6G6PvQExyTy9MXTYlDd9gLBH4IA7adIwHgDJvCDGUWtwCsT24yOCfsUlSxwE4cyNX
	 J7aYCf2gbQjKChwDHboMTffodroKRdvaNaZT/CVVP2TVRez80h2FTsyHGbRe04r3U2IS8
	 wPna2IyFYCDCA6UErUokdoxy7lXHswb8zFanaMwUUzL5Prh0eSsMNa5aiZWn4I2xIXPKX
	 j5Fs0ITQBt2LF45V42i4MNU2nnVN/MqJ/cGXevJM1R+9q8FuXrnHFbXsayB8YHOURIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+Hrt+hSuhLGVMkODybJSEiaZ02QRsi3X8gvMZNsE7o0=;
	b=IakQaZRmOurkNU1NqxE8DPFJQV6foyknGpxHPxOXHqXJtlJw41Cn1gWzl+EaR3CAZoXi
	 WipZS7yefPqsnuWTh0+xgfZfalCdqTtvzTGm2A9WxKpwNXDHJ1efHXVTDBvNId7yo0clL
	 LEck6md9WPLDHXnejMelD0q3yzUyIpY2KHHYMK6meEl+3lrZSMBgWDINMiytZKV1mTlM0
	 YmvVCAJYmZIH/d+EH+QeRonz+RpIiM6W7kndZpoHjQeUFud2C1m8Mvx1XDQ4iwqyIrnd6
	 PH2A0+IqVZVqQjmydIJQmMUqSekSz+2DJZnTnav2oXhC/wA++Xt019RLSTuL+FtmYLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PFPOHl/u";
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BC2B606A327
	for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 10:02:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BC2B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PFPOHl/u
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5235be7be9so421449466b.2
        for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 02:02:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797242544; x=1797847344; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+Hrt+hSuhLGVMkODybJSEiaZ02QRsi3X8gvMZNsE7o0=;
        b=PFPOHl/uPJHt1A0WrBSucFjp40eTMkU6ijIqeKg3J9X1zCaqL6ksIDDJCCeSTcd7IU
         PdF2GUR08Mm6y/UXwu8X5ijKPyhLfRWBMTSkg+qV4e1fuQsr4+LODL80ngrRV/pPklkw
         p8U9ri0/OJh67lrWRK71bHIT8z7TC+VQJdZdfD5NnZV3pslA+Dsx9W9jkv7Enq4ihqtC
         qVBOIQ4Tkk2U0Ph57EDr6mP8BYf0cS3ndvCyB4QakVPGex29F8gDxjXYJioAu7K/b0BZ
         N+klU8DOb7onk8GC8/b9A0Vq6zaVnOQ16qUmm6eIRR9tfVO2sspb8AB2n024L9vtKM54
         iAgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242544; x=1797847344;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Hrt+hSuhLGVMkODybJSEiaZ02QRsi3X8gvMZNsE7o0=;
        b=ISHVWx8YCjmrVbKyLX9kTEvLmA0MXQjYdeFrpCP+WSBFGzgh5YJUg8HwhHqKW1UDkZ
         Ikz/5FKWlSnI00ulvUV4zvnorpfwcES7retaIpttTJv1TqxCFvdeCALfDZCnGCepjD2S
         yaE/kjPusnS/sE+LSLjVsz80IdvQkmhNVMGqqDKBoRy+XKPGQCQVqSFD/sBeE0QWhwOE
         Cl8QLa7L0VmoOCU5ODd2SvfEFdq/LBXLed8tV4AVYr8TitIK8LdSax+fzSJ1UgW1MoJ2
         JmspRXb+g/B8qV/otImJtjysRLLSzx7MA2SCiUuMrbPJQU+xk5p/dHxsLJRcOi9k9cS+
         T3Eg==
X-Gm-Message-State: AB4q+uHzin92wAkXRTAC56EiS4BpX4OfjACFHkhkdBMzPF2zEPOFpC5q
	H3JkuzSD+GCduLWKhK1H9pGN7NWklgbkTplPEZ4ensHLDq5qrhuJ2vjt98I7sU7A
X-Gm-Gg: AZFdTZdO8nMntOTAQtMRexnFxwcQy8PLxUnUe2uO5iQUJJB/TrEzqqFT0SkEKqec5R3
	JB2HcQlDkYpJXXedVsF6YTNeNRHSAIyaQiWH/Mq1SqaBQObpkkDJNO6avTyS2vOOYDWhmz7Zzry
	+YjQlUEysz5MRHR7ldXxyQ8+APpuhHRfWOGEXSCF+LbM7mdgiL62wkyM+CXhpctiieacQWkQyIS
	XcTqtP/xuHtH9JBVpeDc9B7+kC/YcdesCj44AvUpOgpXYwIEp+yAc72lguuXn+D/0BeCuZDUP0W
	Rh1mA/fZoF6IrfrwWOcDhkwHsCD1ZHmomBTWju3PkcWdknHB+VyCwCEghe/b+WgtXxwLBe9m9tZ
	gy5WOoGTyI+P7lY+4fH+AWtnF3jXPZaqnjUm8LU9tHyp5/jrPhgaWzNA58i/rTube8ZLyh/o7+5
	CZoJsSB1nE29ARRIXkve3ZUKF+OakY72IKhZ+6JsWfjpFawfZIaUTMdQVXqmV3tkU2LHHLCoUTo
	isaE6wucx2SMBVR1ji6S0TI5v78TrjqJLyOiNYzcmcstQWz9TyuUMNP1y2CLnxgPJCNmoMgjI5j
	r8Uu0AT6YgqhOShUdIZQT/GfxXQZwq4F4bnWzLLLQEOOYB7i1LcvFBN9cQPcoYe3q8TcoPOlH1t
	VxozaRfLGsELI2BjDEdZFrQ6YA7bxb7qDuzVwYA==
X-Received: by 2002:a17:907:7293:b0:c55:9bf6:d93b with SMTP id a640c23a62f3a-c55ed879787mr359429166b.5.1797242544184;
        Mon, 14 Dec 2026 02:02:24 -0800 (PST)
Received: from t580.lan (p200300cc9f1c2f002d5e890f649f7b76.dip0.t-ipconnect.de. [2003:cc:9f1c:2f00:2d5e:890f:649f:7b76])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cdf9sm9309514f8f.39.2026.12.14.02.02.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:02:23 -0800 (PST)
From: Klaus Lochmann <klaus.lochmann@gmail.com>
To: linux-ext4@vger.kernel.org
Cc: Klaus Lochmann <klaus.lochmann@gmail.com>,
	Theodore Ts'o <tytso@mit.edu>
Subject: [PATCH] resize2fs: check the result of the initial superblock flush
Date: Mon, 14 Dec 2026 10:59:32 +0100
Message-ID: <20261214095934.1179393-1-klaus.lochmann@gmail.com>
X-Mailer: git-send-email 2.47.3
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

resize_fs() marks the file system with EXT2_ERROR_FS and flushes the
superblock before it starts moving metadata, but it ignores the result
of that ext2fs_flush() call.

write_primary_superblock() only writes the 16-bit words that differ
from fs->orig_super, and it updates orig_super only when all writes
succeed.  If one of these writes fails, some words have already
reached the disk and orig_super is left stale.  The resize then goes
on, and the final flush compares against the stale orig_super, so it
skips the words that were written by the failed flush.  The result is
a primary superblock whose checksum does not match, while resize2fs
reports that the file system was resized and exits with status 0.

Abort the resize when the initial flush fails, as for the other
errors in resize_fs(), so that the user is told to run e2fsck.

Fixes: https://github.com/tytso/e2fsprogs/issues/316
Assisted-by: Claude Code
Signed-off-by: Klaus Lochmann <klaus.lochmann@gmail.com>
---
The failure was found with a fault-injection shim that makes one
write() fail with EIO.  Sweeping it over every write of a resize, one
case returned 0 although e2fsck -fn then reported a corrupted
superblock: the second write into the primary superblock.  A
reproducer (LD_PRELOAD shim and script) is in the GitHub issue:

  https://github.com/tytso/e2fsprogs/issues/316

It reproduces on master and on 1.47.2.  With this patch resize2fs exits
with 1 and "Input/output error", and the superblock stays consistent.
The r_* tests pass.

The same patch is also open as
https://github.com/tytso/e2fsprogs/pull/317.

 resize/resize2fs.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/resize/resize2fs.c b/resize/resize2fs.c
index 787e074..14e0da9 100644
--- a/resize/resize2fs.c
+++ b/resize/resize2fs.c
@@ -127,7 +127,9 @@ errcode_t resize_fs(ext2_filsys fs, blk64_t *new_size, int flags,
 
 	fs->super->s_state |= EXT2_ERROR_FS;
 	ext2fs_mark_super_dirty(fs);
-	ext2fs_flush(fs);
+	retval = ext2fs_flush(fs);
+	if (retval)
+		goto errout;
 
 	init_resource_track(&rtrack, "fix_uninit_block_bitmaps 1", fs->io);
 	fix_uninit_block_bitmaps(fs);

base-commit: 76b5934a82daa43cd54125c7f31c66139c49bd3c
-- 
2.47.3

