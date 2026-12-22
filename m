Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929670;
	b=Y31z3+I0HBPI+8u3G3pGHgQbm7cKNWviWwLuckQNOS3uroEebiEKabfyKJNJH/hsE8+s
	 b9BnLETLQRG10HBYoeB4JHfZV7kxFKtGcAsFS1oBGYri1YibSAk69bKbuVz6zxsbd++m5
	 RPk1zODFkBoEX5i9NvtNVVeme3a7B/mRwJxRDrfiBvrhkQH6cnzkwDIgtoEhgmvehPIT5
	 xMYc7Xqz9eG9Gqg7gvl+bG+GzuoNSeU0sy/58//wHAuiagOz9VeDro9CavXh8kC4FyyBE
	 se7vOPLprq5RwLehUpbInvmz8D2ZjMAfo0DYMjaqt0EU7t6RUmLpUvlikRsJJgbcF7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929670;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tkjGYAVrOxzuJeHotT7zj1fcfABYFNB13XVJw3NUSvo=;
	b=EfSUp4KHM5hXVsUfYJnFd1g1K7JGPZE0R0qWnB7XyKEDt3ObONXHECXHJXNkshoxbJpV
	 fOQQqJehKFuTRal4QsYroalV1jzhc5V1BsVXBN2xpvHpThZAHTLi6WDs2Sk7kL14LaeEP
	 o1LtBOdTCTfKekNcslYRId1H/YXlfAgZKwzUqgbL70cqnGVPX2CD+l7qFFfCqfAfDJkEX
	 hfSHpMnsXlUXJCWpLgSOf9HXMkn+dUF9eAOFw44vQx16urf+6UB1EadhDQU6relLxQN3Q
	 5LMk4JWwPgLc+VGJ68tzVwc7cnhCS3Vy3JnMWqdUy8J24MUrgI/kPsyP9xe7uoQ1NxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hhLXR9DZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10227606A31A
	for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 08:54:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hhLXR9DZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 769B81F000D9;
	Tue, 22 Dec 2026 08:54:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797929669;
	bh=tkjGYAVrOxzuJeHotT7zj1fcfABYFNB13XVJw3NUSvo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hhLXR9DZzmJQMbMiauOeQVEm6X3XIHYCmLYqkGq+/9fyuIXjODn8sSyIahaR7RfvY
	 AD4jT4ViE5idoTiBPzwObonKyHTj9oB4ABNUBI7cdll3DPSBw5liQjQpYJXXEPs/Wa
	 ZJ4RJIC2F2qxcHSFNNwHo7lMuRk8NHs4X3lx817ptrx6QsqV+vkdhSC5SqfhNCGY0B
	 of/tPCGG66gFWBfpkJfIBmZq4nJhjFuNexTsrfDOPz36oQlOM+EtHtYsvygblGnbxq
	 yJBDdp6QkvArE6ESB7A4bkqRFN/ARePexzSYmq8v16kYlIucPX9LFreshXBlSXeglu
	 v49aMMyzWkJQA==
Message-ID: <sashiko-outbox-284030@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/8] ext4: convert regular file inline data through
 the page cache
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?UGV0ciBWYW7Em2s=?= <petr.vanek@e2b.dev>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261222082857.734341-6-petr.vanek@e2b.dev>
References: <20261222082857.734341-1-petr.vanek@e2b.dev>
 <20261222082857.734341-6-petr.vanek@e2b.dev>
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
Date: Tue, 22 Dec 2026 08:54:29 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] ext4: unbounded -EAGAIN spin loop in
  ext4_convert_inline_data_to_extent()
- [Medium] ext4: ext4_convert_inline_data() races with delalloc inline
  conversion
- [Low] ext4: Fixes trailer cites ed9356a30e59 instead of 0c8d414f163f
- [Low] ext4: BH_Meta and BH_Prio left set on journalled inline data
  buffer
--

