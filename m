Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391000;
	b=xtxZyv+yK1gHh2ktFVDJ3vEeuQ3U8ahhP6kUhV1M92z+A8LcRo0y4Hszw6wwqAowWDX1
	 62CdzVCcFaRyukiILeTtnETcjKUDpJNooNdTksnDdy5LvXXNuTYjH3Yo9uAveY+C6hOAx
	 wCYnhsy3QwP63jUCLRQFIwyegbTk4Gbn5PYT4GpChr9YLpDODZcvuP0yQ7Yo7k6uM8sTV
	 /xpNutF5r91rtn4WQaHzSsZGUjjWY/UxlIYC1xD0RYVDo516x4g0YmRQHMuQvHLH7lfVO
	 CLR8B29WfJ9QDrXvVk/lV2HsCMUq2DA6ZHY9W9SLUnrQ4m6BIwSGBWNjWYbUO8w4f7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GllhIYXY0SEMa9VVC1RLcbh4DgWvjbD5OD3GzKivCyY=;
	b=aYPH3zG/8KhaC+HgHYFZhfllGsSaaJ21qWVRUiPAoIMQOb4pZEAIYLBkVRyB/sv9sjrZ
	 7znJ9GwCTHKG8RrBGIW6o3WA7jG1QJKXXXo9mBy8fmETkr3izNymKf6xrfMejnBZBM0Jp
	 ZmcniSBj0lem4ziCZhiVmd0COS0M73SnsjdwQ8PrDx5mQLZeAxjRlOxeHb0tv0JLDsqLO
	 XOKdgbSw7Br46QYD9CmnbfRq5G5LoVu3HJqwt1KouA7mo9for6NBO7SOY9QdWebV7350p
	 Jxk1aUSSB7r8XbgYwJcqVp7FlqxP7aURnxij9F81UjVdviTp/InRedlnLJhO9Bdl7Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w9MLrNrC;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6379606A335
	for <linux-ext4@vger.kernel.org>; Fri,  4 Dec 2026 13:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6379606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w9MLrNrC
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8b67f25e6e1so504151b3a.0
        for <linux-ext4@vger.kernel.org>; Fri, 04 Dec 2026 05:29:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796390999; x=1796995799; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GllhIYXY0SEMa9VVC1RLcbh4DgWvjbD5OD3GzKivCyY=;
        b=w9MLrNrCan+Ao71hzGEIvhQcpYxnTeN6B92jIl0EFsiichwjRLo4wGT27hnIpJJadM
         vdtPYoysH2O1nxeEXgoo7/xdVMe6zq17OziCMMGW5uHcQydZov1TO58vpq5VH8ddG8R+
         DQw+5WBwPITtQKbtneO8zaJ5fb7zwFqrhZ7uH++QdqfPrytjBJSgbV9oypfT1xj6MREz
         IkFEjh4fdIllxKFWB2x34SCc123mP9paxKFXNiKz1tfI0wTstfMV2/bfhjTeGMIPlY8c
         enz2UXE/cuGSwpbHIi5dcyYHtUdmp8C9W1rogG8+8zFcKg+D0MWQOP7aqSsPHjNv646e
         0APQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796390999; x=1796995799;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GllhIYXY0SEMa9VVC1RLcbh4DgWvjbD5OD3GzKivCyY=;
        b=obooN4jj09glUXg0aV9yDIqI39AHA6Awv42NznTWbS/NVB8xHBO+KUT4jYWhgnyMQz
         z2rsIwKP+dsW0WoG+44CZANGI+UNB4TKqQ+Zh/tQbfJEzlxmfN6IUu6qZ13EKXtM14Az
         Ohs3oNUMps6utkcsAByZHSn8spFKouPLT0ni5A3+2Jj2/uL9rJwrOKOOxyNndxtEJzvr
         ZJ1lgn5oxukI9QpwAoG6YXCjWTJtAIJcaClhohXms0y4ZFR8zExf2BZr2e2aI0g0PEy7
         vuIIP1wzswNdrqri6dDYJwKTKLDEf5I2vqJwHC/fDpDPlCh9aKrIFQIL5nmTrUhqDaVi
         SkzQ==
X-Forwarded-Encrypted: i=1; AL+hErGhxKaO9v4tW+MO+nEohrE0cblQYSecLrWTott74ZDR8TVUYzA/ogX0XT/+Od28rPdti5Y0NPxMNOs1@vger.kernel.org
X-Gm-Message-State: APuU4Z+KT97GifIeft7F2Sgp0FIHrpplelbmy1E6a/b0cFlJSMpgLxhG
	SSanZW+7UX+KJmr4eqh7LY8qnrIQzmOiE84+mOP4YVHv5fcLgdouDcUO
