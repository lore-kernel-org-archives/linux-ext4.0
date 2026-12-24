Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798155042;
	b=xc40nk/1bmZ45Nuh6MlQKu4ojwMR6qAwuCz338cEcVmpkwBZkPvfX+SXFk2qZKjvF+9K
	 mzztBTTYuphmVtAgUcdk/mp5gXqYYo9QnvR72D3N0JpawOXWBCGtmSbjubRHcOuH7YvbR
	 eEo5t2vuIXfmjL80tkUEnL1CrFVlJHvsiKWXDgv3S9lbUTRzSmGPRsqeqOZVSZmJw0Kxn
	 //vbZ9OzuzkXXxuo8XR+D7Tw37os/ubpfEZ8ZEjhk+Jm3a9gIQzULbAZAKLP5k0tVkZvj
	 hjtdcTiwivd41fJ4/tnodI0wKvb6OYmXUN9TMcskKW3avSGBUC1pRLuH9t3NJdGXZAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798155042;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=y+3kvLUPRh5QrSln7lI0bc5QZs/wjU2YDOKgJI+D0zI=;
	b=auKUYhcpcQszpELXHuFRkpJAjEsowIriHR/OojcC+vfmTgkfJABkQzZu1BVUWFs/gbV3
	 Ckp/VQuEa2sUvX1xBLjwznm2dhzrs/dQ2oKXQ7H4i0Peoyrh1q7r48ohiIlVmvL8rXbkQ
	 TFMVdZZ2xjpvAV3MbcEVUG5xDpzOb7QdPK4LsS1N/FVry6KeMQO/Vo2v/zdrYwzRFBn0H
	 lyBK9/wMCw3db1mtm9m+beahul6vYcLrFzvLWq6nzgaK+oJpQBfD5WT8848p+Nolro4c8
	 LpCOI7bWEyDs9AZpaX8YL3r0zPaUe5cyfOq9W9EYlPmwpFbjtllrIWbw6/hSdVmHDsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iaD1+MbU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88E70606A31A;
	Thu, 24 Dec 2026 23:30:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iaD1+MbU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798155042;
	b=i/jalKXFHJZLDU6C8QZBoua8hnehIztT7H47rF18McI528ESdTPwT1Mw4kqt/IpjEDZB
	 hTag4f5umlme52pw0Xal5/UHYHu8w+Kt755sQZrDB7KBIBOrCUgSJAMnupUoOZOikKdNu
	 yqY1SwGc9U3FkhazmzAb0rPSTxwQidISHoseEISCIWDoM1ytz2F7HHiV+/63z01Nf44gw
	 s75YpIuzgOLVzv1c+itIFJwKdTG0MzOto79NVuirTcZpg677ufL2yj8fXcU+o7z2DnoUH
	 b2lQXV0zdVGm3L+aoQbv+nzUDaBsODRC/HtQJ7+Y96eotKr6gQrCtuw1LBehoaVeM0A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798155042;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=y+3kvLUPRh5QrSln7lI0bc5QZs/wjU2YDOKgJI+D0zI=;
	b=Gz44XRMs108x4wMq/LOFcrNg2vt7swARnUa8M5oYLDJWngZbpztUvPZc/dZ8Fih49otb
	 HfOURtrtFyZu7LYuRWcoRzerfON8WjkxEbdOhM7BJm5nwJPLCsc8x7XQiejEk2xHOjc2n
	 zv6RjgWClR0/eyRfk7t0zOBulKqh84JHbAEEi4xuAJcSEMFBM/s0genGfN6NSJTQXAuwr
	 BlRLKw6A7z1wO9sLWaApN+/weICqBeQIvg0QvXquQNAyOWEj/VEmHATmOTIw/GrWNBm4p
	 +Fww6Y8qkxoOjbtGgEktDvzlU1fHvlV9VP1FfjL20BomSYqgdiJf0zTUoSMHXX56wYQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 94B951F000D9;
	Thu, 24 Dec 2026 23:30:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798155042;
	bh=y+3kvLUPRh5QrSln7lI0bc5QZs/wjU2YDOKgJI+D0zI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=iaD1+MbURc4Y5C01ZZewdRvsY4Mpy4WSCzcQnmWf1YjW6AeHOdSj2p7g0w8U0TEII
	 pLUY507nZJu7xa0YQ6rt6KwepzHKdR0Xx2iC5YsqsGj3oaVNFH4dSRzFuk5tbGV8rx
	 92BfpMM4Lhs5FPKUhnuc2c0b2UpB+9gxMv6vmluqXIQcpLTJrgk9F/ha9ODleXr9UF
	 lMm6ZJb8k5EDR15q2SAapDM06Tic7npfGabERyDytlXX8FENeBv/OawiXU6K8vmFbI
	 Vd0OkGhGpMHZPjwjHXrMrOUm5CmeQrxvgSwS8SfRbtzlCn+A9FoKaq8wor9SP99eaM
	 VXgZRrntdbg0A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DE1BD57716;
	Thu, 24 Dec 2026 23:30:40 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Fri, 25 Dec 2026 08:30:41 +0900
