Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798712890;
	b=29/jC4Vc54MuCou5pHXaLasTl7x1F0c7ff20BeXu65l7trbLUKDGb4p/IXyDyxwqKybl
	 vg3xtOhbIWYGmiRY9F395jewnpTWgQgdmy2PiZTxnVlfmyixBjBo3uPpVoy47Ki0LWtte
	 /qlpS5vgMNTatLhxVk0p65XwwgrVxYDwhd6luWGPcEqJPYBb0bKyaRt4cImbR8T3lyGTa
	 ddaPG2huuHRof9c8V4A/I+gTZFq4mwbs6fQR9Ef2nMaW7o9MO2JiuIACYAdGj8Ig2g9Re
	 cYMFVTMwaLEDUvTegM0spJSC+/dpkefoeuXFPEhdrKNw6QAf6oMysPZXUFmYgdkegQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798712890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TiFhaatoNUgMdDfiSWDpoR4F5LDjfaOpxL8YkKLwKOI=;
	b=J+PL94t8rq2bP8uJzMknkqFYcsjqT+Op0JHFJNPteTKsEY4fYmBuemE3UfviswOJXZOu
	 om0aad1lYNoYxUDSxiYwHW1KqdxPIUAjpk1I5X9lQf+0r/AtFTg5BZ5Oih6rQdaQr+6gA
	 R4bHHLsp0nYd3z4q6CNRsvPiw/hrD0Rv+iaDsO2r0Qr9K0RBEmjDtOXkRPDsjdMaospog
	 2yllcwvAeB3FMJCbwnQTVoqr3hpoCyLAe1HhflUS/G/LtvYNJeztNusQGJwfc/vqRWg+R
	 hJPgRbX12OjELIGylrHgkJH9A2CYp8XXGIZqeyXUZQXgGI82K3WejfzkQk37UdAj/wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=fSToIG2x;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 168CB606A68F
	for <linux-ext4@vger.kernel.org>; Thu, 31 Dec 2026 10:28:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 168CB606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=fSToIG2x
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b9c0600071so5254648a91.1
        for <linux-ext4@vger.kernel.org>; Thu, 31 Dec 2026 02:28:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798712889; x=1799317689; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TiFhaatoNUgMdDfiSWDpoR4F5LDjfaOpxL8YkKLwKOI=;
        b=fSToIG2x29u+np+NUw4Glct02aML3N9bVuRNbQKTkMfKLB44RA55coX9OSki3umFj/
         ItvzkfuW2PoSsH29kHAHD3/TiuJ1kExOGwN7vOmFCnuYmSu52Bgfo3fR9xHe6ALvbha4
         edShu03WfhlOQDhhkCEaRiERyE8OpTVKh5UGAiflQR0OTyDfsfgGuIoHy2sDKODnxubP
         3xl5+LyAfONvz3gUH9pQ8XWJW/F2Nfzptlij+AuNwB1ekFucse1JV0kyWlq4r9d6TMw6
         KqqWrBjCpMLbMDiUStnuA7zWDUv2XKEb4QPqj2yNNe+fNdTMo/EWwgvY5oZMtMK7dn1y
         9SPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798712889; x=1799317689;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TiFhaatoNUgMdDfiSWDpoR4F5LDjfaOpxL8YkKLwKOI=;
        b=QB2+SIakqqSL5Cxhgt6QjdTmvUShIl6gKRP/0FPwwVnOvwDLRQWBYjyZ6uMokOVOoQ
         2GFC57fIYthnl+TyfDQlsBUzYye5M4uD8fbMCnEiKsE8h9JvXN1egaMzNihVG6Fxe9Q1
         jKsuqIXZGCDqldDFTWqbuherlA37eY3wMdzYv/OWmLHYxJC3CJ3iL/9r/3ty5n74tv4+
         /BS5aGwBmMXDvDxiXLVLSAvkVjTZnBO1/GIfeAnn6+t7JKS1vfjybT2XzN6tkA+9HZ8Z
         tGNSvbrPqRvz1jA1Wepnx3ADVxRJgy98u8ZMycJvvPXQK8PMd6pnUgqHFxOzou55IxXk
         xx6g==
X-Forwarded-Encrypted: i=1; AL+hErEMFO+Fb49CcQkN5xem2NwHZ7sh5hw0axdbvTTdkHjrzHTidPHiA85YhPN7gKiEhO1LDv3rV03gsT2j@vger.kernel.org
X-Gm-Message-State: AB4q+uHwE/z1JDEK2uVLjLnDVByx6Tf727B3zTV0phkUJgVOtmZUz8H+
	y1w51yuTvmq5r3b0mv3lwVaQ1y72Wwtmcj+DKqn8oVLjuDwaoCyy1KNqhldI5xrTins=
