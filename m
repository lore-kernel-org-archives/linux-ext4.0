Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798049781;
	b=avvzlg7FGW0f+I3/DYevArVcV9LG8OvZ8DcaMGCx/wrN8yDUHz052Cfxn5yfaNJwo8zz
	 H/JinJCCqElNfOhlTOlAYr18lIi7obf18f8McdJusq2lzf1Cu0sFWVAGQW8yj0wPtJQrY
	 HtWD0BJ3LZBFBFnEr5gCxNgz+RVufwnC5Mv7XSoKhdub+fudhzrOoc4DNcLwnoorXS4pn
	 VOFjhuSyAO5cso4Et5QdIVYUqoTGZGnslSmN/4EnQCjrTXBXxFl6m3TDPVOMtj1H7L3lj
	 +7LxNIvg5HmOE6yoOT9aFyk+77Alx8/F3F5QgRb35uWnucB5vD3AM9qm8FCNb+SvWwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798049781;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0c02FZCa0tcN0QN7b6Pqy7vp1Sg6D1kA6QQ8ZlxzJVQ=;
	b=H8pscUN0sa8tB1pOLSGXFY9dZL02pzfI5W5Td12x/Sw1IFiuTL/GfJC40JYGnkrj9GjM
	 oHZKt0to9BggPXzjaaNW/lj/KPbiBpyuoAgTpca751+9kur0SyzxvndIkZOaayO12DyKf
	 xoBjZq/bRLVIwTquxuTkq37htqYRyWJkOOMKNCdVm4fWNQYKPkroTs1dvVteg73DTUUXb
	 QjuvfGYRHov+3hWuYkkEJGs6+i4USOpMhKhdykENYUPC7+cZK0KFIFOVROSU0Nxjbe9X9
	 CSIX37LM/+r+n0tYF/Szp8jNl6fg4mgty3ejFXtucAOoY1sP95n+0R6s3xxF7Wdi6Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aBi9hLx+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3878A606A31A
	for <linux-ext4@vger.kernel.org>; Wed, 23 Dec 2026 18:16:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aBi9hLx+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADA481F000D9;
	Wed, 23 Dec 2026 18:16:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798049780;
	bh=0c02FZCa0tcN0QN7b6Pqy7vp1Sg6D1kA6QQ8ZlxzJVQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aBi9hLx+HZN/TNDKIMsKT2b19Q11tzyr4dcJpIEIiHfzJEton0lz+DFWS6K4+W617
	 PN4c6s9UhJK7OBCWzVaPc/rtM0YLLbx0WTEUbkC3Z0H5c8TJ7OxpS6DrW2DZRVw4Up
	 Jy+578vpLtwz/zqcfccgeP8LwlVpeQAUekO3+FL1oz/OxWNdHYteL0XnqiwfHKBTLx
	 MZxp+OTXgEamAIP3HDBavYN+/3E/qaQG6zhW6NMNc7cBp/Zbw76hw3uffC//XjMXGI
	 /cYHU8ICHUH/fL0wGqf7GM4i22Kc6552PLVbbEm7CjiO2WAhZO6NJz7nlSSt5z+2Z6
	 htVI2igluTI9Q==
Message-ID: <sashiko-outbox-286524@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ext4: keep disksize grow pending until zeroed EOF
 write succeeds
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261223175919.94167-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261223175919.94167-1-zhuruofan.zrf@alibaba-inc.com>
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
Date: Wed, 23 Dec 2026 18:16:20 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] ext4: ext4_truncate_down() fails to clear DISKSIZE_GROW_FAILED
  on truncate
- [High] ext4: DISKSIZE_GROW_FAILED cannot recover on retried or
  extending writes
- [High] ext4: race and overly broad check in
  ext4_iomap_sync_zeroed_eof()
- [High] ext4: truncate race with end_bio/discard_folio leaves
  DISKSIZE_GROW_FAILED set
- [High] ext4: ext4_block_zero_eof() clears DISKSIZE_GROW_FAILED without
  full re-zero
- [High] ext4: O_DIRECT and WRITE_ZEROES drop orphan while
  DISKSIZE_GROW_FAILED is set
- [High] ext4: ext4_iomap_wb_update_disksize() -EIO skips unwritten
  extent conversion
