Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254565;
	b=Df2WDUXaYh8JcRw9fKoQijWs6Z1/opjqEgQW9D4zLNS92vZ3fNw/DFC9YNiumtSBbKgH
	 7DfMrSFi4fxZFnEtM2OtT2n9HhmzRLQXRe42A2yKUNZgmaN+qZjTPkv+nFLqvZ3INnttF
	 mMwLp7rfiF2IutnKlNUh7bPI/UrbvASo6F8FShT8EnfpFXqOwe+lJr28WwIb/i2zDvESF
	 BqSb7sIwUIKOYRPivpEFPmNlvaGeVDCefXu3icHantiaqMY5ZgHcR2vK8YFYWQ41HBQ9d
	 zuLV6Ert/e86KozgRqCKUVPHolBmz1evmvB1NL6sjjkFTc5wr7DLqAKb/xfooRYFjdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254565;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=plrFuvkd1Ovcr5C8n1MCE+b1u4ON7OIHkCDUo/92asI=;
	b=Egj4XPk2tZm+YDFSj5xGVs7FXYlkzB9kPbUAZrUKvTQwsrpm+jtla+SF0gLTaGBgUhkx
	 z2sqqSFDN6D/X67oVmrVeY8MaP6DwcLhMLckYNpBpTXDcBzHR0vPDk/DkB0C+h93pb0YL
	 o36SwqPIXvGWTBtaAilNl21OoKE+tQtXBnjWMVcYUq7mRwENgYBA1K4Btdvm0iDQzm6KB
	 e4QtfPA87nFjryRh+gXgWTR6mXmBYlE3iaPCm6mN5jEdBra8zRuAd356tSnyM3orXCfQZ
	 gxN5nptWpVp+k/KdaQ3PrUgZ5Stmsj/V1hYiNExz8An4mgiaYTWU8FYRNmejXZhfMdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZSdOM9GQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F116606A330
	for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 13:22:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZSdOM9GQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FE661F00936;
	Mon, 14 Dec 2026 13:22:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797254564;
	bh=plrFuvkd1Ovcr5C8n1MCE+b1u4ON7OIHkCDUo/92asI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZSdOM9GQK9Zjq/00AE0warwJHNUaSTtMIXl4P7BRhGvAeshZBRvTwkoU4oLXOzzy5
	 MhuTfbovLpskdO0wKnXfLhhsL6YrrUq3VOH42qL3bF65G0us9oSeT69DFqcj72VeWq
	 JthgqtjG9fg/oxVhlTGd44FDLH026sggzwjPDmBjN4ncV48RA1pUE6Dsbpoq8pj65u
	 RzNb2+++5o+/RXSzFunWtOWidpMT2eSpRP9NepojpygzGqLzMTWj5KOc0yWKobvQG1
	 Rwg+IgJ29c+gFt36zeh4AhXFkDZ64RUxLY3Xb41FH0FJyqKd9uQe3/alxCO2XMbwda
	 8BOYCKLpmCJMw==
Message-ID: <sashiko-outbox-268582@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/8] ext4: convert regular file inline data through
 the page cache
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?UGV0ciBWYW7Em2s=?= <petr.vanek@e2b.dev>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261214130526.1892040-6-petr.vanek@e2b.dev>
References: <20261214130526.1892040-1-petr.vanek@e2b.dev>
 <20261214130526.1892040-6-petr.vanek@e2b.dev>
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
Date: Mon, 14 Dec 2026 13:22:43 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Critical] ext4: stale disk data exposed when converting i_size =3D=3D 0
  inline file
- [Critical] ext4: concurrent O_DIRECT read exposes stale data during
  inline conversion
- [Critical] ext4: verity enable on empty inline file writes to freed
  physical block
- [High] ext4: inline conversion skips block 0 alloc on
  BH_Mapped|BH_Delay folio
- [Medium] ext4: journal abort on i_inline_off =3D=3D 0 conversion in
  data=3Djournal mode
- [Low] ext4: Fixes trailer cites ed9356a30e59 instead of 0c8d414f163f
- [Low] ext4: BH_Meta and BH_Prio left set on journalled inline data
  buffer
--

commit fae155af81810657c399d4ebc40e5efc46787dc9
Author: Petr Van=C4=9Bk <petr.vanek@e2b.dev>

