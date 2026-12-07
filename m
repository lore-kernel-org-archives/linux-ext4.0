Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654773;
	b=FkQltIIlUUxN3xgTL3/ggWPFIP8ruUhAjPZNqZT96s1jP320mRta5BVKv3zWyhK9NNvi
	 hm++9Guf/+0u2Xx+G3POZkeM5Y8URwL2XfFYp3XjlIOzEbCUYcbaM90ViXRus8KdwAL8D
	 x3KXQko0GvKOriCmfk2F1WbEOZW7U171DqG2fKx8+CaciIuodQeVysh+KjrslMnfjL4Qq
	 7LZ0sYiRq8v10D3HdUNcWDfLfspjvFqeJ4HFXVlG1hJlII29A+H3uyJwPFFZuNniozSRv
	 ph0rdTkDd+oye/NiGbIHGOnsIHJvWzcHu986VNlObixFrrtSSmzMfHU9EYTbbaPZtBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654773;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Yit8eHB5LXLwP0rbTicV5Em8wzSIWf3tVIMLQKPVXUo=;
	b=WJlWfY2eKfDGLQEG/KzJe5ayiYsAsUM0GbMR8tE2+bmlRTqznh4bhP7nNd9wda6HfTvL
	 d+JGnbTuqBzUArmioTcoMg8Y3hPDcGK5It7KTyp2hWAjThLaTmgPx11l/9kANp+BM6Ja3
	 2dTXmoLb7iraAkzeraCAtWvwW+Ds6c5+Kzx/oPRmtHTIDTs6uOKjpaX3AY96Cup/hwb+9
	 QVUSyqYGhAF71M9pvPYdQ5TQNu+YfFGUaj8pe8B4ql0A4NZ3DXDC03YNMzOejH11jQfPU
	 tgXfgx4Uaef0WUKhlbr3st1jikruocI1bqnvRHskdeQcnl0HDe0+1CTdlGbLkXETY4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P9zKtjTk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77603606A31D
	for <linux-ext4@vger.kernel.org>; Mon,  7 Dec 2026 14:46:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P9zKtjTk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F0721F00A11;
	Mon,  7 Dec 2026 14:46:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654773;
	bh=Yit8eHB5LXLwP0rbTicV5Em8wzSIWf3tVIMLQKPVXUo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P9zKtjTkp0fSA/FCA2i5nO4xrst03vu2qnpWf6rU3OLL/G89UB5LzEiR/kQjSxZ89
	 vGnM4WpP2HK9lZXBQoJLP1A1EtUJ4p1Grg9GGtjSx30FJPyDEt9Xyq2Wm3ECC501cQ
	 HW5/2esUpuUZd/DbjKHUsyCCWytB1OpWrYjaprvs1Exvx379FmC56lXt9B+AJHcmPo
	 5lll/ZgSbAejwbYZvw2c5WhkIaDceF0Ja72rjjwz20tO00SqC5TC9iHTOWRCat0th5
	 pRREBknKWSb755xl/UqQIq5rpIYPCxFbC22H5dJsolXbTdf5Kw2SGUf7z1x1DW7Ymn
	 WyifZp0lRX0Yw==
Message-ID: <sashiko-outbox-254278@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] ext4: use wakeup_flusher_threads_bdi() in
 ext4_nonda_switch()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Diangang Li" <diangangli@gmail.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261207141250.120253-3-diangangli@gmail.com>
References: <20261207141250.120253-1-diangangli@gmail.com>
 <20261207141250.120253-3-diangangli@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 14:46:11 +0000
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ext4: ext4_nonda_switch() widens writeback from superblock to
  shared bdi
--

commit e5c32757866a933623c58ccc872c20024897572d
Author: Diangang Li <lidiangang@bytedance.com>

ext4: use wakeup_flusher_threads_bdi() in ext4_nonda_switch()

This commit replaces try_to_writeback_inodes_sb() with
wakeup_flusher_threads_bdi() in ext4_nonda_switch() so low-space
writeback is kicked asynchronously without blocking or taking s_umount.

> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 07a62d8569d31..76822cb159b9a 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -3323,7 +3323,7 @@ int ext4_nonda_switch(struct super_block *sb)
>  	 * Start pushing delalloc when 1/2 of free blocks are dirty.
>  	 */
>  	if (dirty_clusters && (free_clusters < 2 * dirty_clusters))
> -		try_to_writeback_inodes_sb(sb, WB_REASON_FS_FREE_SPACE);
> +		wakeup_flusher_threads_bdi(sb->s_bdi, WB_REASON_FS_FREE_SPACE);

[Severity: Medium]
Does switching to wakeup_flusher_threads_bdi() widen writeback from this
superblock to every partition sharing the same physical disk?

All partitions on a disk share one backing_dev_info via setup_bdev_super(),
and wakeup_flusher_threads_bdi() sets WB_start_all on every dirty wb on
sb->s_bdi.  wb_check_start_all() then runs writeback with work.sb =3D=3D NU=
LL,
so writeback_sb_inodes() no longer skips inodes from other superblocks.

On a multi-partition disk, buffered writes on a nearly full ext4 partition
force immediate writeback on healthy sibling partitions across all cgroup
wbs, defeating delayed allocation and write coalescing while delaying
delalloc reclamation on the low-space partition.

Because wb_check_start_all() also leaves for_background and for_kupdate
unset, wb_writeback() does not yield to queued wb->work_list items such
as sync_inodes_sb(), and continued writes keep re-arming WB_start_all.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207141250.1202=
53-1-diangangli@gmail.com?part=3D2
