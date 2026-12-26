Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798275069;
	b=IZgZ2bhMAgUBfKazqfxKXkUkF7xJWH1MOVRYdENyZ2GZ5JYnzqu4zwP1p1MDgFM4gkJA
	 kSvCCWGvT/HBfq1RstRcJBtRHBanyOqJpvmwYUq5KseOHc5SOHNVqxnpQCxk3ffJaJdmd
	 J73q2wmVfeo8fYhl39VQCrUUoonaXDhEO0GMQQ1+l1JmGEmZOMhTkQDhrpMPVBEajw8MQ
	 MFlN2wQWKyR6xbIQz7CPhIcddui4W05Coc1HAYmqLifLjiX3Fk3b0dQx3DRhq6qjZPrih
	 SUfDBIv27vyawnE671WgbuLe50/dQhOgLpU+/0/vnzoV7qL0FmB8H4E/FA7qDJFO31w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798275069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fdSj0kR0ow4YmztEAcTu64bxIm3onrZawlg3k+Ph7Yo=;
	b=XZ/P5ysiD5rVJtBmjUAame1qdywi3Xh92Ix3TRmu4z5iTQhCRNSnkhl6pHbL+w3UcxCw
	 xbeQ6PSSlqbhCrI2lOT1cDzM9iB7s9sr13aBGW9nkJP4lx4VbvLF+MsOTSK5LZ+35Anyx
	 vBlMfaz5ST+W84lN7F7/mXBzdqf1PAQD1pQwOVaGPsAK91wU/tqa2mycRVPDJJSP8/CzB
	 vM5K6L98YFHjKzU6+JuQF8F/O6x1giYKNaPB8UJICvkBjGoGlGFKzbmZ/PwI3+/xk3QA4
	 0Kr/86dOC0EBSq3bv6hu8FC8MO5tgC61jACr28FBBSwFckvCGd2OP6mSIfYL0qyxgGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dvn5z2TE;
	arc=none smtp.remote-ip=74.125.229.139
