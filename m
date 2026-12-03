Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796303186;
	b=Rark1ZSZvFBDG2n89Xzrp4C7A0VzipUY0+YDRkscSoPhvw9f7JL8gBmbfIGNb8O6/YTz
	 EBN8S9ms6d1VQONxOcDp582Y9VuNoezM6dloiT9l2XbnQ4hHoHhjL99PzsCJhBaG1l7Fa
	 xcngHL+8rchsS/NQg2HywCCAyYEuqYs2aBpXrzLLGn5byK4awSjVnm0Cz+a/PdDje63+r
	 8ffuXPvggnAjAWHcF3wDU+ibOXlsaH2s1xM8BqFT0VtqvVveQ/I4OKioQYxSxMT0BO5TE
	 xW2WIBXIga9056Js8AKs3AZNAJ7KvafF11fHD0dh/T044v/s5aSgAKj6xXA6fQeRvrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796303186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jfBX3rYlZ1IPDXtJ1NB70Zb00ZVrDsV4r12sY6UKNeo=;
	b=5H6RoeK1CL1U7erOuHKQRM2tZQY/ghlFcffIz0a5mLag8q5wYZNY44vcFo3rf9bFwwFl
	 6baburd9tg7E9z2GO7CpYsqdxE1gHXCUa+8j8YZyPjQXI7UD26yJ+MWZn8rWVAx/4k20E
	 QKzoo5q6NMH3bh8nUGxu5GDYyrbxDKpRRa3u84xGLX0z61UT4Mde4VvdnykeUFdvWnRbj
	 /a8PNsxa86gv8HKndSUZ3nckLCrCtrrmrzVS72iayZiknSI+ZIq6BT+UgeeTd2ZQrModQ
	 /L/QpJq6PHBkkwgTq/wsu9b/7Yj/j9/weLKsOM1vP6OTMhfJ7SPgQs3efl7yIvKtQ3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q7OWpD63;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F097D606A32F
	for <linux-ext4@vger.kernel.org>; Thu,  3 Dec 2026 13:06:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F097D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q7OWpD63
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f046b0adc0so84784885ad.1
        for <linux-ext4@vger.kernel.org>; Thu, 03 Dec 2026 05:06:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796303185; x=1796907985; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jfBX3rYlZ1IPDXtJ1NB70Zb00ZVrDsV4r12sY6UKNeo=;
        b=Q7OWpD634FCTmf+Mnkj0pxSLnVmzMSBiIFnSxYyWjX9nFZd2bsZSQ++CYEd9gs5FBr
         9n/LU57JfxWZ1nsLp5Jb6fSZjcHGDbXJEXvPT87TOg13xVKvDQH7wedJd+94whH46UTI
         tDWWZ9R1BM73i32d3a9YF2Mum+a5S9/DrG9+AarrX/Yth2x13kktUUVkRu+g73k1/cPm
         vmxJEeEu7DSt0rHWpxqKdy1lFeCzd44rp3bQsrZSJE7cus21Sj2ygx0RzYxwDK5aBZxX
         vTOUcZZV2qW3bqkE2Wzk6GaUQmS7MIUtn9KltYa+vBVMI+lBz8+sQY6F58p0vWnsgWbZ
         l8WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796303185; x=1796907985;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jfBX3rYlZ1IPDXtJ1NB70Zb00ZVrDsV4r12sY6UKNeo=;
        b=T9grmxZdR6V5QfX+VohMSbDkHy+f+xlgEO9AUxj5ONFxn0Thm+1leKDkcn3pJmg8S1
         /NoweJQMXN2F3FvWIGXHLFxWNw5eoD1JjjEOBFg8BVaTd9qBtqqXeKuwiyBpx9CITWba
         tAQr5k+N79kAHB3l1WA7J51Dc0MxHP91IkPfl8Gs9LG4+XP1/8a4ZrpuyeuvD5wrmM8Y
         ENtxjiEBtonM75NmxYExF9ASEhEnqq6sJe0Ah4/dn3b90zpf9voBS42Vsf0MdukSINiI
         RjJ6uQv9yG9riGMc5DkaIki+QmTUrbIRhZ6/b2qcoLP15lSSZQZmTb1CLOQnrpWIolDs
         YiGA==
X-Forwarded-Encrypted: i=1; AL+hErE+Mg/MUYnoQLP18NcAaeiZL64tLlM7/YhxpVYvodSu7I4+l2GMEHqyM4+l/7HVMZpQ8KpI75jbXHlI@vger.kernel.org
X-Gm-Message-State: APuU4Z8onffb38cNdqrrfkjHEjYDcDDPkTpVLwiyNyKUeyM/N0pyTuPD
	PkZAwHE/B6Pnz5WC64XGatzD9rFF3xtwogyy5FtW/6AkgC17ftdogGQJ
