Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642820;
	b=CBEdeEWvOyJLDp1J5kqwCeDY826/4BMm16hJzUjxMBA4misB1My7S9UVB9j88x/vYqF/
	 nI9j56Tbe5NDjQ0MoEZluKCKY22JTcqHaap1mIowVC8FubN/z9jQJtMoalLXCh6nk1d7g
	 EuWxRxhhbvAVmqzuaQj/dqkJ0LYRmeVJ9+Oj0icTN/JYkRSwDRX/U75g3MCFTbnuurW2B
	 aMiW4V2uRWpcruD9XtQHD9NuiTQhGtlrT0dXOCuXTRCdsAv19CK5xkOKEkzzvg/vRmE8L
	 3ZOL1HVsfV0E++6TSzmz+3z5XVW0B7lndYOGmhYedlEeYHD3LbzssCno6d+SLzs+eMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iX9FkkNEFl7Rs9hdzp4z1iHSfW+4uzsk9HlZSdlNkV4=;
	b=BUuveUOSevo9A43EzPnKQr/nGEpZoWiAOANWJfdBwu0wmRGnkesdWSoqIWhtdoMcd+6P
	 /YvwEMt2jrFd1O7IPZ8ChIxscT4VnK16jR3LX0CAw+0mn8iaeuVI5FLhiQQ2uPzpqMA8V
	 rwjd4QLOsKp5VcCAz9KMPTFMLazXQONLbyDxUYqfbkH6hEpc73Sk1wayDpfjZ0/GoYW8h
	 YD2s17EUx/0CGhNvbhd4fb08ZqJ6NJNcOArkxdIR5KbwYC8b94bE8DLYxa802u6PDcPle
	 vJd7QNa8l6INsjvVrqmwlHRMpw0K9FYsVtYj+Vvf4FqKeMbdC5E5QwIbadMu6/Mv7PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=AQRa+J9Z;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14BE7606A31D
	for <linux-ext4@vger.kernel.org>; Mon,  7 Dec 2026 11:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14BE7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=AQRa+J9Z
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce13249fff8so910637a12.0
        for <linux-ext4@vger.kernel.org>; Mon, 07 Dec 2026 03:26:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796642818; x=1797247618; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iX9FkkNEFl7Rs9hdzp4z1iHSfW+4uzsk9HlZSdlNkV4=;
        b=AQRa+J9ZNH3GxMEap0bZl0qc1R2gqMulvoElgvErjUENynUPxN52Brc2/cm8uQE1/V
         BRAkK250TA2K2htjHj7yTPc/VQrmlKaE6wst2Y5j/P7A2d89KLMqm56fz/bECT/cG19p
         T6oEjkF3Nv7AD6qiEGrmbbOBS3UujsKibP48Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796642818; x=1797247618;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iX9FkkNEFl7Rs9hdzp4z1iHSfW+4uzsk9HlZSdlNkV4=;
        b=bLmIj/PpVW2NJNrPE3PEs+6GhzHEcwLWEHb5mS/k+RaIvF7bO2fbfUXKxWCW8W3Nr9
         Q0yYJJmrH4fp4oC4S2nNPTrR+pB7RT4IfRsVqDr9JOFPT2yD27r2xjW7pYEFqHvHhi40
         fGuH9ZZqVILgpyc1o8RRWy348U/Ae/U0X4LvH8E9fYZbu0PmCs+1Y/SwB/iZzgroNPVR
         G0Bo1MES+fxblJ7cSRQ1AayunvfW+UIdzBdo9coke5E6uuJbxdV7O8sWJW5U6NoJ07X9
         jWxT4L0CDJFimbANFnMrWKplhonYoS3cCvSMVEKlD4lWnfAoZsuBTbzbD5VKVrUpmC6y
         +HJg==
X-Forwarded-Encrypted: i=1; AL+hErHmcKB534BqhxK3bHNZm978HpWkYXllkwRjnKKHlw88cz/q5vU8edh30zGoVz+XCyNS2h65hZ1qKMp8@vger.kernel.org
X-Gm-Message-State: APuU4Z/JjD4A9rj9vGoVXgEv2aDehBIFYNGckKktHoxDT3vyI2k2e55+
	9OnXvXwTiXsiLBTvBTQNcpmPHWaXuRMK6UX6b45X/UK8PBpmxquJkwr8jIRn5UscFj8=
X-Gm-Gg: AZFdTZeznD7hVIKe/i/9bJKYGpgpHZDJdv0foHUMS2Of2oKxeePl99rpWifrpfqeIeT
	Kfg2oH4lUWk3JHIrIH2UOfosHlqsh7AvZHxVAUY/d/do3xS6CjNALpE4PsU7nh+3dEN5rMC+pRx
	+Y9h0/u5WMjjlSaXB4yfvmdYPdlqAbS/oa/Iv9QRMcNAwTiGY6lGv2oH+XdfvvVGwWZ7C5kFnvs
	2sJgjatCHWQjdJhOVMaT8xcYuav+VrCjRhzv/0kK4l/yqzc9ev/ZlkstmSzKoaEFLxL6oNDTf8w
	vX6JmPC/OSersYvWfTQxII6M4h6DfGyDGyl1wgl2XwLcX+D41g3KmgUZl49BUMKirlQfSDHGomn
	XPykM8CGWUaTUh16iyFMtWGTuVnGU8J/8MbTTBbUFt8aKCvuKtOZr54O7RNIzuKAFIFPYWI2u/7
	Sbkv5hv9ahrKpO7ThEbTRSelBD/nXqqad72w8te95d9nAH1WBYRnofCdSB0EvkgAMnEjZP9uwAL
	4eoy4ACzMkoMm7bLro+wQiy6x57Q/DgL/qeUsQMKU4NmFt3assczW+81pVoQQ/LWhxrxBQFPgWw
	a/0lWkjL2Xh0slx/5z21dCn9u6jbn6BPfeGWrBvyInI2iIqE2tSZwZkyryivejjNGe16/epnaS+
	3ZDVgbHrAmjjifCDh/vvzMCgXgyt2A4Xfe25sx7D/hoEh5GTYIyFNJPPsKnXEqQTW