X-Gm-Gg: AZFdTZeNR6c2jhIy3tKjsgrXz0Ice/SNPirCyV34ZE/4fTWYhVlWj7ckKwE6rDrY0a2
	BONPtQ2fg9pye1TdME1a0Jx+3+U+ASP5knGExgV5XBrzxC/vwul0Bs+PUXvKsGb0VdEGuX0r+m3
	5QRwNTifFQIcipI9Hk/8pB0KwuifcM0L21kigisY1FGnsKLFHhAFbUZZVVMz38rp7ZoBtWhRcJb
	a9OXJHYKYITf8gFCCRYnSnKUOMnYQsl09qIwZIjQ/OsYN6LVlE1JHEU1/uvrWxG41tmZnlYIajQ
	CTC3DWlu9zdsAH1+9a5iSAXx0ypcRopZ/oeCyJnTqI19Jv9RhPSsycqmThhhyoKW81Tu3pxpXSf
	GyTjPqhLlQBQ0QJ70bEUwm1hYvI6h57r5uvlrdYZ7qmTT+0Gu0+8y4vumLLdj0QHyYKevbW51xh
	jqQpkOl9xXTJX0RxPdG7eqtdqac0Vkwrf05mAvBrD4xPyBPaSMcVeetTOhGqHZP3A4DRoSnlXEW
	+bm5F7mFR6D9+rfqyF6jWLke6qImlJe1aNkSaMb++h26WR9xFnG3AgbtMgxNnSDGA8vlAtb7lx6
	+kRavRly51O+D+Duuz7ENzkXej8fQwgPF5QTWTA1V/a1Jer4ow4cPDbGRg==
X-Received: by 2002:a17:90a:d88b:b0:3bb:b46f:3421 with SMTP id 98e67ed59e1d1-3bbbb7c3679mr23356002a91.36.1798712889271;
        Thu, 31 Dec 2026 02:28:09 -0800 (PST)
