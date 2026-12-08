Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796714837;
	b=dQLhnodK3z6cXxkcqPcADQdqHnMm6/LFwl52rf7pVS9kYfymMr9tQZf2EsCxb5QwKKlO
	 57CawhOF8nKZ4zyuDe1lz5TjexP+ykr+z8rB7E18NdD9t3mZaXCQigohVD7C9m5b6cgKN
	 wLp2+b4nxzebEb7YpsM2egue82HXuVRoQ2GfctnaTCL7HP9c+jQxm4FWiUIXi5WL0Jghh
	 ZRHOORjYKOVo+u3RcGFJrb1JuJsnvAj6Z0DbFkvJHb2fLOQy4dEN9SLv2q91AF/nO2NbA
	 60qymSgVkNI2wXRhUFExtGBUJpCddzT6+WifsCf5pHv8FSFvHitArXj0l5caJG+YlyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=cggnHEnC1lHBkU1XAO4GLcQ2FHi3pD1qcaztltk1sQM=;
	b=k9naCUzAOKNJS42FFLukU5sU2lLH3REMDB5x+xIoM8v4VZfc7ltTfq60mi26mi9xdGpW
	 Uv6l6EoVkH0XumkRmEtoZTKIlUgFTSski31Bnrf1UavG88nGrAJ4WQSk5/71WBqZMPkDR
	 kTv14UwxdoMMLLRUC6svyz1Mn0Yy+8G++82DNmLCl5jtflDpdMsy+LKlVyljnhnaMN1Bm
	 R16HrAb/OkLjPUbw8muL/cYK4UFtqsO5auNuIBWiTLt0MbxYgTrQxqqBLSvquzCAob/F8
	 KgSsJCqtS+O0CvehLw1dxaPoCnpznCtwplfJNz2PTSkMY3BWRFBQhJfrBetKB8Oh/4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=AxplkU6v;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9842606A31D
	for <linux-ext4@vger.kernel.org>; Tue,  8 Dec 2026 07:27:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9842606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=AxplkU6v
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b3a42a4bcdso2049687a91.0
        for <linux-ext4@vger.kernel.org>; Mon, 07 Dec 2026 23:27:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796714836; x=1797319636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cggnHEnC1lHBkU1XAO4GLcQ2FHi3pD1qcaztltk1sQM=;
        b=AxplkU6vnc9okJz+FLa5LNsvI/WqY+9pa9/WSyzhi7qc13G13LR08WY4F9ACa5ydo5
         kL2TB6pY8aSbeiYWGqvcpNbW7kgNiliAwh0WMlvFeU8fHLzy8P2hxIaHInDExHoWgs+U
         NfAK09oC/INbUk3c3/qzoqcJiasEinaNueL1j0o2IBdCGNei17UYs16YoWED9GTd+RMB
         rTLSwK0CRlV+W78WJEw/NJYwbrKPe5hTj35V9N5HpIe1S7Gv9CePJ4w+U1moPqQVwed9
         q4qbfYvyXr/L8GTyWfzwJ/62LF4xL51mtT2JjHg9e5KkGrEoPqrvvnVm0UBg29Nee2FZ
         M6og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796714836; x=1797319636;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cggnHEnC1lHBkU1XAO4GLcQ2FHi3pD1qcaztltk1sQM=;
        b=QdKXxVrNlh/R1IXZz+Rw8+leidlahQq82nmNIjUkjjySnDD6lbTk+lWcyrErwPPJu5
         G91YmfW8wYp6IUvd83RQIIAED7Jt1A3Zu2rJEV2/mdzptyChm67BBFY/fu1+8SSvmrT0
         AY28Qz5+/CG+cpub4ezmCwrAGRuiHCdFk7H6s+Eu57W2gmPNIh1tcudhSSLGm3N7LGZn
         gjfc4427ftWwX72xHS6pvgcW+ELsJnLKNXqFdt4iA2RXCF9phpiOgWIAgjQwk7bWn4SO
         zZ7Pm6/ragg1LF3PXzS1NWl5gPXq5GKdB1nUVJUhQmd7B1u+DFv97i/4L9bWGI1Nt2j9
         u10A==
X-Gm-Message-State: AB4q+uFBJGmdtC9evAwDGo5JBFUtVFpuDO98zzPmQEFzxcQbMBe54C7w
	mlO9TZ9FFgt9d9RIvMFa+3nRble7CXYE33TJWBA4xmSTPP+rJXTEQ2xUQOLH9NngTjqzBV+zFZ+
	VIhP4
X-Gm-Gg: AZFdTZdb/GezYgc8DDyXER6bKFjH5OUCCEouXj/UQH9kH0JfxlXq+ZzdhKK1DdjXw7W
	mXKMAb7lv0hubEPGUdxnLtT4tgYmOgrY7HAWNsmVg6vzI9exagzUz3H4MzRWZ+xZpVITaKrGWh1
	MuJY4djdd1DLvOZx729h9f4tUaA4dHPjZLWKiS4Mzk7aq5vuYFfAKKY04OmbOHRaalIch+7QjX8
	qn1fHCXLXjvHHKCir4GZ8+JVuwLh2EDlfPUxtZsKA6BU/KlZh8EGs21kFfG2AqIHRetekLKPH25
	ifqL4FYEa9RzFgaDyZ1bfu6+2ogC85TBvsI0jly/u+MGJ7xdYsxPLrDmOSdS9T8YO62w2MEtfyg
	DTERbw/CD93iZccStOZOzH7u/Jqjlk6PZYJOxrs46fVSyCxcs+3da3n4efRiIU+O5I02bue8yB2
	QNUTtGNEzSEMVhj49steYqVQMSuL2+5YnGJOYqFN0VxxfXcLxzlmevslFBjUbgM7a/Hg01/Siqw
	L8H9lEikR71T0H24xOtUTWhlA3A322yV0NTp9WPH3v3uq/k5Jp96jh/QMDtu40VN29iAjdjMwql
	D3ZAhkB0i1s4W85F5O2vsJBYAtQOTONzefM=
