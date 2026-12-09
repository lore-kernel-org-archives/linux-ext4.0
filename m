Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820865;
	b=AhPOVLy/6lIby3Sv/42rL7FYC3aml6+rdN5yuin230n4IRvHru87wSvMxTcZJuVIlFmO
	 GGxjD8Q0jrYlse2xNVdnc8U14w5Ggz3RLTm8BccPGzIYSdMDyasZr/XpBeSpzzyei0B32
	 etk5peB4ZCCUo2prtyg7e3ocAZGpchh0t2iziAdpdZJj7KM+Mn6H77lJhbc5wXx2I4eLL
	 f5JhF8AyYoxpQ6GsJ5WFQlGSbNE+nyUJRFWlfRg64fTqYT4KirvaNgqHxK0F17Im6zHch
	 eTfn4Zsz85qo9QJMLe42M/wo/ak5E2J/5nU9B16MV4aoRiTw0IEnyJUFJ85VdEAjo2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820865;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mQ7lIA3uCn/AI9IL6DutokkxXeXT1dhDa+39Nwznn1o=;
	b=2F02zJEtQMdAvKqcq9nwTboycQsGO0flgBbloGHWhg2h3LNIVlk6Yfkagf1ACRNPY509
	 vWPgbIN4v79IsB9pk6QRAY9JpGMhhlTJ7SzQoI9IjPTKxKqtA14ntI+GFYMQTZselmVNO
	 GdHWYNr7B8VmGczO11Urob7zxfgaDhtVKXbLduL2OhHX27tmu0P08ycFI4Gz57a1KxHEk
	 JbrVoXOrumk5wlI5UsMjLyPLyH03Aja9kRv39nM8CO4qT6EBNhTWyVep7H2ntyyOy3kHu
	 1A+op3lbzAvDIp+dX2e5zaqbDH4k7Qzx2MxaU1lDE4SwH+Wp/wPNh+NjVHGJwTffUbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NNiRjESY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62205606A32D;
	Wed,  9 Dec 2026 12:54:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NNiRjESY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D7E51F00A04;
	Wed,  9 Dec 2026 12:54:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796820865;
	bh=mQ7lIA3uCn/AI9IL6DutokkxXeXT1dhDa+39Nwznn1o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NNiRjESY+fQPcu4Wqy2sghVvHCxwOdEgw12atsnsmt8FCY3KcEhQ4IEsc20jEdP2a
	 +NUefbzqb8GKwanUxsFNf7XYLh81j17BaZtjaavDII1isi+g21rJIPGp9xiN82uEsD
	 N4i4MJ5RZcMGLcLTkabSqOSd+le5BD4bXuL5D+xUhQQXSM/5FpQK0jCB9uw/A9qkg/
	 m07T7H3g69rLWUb+BJafjnRocO3EFpPvoN49GOHnVQd9XkM6SM+C7ONxFZDNS+7w6c
	 gpKm6pEFOhJ4QZe5kxCvwFqp/uAEtuSRl8pDEOy8bAsFOB1gGxyHTqsepDpxpYlgc5
	 nDvd55pce8o7w==
Message-ID: <sashiko-outbox-258755@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v3] iomap: don't stop zeroing for a fatal signal
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christopher Lusk" <clusk@northecho.dev>, "Christian Brauner" <brauner@kernel.org>,
 =?utf-8?b?VGhlb2RvcmUgVHMnbw==?= <tytso@mit.edu>
Cc: "Christoph Hellwig" <hch@infradead.org>, "Michal Hocko" <mhocko@suse.com>, "Andreas
 Dilger" <adilger.kernel@dilger.ca>, "Baokun Li" <libaokun@linux.alibaba.com>, "Jan
 Kara" <jack@suse.cz>, "Ojaswin Mujoo" <ojaswin@linux.ibm.com>,
 =?utf-8?b?Uml0ZXNoIEhhcmphbmkgKElCTSk=?= <ritesh.list@gmail.com>, "Zhang Yi" <yi.zhang@huawei.com>, "Carlos
 Maiolino" <cem@kernel.org>, "Andreas Gruenbacher" <agruenba@redhat.com>, "Konstantin
 Komarov" <almaz.alexandrovich@paragon-software.com>, "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul
 Lee" <hyc.lee@gmail.com>, "Sungjong Seo" <sj1557.seo@samsung.com>, "Yuezhang
 Mo" <yuezhang.mo@sony.com>, linux-ext4@vger.kernel.org, gfs2@lists.linux.dev, ntfs@lists.linux.dev, exfat@lists.linux.dev
