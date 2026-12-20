Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797757501;
	b=k2b9vGm+MxAGaiQB8bedFuEpAZIBdJL55/DWb0uunvGjqiWQ/tAZz9dM/CwjJgMCcKDl
	 uLW8PPhvTH0r47paG3YMQ5bteRWBh6ncNeclS7IMj5k/XZGrgCmIDj9oMl8TdJX1dcnqX
	 oJ2yhQGaycxoiFj+kfhVi6f9oKRtnf+jd+TtAqmQ3z26l760hIYup/kF8cK1l6K6zyg73
	 xI6aHObN4D6FQQuHdY7x1DKiZqVLzk/nCxmLBquLZrH3ee4RI9qatr3I6ERCzqYUkbo3I
	 E7uY1n5QLUUqbOkXobMn42NwrrCCEjQxqF7yHJ5tIB+Xifcw/cC/R/Ogfyy9MaxLTAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757501;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/V+BxO8lIFtCdyEhe4+dpNmjPaFPkPagqaSZ/BWVnTY=;
	b=kyLKWyDwyh3xzynFhPonTNPTyK1zJyloN2IQnRHAFNZbuo5he3S1yobsX1hr/Wh0gxGT
	 3StvZitEugvWY7bpiL1cO2KU1M/s3R4HRM7eCENAp+yKUw7YwuNnWYqGrQ5IqHWHHMHyH
	 65VQFDwq10ZEJh1r5NAZ1lGkXs4GflEk6Cty/R8k6Mi16LeLaoGEIq1ZiBuINesjd//CB
	 1A33xVfvdhggendAmccF4O7a/Xw+TmozfJHlv8KXCUWc7L00SDdONyqk3LIS1EfXUhhwT
	 i4Py0VZ2As28qYOQxS8abfsZIUKY3DsoY2fsEzG48BsezIiZlNq9oqmF9TJF2zOL8oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bpmAhn1I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D71B8606A32F
	for <linux-ext4@vger.kernel.org>; Sun, 20 Dec 2026 09:05:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bpmAhn1I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F5EC1F000DC;
	Sun, 20 Dec 2026 09:05:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797757501;
	bh=/V+BxO8lIFtCdyEhe4+dpNmjPaFPkPagqaSZ/BWVnTY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bpmAhn1IVJd5YEfSyS7k0fzyRT1Ufi/Mk2Tn2rUAZmMONXDLMeggfl2Uz5nOQrOIp
	 JvSlm5zxRnBp71n3XsxodmAIfekereOkhx0TWR4aQfY17Umm31ZevFF9sYt67Qohrf
	 BCX5jD+2RZCk84rXUjjR03s0k3wAXDEQFdWSEhxC81SBEr+SvsKyeRKpD5WKCNtbB1
	 DYTgH6L4F1uD2hgbpv86d3ZkBQbxBaQSl0Umnwjiv2xDC+imjJRQ871nN+SySswMCl
	 In7iKQJlBeKI0enIMNItcfcPD+0M4JAecTj5ZHHCfw7pUijyE7cDdU5I8dfkhIgDes
	 YfIutqoDk3NTw==
Message-ID: <sashiko-outbox-280194@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 08/14] ext4: add tracking for unwritten
 to-be-converted ranges in dio write path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ojaswin Mujoo" <ojaswin@linux.ibm.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261220-ext4-endio-zero-bug-v3-8-4c55cd5fb5ae@linux.ibm.com>
References: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
 <20261220-ext4-endio-zero-bug-v3-8-4c55cd5fb5ae@linux.ibm.com>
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
Date: Sun, 20 Dec 2026 09:05:00 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] ext4: unprivileged CONVERT_PENDING slab pinning on failing DIO
  writes
- [High] ext4: unmerged CONVERT_PENDING ES entries break multi-block
  atomic DIO writes
- [High] ext4: i_data_sem to GFP_KERNEL fs_reclaim lock inversion in
  ext4_iomap_begin()
- [Medium] ext4: premature CONVERT_PENDING marking on partial
  IOMAP_ATOMIC writes
- [Medium] ext4: post-marking fscrypt_limit_io_blocks() leaves stale
  CONVERT_PENDING
- [Medium] ext4: IOMAP_NOWAIT DIO writes block in ext4_iomap_begin() on
  unwritten extents
- [Medium] ext4: lock contention and ES fragmentation on unwritten DIO
  overwrites
--

commit 4a14c3fd55300a3b8c66b19a98dde3953b12bd69
Author: Ojaswin Mujoo <ojaswin@linux.ibm.com>

ext4: add tracking for unwritten to-be-converted ranges in dio write path

