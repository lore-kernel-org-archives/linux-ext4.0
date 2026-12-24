Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798074235;
	b=BO1HzddA1QBxWCAmw/cuWZNwXX24MbBv6/IuCmaspAExsUJzUQG8jGkoeueIuHbAVzOZ
	 FtDhg+Gwfwu2KbNn/eR8ndJOM88BwrxgA2UNlaWnwWPadimKAcN7Y4lQMGHxEPbXywd4Z
	 TXXi6dN3TgLn8BAZ6EhofpMU6PG5e2zJA7ux78FcIFffmzLtkpbsNrPe/LhE+XgubixYo
	 tccRlHe8wkxstv4lyd3/qEd42LhXXGOaHEvZkT3u956u+946Ba1z5J++TsHlmLYGUmTfL
	 gP7ezGtIcHDMuUcn2ynMsk78Rcg0b1YcYhgF1BipHztb1fwKYcEEOCmgmPovgig5Uvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074235;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XywFQ0aDL4z6cwDJfFJoudq32XeWhD3vhu74E6vjVBk=;
	b=X8Eyp1pyqAywMAEc7LXkcllo3HI01eJCHKaZa3tkV0q6wO72P8K3bMW+rReU1X42iuyD
	 YdoJad2vrsPOLDZPdi4P06TPo5SSPMmc+aDWY7rqT82DX5a33ir86EESfpsh5pBca5yad
	 AxGgRlco5Eml9zGu1QT7d0E4sAh/OOrvYpE+DUFjN4mGAyCiMc/xT7d4P42AcepmZUfdf
	 eqIk9FaCDTTBUo+6BpKgCPjcXVIyAu35ig12yRQUQ2w8cR7MRoj2WDC43LYgsgpWQiixv
	 DqIzQizLv9VvfkfsyOG6NewerNapmb5l58JdFMHsIvSFkARRJW+doQfMDwIJfZNRFeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CwIMIqZi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF77C606A68F;
	Thu, 24 Dec 2026 01:03:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CwIMIqZi
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798074235;
	b=Nio6tRWt5smTBnI3z5CW9uO0kgJs5aezOr5RqX4gs/ZArBIZh6OKwS8zv9OANZ5I7J3v
	 Xo8mHR44hNiOTmIalXtef55E9UVh0Oevo1nUZijnlbN5T6A+B+eXIAG/Iz3sC1bQMmUdi
	 8T41Ws7Figzct0Rhdwt7HsEK7gM4Ge7KY4cpSL5b/rml3KiMJdtHXNHa6gmHO1gENkK0J
	 QWaDrD1pd4vWLquIkwHfPoiAPMzT2p5tWKMYSyRnpFoJdybu6tDmOmtEn51QIneZJtIjU
	 tji3+LpQ/IO31J4lpcuZV8AQ9d492zcYjNBf/e2A7KXLsh0D4iI+pgEw1UK20yOTxyQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798074235;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XywFQ0aDL4z6cwDJfFJoudq32XeWhD3vhu74E6vjVBk=;
	b=0b1YbWq4i/OjVjIboUs7lhW8MAvK72w9i/eMQCi5FX6ej4YWTw3jNcZal+ANv7yEtq25
	 POFfD+F5VD/SJxZwPzVYdqKKAqxpbrjNGyXwJw52YsIiRO92C1zwzBc476kT4ELA8GqT3
	 fjzikenIVeoay2LG4V1v44wnjAJHk3dtIS3KkjuZY2RcKaRVq4kj8FjkGvpJ7El5lpiFZ
	 xWBj0gDlxjFVc20iEvemTXJf2x37X8NIt0O0pzjyPwrmlT+Gz7qkeSj2YatsLjtk5CH4S
	 qqrkYEgFnWZqW8EC/NO2WFWHFA8I6Mo6KPvNKGG9i4OyY+abCt6lA5mIzI/ZI+055oA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 30A6D1F000DB;
	Thu, 24 Dec 2026 01:03:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798074235;
	bh=XywFQ0aDL4z6cwDJfFJoudq32XeWhD3vhu74E6vjVBk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CwIMIqZi1Yd2xQVEkqwrfHQmV+3ITESaPmTphsGk5P/OgDxLZaeQUCNKGsC6hWs+p
	 52TIgra4LqlkcJdK4xan++WWVgvEwK7VvsE/+KVa/uBGeHP/P/CEnn1hPHK5jSjfyv
	 IMk+dQu6J+l3qPhghx3fzzel5Yl3VGdDfF4nqpWvR6412tQfMqGWpGHjK7twRnI3/r
	 cFDYCcUzxw2IO9dSiNVxgb0Jrz6m0fbcNIn3UnWsO83G3wZ9u+4CXEbZT4wXOvyqbz
	 GkOsMq1W1xq/IwRE/5FxGF54oZt4TA22NhPxJB2M/1mYAFssEIdsuXPWD6UrhbeF/F
	 1UUJweJZ36Jzw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B375D57269;
	Thu, 24 Dec 2026 01:03:54 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Thu, 24 Dec 2026 10:03:57 +0900