X-Gm-Gg: AZFdTZcggFGB/SvXAgfPKC09IG8gCkAptXlkYITyqlpuakzv7QijTu8tnSYFut40Rv8
	UeWqbFXG2NYOAb+pauGfk8wWYQK1msZ/llGjIlrNifuvk0nhy517zch8f1qYIKgAmGRJYaWoI74
	IYXS8cTvQ3+OxV2O4wWw0C5QO2HTrvwMqBqLsoqjlp+yKJJOhZ0GUj4+rswVpfKi/XRvOaiU1l5
	M3SqHsUoJSTjZI8hCPeRUr9zYMr5okLPY9zh+C1DblCtrbcU2m3TJ1keqoN6xfDZN1nkZhsPvfg
	DQgLjGhfxri+0yMTT387edDjQaWZHarM56H4EXZqxJi0RRfHTGaS/ivlKbWyDlYzt5oTDWq1XF8
	jhyx/D3NndXYV9RhA5Dn3e1yujy9nsfm2P+0mu0fShOpRfeL9kXgTeLmfyJRq3VRCC3mGSS1ORZ
	o+LK2r/1wFYH8kcv4L6qnXd3jJPLTgLE/eWMsf/luPPxlg0u/lhSinBcGRE26MrUnNHpPHAqgDv
	mYDZsql9FJb8NWQ3VHqCGmGBAS0ABPkrymOWB1ZRkLek0tRG+O/smOUZCnpHb9s8JQabwypmMeY
	5XjznGiZipRPkMfI1djpJov2Iw==
X-Received: by 2002:a17:902:dacc:b0:2ea:19bc:2fe2 with SMTP id d9443c01a7336-2f03ef59bf0mr448851755ad.10.1796303185076;
        Thu, 03 Dec 2026 05:06:25 -0800 (PST)
Received: from localhost.localdomain ([2404:c140:2100:6::1b:9648])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d028a54sm22209945a12.18.2026.12.03.05.06.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 05:06:24 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: tytso@mit.edu,
	adilger.kernel@dilger.ca
Cc: jack@suse.cz,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	hughd@google.com,
	david@fromorbit.com,
	linux-ext4@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/2] ext4: fix the fast commit range of a punched hole
Date: Thu,  3 Dec 2026 21:06:07 +0800
Message-ID: <20261203130608.64892-2-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261203130608.64892-1-dingf3ng@gmail.com>
References: <20261203130608.64892-1-dingf3ng@gmail.com>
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

ext4_fc_track_range() takes an inclusive end block: __track_range()
records end - start + 1 blocks. ext4_punch_hole() passes end_lblk, the
first block after the hole, so fast commit tracks one block more than
the punch removed, and it is called even when the hole covers no whole
block.

The extra block also wraps the length: with huge_file, s_maxbytes is
0xffffffff blocks, so a hole from block 0 to s_maxbytes records a
length of 0, which ext4_fc_snapshot_inode_data() reads as no change to
the file's blocks. Today the hole stops at the block that holds i_size,
so only a file that large gets there; the next patch lets the hole run
to s_maxbytes on any file.

Track [start_lblk, end_lblk - 1], and only when blocks were removed.
Keep queueing the inode for every punch, which the call at the end did
for a hole within one block, by tracking the inode before the removal.

Fixes: aa75f4d3daae ("ext4: main fast-commit commit path")
Signed-off-by: Ding Feng <dingf3ng@gmail.com>
---
 fs/ext4/inode.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 07a62d856..26cf00ff8 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -5426,10 +5426,10 @@ int ext4_punch_hole(struct file *file, loff_t offset, loff_t length)
 	start_lblk = EXT4_B_TO_LBLK(inode, offset);
 	end_lblk = end >> inode->i_blkbits;
 
+	ext4_fc_track_inode(handle, inode);
 	if (end_lblk > start_lblk) {
 		ext4_lblk_t hole_len = end_lblk - start_lblk;
 
-		ext4_fc_track_inode(handle, inode);
 		ext4_check_map_extents_env(inode);
 		down_write(&EXT4_I(inode)->i_data_sem);
 		ext4_discard_preallocations(inode);
@@ -5450,8 +5450,8 @@ int ext4_punch_hole(struct file *file, loff_t offset, loff_t length)
 		ext4_es_insert_extent(inode, start_lblk, hole_len, ~0,
 				      EXTENT_STATUS_HOLE, 0);
 		up_write(&EXT4_I(inode)->i_data_sem);
+		ext4_fc_track_range(handle, inode, start_lblk, end_lblk - 1);
 	}
-	ext4_fc_track_range(handle, inode, start_lblk, end_lblk);
 
 	ret = ext4_mark_inode_dirty(handle, inode);
 	if (unlikely(ret))
-- 
2.39.5