This commit passes EXT4_GET_BLOCKS_CONVERT_PENDING from ext4_iomap_alloc()
and ext4_iomap_begin() on direct I/O writes so that unwritten extents about
to be converted are tracked in the extent status tree.

> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 52ac425b2cffe..ac4ee98fb6e4b 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -3990,7 +3990,8 @@ static int ext4_iomap_alloc(struct inode *inode, st=
ruct ext4_map_blocks *map,
>  	else if (EXT4_LBLK_TO_B(inode, map->m_lblk) >=3D i_size_read(inode))
>  		m_flags =3D EXT4_GET_BLOCKS_CREATE;
>  	else if (ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS))
> -		m_flags =3D EXT4_GET_BLOCKS_CREATE_UNWRIT_EXT;
> +		m_flags =3D EXT4_GET_BLOCKS_CREATE_UNWRIT_EXT |
> +			  EXT4_GET_BLOCKS_CONVERT_PENDING;
> =20
>  	if (flags & IOMAP_ATOMIC)
>  		ret =3D ext4_map_blocks_atomic_write(handle, inode, map, m_flags,

[Severity: Medium]
Can passing EXT4_GET_BLOCKS_CONVERT_PENDING on IOMAP_ATOMIC writes pin
unreclaimable EXTENT_STATUS_CONVERT_PENDING entries on partial prefixes
when no deferred end_io conversion will happen?

In ext4_map_blocks_atomic_write(), ext4_map_blocks() marks a partial
unwritten prefix as CONVERT_PENDING before checking ret =3D=3D m_len and
falling back to ext4_map_blocks_atomic_write_slow(), which converts
synchronously with EXT4_GET_BLOCKS_CREATE_ZERO.  If the slow path or
ext4_force_commit() fails, that prefix stays pinned as CONVERT_PENDING.

The same happens in ext4_iomap_begin() before checking ret =3D=3D orig_mlen:
on a mixed mapping starting with an unwritten extent, an RWF_ATOMIC |
RWF_NOWAIT write marks the leading prefix CONVERT_PENDING and then
immediately returns -EAGAIN from ext4_iomap_alloc() without submitting I/O.

> @@ -4060,7 +4061,10 @@ int ext4_iomap_begin(struct inode *inode, loff_t o=
ffset, loff_t length,
>  		 * especially in multi-threaded overwrite requests.
>  		 */
>  		if (offset + length <=3D i_size_read(inode)) {
> -			ret =3D ext4_map_blocks(NULL, inode, &map, 0);
> +			ret =3D ext4_map_blocks(NULL, inode, &map,
> +					      (flags & IOMAP_DAX) ?
> +					      0 :
> +					      EXT4_GET_BLOCKS_CONVERT_PENDING);
>  			/*
>  			 * For DAX we convert extents to initialized ones before
>  			 * copying the data, otherwise we do it after I/O so

[Severity: High]
Does marking CONVERT_PENDING before DIO validation allow an unprivileged
user to pin unbounded, non-reclaimable struct extent_status slab memory
without doing any disk I/O?

The commit message assumes stale CONVERT_PENDING entries only occur on rare
I/O errors, but __iomap_dio_rw() calls ext4_iomap_begin() (and
ext4_iomap_alloc()) before iomap_dio_bio_iter() checks DIO alignment or
bio_iov_iter_get_pages() pins user pages.  A block-aligned O_DIRECT write
with a PROT_NONE buffer (or a misaligned write, since ext4_should_use_dio()
permits dio_align =3D=3D 1) marks the range CONVERT_PENDING and then fails =
with
-EFAULT or -EINVAL without submitting a BIO or running end_io.

Issuing failing 1-block writes on alternating blocks of a preallocated
unwritten extent prevents merging in ext4_es_can_be_merged(), splitting it
into separate EXTENT_STATUS_CONVERT_PENDING nodes.  Because
ext4_es_must_keep() keeps them unreclaimable and ext4_es_cachep omits
SLAB_ACCOUNT, an unprivileged process can pin gigabytes of uncharged slab
memory at CPU speed and bypass container memory.max limits.

[Severity: High]
Could calling ext4_map_blocks() with handle =3D=3D NULL and
EXT4_GET_BLOCKS_CONVERT_PENDING trigger an ABBA deadlock between
i_data_sem and fs_reclaim?

Because ext4_iomap_begin() has no active journal handle and does not enter
a NOFS scope, ext4_map_blocks() acquires down_read(&EXT4_I(inode)->i_data_s=
em)
and calls ext4_es_mark_convert_pending() -> __ext4_es_insert_extent().  If
the initial GFP_ATOMIC allocation fails under memory pressure, the retry
path calls __es_alloc_extent(true) and __alloc_pending(true) with
GFP_KERNEL | __GFP_NOFAIL, entering direct fs_reclaim while holding
i_data_sem and inverting ext4's transaction-start -> i_data_sem lock order:

CPU0                              CPU1
----                              ----
down_read(&inode1->i_data_sem)
                                  ext4_journal_start() (txn T)
fs_reclaim -> ext4_journal_start()
  (waits for txn T)
                                  down_write(&inode1->i_data_sem)

 *** DEADLOCK ***

CPU0: ext4_iomap_begin() -> ext4_map_blocks() ->
      ext4_es_mark_convert_pending() -> __es_alloc_extent(true) ->
      super_cache_scan() -> iput_final() -> ext4_evict_inode()
CPU1: ext4_dio_write_end_io() -> ext4_convert_unwritten_extents()

Using GFP_NOFS | __GFP_NOFAIL in __es_alloc_extent(true) and
__alloc_pending(true) (or wrapping with memalloc_nofs_save()) would avoid
this lock inversion.

[Severity: High]
Will unmerged EXTENT_STATUS_CONVERT_PENDING entries split a contiguous
unwritten extent in the extent status tree and cause multi-block
IOMAP_ATOMIC writes to zero over an in-flight CONVERT_PENDING range?

ext4_es_can_be_merged() refuses to merge adjacent
EXTENT_STATUS_CONVERT_PENDING and EXTENT_STATUS_UNWRITTEN entries, so a
concurrent sub-cluster DIO write (or a stale CONVERT_PENDING entry) splits
a contiguous bigalloc unwritten extent in i_es_tree.  When a multi-block
IOMAP_ATOMIC write queries that extent, ext4_es_lookup_extent() stops at
the boundary and returns ret < orig_mlen, causing RWF_ATOMIC | RWF_NOWAIT
to fail with a spurious -EAGAIN.

For blocking multi-block IOMAP_ATOMIC writes,
ext4_map_blocks_atomic_write() treats the truncated ES lookup as a mixed
mapping and falls back to ext4_map_blocks_atomic_write_slow().  That path
calls ext4_map_blocks() with EXT4_GET_BLOCKS_CREATE_ZERO ->
ext4_issue_zeroout() and ext4_force_commit(), synchronously zeroing the
CONVERT_PENDING blocks on disk and clobbering an overlapping in-flight DIO
write.

[Severity: Medium]
Is CONVERT_PENDING left pinned on unmapped blocks when
fscrypt_limit_io_blocks() shrinks map.m_len afterward?

On an inline-encrypted file with FSCRYPT_POLICY_FLAG_IV_INO_LBLK_32
crossing a 32-bit DUN wraparound, fscrypt_limit_io_blocks() truncates
map.m_len after ext4_map_blocks() or ext4_iomap_alloc() has already marked
the full unclipped unwritten range as CONVERT_PENDING.  For IOMAP_ATOMIC,
ext4_iomap_begin() then hits WARN_ON_ONCE(1) and returns -EINVAL without
submitting I/O, leaving the whole extent pinned; for non-atomic DIO, the
truncated tail blocks stay pinned if the shortened BIO fails.

Clamping map.m_len with fscrypt_limit_io_blocks() before calling
ext4_map_blocks() or ext4_iomap_alloc() would avoid marking blocks outside
the returned mapping.

[Severity: Medium]
Does ignoring IOMAP_NOWAIT here break the non-blocking contract for
RWF_NOWAIT and io_uring writes to cached unwritten extents?

Previously, an ES-cached unwritten extent on the overwrite fast path
completed under read_lock(&i_es_lock) without sleeping, while
ext4_iomap_alloc() enforced IOMAP_NOWAIT by returning -EAGAIN.  Now
ext4_map_blocks() unconditionally blocks on
down_read(&EXT4_I(inode)->i_data_sem) and calls
ext4_es_mark_convert_pending(), whose retry path allocates with
GFP_KERNEL | __GFP_NOFAIL, stalling non-blocking submission threads on lock
waits or direct memory reclaim.

[Severity: Medium]
Does unconditionally marking CONVERT_PENDING on every ES-cached unwritten
overwrite regress multi-threaded DIO scalability on preallocated files?

Previously, concurrent DIO writes to a preallocated unwritten file under
inode_lock_shared() resolved ES hits under read_lock(&i_es_lock) alone.
Now every submission (even when the range is already
EXTENT_STATUS_CONVERT_PENDING, since ext4_map_blocks() maps both states to
EXT4_MAP_UNWRITTEN) takes down_read(&i_data_sem) against concurrent end_io
down_write(), retries on unrelated i_es_seq bumps, takes exclusive
write_lock(&i_es_lock) to split the ES tree, and bounces the global
sbi->s_es_lock when i_es_shk_nr transitions between 1 and 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-ext4-endio=
-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com?part=3D8