- [Medium] ext4: ext4_change_inode_journal_flag() orphans
  DISKSIZE_GROW_FAILED flag
- [Medium] ext4: swap_inode_data() omits EXT4_STATE_DISKSIZE_GROW_FAILED
  on boot swap
--

commit 864527a6f1932f4c038ea577fc709240617e428d
Author: Ruofan Zhu <zhuzhuzhuzai@gmail.com>

ext4: keep disksize grow pending until zeroed EOF write succeeds

This commit adds EXT4_STATE_DISKSIZE_GROW_FAILED to keep i_disksize growth
blocked after a zeroed EOF block writeback fails or its folio is discarded,
while still waking up waiters on EXT4_STATE_DISKSIZE_GROW_PENDING.

> diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
> index dc2c181337a16..5b6ff6760e783 100644
> --- a/fs/ext4/ext4.h
> +++ b/fs/ext4/ext4.h
> @@ -2072,6 +2072,8 @@ enum {
>  	EXT4_STATE_DISKSIZE_GROW_PENDING,
>  					/* Has zeroed EOF block straddles
>  					 * i_disksize awaiting writeback */
> +	EXT4_STATE_DISKSIZE_GROW_FAILED,
> +					/* Zeroed EOF block writeback failed */
>  };

[Severity: Medium]
Does swap_inode_boot_loader() leave EXT4_STATE_DISKSIZE_GROW_FAILED on the
wrong inode?

Once an earlier mapping error has been consumed, filemap_write_and_wait() in
swap_inode_boot_loader() returns 0, and swap_inode_data() swaps i_data,
i_disksize, and i_size while only swapping flags in EXT4_FL_SHOULD_SWAP.
The original inode then keeps EXT4_STATE_DISKSIZE_GROW_FAILED even if it
receives an empty bootloader inode (blocking future i_disksize growth until
eviction), while the extents with unzeroed tail data move to inode_bl
without the flag.

[ ... ]

> @@ -3887,7 +3892,8 @@ static inline int ext4_update_inode_size(struct ino=
de *inode, loff_t newsize)
>  		changed =3D 1;
>  	}
>  	if (newsize > EXT4_I(inode)->i_disksize &&
> -	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING)) {
> +	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING) &&
> +	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_FAILED)) {
>  		WRITE_ONCE(EXT4_I(inode)->i_disksize, newsize);
>  		changed |=3D 2;
>  	}

[Severity: High]
Can suppressing i_disksize updates here leave written extents beyond
i_disksize without orphan protection?

When EXT4_STATE_DISKSIZE_GROW_FAILED is set, ext4_update_inode_size() still
raises i_size and returns 1 while leaving i_disksize frozen.  In
ext4_handle_inode_extension(), an extending O_DIRECT write converts its
unwritten extents to written, calls ext4_orphan_del(), and returns success
with on-disk i_disksize still stale; ext4_alloc_file_blocks() does the same
for an extending FALLOC_FL_WRITE_ZEROES.  The committed data beyond
i_disksize is then silently lost on unmount or crash.

[Severity: Medium]
Can EXT4_STATE_DISKSIZE_GROW_FAILED stay permanently orphaned if
ext4_change_inode_journal_flag() switches the inode out of buffered iomap
mode?

Once the one-shot mapping error has been consumed,
ext4_change_inode_journal_flag() passes filemap_write_and_wait() and calls
ext4_disable_buffered_iomap() without checking or clearing
EXT4_STATE_DISKSIZE_GROW_FAILED.  Because ext4_update_inode_size() checks
the bit unconditionally, later data=3Djournal writes in
ext4_journalled_write_end() advance i_size while leaving i_disksize frozen,
silently losing committed data on unmount or crash.

> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 07a62d8569d31..1186b58d11ccd 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c

[ ... ]

> +/*
> + * Clear the disksize-grow-pending state and wake up all waiters.
> + * Called when the pending zeroed EOF block which straddles i_disksize
> + * has completed writeback successfully or its range is discarded.
> + */
> +void ext4_iomap_clear_disksize_pending(struct inode *inode)
> +{
> +	ext4_clear_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_FAILED);
> +	__ext4_iomap_clear_disksize_pending(inode);
> +}