Received: from mail-dl2-f11.google.com (mail-dl2-f11.google.com [74.125.229.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67C04606A31F
	for <linux-ext4@vger.kernel.org>; Sat, 26 Dec 2026 08:51:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67C04606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dvn5z2TE
Received: by mail-dl2-f11.google.com with SMTP id a92af1059eb24-1c06e85a231so94739c88.1
        for <linux-ext4@vger.kernel.org>; Sat, 26 Dec 2026 00:51:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798275068; x=1798879868; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fdSj0kR0ow4YmztEAcTu64bxIm3onrZawlg3k+Ph7Yo=;
        b=Dvn5z2TE3E1LgcMDpI/PMYb7bqQIP3AJpIpNMabV2VlQ5ptW9IKaYEiq+mPcH68Ksg
         4IcOsZa7m194vzsF5i+hgzNj0P1XY7f93Go5Pc3Tb+JSxTeiGN9T0ic76b3lDnniU5Mb
         of+YYuzj1gmcG12d4RSlRe/feRsuhexfV08tWbdIbDeRLx9EUPlArVtL/dKza55EOVt/
         Z8MHDFmUFXQGAzJJEX8FUf5iDhDkd/m6C4G3RSwM1qThQAlOYcR5+O98Lao6I5cXQ2ca
         KFvxtl9GFLr7P2YHXOWfTWP3CU/FlLXU2JArOUiLz5Gz8IuLkktmVUl1H/0oOkug4/wW
         +mDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798275068; x=1798879868;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fdSj0kR0ow4YmztEAcTu64bxIm3onrZawlg3k+Ph7Yo=;
        b=IA891gg2CZrViEGYa+ctH3VYYQEVPYuv9cPXVdSXDX7kv1lT2n7kTkah1YIrE23UTH
         MUWrzscp18V/UAmdOuHGN/KEoNLuQJjeSVlpn1U5DfCi054BBP394uXf2kJgufhjpkW7
         +kM88BcorjEdVw5uYm1ZHOLfIktpfMXyiQub+5Ino44eQAn0sohu76tmZS4ymMpjSkvO
         bzkGoDC2OLlAU4ndQSB1I+/65XKccDLDvurqfAO/f4FLHNaz71RaXuWtf2GhCk3IDLX0
         f9+pQxZsmYBNg1or3IpzvCkI5fT5quQCEBoQokTQegfZqIIJwGSO69fzs57noiIfmYNT
         icMQ==
X-Forwarded-Encrypted: i=1; AL+hErHPGzMP7oigzL2ORnSnAux7u5k4//yptuh/GiJzePrjoz6rvSfU9iMIJb2AevbasAZqFhD89gXalWNn@vger.kernel.org
X-Gm-Message-State: AB4q+uEL8LpMVljcygeyaswkNBqLACoM+yKO2JREgumF2Y+TISexxkYz
	GsxMWXHV1dCgsoXdiPGzBgHlSSqgfoubORusFnTHbJKLd6B4usOo1Tp1
X-Gm-Gg: AZFdTZc055cObg24jUTkwphKrLI+Xm0wym6Lv8ijmJT1PpgsUnUlp2whCqllfgX20bn
	aU+pma+/sdK3ZdQarPO7o9vnoQb2N1eaHdfWeuo6rJwaMSySRTAMeDpFvwR28Xozt0cOchIT32i
	Pqgi/ajZpGcIT08aGd9oWK7AFTTImo3h6+C9fvtmn/lDALp/EN8P37dbuNZNELoyi3JBeX8FmyE
	jwILNMo9564XHSzY+v2POy2j8m2YZAPSAdv9pjkVua4KHOBKpLYthvAX6oSIKdV/zcF1jGwwbVQ
	qs7sWvpKII8J3pLEziTLD7TrrPzoaw6Q3vv+cC/bcaThJpbbdsm3Q/PidOEWRmduorz9XEeF/AP
	cZKoudkCx7FP/KkHi/Eg7AIVN9FktrHgwAoJjxqPRwH+MMS6nMmpr9iyf3AtupWv5USr0cYOrCG
	EIPNr0JhUUaXjzL/Wp3o2/+WHknVoDN6qlS7AdqmbcV2+CsIoywzhGTIvgD5M72xvAO7baqHAkc
	7fDFqa1EhZqdcbUJx3ZsfXgSNP9vpSqo/qOC/0j3OoqCqp2W99FoA86ChMRLOsWKH+Sd9/dXDva
	BArKxrMAojQreNRhaqIaxPPVn6fuWVrtSubNMEq4YSogf7wfv50Wh4UlPLwcqg==
X-Received: by 2002:a05:7300:fd13:b0:38a:b66c:f8ef with SMTP id 5a478bee46e88-38b181e8bbbmr24868936eec.2.1798275068238;
        Sat, 26 Dec 2026 00:51:08 -0800 (PST)
Received: from kernel-lab.tail5e91bb.ts.net ([38.80.189.151])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm83195210eec.24.2026.12.26.00.51.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:51:07 -0800 (PST)
From: Yingjie Wang <flashhhhha@gmail.com>
To: Theodore Ts'o <tytso@mit.edu>
Cc: Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	linux-ext4@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ext4: fix BUG_ON when mb_group_prealloc is set to 0 during allocation
Date: Sat, 26 Dec 2026 16:51:01 +0800
Message-ID: <20261226085102.4073327-1-flashhhhha@gmail.com>
X-Mailer: git-send-email 2.43.0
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

ext4_mb_group_or_file() uses group preallocation only when
s_mb_group_prealloc is not 0.  ext4_mb_normalize_group_request() then
reads s_mb_group_prealloc again for the goal length.  If 0 is written to
/sys/fs/ext4/<disk>/mb_group_prealloc in between, the goal length becomes
0, ext4_mb_use_best_found() cuts the extent it found down to 0 clusters,
and the allocation ends in

  kernel BUG at fs/ext4/mballoc.c:4211!
  RIP: 0010:ext4_mb_mark_diskspace_used+0x660/0x800
  Call Trace:
   ext4_mb_new_blocks+0x922/0x48a0
   ext4_ext_map_blocks+0x1a2c/0x5240
   ext4_map_create_blocks+0xe3/0x580
   ext4_map_blocks+0xb47/0x13e0
   ext4_do_writepages+0x1e30/0x3ed0
   ext4_writepages+0x368/0x7b0
   ...

which is BUG_ON(ac->ac_b_ex.fe_len <= 0).  After that, other writers to
the file system hang.

Commit ebbe027797f6 ("ext4: use stream-alloc when mb_group_prealloc set
to zero") fixed the same crash for a value that is already 0 when the
allocation starts, but not for one that changes after the check.

Read the value once in ext4_mb_normalize_group_request() and, if it is
0, keep the goal at the length of the request, as set up by
ext4_mb_initialize_context().  Such a request is then allocated without
any extra blocks for the group.

Fixes: ebbe027797f6 ("ext4: use stream-alloc when mb_group_prealloc set to zero")
Signed-off-by: Yingjie Wang <flashhhhha@gmail.com>
---
Only root can write mb_group_prealloc, and the window is small: a single
write of 0 is unlikely to hit it (990 of them, one every 40 ms, did not),
but a tight loop writing 512 and 0 hits it in about a second.

Tested on ext4 dev aceadbccd428 in x86_64 QEMU guests with KASAN, with
8 threads writing and fsyncing small files during that loop:

 - without the patch: the BUG above on 4k, 1k and bigalloc file systems;
 - with it: no report in 40 seconds on each of them, e2fsck is clean and
   the file contents are correct.  A counter in a test build showed that
   the second read did return 0 more than 100 times;
 - with a constant 512 or 0: same kind of preallocation as before.

The ext4 KUnit tests pass.

 fs/ext4/mballoc.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/mballoc.c b/fs/ext4/mballoc.c
index 81a4f45906d3..52ee96c7c7c1 100644
--- a/fs/ext4/mballoc.c
+++ b/fs/ext4/mballoc.c
@@ -4319,9 +4319,12 @@ static void ext4_mb_normalize_group_request(struct ext4_allocation_context *ac)
 {
 	struct super_block *sb = ac->ac_sb;
 	struct ext4_locality_group *lg = ac->ac_lg;
+	unsigned int goal = READ_ONCE(EXT4_SB(sb)->s_mb_group_prealloc);
 
 	BUG_ON(lg == NULL);
-	ac->ac_g_ex.fe_len = EXT4_SB(sb)->s_mb_group_prealloc;
+	/* it may have been set to 0 since ext4_mb_group_or_file() checked it */
+	if (goal)
+		ac->ac_g_ex.fe_len = goal;
 	mb_debug(sb, "goal %u blocks for locality group\n", ac->ac_g_ex.fe_len);
 }
 

base-commit: aceadbccd428fb8e6593b27a3091d961f80225d1
-- 
2.43.0

