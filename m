Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818290;
	b=eC09wfmgpHfEaKMYo7M3cxoW+XX3iP3cg4wpGeNkLMVVYy9Pk5jvLAVPqN+JhRJzqHt0
	 qTcmocMui3o4EtQyi3yP1E6/asGLuAHKgZ+qQ+rmFf9v9rza2Pc4NkmUJpSudQlFbs8Ou
	 3wV52j/6GVp+gviTUB1yC6yDMF2PDSJ+YHlVX7PCVOA/EsUEDVbC3TXujXv0oAGLoScqP
	 C2TSP8Vtk+0YjAMh9s3JmLF1btNmHu4wXLZfFps/M+ErySMNG2NSwSdUd38F2m3ls1nTz
	 qAg6nMKFwamnmRyhm9FSLFtsJ6pslQnwvXoCmb+UU37SpGqFz/I3wrx0CFW7wU9bQOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818290;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aecWoHoxD+/HttA4OGZMjCZ4Ct3m0oUc7/fnjw/X8HM=;
	b=KNHLGg1hIX83J2Mo2kjiH+p+p8WK0QlJQJlKJfWLdlktCR8C7muxI3cz68I0EylV9OMC
	 XaZrwNFKnB5U+B+lS3wKbTuuYldcwAbhBPmXtxc8UQjuKJjCzpIGA6rby3O7jIuONS+c+
	 85ykKTlCT5yjvJin1U5ylDgXI6RNGOTWL8l6PneFEROZorNAdJcGLJ5RpSW30h33xpXNe
	 6x24kngKfSY+vhWIpmZ60wGtKwfNQYZfgr1PJocvkW4Jj247mBIz9hlI0MJue24aCHmJL
	 2ViQOAsv9UorJ0SBXzOA7NQKAIAcviu3jlxpr8gVXsXtmZZ790mwDmWqlyg0qQDl//Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=afaxDj6W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 472D0606A31F
	for <linux-ext4@vger.kernel.org>; Fri,  1 Jan 2027 15:44:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=afaxDj6W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4F6F1F000CA;
	Fri,  1 Jan 2027 15:44:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798818289;
	bh=aecWoHoxD+/HttA4OGZMjCZ4Ct3m0oUc7/fnjw/X8HM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=afaxDj6Wmf+ggsmSE5vUFRqMpp4ETd2zXx/pGgpjETW96L/VaF67gwsM8WowavLKx
	 f/hygbgNzd5p1iw0ZRF8GbLRJFdOT0ru89t4+HM9c/YfmkYIrtxE8OPVJxCBvKClM7
	 ePTN1uBr5PA1AzFE536271+PlKaJjQwUKyORyFkj6zSpUyg9SDfHF1XaN+3PWumojw
	 Fka/It3rTHNaNVQRJiqIyx3un3wdTzNpJG+wVJxyiP29ZIZeEdE9lEdrNULH4UWg97
	 3X9S1q1ReeIvnN+aYy6FFhMZQvEZ6jgaimv5oQ6i4UpXRXDvmi4cHldxDNt4I1VfXT
	 FvVWuzNmBzmBw==
Message-ID: <sashiko-outbox-294829@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 6/9] ext4: convert regular file inline data through
 the page cache
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?UGV0ciBWYW7Em2s=?= <petr.vanek@e2b.dev>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20270101151032.1913906-7-petr.vanek@e2b.dev>
References: <20270101151032.1913906-1-petr.vanek@e2b.dev>
 <20270101151032.1913906-7-petr.vanek@e2b.dev>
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
Date: Fri, 01 Jan 2027 15:44:49 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] ext4: unbounded -EAGAIN spin in
  ext4_convert_inline_data_to_extent()
- [Medium] ext4: unmapped buffer journalled when i_inline_off is 0
- [Medium] ext4: FS_LBS inline files > PAGE_SIZE fail or read past kmap
  on conversion
