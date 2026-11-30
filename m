Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056821;
	b=NqjKV6MVcGqHnomooYDLAydmkbc7oGIdI08gAGGvwAw+TiMPJNDChFJQM/rJAJxLZPpG
	 FyU7uSVrHSFTocMip7ixvCygG4k6V1VlWINejKL9hYi1LKzmEOW1LQP2N+JraSDUpnUco
	 WPLHJDBS4iFtxi83DXoH/pXOHEVjDx3qTe6YMMx/gk7Xh59p5BDj6+4Y5ABQbTNDqtkhY
	 qcUEkm86/1ryZ4a50irOSepWS41K/FAclzr0cFssKSWrSJSWb56uy5cWvjB27oIt32gft
	 yekp+/BFjmbdLlO+wfKSLgB185isMBPXP1awrTuF6id1TEIVbfsFhVgyg0vIFRgJvDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056821;
	h=DMARC-Filter:DKIM-Signature:Date:Message-Id:X-Original-From:
	 In-Reply-To:Cc:Subject:Content-Type:To:X-Mailer:
	 Content-Transfer-Encoding:References:From:X-Lms-Return-Path:
	 Mime-Version;
	bh=rDy/yPUf7r/kTwfNZoSBHpXbiZ0KU31l01A/JAE9rV4=;
	b=mZ4HzTdS0ZXf9ZWOxC2hTThXjZSZW84xXwGh7PkY4Br38apeJE2qxKF77u1aJj+YOGNY
	 CYSiqQ9AQJOiszdzd4VOWrW6MJ3rV85BQoVtV8aIvcMhlcvJ+cLRdSIaNfJXWL9WVEO6B
	 l0d8chalp3IKeM1KnK8GWWZGDkHr28PaeK+sQIyMnSYNAETujEM5wDx/I1X8ULwxU/IfI
	 oNaJE7Nmj9yRNVH5hJD1Mq7yU+XHhPghPU26V2As45U3coQCDGv11CfoWJ5u1DmDak2IM
	 VZtCKYMal0XUfnddA7O8RfDySQG5hKfANzMv6oRH+u3TADVfeQgEki9mHSIgX8SREhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=EkCKBLaJ;
	arc=none smtp.remote-ip=209.127.231.112
Received: from va-2-112.ptr.blmpb.com (va-2-112.ptr.blmpb.com [209.127.231.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1254D606A31C
	for <linux-ext4@vger.kernel.org>; Mon, 30 Nov 2026 16:40:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1254D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=EkCKBLaJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796056817; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=rDy/yPUf7r/kTwfNZoSBHpXbiZ0KU31l01A/JAE9rV4=;
 b=EkCKBLaJ7tc3s9aKaQ/yl7hi+e1vrEAggZ9HUk2NEIoWhykA7rRf5TUag7XoxahYY4GhW8
 HFOJJdQPq9vhhgs2Vfna2G0C679Ax9Yp56mBmnCn1FUHsGlA4cLPljTJ0XWxX5QVt0HaWR
 I2DcX8dh6TUHAzOF8/lbBBE9AOiNFURJedbE8O44pvClrbVTnl2Qqu51NBJXoOHOwAFuEi
 klrEZZ4i1xyObH1qjf9SRyP++By2JjDowwUaXf8gVmPuPqpuFrqNnn5KDGOYmBGzhKb8XC
 22Aspq+vCH9kqCTKxfthdirzJAfWxm121vYUnZsvU42i5GoGWsKkBpnSMs1cSQ==
Date: Tue,  1 Dec 2026 00:39:29 +0800
Message-Id: <20261130163929.14058-3-maxing.lan@bytedance.com>
X-Original-From: Xing Ma <maxing.lan@bytedance.com>
In-Reply-To: <20261130163929.14058-1-maxing.lan@bytedance.com>
Cc: "Theodore Ts'o" <tytso@mit.edu>, 
	"Andreas Dilger" <adilger.kernel@dilger.ca>, "Jan Kara" <jack@suse.cz>, 
	"Baokun Li" <libaokun@linux.alibaba.com>, 
	"Ojaswin Mujoo" <ojaswin@linux.ibm.com>, 
	"Ritesh Harjani" <ritesh.list@gmail.com>, 
	"Zhang Yi" <yi.zhang@huawei.com>, 
	"Harshad Shirwadkar" <harshadshirwadkar@gmail.com>, 
	"Xing Ma" <maxing.lan@bytedance.com>, <stable@vger.kernel.org>
Subject: [PATCH 2/2] ext4: track truncated block range in ext4_truncate() for fast commit
Content-Type: text/plain; charset=UTF-8
To: <linux-ext4@vger.kernel.org>
X-Mailer: git-send-email 2.54.0
Content-Transfer-Encoding: 7bit
References: <20261130163929.14058-1-maxing.lan@bytedance.com>
From: "Xing Ma" <maxing.lan@bytedance.com>
X-Lms-Return-Path: <lba+26b0da6ef+bef418+vger.kernel.org+maxing.lan@bytedance.com>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0

Truncation range tracking (ext4_fc_track_range()) is currently only
called in ext4_truncate_down(), which misses three cases where
ext4_truncate() frees extents:

1. Same-size ftruncate(fd, oldsize) dropping FALLOC_FL_KEEP_SIZE
   preallocated blocks beyond EOF jumps straight to ext4_truncate()
   without calling ext4_fc_track_range().
2. If a commit occurs between ext4_truncate_down() stopping its handle
   and ext4_truncate() starting a new handle in transaction T+1,
   ext4_fc_track_inode() resets i_fc_lblk_len to 0 and freed extents
   are not tracked.
3. If ext4_ext_remove_space() restarts the journal handle onto a new
   transaction, earlier tracking belonged to the previous transaction.

In all three cases, a subsequent fast commit omits EXT4_FC_TAG_DEL_RANGE
and resurrects freed extents after crash recovery.  Case 1 reproduces
deterministically on -O fast_commit:

  xfs_io -f -c "pwrite -S 0xaa 0 4k" -c "falloc -k 4k 64k" mnt/foo
  sync
  xfs_io -c "truncate 4k" -c "fsync" mnt/foo
  # crash (dm-flakey drop_writes) and remount:
  # stat -c %b mnt/foo returns 136 instead of 8

Call ext4_fc_track_range(handle, inode, start_lblk, EXT_MAX_BLOCKS - 1)
in ext4_truncate() right after ext4_ext_truncate() releases i_data_sem
while the active journal handle is still open.

Fixes: aa75f4d3daae ("ext4: main fast-commit commit path")
Cc: stable@vger.kernel.org
Signed-off-by: Xing Ma <maxing.lan@bytedance.com>
---
 fs/ext4/inode.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 07a62d8569d31..9edb29ca2e1b7 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -5605,6 +5605,14 @@ int ext4_truncate(struct inode *inode)
 		ext4_ind_truncate(handle, inode);
 
 	up_write(&ei->i_data_sem);
+	if (ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS)) {
+		ext4_lblk_t start_lblk;
+
+		start_lblk = inode->i_size > 0 ?
+			(inode->i_size - 1) >> inode->i_blkbits : 0;
+		ext4_fc_track_range(handle, inode, start_lblk,
+				    EXT_MAX_BLOCKS - 1);
+	}
 	if (err)
 		goto out_stop;
 
-- 
2.39.5
