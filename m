Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.202.70.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798795748;
	b=L4cvItBsJQ4k3ktFYnS1DSOkerup6aE4Udl+PD85Ed7FIdtehGzagDR4XtCbcxQ1LEwt
	 n7D3ogcr1fOchYFcKkMqEWAm708QtJnaPrfszbcQPaScsCZEhELPwuEj1+u8i8M5Zxk4H
	 AdWetHuPLAQgZcVRtIpEDuUjQodeJ6hOFNwh1ykaiwcDHGWit/BdYeg30PiNUO6DNFeSZ
	 Di73bVaodnZefOwCeHIXjGuycSdhKQ/sh3mm1LUk+x86geW88IfSrmg4vvdTue5XAfaCf
	 3g8Oy9SdPldpbqDF0JaeJ0coFTt7YeuHWOT/N71z0p5709n0wzHrNSm+ixzOhrDSmRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798795748;
	h=DMARC-Filter:Received:Received:Received:Date:X-MD-Sfrom:X-MD-SrcIP:
	 From:To:CC:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent:X-Originating-IP:X-ClientProxiedBy:
	 DKIM-Signature;
	bh=FMyiUYqCVDn3/mvWXP5npAdIRUDJjG6kS+dcg4yhV0g=;
	b=k45jw4tX4iREa6VIcsdvjoJ4RwuVqx+8xbU482zhno2o+psTSLvmbJVSus93qSGGw6c5
	 zXi27cFT5/hA1hZO8raKbqhMFX1aEy303gbNM4zaqGYJR95smlULz58BPmmqnGgJAURfw
	 XHFfkUiKFjRTR98ebLPh2zYT/53XOtV+Bf4h/Fob86kKyZy/CMIx3Cahlwm7WfAQHwA1s
	 +zsVKqETK1LW9LgYgiwSpJDGBXekUZo0HOINY0Oy0ZZVGxHXOX6dtLd/cO+Z0fx0pSdjD
	 JvK8hO8L8ATcywlbDs43XaVoBlM4HlnaG6XzEv2uMswpr+WB1WRhZgWTKxZcSvvnyEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=didiglobal.com;
	spf=pass smtp.mailfrom=didiglobal.com;
	dkim=pass header.d=didiglobal.com header.i=@didiglobal.com header.a=rsa-sha256 header.s=2026 header.b=hMX0Ywl6;
	arc=none smtp.remote-ip=111.202.70.125
Received: from mx10.didiglobal.com (mx10.didiglobal.com [111.202.70.125])
	by smtp.subspace.kernel.org (Postfix) with SMTP id 53C37606A31F
	for <linux-ext4@vger.kernel.org>; Fri,  1 Jan 2027 09:29:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53C37606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=didiglobal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=didiglobal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=didiglobal.com header.i=@didiglobal.com header.a=rsa-sha256 header.s=2026 header.b=hMX0Ywl6
Received: from mail.didiglobal.com (unknown [10.79.64.21])
	by mx10.didiglobal.com (MailData Gateway V2.8.8) with ESMTPS id BE86B180684FEE;
	Fri,  1 Jan 2027 17:28:52 +0800 (CST)
Received: from BJ01-ACTMBX-04.didichuxing.com (10.79.64.12) by
 BJ01-ACTMBX-02.didichuxing.com (10.79.64.21) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.45; Fri, 1 Jan 2027 17:28:52 +0800
Received: from didi-ThinkCentre-M920t-N000 (10.79.64.102) by
 BJ01-ACTMBX-04.didichuxing.com (10.79.64.12) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.45; Fri, 1 Jan 2027 17:28:52 +0800
Date: Fri, 1 Jan 2027 17:28:36 +0800
X-MD-Sfrom: jinkehan@didiglobal.com
X-MD-SrcIP: 10.79.64.21
From: Jinke Han <jinkehan@didiglobal.com>
To: <linux-ext4@vger.kernel.org>, Theodore Ts'o <tytso@mit.edu>, "Andreas
 Dilger" <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>, Ojaswin Mujoo <ojaswin@linux.ibm.com>, "Ritesh
 Harjani (IBM)" <ritesh.list@gmail.com>, Zhang Yi <yi.zhang@huawei.com>