X-Gm-Gg: AZFdTZeK0ESFmBMxWYh3uyszBEJaLJ+GIc3ibl4Otl6L1fxxRw4ywWXWLtvpovqKsRv
	bzZiTzklQt8NJtOosNriQMiWc7jEDesyofO8GkeID/QFGFpDJQnu1dNWzPk6VCWZPUeTibepeO6
	MwxQdTT7p8tEnM9GbxyC5kiwG/Db4C/asIrYMNuzIYWkQXbgJdjkzbLev4L0hQCcOi/zLperbmJ
	KxmwXDGEpeoUi2+Hj58eQw/L+Vd00LD9R+fi/mykEELtI1rq/2mSGFq/V3zQ4HpHxGcNeixOwqU
	vywOm3Jgfh+8iscZenLsg5avfG6hQ7rovYIHuCWsAHWj7mlNIQ4L8gBGdYppcIVL4ur6khxCfex
	aDZAPgXnujbhfqHeP8MWVtvpF+uCCwfTejU3btJLTgLqIDu0zr8xelI7gURMBknoQS+xEnjSbPR
	LBY7Itg+l2xCY7up5xqcSxSLQdL2J6yq7/Dsjwh69t0DHerb4jL8RDE/xrQYWKuWE20cetftNjz
	s6DgnNymxYfP9DySkZ4eK3y3sKtQVpg9uh9e8h+E5Ri9o5557h0OncM5MUloPOS3aZTD9+PPaWM
	u3Souavl3LyBE//Q692N0jF8cbrXIO8v3yI9SW1eZBGDi67s3lpry4ceveAmAZBKhFySoo8Bu6A
	+y1WcN2ZngM/s0Ix4NwqO9wkOtalQXlqAzJn07AM5g3/AYu/mTw1yXHlBrmzRl8S1yJbFNIKRuc
	jfAyhuokmE4w==
X-Received: by 2002:a05:6a00:124d:b0:8dd:1ff5:102a with SMTP id d2e1a72fcca58-8de2d42b05amr1820357b3a.22.1796390998914;
        Fri, 04 Dec 2026 05:29:58 -0800 (PST)
Received: from localhost.localdomain (2001-b011-7000-3d77-b9b5-b27a-add8-11f0.dynamic-ip6.hinet.net. [2001:b011:7000:3d77:b9b5:b27a:add8:11f0])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de1348e8a5sm1549576b3a.47.2026.12.04.05.29.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 05:29:57 -0800 (PST)
From: Jyun-An Chen <jun930436@gmail.com>
To: Theodore Ts'o <tytso@mit.edu>,
	linux-ext4@vger.kernel.org
Cc: Andreas Dilger <adilger.kernel@dilger.ca>,
	Jan Kara <jack@suse.cz>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	Jyun-An Chen <jun930436@gmail.com>
Subject: [PATCH] ext4: stop walking the whole fsmap meta_list for every extent
Date: Fri,  4 Dec 2026 21:29:15 +0800
Message-ID: <20261204132915.73095-1-jun930436@gmail.com>
X-Mailer: git-send-email 2.50.1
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

ext4_getfsmap_datadev_helper() is called once per free extent and
ext4_getfsmap_meta_helper() once per block group that starts with used
blocks.  Both walk the entire remaining gfi_meta_list on every call,
although the list is sorted by fmr_physical (list_sort() in
ext4_getfsmap_find_fixed_metadata(), and entries are only ever removed
afterwards).  A GETFSMAP query therefore costs
O(free extents * fixed metadata extents).

For example, a 4 TiB filesystem (default mkfs, flex_bg=16) has 6210
merged fixed metadata extents; with 200k free-space fragments near the
start of the device, a single GETFSMAP call returns 408k records.
GETFSMAP needs no privileges.

Stop each walk at the first extent that starts beyond both the current
range (fsb for the free-extent case, fs_end for the metadata case) and
gfi_next_fsblk.  Because the list is sorted, no later extent can satisfy
either branch, and since neither branch runs again, gfi_next_fsblk and
the local fsb cannot change for the rest of the walk.  The output is
therefore unchanged.

Time for one GETFSMAP call returning all records, measured in QEMU
(TCG, arm64) with and without this patch:

  image                                   before     after
  4 TiB, 200k free fragments near start   92.7 s     3.6 s
  1 TiB, 200k free fragments near start    3.6 s     0.94 s
  4 TiB, mostly allocated (meta_helper)   17.2 s    13.0 s

Assisted-by: Claude Code:claude-opus-5-5
Signed-off-by: Jyun-An Chen <jun930436@gmail.com>
---
 fs/ext4/fsmap.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/ext4/fsmap.c b/fs/ext4/fsmap.c
index f41c2298d196..914661240177 100644
--- a/fs/ext4/fsmap.c
+++ b/fs/ext4/fsmap.c
@@ -208,6 +208,9 @@ static int ext4_getfsmap_meta_helper(struct super_block *sb,
 	 * partially/fully overlap with the query range
 	 */
 	list_for_each_entry_safe(p, tmp, &info->gfi_meta_list, fmr_list) {
+		if (p->fmr_physical > fs_end &&
+		    p->fmr_physical > info->gfi_next_fsblk)
+			break;
 		if (p->fmr_physical + p->fmr_length <= info->gfi_next_fsblk) {
 			list_del(&p->fmr_list);
 			kfree(p);
@@ -278,6 +281,9 @@ static int ext4_getfsmap_datadev_helper(struct super_block *sb,
 
 	/* Merge in any relevant extents from the meta_list */
 	list_for_each_entry_safe(p, tmp, &info->gfi_meta_list, fmr_list) {
+		if (p->fmr_physical >= fsb &&
+		    p->fmr_physical > info->gfi_next_fsblk)
+			break;
 		if (p->fmr_physical + p->fmr_length <= info->gfi_next_fsblk) {
 			list_del(&p->fmr_list);
 			kfree(p);

base-commit: aceadbccd428fb8e6593b27a3091d961f80225d1