Subject: [PATCH] ext4: fix setting the corrupted flags of a block group
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261225-mb-corrupt-bit-v1-1-f725725e9fa1@samsung.com>
X-B4-Tracking: v=1; b=H4sIACCrLWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyMT3dwk3eT8oqLSghLdpMwSXWMzYwPTFBNTM0NzCyWgpoKi1LTMCrC
 B0bG1tQC8tJA6YAAAAA==
To: Theodore Ts'o <tytso@mit.edu>, 
 Andreas Dilger <adilger.kernel@dilger.ca>
Cc: Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
 Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Zhang Yi <yi.zhang@huawei.com>, Wang Shilong <wangshilong1991@gmail.com>, 
 linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org, pdaejun@gmail.com, 
 stable@vger.kernel.org, Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798155040; l=2417;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=GuiuvlffY6sUnFfsYC0OHCOIYqvnVSpyfk5uJqalJhI=;
 b=EAM37Jek75xLs3m2XW6/BCUcARHSHxEcnwFo1D16jiZZ1mB07VZZSckh3PKdG9uVb6qrV7oUe
 2oiqE9OqLGOBOKndxV3N7bms8Rsw/wvt9jD2xo+RvS+sq83ipPoroaa
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

ext4_mark_group_bitmap_corrupted() sets its flags in bb_state with
ext4_test_and_set_bit(), which is meant for on-disk bitmaps. All other
users of bb_state use the native helpers, such as test_bit().

On big-endian it sets a bit that no check reads. For example, ext4 keeps
allocating from a group in which it has found a double free.

On most architectures ext4_test_and_set_bit() is not atomic either. Two
tasks can both subtract the free count of the same group. Commit
9af0b3d12577 ("ext4: fix race when setting the bitmap corrupted flag")
was meant to prevent this. The helper can also undo a concurrent change
of another flag, such as EXT4_GROUP_INFO_NEED_INIT_BIT.

Use test_and_set_bit().

Fixes: 9af0b3d12577 ("ext4: fix race when setting the bitmap corrupted flag")
Cc: stable@vger.kernel.org
Suggested-by: Zhang Yi <yi.zhang@huawei.com>
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
On s390x under QEMU, 12 ext4 KUnit tests fail without this patch and all
pass with it. On x86_64 they pass either way. Stress tests on x86_64 with
4 CPUs hit both races without the patch, and neither with it.

Zhang Yi sent the same fix for the free count race in 2018:
https://lore.kernel.org/1545297741-49408-1-git-send-email-yi.zhang@huawei.com
---
 fs/ext4/super.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/ext4/super.c b/fs/ext4/super.c
index 880f664d6c..434ed50d95 100644
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -1167,16 +1167,16 @@ void ext4_mark_group_bitmap_corrupted(struct super_block *sb,
 	if (!grp || !gdp)
 		return;
 	if (flags & EXT4_GROUP_INFO_BBITMAP_CORRUPT) {
-		ret = ext4_test_and_set_bit(EXT4_GROUP_INFO_BBITMAP_CORRUPT_BIT,
-					    &grp->bb_state);
+		ret = test_and_set_bit(EXT4_GROUP_INFO_BBITMAP_CORRUPT_BIT,
+				       &grp->bb_state);
 		if (!ret)
 			percpu_counter_sub(&sbi->s_freeclusters_counter,
 					   grp->bb_free);
 	}
 
 	if (flags & EXT4_GROUP_INFO_IBITMAP_CORRUPT) {
-		ret = ext4_test_and_set_bit(EXT4_GROUP_INFO_IBITMAP_CORRUPT_BIT,
-					    &grp->bb_state);
+		ret = test_and_set_bit(EXT4_GROUP_INFO_IBITMAP_CORRUPT_BIT,
+				       &grp->bb_state);
 		if (!ret && gdp) {
 			int count;
 

---
base-commit: aceadbccd428fb8e6593b27a3091d961f80225d1
change-id: 20261224-mb-corrupt-bit-36305d456178

Best regards,
-- 
Daejun Park <daejun7.park@samsung.com>


