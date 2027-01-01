Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.202.70.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798801036;
	b=FJQ+Mw6zPCWbFLdBZUjNq0C9lMCQOKOSGhdLFNtMpo4Z5XxgDZ4j3usU2jdoqe/Y9yoX
	 QHR7TEH5UDAwRMHBf3LnQecwnAUsVlxF9UP2GVeax2lj/ett2VhzVgB+2dh4tSMeePH/s
	 bn+ZdZkbKKmWPbUW118XLG9FCGulpZ7KAJgcfhw/vywck2zS5NybXMTCIYzDDfbJrx2FF
	 3K/IMBRRxAlgNlrMKOeJKo7ES89dUn2CL9u5lcDJdGUSo42xicqS/ITb8aJ1Xa2xe2jza
	 IoVZZj7vFJqqlFa3ACK2jUsXGu2NegseFoXYxLF7E5URzCJaIcr8W+uFYvCWVO2wH4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798801036;
	h=DMARC-Filter:Received:Received:Received:Date:X-MD-Sfrom:X-MD-SrcIP:
	 From:To:CC:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent:X-Originating-IP:X-ClientProxiedBy:
	 DKIM-Signature;
	bh=FMyiUYqCVDn3/mvWXP5npAdIRUDJjG6kS+dcg4yhV0g=;
	b=WGjsS6ngXvB9ZSoXl7GplwV5A15Al9g3u4+cpIjrE8uv1Xchj+0tGUE0tJFOpC5SKSzk
	 NrBeWqNaXwu3DSUVkYIPjilfsHwmFICFBv1RCrRqnpQfbC0OAVC66jILp7wjumlwh7Mnk
	 REP54ZPAv1vrzXO1CvRUfzZgCOIhUKOXoYdOBiHODMzlvhoe5vB9jri6fy1IQvmieE4V4
	 /ckgRVwejdwcuTK0B5tH7ZHRikxJ3Ccmb+DA9gs0Yg4JFP8sCcd46CDEeYfY3fXrf/KKE
	 6VYUN6UvCgBs8XOWtZRUdI8RXLftFP+JRyB8q1cdOzYTI9TGpi1s40PCB3OxZ1SkDDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=didiglobal.com;
	spf=pass smtp.mailfrom=didiglobal.com;
	dkim=pass header.d=didiglobal.com header.i=@didiglobal.com header.a=rsa-sha256 header.s=2026 header.b=JVJnEoB3;
	arc=none smtp.remote-ip=111.202.70.124
Received: from mx9.didiglobal.com (mx9.didiglobal.com [111.202.70.124])
	by smtp.subspace.kernel.org (Postfix) with SMTP id 3037A606A31F
	for <linux-ext4@vger.kernel.org>; Fri,  1 Jan 2027 10:57:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3037A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=didiglobal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=didiglobal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=didiglobal.com header.i=@didiglobal.com header.a=rsa-sha256 header.s=2026 header.b=JVJnEoB3
Received: from mail.didiglobal.com (unknown [10.79.64.21])
	by mx9.didiglobal.com (MailData Gateway V2.8.8) with ESMTPS id 440D218B60CE11;
	Fri,  1 Jan 2027 18:56:55 +0800 (CST)
Received: from BJ01-ACTMBX-04.didichuxing.com (10.79.64.12) by
 BJ01-ACTMBX-02.didichuxing.com (10.79.64.21) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.45; Fri, 1 Jan 2027 18:56:54 +0800
Received: from didi-ThinkCentre-M920t-N000 (10.79.64.102) by
 BJ01-ACTMBX-04.didichuxing.com (10.79.64.12) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.45; Fri, 1 Jan 2027 18:56:54 +0800
Date: Fri, 1 Jan 2027 18:56:43 +0800
X-MD-Sfrom: jinkehan@didiglobal.com
X-MD-SrcIP: 10.79.64.21
From: Jinke Han <jinkehan@didiglobal.com>
To: <linux-ext4@vger.kernel.org>, Theodore Ts'o <tytso@mit.edu>, "Andreas
 Dilger" <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>, Ojaswin Mujoo <ojaswin@linux.ibm.com>, "Ritesh
 Harjani (IBM)" <ritesh.list@gmail.com>, Zhang Yi <yi.zhang@huawei.com>
CC: Jinke Han <jinkehan@didiglobal.com>
Subject: [PATCH] ext4: Fix missing set of trimmed flag in jbd2 discard path
Message-ID: <20270101105643.GA17779@didi-ThinkCentre-M920t-N000>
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
	s=2026; t=1798801017;
	bh=FMyiUYqCVDn3/mvWXP5npAdIRUDJjG6kS+dcg4yhV0g=;
	h=Date:From:To:CC:Subject:Message-ID:Content-Type;
	b=JVJnEoB3C7aIIuph3TgWAbDWNOKJSoM9cVJEXqr68xQRVxFSYOyqG7KiJmkDI9FNq
	 3145xTZU5WXw28+3vHOgC8OMERt8ofixSViEqLQDyfZxK89mDVmLN/eSmgckJ0wn7H
	 wXISuvkYtCE+GWR0vuQ1lqq4wq1//nfhjT+O2n1U=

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