[Severity: High]
Can ext4_iomap_clear_disksize_pending() clear
EXT4_STATE_DISKSIZE_GROW_FAILED when only part of the failed EOF block was
re-zeroed?

Suppose a 4K-block file with i_disksize =3D 1000 is extended to i_size =3D =
2500
and writeback of block 0 fails, leaving stale bytes on disk in [1000, 4096)
while clean folio 0 is later evicted.  A subsequent extending operation
calls ext4_block_zero_eof(inode, 2500, ...), which reads the stale
[1000, 2500) bytes back from disk, zeroes only [2500, 4096), and re-sets
EXT4_STATE_DISKSIZE_GROW_PENDING because 2500 < 4096.  When that writeback
succeeds, ext4_iomap_end_bio() clears EXT4_STATE_DISKSIZE_GROW_FAILED and
allows i_disksize to advance, permanently exposing the stale bytes in
[1000, 2500).

> +/*
> + * Record that the pending zeroed EOF block failed to persist and wake
> + * up waiters.  Keep the failed state until the block is zeroed and
> + * written again or the pending range is truncated/evicted.
> + */
> +void ext4_iomap_fail_disksize_pending(struct inode *inode)
> +{
> +	ext4_set_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_FAILED);
> +	__ext4_iomap_clear_disksize_pending(inode);
> +}

[Severity: High]
Does ext4_truncate_down() leave EXT4_STATE_DISKSIZE_GROW_FAILED stuck after
truncating past the failed EOF block?

fs/ext4/inode.c:ext4_truncate_down() {
    ...
	if (ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING) &&
	    (newsize <=3D EXT4_I(inode)->i_disksize))
		ext4_iomap_clear_disksize_pending(inode);
    ...
}

Because ext4_iomap_fail_disksize_pending() already cleared
EXT4_STATE_DISKSIZE_GROW_PENDING, this check is false even when truncating
to 0.  __ext4_set_i_disksize() still shrinks i_disksize to newsize, leaving
EXT4_STATE_DISKSIZE_GROW_FAILED permanently set and causing every later
writeback beyond i_disksize to fail with -EIO until eviction.

[Severity: High]
Can an in-flight writeback failure race with ext4_truncate_down() and leave
EXT4_STATE_DISKSIZE_GROW_FAILED set on a truncated inode?

CPU0                              CPU1
ext4_truncate_down()
  down_write(&i_data_sem)
  ext4_iomap_clear_disksize_pending()
  __ext4_set_i_disksize(inode, 0)
  up_write(&i_data_sem)
  truncate_pagecache(inode, 0)
    /* waits for writeback */
                                  ext4_iomap_end_bio() /* bi_status !=3D 0 =
*/
                                    ext4_iomap_fail_disksize_pending()
                                      set(DISKSIZE_GROW_FAILED)  <-- stuck

ext4_iomap_fail_disksize_pending() sets EXT4_STATE_DISKSIZE_GROW_FAILED
unconditionally without checking whether EXT4_STATE_DISKSIZE_GROW_PENDING
was still active, so a failing bio completing while truncate_pagecache()
waits leaves the failure bit armed on the truncated inode.
ext4_iomap_discard_folio() has the same race because
ext4_iomap_get_disksize_pending_range() drops i_data_sem before calling
ext4_iomap_fail_disksize_pending().

[ ... ]

> @@ -5054,6 +5072,9 @@ int ext4_iomap_sync_zeroed_eof(struct inode *inode,=
 loff_t offset, loff_t end)
>  	if (!ext4_inode_buffered_iomap(inode))
>  		return 0;
> =20
> +	if (ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_FAILED))
> +		return -EIO;
> +
>  	plen =3D ext4_iomap_get_disksize_pending_range(inode, &pstart);
>  	if (!plen || offset > pstart || end < pstart + plen)
>  		return 0;

[Severity: High]
Can ext4_iomap_sync_zeroed_eof() miss a concurrent writeback failure and
return 0 while EXT4_STATE_DISKSIZE_GROW_FAILED is set?

CPU0                              CPU1
ext4_iomap_sync_zeroed_eof()
  test(DISKSIZE_GROW_FAILED) -> 0
                                  ext4_iomap_fail_disksize_pending()
                                    set(DISKSIZE_GROW_FAILED)
                                    clear(DISKSIZE_GROW_PENDING)
  ext4_iomap_get_disksize_pending_range()
    test(DISKSIZE_GROW_PENDING) -> 0
  return 0  <-- missed failure