X-Received: by 2002:a17:90b:4c46:b0:3b0:accf:5c66 with SMTP id 98e67ed59e1d1-3b5e0696092mr11946690a91.49.1796714836077;
        Mon, 07 Dec 2026 23:27:16 -0800 (PST)
Received: from localhost ([116.132.239.160])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdf185bsm2764230a91.16.2026.12.07.23.27.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 23:27:15 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	jack@suse.cz,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	harshadshirwadkar@gmail.com,
	yinxin.x@bytedance.com
Subject: [PATCH] ext4: add missing REQ_META flags for metadata I/O
Date: Tue,  8 Dec 2026 15:27:10 +0800
Message-Id: <20261208072710.684977-1-sunjunchao@bytedance.com>
X-Mailer: git-send-email 2.39.5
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

Several ext4 metadata I/O paths still submit reads or writes without
REQ_META. Under a low cgroup I/O limit, blk-throttle can queue these
requests and stall journal commits or filesystem-wide updates:

- ext4_sb_breadahead_unmovable(): __ext4_get_inode_loc() locks
  neighboring inode table buffers before submitting readahead. If
  blk-throttle queues them, another task calling
  ext4_reserve_inode_write() while holding a journal handle will block
  on lock_buffer(), stalling journal commit.
  ext4_read_block_bitmap_nowait() already uses REQ_META | REQ_RAHEAD
  for bitmap prefetch.
- ext4_get_branch(): reads indirect blocks under i_data_sem, or
  directly while holding a journal handle on write/truncate paths,
  leaving journal commit waiting on throttled reads.
- ext4_get_bitmap(): reads new group bitmaps during online resize
  while holding a journal handle from ext4_flex_group_add().
- ext4_commit_super(): writes the primary superblock directly without
  REQ_META if sbh was not dirtied through ext4_handle_dirty_metadata().
  In ext4_freeze(), this runs under jbd2_journal_lock_updates(),
  blocking all filesystem updates.

Mark these I/Os with REQ_META so blk-throttle dispatches them promptly
while still charging them to the issuing cgroup.

Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
---
 fs/ext4/indirect.c | 2 +-
 fs/ext4/resize.c   | 2 +-
 fs/ext4/super.c    | 5 +++--
 3 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/fs/ext4/indirect.c b/fs/ext4/indirect.c
index fd6d60f0323d..7865cacc1968 100644
--- a/fs/ext4/indirect.c
+++ b/fs/ext4/indirect.c
@@ -170,7 +170,7 @@ static Indirect *ext4_get_branch(struct inode *inode, int depth,
 		}
 
 		if (!bh_uptodate_or_lock(bh)) {
-			if (ext4_read_bh(bh, 0, NULL, false) < 0) {
+			if (ext4_read_bh(bh, REQ_META, NULL, false) < 0) {
 				put_bh(bh);
 				goto failure;
 			}
diff --git a/fs/ext4/resize.c b/fs/ext4/resize.c
index 8bc79819ef16..41f7f3bcd6c3 100644
--- a/fs/ext4/resize.c
+++ b/fs/ext4/resize.c
@@ -1297,7 +1297,7 @@ static struct buffer_head *ext4_get_bitmap(struct super_block *sb, __u64 block)
 	if (unlikely(!bh))
 		return NULL;
 	if (!bh_uptodate_or_lock(bh)) {
-		if (ext4_read_bh(bh, 0, NULL, false) < 0) {
+		if (ext4_read_bh(bh, REQ_META, NULL, false) < 0) {
 			brelse(bh);
 			return NULL;
 		}
diff --git a/fs/ext4/super.c b/fs/ext4/super.c
index 880f664d6c04..c5036ae57d56 100644
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -317,7 +317,8 @@ void ext4_sb_breadahead_unmovable(struct super_block *sb, sector_t block)
 
 	if (likely(bh)) {
 		if (trylock_buffer(bh))
-			ext4_read_bh_nowait(bh, REQ_RAHEAD, NULL, false);
+			ext4_read_bh_nowait(bh, REQ_META | REQ_RAHEAD, NULL,
+					    false);
 		brelse(bh);
 	}
 }
@@ -6472,7 +6473,7 @@ static int ext4_commit_super(struct super_block *sb)
 	}
 	/* Clear potential dirty bit if it was journalled update */
 	clear_buffer_dirty(sbh);
-	bh_submit(sbh, REQ_OP_WRITE | REQ_SYNC |
+	bh_submit(sbh, REQ_OP_WRITE | REQ_SYNC | REQ_META |
 		  (test_opt(sb, BARRIER) ? REQ_FUA : 0), bh_end_write);
 	wait_on_buffer(sbh);
 	if (buffer_write_io_error(sbh)) {
-- 
2.39.5