Received: from localhost ([116.132.239.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm14502506a91.7.2026.12.31.02.28.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:28:08 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: tytso@mit.edu,
	linux-ext4@vger.kernel.org
Cc: vlad@drpetric.com,
	jack@suse.cz,
	libaokun@linux.alibaba.com,
	yi.zhang@huawei.com,
	ojaswin@linux.ibm.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] ext4: preserve physical s_resv_clusters while frees are pending
Date: Thu, 31 Dec 2026 18:27:56 +0800
Message-Id: <20261231102756.2988662-3-sunjunchao@bytedance.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261231102756.2988662-1-sunjunchao@bytedance.com>
References: <20261231102756.2988662-1-sunjunchao@bytedance.com>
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

In data=ordered mode, ext4_mb_free_blocks() queues freed blocks in
ext4_mb_free_metadata() (counted by s_mb_free_pending) so they stay busy
in the buddy bitmaps until transaction commit, while immediately adding
them to s_freeclusters_counter (needed for statfs() and superblock
accounting).

Because s_resv_clusters is only checked against s_freeclusters_counter,
unlinking files near ENOSPC allows subsequent regular data and
non-reserved allocations (including delalloc writeback under
EXT4_MB_DELALLOC_RESERVED) to drain the buddy bitmaps to zero before the
freeing transaction commits.  EXT4_MB_USE_RESERVED metadata allocations
-- notably unwritten extent splits in ext4_end_io_end(), which holds a
reserved handle and PG_writeback (see commit 6b523df4fb5a ("ext4: use
transaction reservation for extent conversion in ext4_end_io")) and
cannot safely force a commit and retry -- then fail with transient
-ENOSPC even though ext4_claim_free_clusters() succeeded.

First, stop setting EXT4_MB_USE_RESERVED on regular non-quota data
allocations in ext4_ext_map_blocks() and ext4_ind_map_blocks() when
EXT4_GET_BLOCKS_METADATA_NOFAIL is passed (quota files still get it).
Then, in ext4_mb_new_blocks(), cap non-reserved allocations when
s_mb_free_pending > 0 so they cannot consume physical free clusters
(s_freeclusters_counter - s_mb_free_pending) below s_resv_clusters, and
suppress preallocation expansion near the reserve.  Returning -ENOSPC
lets callers run their existing journal commit + retry path while
keeping s_resv_clusters physically available in the buddy bitmaps.
Gating on s_mb_free_pending > 0 avoids livelocking ext4_do_writepages()
when metadata has already dipped into s_resv_clusters with no pending
frees.

Reported-by: Vlad Petric <vlad@drpetric.com>
Closes: https://lore.kernel.org/linux-ext4/CAJuH0wCpN=QLvc-XeCst4ZKXCug0YWRMdvNxs+nttQnoT3P-BA@mail.gmail.com/
Fixes: 27dd43854227 ("ext4: introduce reserved space")
Cc: stable@vger.kernel.org
Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
---
 fs/ext4/extents.c  |  3 ++-
 fs/ext4/indirect.c |  3 ++-
 fs/ext4/mballoc.c  | 46 ++++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 50 insertions(+), 2 deletions(-)

diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
index 1c048c75a82c..f464d34050ad 100644
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -4505,7 +4505,8 @@ int ext4_ext_map_blocks(handle_t *handle, struct inode *inode,
 		ar.flags |= EXT4_MB_HINT_NOPREALLOC;
 	if (flags & EXT4_GET_BLOCKS_DELALLOC_RESERVE)
 		ar.flags |= EXT4_MB_DELALLOC_RESERVED;
-	if (flags & EXT4_GET_BLOCKS_METADATA_NOFAIL)
+	if ((flags & EXT4_GET_BLOCKS_METADATA_NOFAIL) &&
+	    (!(ar.flags & EXT4_MB_HINT_DATA) || ext4_is_quota_file(inode)))
 		ar.flags |= EXT4_MB_USE_RESERVED;
 	newblock = ext4_mb_new_blocks(handle, &ar, &err);
 	if (!newblock)
diff --git a/fs/ext4/indirect.c b/fs/ext4/indirect.c
index fd6d60f0323d..1501b612f010 100644
--- a/fs/ext4/indirect.c
+++ b/fs/ext4/indirect.c
@@ -632,7 +632,8 @@ int ext4_ind_map_blocks(handle_t *handle, struct inode *inode,
 		ar.flags = EXT4_MB_HINT_DATA;
 	if (flags & EXT4_GET_BLOCKS_DELALLOC_RESERVE)
 		ar.flags |= EXT4_MB_DELALLOC_RESERVED;
-	if (flags & EXT4_GET_BLOCKS_METADATA_NOFAIL)
+	if ((flags & EXT4_GET_BLOCKS_METADATA_NOFAIL) &&
+	    (!(ar.flags & EXT4_MB_HINT_DATA) || ext4_is_quota_file(inode)))
 		ar.flags |= EXT4_MB_USE_RESERVED;
 
 	ar.goal = ext4_find_goal(inode, map->m_lblk, partial);
diff --git a/fs/ext4/mballoc.c b/fs/ext4/mballoc.c
index 81a4f45906d3..67b5d54ef979 100644
--- a/fs/ext4/mballoc.c
+++ b/fs/ext4/mballoc.c
@@ -6227,6 +6227,48 @@ ext4_mb_new_blocks_simple(struct ext4_allocation_request *ar, int *errp)
 	return block;
 }
 
+/*
+ * s_freeclusters_counter includes s_mb_free_pending blocks that remain busy
+ * in the buddy bitmaps until the freeing transaction commits.  Keep
+ * non-reserved allocations from draining buddy free space below
+ * s_resv_clusters while frees are pending, so EXT4_MB_USE_RESERVED
+ * allocations (e.g. end-IO extent splits) still have physical blocks.
+ */
+static int ext4_mb_limit_alloc_for_resv(struct ext4_sb_info *sbi,
+					struct ext4_allocation_request *ar)
+{
+	struct percpu_counter *fcc = &sbi->s_freeclusters_counter;
+	s64 pending, resv, free, avail;
+
+	if (ar->flags & EXT4_MB_USE_RESERVED)
+		return 0;
+
+	pending = atomic_read(&sbi->s_mb_free_pending);
+	if (pending <= 0)
+		return 0;
+
+	resv = atomic64_read(&sbi->s_resv_clusters);
+	free = percpu_counter_read_positive(fcc);
+	if (free - pending - (resv + (s64)ar->len) >=
+	    EXT4_FREECLUSTERS_WATERMARK)
+		return 0;
+
+	free = percpu_counter_sum_positive(fcc);
+	pending = atomic_read(&sbi->s_mb_free_pending);
+	if (pending <= 0)
+		return 0;
+
+	avail = free - pending - resv;
+	if (avail <= 0) {
+		ar->len = 0;
+		return -ENOSPC;
+	}
+	if (avail < (s64)ar->len)
+		ar->len = avail;
+	ar->flags |= EXT4_MB_HINT_NOPREALLOC;
+	return 0;
+}
+
 /*
  * Main entry point into mballoc to allocate blocks
  * it tries to use preallocation first, then falls back
@@ -6258,6 +6300,10 @@ ext4_fsblk_t ext4_mb_new_blocks(handle_t *handle,
 	if (ext4_is_quota_file(ar->inode))
 		ar->flags |= EXT4_MB_USE_ROOT_BLOCKS;
 
+	*errp = ext4_mb_limit_alloc_for_resv(sbi, ar);
+	if (*errp)
+		return 0;
+
 	if ((ar->flags & EXT4_MB_DELALLOC_RESERVED) == 0) {
 		/* Without delayed allocation we need to verify
 		 * there is enough free blocks to do block allocation
-- 
2.39.5