Subject: [PATCH 6/7] ext4: search before the goal when allocating in fast
 commit replay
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
Message-Id: <20261224-ext4-fc-replay-blocks-v1-6-d7d9c0b6c54f@samsung.com>
References: <20261224-ext4-fc-replay-blocks-v1-0-d7d9c0b6c54f@samsung.com>
In-Reply-To: <20261224-ext4-fc-replay-blocks-v1-0-d7d9c0b6c54f@samsung.com>
To: Theodore Ts'o <tytso@mit.edu>, linux-ext4@vger.kernel.org
Cc: Andreas Dilger <adilger.kernel@dilger.ca>, 
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
 Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Zhang Yi <yi.zhang@huawei.com>, 
 Harshad Shirwadkar <harshadshirwadkar@gmail.com>, 
 Daejun Park <pdaejun@gmail.com>, stable@vger.kernel.org, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798074231; l=1612;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=ztK0WJEQWZASjk9Vj7C8OUDONC2+kfcbSw12Hnfu1g0=;
 b=DzPjG8GH2HGblZEKSxwARSLSUB83rE0E7ulCvhh6Ji+Oih7zGcZGAz2/HdiBy3n077ej7LPdK
 d+F1aFuCPSEA6VSplpzMssSv8KtdgvyvDA76ZRAUK68Fghcy+EF0OSU
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

ext4_mb_new_blocks_simple() starts at the goal block. Commit
19a043bb1fd1 ("ext4: try all groups in ext4_mb_new_blocks_simple") made
it walk through all groups, but it never returns to the clusters before
the goal in the first group. If only those are free, it fails with
ENOSPC.

This makes the journal recovery fail, and the file system cannot be
mounted after a crash. It needs an almost full file system and a replay
that allocates a block. I triggered it with reserved_clusters set to 0.

Visit the first group once more at the end, from its first cluster.

Fixes: 8016e29f4362 ("ext4: fast commit recovery path")
Cc: stable@vger.kernel.org
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
Not fixed here: if a corrupted bitmap has block 0 free, the allocator
can return block 0 without an error. A goal in a later group can already
do that without this patch.
---
 fs/ext4/mballoc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/mballoc.c b/fs/ext4/mballoc.c
index 20466c0b6f..05ba42aaad 100644
--- a/fs/ext4/mballoc.c
+++ b/fs/ext4/mballoc.c
@@ -6188,7 +6188,8 @@ ext4_mb_new_blocks_simple(struct ext4_allocation_request *ar, int *errp)
 
 	ar->len = 0;
 	ext4_get_group_no_and_offset(sb, goal, &group, &blkoff);
-	for (nr = ext4_get_groups_count(sb); nr > 0; nr--) {
+	/* The last round searches the clusters before the goal in its group. */
+	for (nr = ext4_get_groups_count(sb) + 1; nr > 0; nr--) {
 		bitmap_bh = ext4_read_block_bitmap(sb, group);
 		if (IS_ERR(bitmap_bh)) {
 			*errp = PTR_ERR(bitmap_bh);

-- 
2.43.0