- [Medium] ext4: ext4_convert_inline_data() races with delalloc inline
  conversion
- [Low] ext4: BH_Meta and BH_Prio left set on journalled inline data
  buffer
--

commit 407c8078f037c5b3fafedb993007ca5f9ad949ee
Author: Petr Van=C4=9Bk <petr.vanek@e2b.dev>

ext4: convert regular file inline data through the page cache

This commit routes regular-file inline data conversions in
ext4_convert_inline_data() through ext4_convert_inline_data_to_extent()
instead of ext4_convert_inline_data_nolock(), so data goes through folio 0
rather than a journalled metadata buffer.  It also drops the error-path
truncate, journals folio 0's buffer in data=3Djournal mode, and skips block
allocation for empty files.

> diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
> index a9203b521865e..5ac72937cf009 100644
> --- a/fs/ext4/inline.c
> +++ b/fs/ext4/inline.c

[ ... ]

> @@ -706,28 +710,24 @@ static int ext4_convert_inline_data_to_extent(struc=
t address_space *mapping,

[ ... ]

>  	if (ret =3D=3D -EAGAIN ||
>  	    (ret =3D=3D -ENOSPC && ext4_should_retry_alloc(inode->i_sb, &retrie=
s)))
>  		goto retry;

[Severity: High]
Can this retry loop spin indefinitely on -EAGAIN?

ext4_convert_inline_data_to_extent() computes needed_blocks once before
retry:, while EXT4_INODE_INLINE_DATA is set and EXT4_INODE_EXTENTS is clear,
which underestimates post-conversion extent credits by 5 to 18 blocks.
After ext4_destroy_inline_data_nolock() sets EXT4_INODE_EXTENTS,
ext4_block_write_begin() -> ext4_journal_ensure_extent_credits() recomputes
credits for an extent inode and calls jbd2_journal_extend().

When the running transaction's remaining headroom lies between needed_blocks
and credits, ext4_journal_start() succeeds without starting a commit,
jbd2_journal_extend() rejects the extension without starting a commit, and
ext4_journal_stop() returns the credits unchanged.  The retry then loops at
100% CPU until the transaction expires, risking a softlockup on
CONFIG_PREEMPT_NONE kernels with a long commit=3D interval.

The unbounded -EAGAIN retry came from commit "ext4: retry inline data
conversion on -EAGAIN", and this patch exposes all regular-file
ext4_convert_inline_data() callers on default delalloc mounts to it.
Computing needed_blocks for an extent inode up front, or forcing a commit
before retrying, would avoid the spin.

> =20
> -	if (folio)
> +	if (folio && ext4_should_journal_data(inode)) {
> +		/* There is no write_end to journal the buffer, so do it here. */
> +		folio_mark_dirty(folio);
> +		ret =3D ext4_handle_dirty_metadata(handle, NULL,
> +						 folio_buffers(folio));
> +	} else if (folio) {
>  		block_commit_write(folio, from, to);
> +	}

[Severity: Medium]
Can ext4_handle_dirty_metadata() abort the journal here when i_inline_off is
0?

On a corrupted filesystem where an inode has EXT4_INODE_INLINE_DATA set and
i_size > 0 but no system.data xattr (i_inline_off =3D=3D 0),
ext4_get_inline_size() returns 0, ext4_destroy_inline_data_nolock() returns
0 early, and both ext4_block_write_begin() and ext4_walk_page_buffers() do
zero iterations for [0, 0).

That leaves folio_buffers(folio) unmapped and without a journal_head, so
jbd2_journal_dirty_metadata() returns -EUCLEAN, triggering WARN_ON_ONCE()
and aborting the journal (and leaving EXT4_STATE_INLINE_CONVERTING set).
Skipping this call when to =3D=3D 0 or !buffer_mapped(bh) would avoid the a=
bort.

[Severity: Low]
Does calling ext4_handle_dirty_metadata() directly leave BH_Meta and BH_Prio
set on folio 0's data buffer?

__ext4_handle_dirty_metadata() sets both flags unconditionally, whereas
write_end_fn() clears them after ext4_dirty_journalled_data().  For callers
that do not run write_end_fn() on folio 0 (such as ext4_setattr() or
ext4_fallocate()), __bh_submit() will tag regular-file block 0 BIOs with
REQ_META | REQ_PRIO until the folio is reclaimed or rewritten.

[ ... ]

> @@ -2073,6 +2067,14 @@ int ext4_convert_inline_data(struct inode *inode)
>  			return 0;
>  	}
> =20
> +	/*
> +	 * A regular file's data block is written through the page cache.
> +	 * Converting it as metadata would leave a journalled copy that a
> +	 * checkpoint writes over the file's later writes.
> +	 */
> +	if (S_ISREG(inode->i_mode))
> +		return ext4_convert_inline_data_to_extent(inode->i_mapping, inode);

