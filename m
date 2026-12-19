Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654879;
	b=eAq/EMizr0skb0KgMosTIv5Cfa94Gq0uvY3noOLNu/rCj+dNZtHCfKy2ZT/hr2yMK7Ev
	 hxgbw+LY5uBHqbiYeREeMGny3Z8al5P0stCCmPBOf6pPHfLIWyACGkfBKAbSdXvfYO8BO
	 yew/ogAPolU1jfPn8itCp+nyDa0C6btXQ9dzGHPsA6lfQineXhuUBwA2FdSFGDr0JVCmV
	 2Ii1pwCQtwGnncPf5ZFnL5P17Z9OJGY4ba7YmSbFrAMzzc/MEPZU964TlNBc/5B/Netj2
	 yetuadawkHOvybi7qeZXU+xx1fuhy8GoE0/u46LIg05S8qm0Rt8qgrsRQLkqyfM9UTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654879;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yoTRqMALp6ylKXQmj/fEzOyZ3qAGU6z0VkKh7NoL/cQ=;
	b=wkwT5ky8uV3/3uRQ2ha4cU4RdU4YZO7E2uilQNk03oMAgBorW2R2Qv/6Ja5sl3fkpjxs
	 Q3sXeTHA8qI6qPjwBUqf75Yw8AYUs85WKs0UdIeAkdWLidVUxVyVjiszUp2WvpYtSkzfs
	 z9tvv2lNqmARl3u/wIQMlWBS4GJnYMhW57d2LhqqRRh1GbVZsrxSVjSP+kRPvudYtgKYV
	 +hKjN/ynsRFd0VtDHvMDKPTlmc/hw1NEQNif8+b6clzfYjuNor7nn1mnDxvhAtTVkU+Uh
	 GC+5HyhYkudz/c4Pr7RNajGcfwV8Ay83z0dJcyBzoGtmC2CWsP6sSDW6Y0Bgof2pbPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kManRLMA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8B45606A33E
	for <linux-ext4@vger.kernel.org>; Sat, 19 Dec 2026 04:34:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kManRLMA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A8921F000D9;
	Sat, 19 Dec 2026 04:34:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797654878;
	bh=yoTRqMALp6ylKXQmj/fEzOyZ3qAGU6z0VkKh7NoL/cQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kManRLMAV9QPvoa28gaYmknxswfF3Cx03FaHELyJ9+Fh3GRqrIZ+GwEzUaREjvVNm
	 6hLwzKpgBu63+dZqIsLgtv+EpwniKU/plTu1Qv81JKAeFdiK1rAsS3XEGKKQOSyt6G
	 u/3MSGPNyDlI5GWWy5CLDNCmm9rte6tr9NO6nLmsc7ruJL/IU0oB6NoHRrqDe5wHup
	 kTJAjKgAykUaBotu1mpKkcU3DuV+3bUGC9JuL5dYuRz+FiigxRgLDhkljujspGQsMt
	 Tf0KkbOYLdrOnH9CcM9r9B+EZ0fkzER6kR/2QVjvmBvceOyd5hAfX/g6pRBLl6kQaC
	 6d61P8Inq+PSg==
Message-ID: <sashiko-outbox-278992@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] ext4: clear dirty folios in
 ext4_iomap_writepages() on shutdown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julian Sun" <sunjunchao@bytedance.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261219042308.106000-4-sunjunchao@bytedance.com>
References: <20261219042308.106000-1-sunjunchao@bytedance.com>
 <20261219042308.106000-4-sunjunchao@bytedance.com>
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
Date: Sat, 19 Dec 2026 04:34:38 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ext4: WB_SYNC_NONE shutdown writeback aborts after 1 folio in
  iomap
- [Medium] ext4: shutdown discard in ext4_iomap_writepages() does NOFAIL
  ifs_alloc()
- [Low] ext4: missing Fixes trailer for ext4_iomap_writepages() shutdown
  bug
- [Low] ext4: shutdown discard in ext4_iomap_writepages() skips delalloc
  past EOF
--

commit f36e699a166f8b79346f53c0ba444d11e38c97bd
Author: Julian Sun <sunjunchao@bytedance.com>