Testing FAILED before PENDING is the opposite of the order in
ext4_iomap_fail_disksize_pending(), so callers like
ext4_update_disksize_before_punch() can proceed and punch holes above a
frozen i_disksize.

Even when filemap_write_and_wait_range() runs, a concurrent thread without
i_rwsem (such as sync_file_range()) can consume the one-shot AS_EIO bit
first so filemap_write_and_wait_range() returns 0, and
ext4_iomap_sync_zeroed_eof() does not re-check
EXT4_STATE_DISKSIZE_GROW_FAILED afterward.

Checking EXT4_STATE_DISKSIZE_GROW_FAILED before checking the [offset, end)
bounds also makes ext4_update_disksize_before_punch() fail unrelated
FALLOC_FL_PUNCH_HOLE calls completely below i_disksize with -EIO.

> diff --git a/fs/ext4/page-io.c b/fs/ext4/page-io.c
> index 059827b961ec8..b9a4e02f73146 100644
> --- a/fs/ext4/page-io.c
> +++ b/fs/ext4/page-io.c
> @@ -605,6 +605,10 @@ static int ext4_iomap_wb_update_disksize(handle_t *h=
andle, struct inode *inode,
>  	 * i_data_sem.
>  	 */
>  	down_write(&ei->i_data_sem);
> +	if (ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_FAILED)) {
> +		up_write(&ei->i_data_sem);
> +		return -EIO;
> +	}
>  	i_size =3D i_size_read(inode);

[Severity: High]
Does returning -EIO from ext4_iomap_wb_update_disksize() skip unwritten
extent conversion for writeback bios that succeeded?

In ext4_iomap_finish_ioend(), a non-zero return from
ext4_iomap_wb_update_disksize() jumps straight to out_journal, bypassing
ext4_convert_unwritten_extents() and logging KERN_EMERG potential data loss.
Any succeeded unwritten-extent writeback beyond i_disksize then drops
conversion of already-persisted data, causing reads to return zeroes after
reclaim or crash.  The same early -EIO can also hit an earlier succeeded
EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO ioend whose range is already below
i_disksize if a later EOF zeroing fails before rsv_conversion_wq processes
it.

[ ... ]

> @@ -747,12 +751,17 @@ void ext4_iomap_end_bio(struct bio *bio)
>  	unsigned long flags;
> =20
>  	/*
> -	 * This is a disksize-pending I/O: clear the disksize-pending
> -	 * state set in ext4_block_zero_eof() and wake up all waiters
> -	 * that will update the inode i_disksize.
> +	 * This is a disksize-pending I/O.  On success, clear the
> +	 * disksize-pending state and wake up all waiters; on failure,
> +	 * remember the failure and keep i_disksize growth blocked until
> +	 * the zeroed EOF block is written again.
>  	 */
> -	if (io_mode =3D=3D EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO)
> -		ext4_iomap_clear_disksize_pending(ioend->io_inode);
> +	if (io_mode =3D=3D EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO) {
> +		if (ioend->io_bio.bi_status)
> +			ext4_iomap_fail_disksize_pending(ioend->io_inode);
> +		else
> +			ext4_iomap_clear_disksize_pending(ioend->io_inode);
> +	}

[Severity: High]
Once ext4_iomap_fail_disksize_pending() clears
EXT4_STATE_DISKSIZE_GROW_PENDING, can a retried or extending write ever
reach ext4_iomap_clear_disksize_pending() here to recover?

ext4_iomap_writeback_submit() only sets EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO
when ext4_iomap_get_disksize_pending_range() returns non-zero, which
requires EXT4_STATE_DISKSIZE_GROW_PENDING to be set.  Once the initial
extending operation has raised i_size to or past
round_up(i_disksize, blocksize), neither rewriting the failed block nor
further extending writes can re-set EXT4_STATE_DISKSIZE_GROW_PENDING because
ext4_iomap_mark_disksize_pending() exits early when
from >=3D round_up(i_disksize, blocksize).  EXT4_STATE_DISKSIZE_GROW_FAILED
therefore stays wedged until the inode is evicted.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223175919.9416=
7-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