[Severity: Medium]
Does routing regular files to ext4_convert_inline_data_to_extent() break
FS_LBS mounts where s_blocksize and s_inode_size exceed PAGE_SIZE?

ext4_check_large_folio() allows inline_data on FS_LBS mounts, and unlike
ext4_convert_inline_data_nolock() (which kmallocs inline_size),
ext4_convert_inline_data_to_extent() assumes inline data fits in one
PAGE_SIZE mapping:

- When folio 0 is not uptodate and min(i_inline_size, i_size) > PAGE_SIZE,
  ext4_read_inline_folio() calls ext4_error_inode() and returns
  -EFSCORRUPTED, flipping the filesystem read-only.

- When i_inline_size > PAGE_SIZE and ext4_block_write_begin() fails (e.g.
  -ENOSPC), kmap_local_folio(folio, 0) maps only a single page while
  ext4_restore_inline_data() reads to > PAGE_SIZE bytes, reading past the
  kmap slot on 32-bit CONFIG_HIGHMEM + CONFIG_TRANSPARENT_HUGEPAGE kernels.

[Severity: Medium]
Can ext4_convert_inline_data() from ext4_page_mkwrite() race with delalloc
conversion in ext4_da_convert_inline_data_to_extent()?

CPU0 (buffered write)               CPU1 (mmap write fault)
ext4_da_convert_inline_data_to_extent()
  lock folio 0, down_read(xattr_sem)
  ext4_block_write_begin(...,
    ext4_da_get_block_prep)
    /* sets BH_Mapped|BH_Delay */
                                    ext4_page_mkwrite()
                                      ext4_convert_inline_data()
                                        /* EXT4_STATE_MAY_INLINE_DATA
                                         * still set, skips flush */
                                        ext4_convert_inline_data_to_extent()
                                          blocks on folio 0 lock
  clear EXT4_STATE_MAY_INLINE_DATA
  unlock xattr_sem, folio 0
  /* EXT4_INODE_INLINE_DATA set */
                                          locks folio 0, xattr_sem
                                          ext4_destroy_inline_data_nolock()
                                          ext4_block_write_begin()
                                            /* buffer_mapped() is true,
                                             * skips get_block() */
                                            <-- block 0 never allocated

Because ext4_page_mkwrite() holds only filemap_invalidate_lock_shared and
not inode_lock, it can enter ext4_convert_inline_data_to_extent() while CPU0
is still in ext4_da_convert_inline_data_to_extent().  Once CPU1 acquires the
folio lock and xattr_sem, it destroys the on-disk inline data without
rechecking EXT4_STATE_MAY_INLINE_DATA or buffer_delay(), and
ext4_block_write_begin() skips get_block() because BH_Mapped is already set.

When dioread_nolock is disabled, block 0 is never allocated or added to the
transaction's ordered-data list via ext4_jbd2_inode_add_write().  A crash
after the journal commits and before delayed writeback then silently loses
the file's previous inline data.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101151032.1913=
906-1-petr.vanek@e2b.dev?part=3D6