X-Received: by 2002:a05:6a21:6b85:b0:3e8:e808:1b18 with SMTP id adf61e73a8af0-4156124560cmr7132927637.8.1796642818332;
        Mon, 07 Dec 2026 03:26:58 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce123564cc0sm4836346a12.10.2026.12.07.03.26.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:26:57 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: "Theodore Ts'o" <tytso@mit.edu>,
	linux-ext4@vger.kernel.org
Cc: Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH v2] ext4: check a cached xattr block before comparing it for sharing
Date: Mon,  7 Dec 2026 16:56:52 +0530
Message-Id: <20261207112652.2350490-1-piyus@iiitd.ac.in>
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

ext4_xattr_block_cache_find() reads each block the mbcache offers with
ext4_sb_bread() and hands it to ext4_xattr_cmp(), which memcmp()s the
values at the candidate's own e_value_offs.  The mbcache entry outlives
the buffer: once the clean buffer has been reclaimed, the block is read
from disk again and nothing checks that copy.  If the block has changed
on disk meanwhile - on a crafted image where a file's extent points at
it, by a write to that file - e_value_offs can be anything up to 65535:

  BUG: KASAN: use-after-free in memcmp (lib/string.c:665)
  Read of size 8 at addr ffff888027cfa3c0 by task poc/9468
   memcmp (lib/string.c:665)
   ext4_xattr_cmp (fs/ext4/xattr.c:3153) [inline]
   ext4_xattr_block_cache_find (fs/ext4/xattr.c:3199) [inline]
   ext4_xattr_block_set (fs/ext4/xattr.c:2074)
   ext4_xattr_set_handle (fs/ext4/xattr.c:2518)

Check the candidate with ext4_xattr_check_block() first.  If that
fails, fail the setxattr() as the read error above does, and clear
MBE_REUSABLE_B so that later lookups skip the block.  Mark the blocks
that ext4_xattr_block_set() writes itself as verified, as
ext4_ext_grow_indepth() does, so that a block still in memory only gets
the header test.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: ac27a0ec112a ("[PATCH] ext4: initial copy of files from ext3")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
v2: on a failed check, clear MBE_REUSABLE_B; mark the blocks ext4 writes
itself verified, so sharing one costs no extra checksum (Sashiko review).
v1: https://lore.kernel.org/r/20261206183029.1771074-1-piyus@iiitd.ac.in/

Tested on d70570cf8003 (xattr.c as in master and ext4/dev): KASAN in
memcmp() in 6 of 7 boots before; none in 2 boots with v2, where the first
setxattr() fails with EUCLEAN and the next 29 get blocks of their own (with
v1 all 30 failed).  Reproducer available on request.

 fs/ext4/xattr.c | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/xattr.c b/fs/ext4/xattr.c
index 277731c424a0..5de5fd687c4f 100644
--- a/fs/ext4/xattr.c
+++ b/fs/ext4/xattr.c
@@ -2218,6 +2218,7 @@ ext4_xattr_block_set(handle_t *handle, struct inode *inode,
 			memcpy(new_bh->b_data, s->base, new_bh->b_size);
 			ext4_xattr_block_csum_set(inode, new_bh);
 			set_buffer_uptodate(new_bh);
+			set_buffer_verified(new_bh);
 			unlock_buffer(new_bh);
 			ext4_xattr_block_cache_insert(ea_block_cache, new_bh);
 			error = ext4_handle_dirty_metadata(handle, inode,
@@ -3188,6 +3189,7 @@ ext4_xattr_block_cache_find(struct inode *inode,
 	ce = mb_cache_entry_find_first(ea_block_cache, hash);
 	while (ce) {
 		struct buffer_head *bh;
+		int error;
 
 		bh = ext4_sb_bread(inode->i_sb, ce->e_value, REQ_PRIO);
 		if (IS_ERR(bh)) {
@@ -3196,7 +3198,22 @@ ext4_xattr_block_cache_find(struct inode *inode,
 						 (unsigned long)ce->e_value);
 			mb_cache_entry_put(ea_block_cache, ce);
 			return bh;
-		} else if (ext4_xattr_cmp(header, BHDR(bh)) == 0) {
+		}
+		/*
+		 * The mbcache entry outlives the buffer: if the buffer was
+		 * dropped since the block was checked, this is a fresh read
+		 * that nothing has checked, and ext4_xattr_cmp() trusts the
+		 * value offsets.
+		 */
+		error = ext4_xattr_check_block(inode, bh);
+		if (error) {
+			/* Do not offer this block for sharing again. */
+			clear_bit(MBE_REUSABLE_B, &ce->e_flags);
+			brelse(bh);
+			mb_cache_entry_put(ea_block_cache, ce);
+			return ERR_PTR(error);
+		}
+		if (ext4_xattr_cmp(header, BHDR(bh)) == 0) {
 			*pce = ce;
 			return bh;
 		}
-- 
2.34.1