> ext4: clear dirty folios in ext4_iomap_writepages() on shutdown
>
> Like ext4_writepages(), ext4_iomap_writepages() currently returns -EIO
> immediately on EXT4_FLAGS_SHUTDOWN without clearing pre-existing dirty
> folios, bypassing iomap's standard writeback-failure cleanup.
>
> On forced shutdown, only return early when the mapping has no dirty
> folios, letting iomap_writepages() run its standard error path to
> discard dirty state and delayed allocations (matching XFS).
> EXT4_FLAGS_EMERGENCY_RO continues to return early without discarding
> dirty folios.
>
> Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
> Reviewed-by: Jan Kara <jack@suse.cz>

[Severity: Low]
This looks like a bug fix for dirty folios remaining pinned on forced
shutdown in the iomap writeback path.  Should this include:

  Fixes: a2e096bf5963 ("ext4: implement writeback path using iomap")

> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index d4fa1e12a8ca9..f0da4c2bc3996 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -4648,9 +4648,18 @@ static int ext4_iomap_writepages(struct address_sp=
ace *mapping,
>  		.ops =3D &ext4_writeback_ops,
>  	};
> =20
> +	/*
> +	 * On forced shutdown, reads already return -EIO so dirty folios cannot
> +	 * be read out for backup; let iomap_writepages() discard them so they
> +	 * can be reclaimed. Under EMERGENCY_RO, keep them pinned for recovery.
> +	 */
>  	ret =3D ext4_emergency_state(sb);
> -	if (unlikely(ret))
> -		return ret;
> +	if (unlikely(ret)) {
> +		if (!ext4_forced_shutdown(sb) ||
> +		    !mapping->nrpages ||
> +		    !mapping_tagged(mapping, PAGECACHE_TAG_DIRTY))
> +			return ret;
> +	}

[ ... ]

>  	trace_ext4_writepages(inode, wbc);
>  	ret =3D iomap_writepages(&wpc);
> +	if (!ret)
> +		ret =3D ext4_emergency_state(sb);

[Severity: Medium]
Does calling iomap_writepages() directly on forced shutdown cause
WB_SYNC_NONE writeback to stop after discarding a single folio?

ext4_iomap_map_writeback_range() returns -EIO on the first folio, which
iomap_writeback_folio() propagates to writeback_iter().  For WB_SYNC_NONE,
writeback_iter() exits immediately on any non-zero error and drops the
remaining prefetched folios in wbc->fbatch.

Because wbc->nr_to_write stays positive while dirty folios remain,
requeue_inode() calls redirty_tail_locked() instead of requeue_io().  If
wb->b_dirty holds a newer dirty inode, redirty_tail_locked() resets
inode->dirtied_when to jiffies.

That stalls kupdate by dirty_expire_interval per folio and causes vmscan
writeback to stop dispatching the inode once jiffies advances, leaving
dirty folios pinned.

Keeping the iterator error at zero during shutdown discard, as
ext4_shutdown_writepages() does, would allow WB_SYNC_NONE to drain full
batches.

[Severity: Medium]
Can delegating shutdown discard to iomap_writepages() trigger __GFP_NOFAIL
slab allocations for multi-block dirty folios right before discarding them?

Full-folio buffered writes skip ifs_alloc() in iomap_read_folio_for_write(),
leaving multi-block dirty folios without folio->private.  On shutdown,
iomap_writeback_folio() calls ifs_alloc(inode, folio, 0) using GFP_NOFS |
__GFP_NOFAIL before ext4_iomap_map_writeback_range() returns -EIO.

Under tight memory pressure, allocating an iomap_folio_state with
__GFP_NOFAIL for every dirty large or sub-page-block folio just to discard
it can stall direct reclaim or trigger OOM kills.

[Severity: Low]
Will iomap_writepages() skip punching delayed allocations for dirty folios
past i_size on forced shutdown?

If a shutdown abort fails ext4_mark_inode_dirty() in ext4_truncate_down()
after i_size_write(), dirty folios and delalloc extents remain past i_size.
folio_prepare_writeback() clears PG_dirty, and iomap_writeback_handle_eof()
then returns early without calling ext4_iomap_discard_folio().

Since PG_dirty is cleared, later writeback passes will not revisit those
folios, leaving their EXTENT_STATUS_DELAYED extents and reservations pinned
until inode eviction.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219042308.1060=
00-1-sunjunchao@bytedance.com?part=3D3