commit c26cb292e7232b878db97907b8b89b8e69692e24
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
>  - In data=3Djournal mode, journal the folio's buffer, since there is no
>    write_end to do it.
>
>  - Give an empty file no block.  A file truncated to 0 keeps its inline
>    data, and while i_size stays 0, as after fallocate(KEEP_SIZE),
>    writeback never writes block 0, so it would expose stale data.
>
> With dioread_nolock the helper maps an unwritten extent, so a crash
> after the conversion commits and before writeback leaves the file
> reading zeros instead of its old data.  A buffered write that converts
> inline data already has the same window.
>
> Fixes: ed9356a30e59 ("ext4: convert inline data to extents when truncate =
exceeds inline size")
> Cc: stable@vger.kernel.org
> Signed-off-by: Petr Van=C4=9Bk <petr.vanek@e2b.dev>

[Severity: Low]
Should the Fixes: tag point to 0c8d414f163f ("ext4: let fallocate handle
inline data correctly") instead of ed9356a30e59 ("ext4: convert inline data
to extents when truncate exceeds inline size")?

ed9356a30e59 only added the ext4_setattr() caller, while 0c8d414f163f
introduced ext4_convert_inline_data() converting regular files through
metadata buffers.  Citing ed9356a30e59 can prevent stable backports to
older trees that still lose data via fallocate, page_mkwrite, and
fs-verity.

> diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
> index e722a8add0292..bb6c75ec963ee 100644
> --- a/fs/ext4/inline.c
> +++ b/fs/ext4/inline.c

[ ... ]

> @@ -680,28 +684,24 @@ static int ext4_convert_inline_data_to_extent(struc=
t address_space *mapping,

[ ... ]

>  	if (ret =3D=3D -EAGAIN ||
>  	    (ret =3D=3D -ENOSPC && ext4_should_retry_alloc(inode->i_sb, &retrie=
s)))
>  		goto retry;

[Severity: High]
Can this -EAGAIN retry spin at 100% CPU until the running JBD2
transaction commits?

needed_blocks is computed once before retry: via
ext4_chunk_trans_extent(inode, 1) while EXT4_INODE_INLINE_DATA is still
set and EXT4_INODE_EXTENTS is clear.  After
ext4_destroy_inline_data_nolock() switches the inode to extents,
ext4_block_write_begin() -> ext4_journal_ensure_extent_credits()
recomputes credits via ext4_chunk_trans_blocks(inode, 1), which is
always larger than needed_blocks (by 5 to 18 credits) and forces a
jbd2_journal_extend() call on every conversion.

When the running transaction has headroom between needed_blocks and
credits, ext4_journal_start() succeeds immediately, jbd2_journal_extend()
denies the extension without starting a commit, and ext4_journal_stop()
returns the unused credits to the same transaction.  Jumping back to
retry: with no bound, sleep, or forced commit then busy-spins until the
commit timer expires, contending on j_state_lock, xattr_sem, and the
folio lock and risking softlockups on non-preemptible kernels.

Computing needed_blocks for the post-conversion extent tree up front
would avoid both the spin loop and the extra jbd2_journal_extend().

> -	if (folio)
> +	if (folio && ext4_should_journal_data(inode)) {
> +		/* There is no write_end to journal the buffer, so do it here. */
> +		folio_mark_dirty(folio);
> +		ret =3D ext4_handle_dirty_metadata(handle, NULL,
> +						 folio_buffers(folio));
> +	} else if (folio) {
>  		block_commit_write(folio, from, to);
> +	}

[Severity: Low]
Does calling ext4_handle_dirty_metadata() directly leave BH_Meta and
BH_Prio set on folio 0's data buffer?

__ext4_handle_dirty_metadata() unconditionally sets both flags, whereas
write_end_fn() uses ext4_dirty_journalled_data() and clears
buffer_meta/buffer_prio.  Left set, __bh_submit() tags block 0 data I/O
in data=3Djournal mode with REQ_META and REQ_PRIO until the folio is
reclaimed or rewritten through write_end_fn().

[ ... ]

> @@ -2039,6 +2039,14 @@ int ext4_convert_inline_data(struct inode *inode)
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
Can ext4_page_mkwrite() race with delayed-allocation inline conversion
here and commit an empty extent tree without allocating block 0?

ext4_page_mkwrite() holds only filemap_invalidate_lock_shared() without
inode_lock(), so it can run concurrently with ext4_da_write_begin():

CPU0 (buffered write)             CPU1 (mmap write fault)
ext4_da_write_begin()             ext4_page_mkwrite()
  ext4_da_convert_inline_...()      ext4_convert_inline_data()
    lock folio 0                      EXT4_STATE_MAY_INLINE_DATA set
    ext4_block_write_begin()          ext4_convert_inline_data_to_extent()
      sets BH_Mapped | BH_Delay         waits for folio 0 lock
    clear EXT4_STATE_MAY_INLINE_DATA
    unlock folio 0
                                        locks folio 0 & xattr_sem
                                        ext4_has_inline_data() still true
                                        ext4_destroy_inline_data_nolock()
                                        ext4_block_write_begin()
                                          buffer_mapped() true, skips alloc
                                          <-- empty extent tree committed

Because ext4_da_convert_inline_data_to_extent() leaves
EXT4_INODE_INLINE_DATA set until writeback, CPU1 sees
ext4_has_inline_data() as true and destroys the on-disk inline data.
ext4_block_write_begin() then skips get_block() because BH_Mapped is
already set on the BH_Delay buffer, so block 0 is never allocated and
ext4_jbd2_inode_add_write() is never called.

When dioread_nolock is off (such as with dioread_lock or on non-extent
inodes), a crash after the journal commits and before delayed writeback
silently loses the previously committed inline data.  Rechecking
EXT4_STATE_MAY_INLINE_DATA or buffer_delay() after locking folio 0 and
xattr_sem and falling back to filemap_flush() would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222082857.7343=
41-1-petr.vanek@e2b.dev?part=3D5