In-Reply-To: <20261209-b4-ext4-eintr-v3-1-9257e6d3c8ef@northecho.dev>
References: <20261209-b4-ext4-eintr-v3-1-9257e6d3c8ef@northecho.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 12:54:23 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] iomap: unconditional IOMAP_ZERO signal skip causes
  OOM/throttling bypass
- [Low] iomap: Fixes trailer cites ext4 commit 68738d77ce86 instead of
  d1908f52557b
--

commit d2d9fdd3e4dd20ab3828fa1f3d893f9c3440e711
Author: Christopher Lusk <clusk@northecho.dev>

> iomap: don't stop zeroing for a fatal signal
>
> iomap_write_begin() returns -EINTR when a fatal signal is pending. The
> check came with commit d1908f52557b ("fs: break out of
> iomap_file_buffered_write on fatal signals"), so that an OOM victim
> doing a large buffered write stops allocating page cache from the
> memory reserves, but it also stops unsharing and zeroing.
>
> Zeroing is usually one step of a larger operation, such as a truncate
> or a hole punch, which may not be able to back out when the zeroing
> fails. With buffered_iomap, ext4 zeroes the tail of the EOF block this
> way, and a truncate-down does so after it has recorded the new size (and,
> with a journal, added the inode to the orphan list). The -EINTR then
> reaches ext4_setattr(), which reports it through ext4_std_error(): the
> filesystem is marked in error and, with errors=3Dremount-ro, remounted
> read-only. A truncate-up or a truncate to the same size can get the
> same report.
>
> Skip the check when zeroing. Writes and unshares keep it. A killed task
> now goes on with a zeroing it has started: for ext4's EOF zeroing that
> is at most one block, but some callers zero much larger ranges, and
> balance_dirty_pages() doesn't keep a killed task throttled.
>
> Found by LLM-driven ext4 concurrency testing.
>
> Suggested-by: Christoph Hellwig <hch@infradead.org>
> Fixes: 68738d77ce86 ("ext4: implement partial block zero range path using=
 iomap")
> Signed-off-by: Christopher Lusk <clusk@northecho.dev>

[Severity: Low]
Should the Fixes tag cite commit d1908f52557b ("fs: break out of
iomap_file_buffered_write on fatal signals") instead of 68738d77ce86
("ext4: implement partial block zero range path using iomap")?

This patch changes iomap_write_begin() for all iomap_zero_range() and
iomap_truncate_page() callers, whereas that commit only added an ext4
caller.  Citing it can also confuse stable backport tracking for kernels
without that ext4 commit that hit this via other filesystems.

> diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
> index 25915c0f5e1cc..02d74e0256ea2 100644
> --- a/fs/iomap/buffered-io.c
> +++ b/fs/iomap/buffered-io.c
> @@ -1045,7 +1045,14 @@ static int iomap_write_begin(struct iomap_iter *it=
er,
>  	*foliop =3D NULL;
>  	*plen =3D 0;
> =20
> -	if (fatal_signal_pending(current))
> +	/*
> +	 * A killed task stops a write or an unshare here, so that it doesn't
> +	 * keep allocating page cache from the memory reserves an OOM victim
> +	 * gets. Zeroing goes on: callers such as truncate and hole punch zero
> +	 * as one step of a larger operation, which may not be able to back
> +	 * out at that point.
> +	 */
> +	if (!(iter->flags & IOMAP_ZERO) && fatal_signal_pending(current))
>  		return -EINTR;
> =20
>  	folio =3D __iomap_get_folio(iter, write_ops, len);

[Severity: High]
Can skipping fatal_signal_pending() unconditionally for IOMAP_ZERO let an
OOM victim drain emergency memory reserves and block OOM reaping?

Callers such as ntfs3's ntfs_extend_initialized_size() (and ntfs's
__ntfs_extend_initialized_size()) pass arbitrarily large user-controlled
ranges of IOMAP_MAPPED extents to iomap_zero_range(), and already roll
back cleanly on error.

Once a fatal signal is pending, balance_dirty_pages() stops throttling,
__mem_cgroup_handle_over_high() returns early for dying tasks, and an OOM
victim gets ALLOC_OOM reserve access in __gfp_pfmemalloc_flags() for
every folio allocated in the loop.

When reached via vm_mmap_pgoff() -> ntfs_file_mmap_prepare(), the task
also holds mmap_write_lock(mm) and inode_lock() across the whole zeroing
range.  oom_reap_task_mm() then fails mmap_read_trylock(mm) until it
gives up with MMF_OOM_SKIP, risking cascading OOM kills.

Limiting this exemption to bounded single-block zeroing or an explicit
caller opt-in for paths that cannot back out would avoid regressing
large-range callers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-b4-ext4-ei=
ntr-v3-1-9257e6d3c8ef@northecho.dev?part=3D1