> ext4: convert regular file inline data through the page cache
>
> ext4_convert_inline_data() moves a regular file's inline data to a new
> block by journalling a block device buffer for that block as metadata.
> The file's later writes reach the same block through the page cache,
> and when the journal checkpoints the stale buffer, it overwrites them.
>
> Since commit ed9356a30e59 ("ext4: convert inline data to extents when
> truncate exceeds inline size"), every truncate that grows an inline
> file takes this path, so an ordinary sequence loses data:
>
>   mkfs.ext4 -O inline_data /dev/vda
>   mount /dev/vda /mnt
>   xfs_io -f -c "pwrite -S 0x61 0 42" /mnt/f
>   sync; echo 3 > /proc/sys/vm/drop_caches
>   xfs_io -c "truncate 0" -c "truncate 77" -c "pwrite -S 0x62 0 77" /mnt/f
>   sync; echo 3 > /proc/sys/vm/drop_caches
>   od -c /mnt/f    # 77 zero bytes instead of 77 'b'
>
> fallocate, page_mkwrite and fs-verity lose data the same way.
>
> Convert regular files with ext4_convert_inline_data_to_extent(), as a
> buffered write does: the data goes to folio 0 and reaches the disk by
> writeback, and only metadata goes through the journal.  Directories
> keep the old path, since their blocks are metadata.  The helper needs
> three changes for its new callers:
>
>  - Don't truncate on error.  ext4_truncate_failed_write() takes
>    invalidate_lock, which page_mkwrite already holds, and since the
>    inline data is restored on failure, there is nothing to remove.
>    The orphan handling only protected the truncate.
>
>  - Map a written extent even with dioread_nolock.  The old path
>    journalled the data so that it survived a crash before writeback.
>    The helper does not use delayed allocation: it allocates block 0 in
>    the transaction that drops the inline data, and a written extent
>    puts the block on the ordered list, so in data=3Dordered mode the
>    commit writes the data first.  data=3Dwriteback gives no such
>    guarantee, as for any other allocation in that mode.
>
>  - In data=3Djournal mode, journal the folio's buffer, since there is no
>    write_end to do it.
>
> Fixes: ed9356a30e59 ("ext4: convert inline data to extents when truncate =
exceeds inline size")
> Cc: stable@vger.kernel.org
> Signed-off-by: Petr Van=C4=9Bk <petr.vanek@e2b.dev>

[Severity: Low]
Should the Fixes tag point to 0c8d414f163f ("ext4: let fallocate handle
inline data correctly") instead?

Commit ed9356a30e59 ("ext4: convert inline data to extents when truncate
exceeds inline size") only added a caller in ext4_setattr(), whereas
0c8d414f163f introduced ext4_convert_inline_data() for regular files.
Citing ed9356a30e59 may keep stable backports from applying this fix to
older trees where fallocate, page_mkwrite, and fs-verity still hit the
data loss.

> diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
> index 7a0a18efb753e..66dd74eed5b9d 100644
> --- a/fs/ext4/inline.c
> +++ b/fs/ext4/inline.c
> @@ -661,12 +661,11 @@ static int ext4_convert_inline_data_to_extent(struc=
t address_space *mapping,
>  	if (ret)
>  		goto out;
> =20
> -	if (ext4_should_dioread_nolock(inode)) {
> -		ret =3D ext4_block_write_begin(handle, folio, from, to,
> -					     ext4_get_block_unwritten);
> -	} else
> -		ret =3D ext4_block_write_begin(handle, folio, from, to,
> -					     ext4_get_block);
> +	/*
> +	 * A written extent goes on the ordered list, so in data=3Dordered mode
> +	 * the commit that drops the inline data writes block 0 first.
> +	 */
> +	ret =3D ext4_block_write_begin(handle, folio, from, to, ext4_get_block);

[Severity: Critical]
Can mapping block 0 as a written extent while i_size is 0 expose stale
disk data?

Truncating an inline regular file to 0 leaves EXT4_INODE_INLINE_DATA set
with i_size =3D=3D 0 and i_inline_size =3D=3D 60.  Calling fallocate() with
FALLOC_FL_KEEP_SIZE then converts the file through this path while i_size
remains 0, allocating block 0 as a written extent.

When writeback runs (for example on fsync), mpage_submit_folio() clamps
len to 0 because i_size is 0, and ext4_bio_write_folio() clears BH_Dirty
without submitting any bio.  If the file is then extended with ftruncate(),
ext4_truncate_up() skips ext4_block_zero_eof() because oldsize 0 is
block-aligned, so a subsequent O_DIRECT read (or buffered read after
cache eviction) returns raw stale disk contents from block 0.

[Severity: Critical]
Does removing ext4_get_block_unwritten allow a concurrent O_DIRECT read
during ext4_page_mkwrite() to read stale disk data from block 0?

ext4_page_mkwrite() holds filemap_invalidate_lock_shared() rather than
i_rwsem, so ext4_dio_read_iter() can run concurrently under
inode_lock_shared():

CPU0 (ext4_page_mkwrite)          CPU1 (ext4_dio_read_iter)
------------------------          -------------------------
filemap_invalidate_lock_shared()
ext4_convert_inline_data_to_extent()
  ext4_destroy_inline_data_nolock()
  ext4_block_write_begin(...,
      ext4_get_block)
    /* block 0 mapped written;
       folio 0 still clean */
                                  inode_lock_shared()
                                  iomap_dio_read_simple()
                                    kiocb_write_and_wait()
                                    ext4_iomap_begin()
                                      /* returns IOMAP_MAPPED */
                                    read block 0  <-- stale disk data
  block_commit_write()

Because block 0 is already a written extent while folio 0 is still clean,
kiocb_write_and_wait() is a no-op and direct I/O reads the uninitialized
disk block directly into userspace.  On data=3Dwriteback mounts with
dioread_nolock, committing a written extent before writeback can also
expose stale disk blocks after a crash where ext4_get_block_unwritten and
the previous journalled path did not.

[ ... ]

> @@ -708,8 +697,14 @@ static int ext4_convert_inline_data_to_extent(struct=
 address_space *mapping,
>  	    (ret =3D=3D -ENOSPC && ext4_should_retry_alloc(inode->i_sb, &retrie=
s)))
>  		goto retry;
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
Can ext4_handle_dirty_metadata() abort the journal here if i_inline_off
is 0 on a corrupted image?

ext4_iget_extra_inode() can load an inode with EXT4_INODE_INLINE_DATA set
and i_inline_off =3D=3D 0, making to =3D ext4_get_inline_size(inode) evalua=
te
to 0.  Both ext4_block_write_begin() and ext4_walk_page_buffers() skip
all buffers for [0, 0), leaving folio_buffers(folio) unmapped and without
a journal_head.

Passing that buffer unconditionally to ext4_handle_dirty_metadata() causes
jbd2_journal_dirty_metadata() to return -EUCLEAN, triggering
WARN_ON_ONCE() and aborting the journal handle.  Walking [from, to) via
ext4_walk_page_buffers() or rejecting i_inline_off =3D=3D 0 with -EFSCORRUP=
TED
would avoid this.

[Severity: Low]
Does calling ext4_handle_dirty_metadata() directly leave BH_Meta and
BH_Prio set on folio 0's data buffer?

__ext4_handle_dirty_metadata() sets both flags, whereas write_end_fn()
explicitly clears them after dirtying journalled file data so __bh_submit()
does not tag user file data I/O with REQ_META | REQ_PRIO.

[ ... ]

> @@ -2048,6 +2043,14 @@ int ext4_convert_inline_data(struct inode *inode)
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

[Severity: High]
Can routing regular files here skip allocating block 0 when folio 0
already carries a BH_Mapped | BH_Delay buffer?

ext4_da_convert_inline_data_to_extent() attaches a BH_Mapped | BH_Delay
buffer to folio 0 and clears EXT4_STATE_MAY_INLINE_DATA while leaving
EXT4_INODE_INLINE_DATA set until writeback.  Because filemap_flush() in
ext4_convert_inline_data() is non-blocking (and ext4_page_mkwrite() can
also race with ext4_da_convert_inline_data_to_extent() without i_rwsem),
execution can enter ext4_convert_inline_data_to_extent() with that
delayed buffer still attached.

ext4_convert_inline_data_to_extent() then destroys the on-disk inline
data and initializes an empty extent tree, after which
ext4_block_write_begin() skips ext4_get_block() because buffer_mapped(bh)
is already true.  Block 0 is never allocated or placed on the ordered
list, so a crash before delayed writeback loses the file's data, and
ext4_page_mkwrite() under ext4_nonda_switch() can likewise treat the
delayed buffer as mapped without allocating it.

[Severity: Critical]
Does enabling fs-verity on an empty inline file now write the verity
descriptor to a freed physical block?

When FS_IOC_ENABLE_VERITY runs on an inline regular file truncated to
i_size =3D=3D 0, ext4_begin_enable_verity() calls ext4_convert_inline_data(=
),
which now allocates physical block 0 and leaves a BH_Mapped buffer_head
for it attached to folio 0.  ext4_begin_enable_verity() immediately calls
ext4_truncate(inode) without invalidating page-cache buffers, so
ext4_ext_truncate() frees physical block 0 while folio 0 still maps to it.

ext4_end_enable_verity() then writes the verity descriptor at offset 0
(round_up(0, 65536)).  ext4_block_write_begin() skips allocation because
buffer_mapped(bh) is still set, and filemap_write_and_wait() bypasses the
i_size =3D=3D 0 clamp while EXT4_STATE_VERITY_IN_PROGRESS is set, writing
directly to the freed physical block while leaving the inode with no
extent at logical block 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214130526.1892=
040-1-petr.vanek@e2b.dev?part=3D5