CC: Jinke Han <jinkehan@didiglobal.com>
Subject: [PATCH] ext4: Fix missing set of trimmed flag in jbd2 discard path
Message-ID: <20270101092836.GA28901@didi-ThinkCentre-M920t-N000>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
User-Agent: Mutt/1.9.4 (2018-02-28)
X-ClientProxiedBy: BJ02-PUBMBX-01.didichuxing.com (10.79.65.22) To
 BJ01-ACTMBX-04.didichuxing.com (10.79.64.12)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=didiglobal.com;
	s=2026; t=1798795736;
	bh=FMyiUYqCVDn3/mvWXP5npAdIRUDJjG6kS+dcg4yhV0g=;
	h=Date:From:To:CC:Subject:Message-ID:Content-Type;
	b=hMX0Ywl6NpKaWyrYj/QBDAtct9Rqp7fFWewCq+3Z5/c8+POzF1cAeACLRs96TEjuO
	 ovjRkg+MabNG3/3H43xBTi64Exfg5nWnzN9JK5W5U/Pf/21MfgaTWv7TdXgnB26wLF
	 ANB70BnFRo280LGjEF5a8GeVtg06wyFZ4i4f8KOE=

In the jbd2 discard path, a range should be treated as fully trimmed
and TRIMMED_BIT set when its start offset equals bb_first_free and
the end offset matches as well.

For example, on an ext4 filesystem mounted with -o discard, when a block
group's free space is freed back starting at bb_first_free (e.g. freed
as a single range, or freed in pieces with the final piece starting at
bb_first_free and merging with the rest of the group), this patch sets
EXT4_GROUP_INFO_WAS_TRIMMED_BIT. Before this patch, the existing logic
can hardly achieve this unless bb_first_free is 0. Therefore, this patch
avoids unnecessary trim work when fstrim is subsequently invoked.

Signed-off-by: Jinke Han <jinkehan@didiglobal.com>
---
 fs/ext4/mballoc.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/fs/ext4/mballoc.c b/fs/ext4/mballoc.c
index 81a4f45906d3..88d693328953 100644
--- a/fs/ext4/mballoc.c
+++ b/fs/ext4/mballoc.c
@@ -6932,8 +6932,9 @@ static int ext4_try_to_trim_range(struct super_block *sb,
 __acquires(ext4_group_lock_ptr(sb, e4b->bd_group))
 __releases(ext4_group_lock_ptr(sb, e4b->bd_group))
 {
-	ext4_grpblk_t next, count, free_count, last, origin_start;
+	ext4_grpblk_t next, count, free_count, last;
 	bool set_trimmed = false;
+	bool trim_from_head = false;
 	void *bitmap;
 
 	if (unlikely(EXT4_MB_GRP_BBITMAP_CORRUPT(e4b->bd_info)))
@@ -6941,10 +6942,11 @@ __releases(ext4_group_lock_ptr(sb, e4b->bd_group))
 
 	last = ext4_last_grp_cluster(sb, e4b->bd_group);
 	bitmap = e4b->bd_bitmap;
-	if (start == 0 && max >= last)
-		set_trimmed = true;
-	origin_start = start;
 	start = max(e4b->bd_info->bb_first_free, start);
+	if (start == e4b->bd_info->bb_first_free)
+		trim_from_head = true;
+	if (trim_from_head && max >= last)
+		set_trimmed = true;
 	count = 0;
 	free_count = 0;
 
@@ -6954,7 +6956,7 @@ __releases(ext4_group_lock_ptr(sb, e4b->bd_group))
 			break;
 
 		next = mb_find_next_bit(bitmap, last + 1, start);
-		if (origin_start == 0 && next >= last)
+		if (trim_from_head && next >= last)
 			set_trimmed = true;
 
 		if ((next - start) >= minblocks) {
-- 
2.43.0.1347.g2d31e89844

