Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797757480;
	b=dbhZ03rlUEtTdAeEgOqMuJy+ncZyE/Z/tCW/xBfW+gx4CuvDhXQZAeVWmNLjJJ77ZKVi
	 zQmremZfwKTJzbJSMO5C+HJWskmUskMYKv/xf1xpnA6DM21xigca5C7vE8h1k7FSr/fHX
	 ZU8aAd1L9rvjFz4vqdrgcwsSdwLA7vAujTiFn3pz7Ct62+O0z3PNH86BGLSBWm1LlIsfd
	 xsA/WmNh50Finj0gxuYczVGI0eroUJiZ6EGdlZVfIxhcAeFnKQ8PTZtW+N3mDRbmaKBG/
	 HgnE4swq2VF9Cp3LUxXTf+bvoRKWSSwzy4HvRTBW3QqMrO93+X2lFhVsuQC3s25U7WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757480;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SUFSeX5KB29z5BxNTX20LpMdaQlRWrw46rnxTA93DZo=;
	b=TZOhA+gIeAEUU3Tpzgn+b8nl8C8ukINJwZnplqCnm7FhQIqsR9kU/difa0nzKA45Oqmc
	 TmMPSMBLrUttfda0rJ2D2l1ot299XHRbd9zVStsGhCAxsdICNt6g1MOP7GPt+YJeg/IYf
	 dL6BTe1+IuyLcg8wPkKE3Rve2y4y3OgDi4yIfwW85ohq+DMHrlu1cYbeuOvUkwEgblRtV
	 91/9XS3ND+zsvpeeP32KmM0F5jQC/zyj9ehLorRht73JZyjnrlwG3ea7iepEy4hgTYF35
	 aAK803g1FC2oPyCH8DSIEiseqLO9dUzP4XHkO2WHgd5ACn+6rdjdj50pQtDfk3iiN4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IgIlUsbC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E4FF606A31A
	for <linux-ext4@vger.kernel.org>; Sun, 20 Dec 2026 09:04:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IgIlUsbC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBCE21F000D9;
	Sun, 20 Dec 2026 09:04:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797757479;
	bh=SUFSeX5KB29z5BxNTX20LpMdaQlRWrw46rnxTA93DZo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IgIlUsbC1ZfYXyBElrYuu28hxpnFAFXqe4/bmDqZDyIpiAkJbwmXbBzwH3wVbNWJf
	 jZ5EfppOQfFLbwxBWBBIRFL185zsjDnbtTMhTagUCvcHHVOATjk6mgKnA6JJBxp9hf
	 ab9k/0iJdeA/Z64yRn4JWt/Af9yObUkStornx4nRA9sNcjbsU4MnXU3Fpeyvm9ymS7
	 graPCvwDzN2PLhIF7NIgQRXwOJddPFuovNmT7SJ4QgmgLXJrAR0ZByKBXVuigqaGk9
	 YFAIoFjiMe1SGbBgj7nojWcA1gyovTb4KstpmgoQKKG0D/VoIXxzAPX25RkZvVozOL
	 pnMOxWdBYwk7Q==
Message-ID: <sashiko-outbox-280193@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 07/14] ext4: add support to track convert pending
 ranges in ext4_map_blocks()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ojaswin Mujoo" <ojaswin@linux.ibm.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261220-ext4-endio-zero-bug-v3-7-4c55cd5fb5ae@linux.ibm.com>
References: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
 <20261220-ext4-endio-zero-bug-v3-7-4c55cd5fb5ae@linux.ibm.com>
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
Date: Sun, 20 Dec 2026 09:04:39 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] ext4: double lock and ES rewrite on cache miss in
  ext4_map_blocks()
- [Medium] ext4: redundant ES write lock and split on CONVERT_PENDING
  cache hits
- [Medium] ext4: retry cascade dropping down_read(i_data_sem) in
  ext4_map_blocks()
- [Medium] ext4: ext4_map_blocks() clamping on CONVERT_PENDING demotes
  atomic DIO writes
- [Low] ext4: EXT4_GET_BLOCKS_CONVERT_PENDING unused in
  EXT4_EX_QUERY_FILTER
- [Low] ext4: CONVERT_PENDING entry left pinned if
  check_block_validity() fails
--

commit f5b3bd8e334540d2ebba0a400ad68e2f1da63d6a
Author: Ojaswin Mujoo <ojaswin@linux.ibm.com>

ext4: add support to track convert pending ranges in ext4_map_blocks()

This patch adds the EXT4_GET_BLOCKS_CONVERT_PENDING flag and updates
ext4_map_blocks() and ext4_map_create_blocks() to record unwritten extents =
as
EXTENT_STATUS_CONVERT_PENDING in the extent status tree under i_data_sem.

> diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
> index dc2c181337a16..46a237decceb9 100644
> --- a/fs/ext4/ext4.h
> +++ b/fs/ext4/ext4.h

[ ... ]

> @@ -767,7 +773,8 @@ struct ext4_new_flex_group_data {
>   */
>  #define EXT4_EX_QUERY_FILTER	(EXT4_EX_NOCACHE | EXT4_EX_FORCE_CACHE |\
>  				 EXT4_EX_NOFAIL |\
> -				 EXT4_GET_BLOCKS_QUERY_LAST_IN_LEAF)
> +				 EXT4_GET_BLOCKS_QUERY_LAST_IN_LEAF |\
> +				 EXT4_GET_BLOCKS_CONVERT_PENDING)

[Severity: Low]
Is EXT4_GET_BLOCKS_CONVERT_PENDING actually used by any callee of
ext4_map_query_blocks()?

ext4_map_query_blocks() is the only user of EXT4_EX_QUERY_FILTER, and neith=
er
it nor ext4_ext_map_blocks() or ext4_ind_map_blocks() inspects this flag.
ext4_map_query_blocks() still caches unwritten extents as
EXTENT_STATUS_UNWRITTEN, while ext4_map_blocks() marks them convert-pending
separately later.

> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 922ba406fdc5a..52ac425b2cffe 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -745,6 +745,9 @@ int ext4_map_create_blocks(handle_t *handle, struct i=
node *inode,
> =20
>  	status =3D map->m_flags & EXT4_MAP_UNWRITTEN ?
>  			EXTENT_STATUS_UNWRITTEN : EXTENT_STATUS_WRITTEN;
> +	if (status =3D=3D EXTENT_STATUS_UNWRITTEN &&
> +	    flags & EXT4_GET_BLOCKS_CONVERT_PENDING)
> +		status =3D EXTENT_STATUS_CONVERT_PENDING;
>  	ext4_es_insert_extent(inode, map->m_lblk, map->m_len, map->m_pblk,
>  			      status, flags & EXT4_GET_BLOCKS_DELALLOC_RESERVE);
>  	map->m_seq =3D READ_ONCE(EXT4_I(inode)->i_es_seq);

[Severity: Low]
Can this leave an unreclaimable EXTENT_STATUS_CONVERT_PENDING entry pinned =
in
the extent status tree if check_block_validity() fails?

After ext4_map_create_blocks() returns, ext4_map_blocks() calls
check_block_validity() and returns -EFSCORRUPTED without clearing or
downgrading the entry.

On a corrupted filesystem mounted with errors=3Dcontinue, the caller never
submits I/O or runs endio conversion, and ext4_es_must_keep() prevents the
shrinker or ext4_clear_inode_es() from reclaiming the entry until the inode=
 is
truncated or evicted.

[ ... ]

> @@ -821,7 +823,9 @@ int ext4_map_blocks(handle_t *handle, struct inode *i=
node,
>  	else
>  		ext4_check_map_extents_env(inode);
> =20
> -create_retry:
> +retry:
> +	map->m_flags =3D 0;
> +	map->m_len =3D orig_mlen;
>  	/* Lookup extent status tree firstly */
>  	if (ext4_es_lookup_extent(inode, map->m_lblk, NULL, &es, &map->m_seq)) {
>  		if (ext4_es_is_written(&es) || ext4_es_is_unwritten(&es)) {

[Severity: Medium]
Does clamping map->m_len to a single extent_status entry here demote atomic
direct I/O writes on contiguous unwritten extents to the slow path?

Marking a sub-range with ext4_es_mark_convert_pending() splits a cached
unwritten extent in i_es_tree, because ext4_es_can_be_merged() will not mer=
ge
EXTENT_STATUS_CONVERT_PENDING with an adjacent EXTENT_STATUS_UNWRITTEN entr=
y.
ext4_map_blocks() only looks up the single entry at map->m_lblk and clamps
retval and map->m_len to its length.

When an IOMAP_ATOMIC write spans both sub-ranges of the same contiguous
on-disk unwritten extent, ext4_map_blocks_atomic_write() sees ret < m_len a=
nd
falls back to ext4_map_blocks_atomic_write_slow() with synchronous zeroout =
and
ext4_force_commit().

[ ... ]

> @@ -898,10 +903,28 @@ int ext4_map_blocks(handle_t *handle, struct inode =
*inode,
>  		    !(flags & EXT4_GET_BLOCKS_CONVERT_UNWRITTEN))
>  			goto out;
>  		if (map->m_flags & EXT4_MAP_UNWRITTEN &&
> -		    (flags & EXT4_GET_BLOCKS_UNWRIT_EXT) &&
> -		    !(flags & EXT4_GET_BLOCKS_CONVERT)) {
> +		    (flags & (EXT4_GET_BLOCKS_UNWRIT_EXT |
> +			      EXT4_GET_BLOCKS_CONVERT_PENDING) &&
> +		     !(flags & EXT4_GET_BLOCKS_CONVERT))) {
> +			/*
> +			 * If the extent status tree changed since the lookup,
> +			 * the mapping is stale and must be looked up again.
> +			 */
> +			if (flags & EXT4_GET_BLOCKS_CONVERT_PENDING) {
> +				down_read(&EXT4_I(inode)->i_data_sem);
> +				if (map->m_seq !=3D
> +				    READ_ONCE(EXT4_I(inode)->i_es_seq)) {
> +					up_read(&EXT4_I(inode)->i_data_sem);
> +					goto retry;
> +				}
> +				ext4_es_mark_convert_pending(inode, map->m_lblk,
> +						map->m_len, map->m_pblk);
> +				up_read(&EXT4_I(inode)->i_data_sem);
> +			}
> +
>  			/* Contains EXT4_GET_BLOCKS_CREATE - mark mapped. */
> -			map->m_flags |=3D EXT4_MAP_MAPPED;
> +			if (flags & EXT4_GET_BLOCKS_CREATE)
> +				map->m_flags |=3D EXT4_MAP_MAPPED;
>  			goto out;
>  		}

[Severity: Medium]
On an extent status cache miss, does this double-acquire i_data_sem and
i_es_lock and immediately rewrite the entry just cached?

ext4_map_query_blocks() runs under down_read(&i_data_sem) and caches the
unwritten extent as EXTENT_STATUS_UNWRITTEN under write_lock(&i_es_lock).
ext4_map_blocks() then drops i_data_sem, only to re-acquire it here, re-che=
ck
map->m_seq across the unlocked gap, and take write_lock(&i_es_lock) again to
overwrite the entry with EXTENT_STATUS_CONVERT_PENDING.

This happens on every unwritten-extent cache miss with
EXT4_GET_BLOCKS_CONVERT_PENDING, including writeback paths that pass
EXT4_EX_NOCACHE.  Recording EXTENT_STATUS_CONVERT_PENDING directly in
ext4_map_query_blocks() while i_data_sem is already held would avoid the ex=
tra
lock round-trip and rewrite.

[Severity: Medium]
Will this take down_read(&i_data_sem) and exclusive write_lock(&i_es_lock) =
on
every cache hit for an extent that is already EXTENT_STATUS_CONVERT_PENDING?

ext4_es_is_unwritten(&es) returns true for both EXTENT_STATUS_UNWRITTEN and
EXTENT_STATUS_CONVERT_PENDING, collapsing both into EXT4_MAP_UNWRITTEN.
Concurrent or repeated writes into sub-ranges of an already convert-pending
extent therefore still call ext4_es_mark_convert_pending().

That acquires exclusive write_lock(&i_es_lock), invalidates tree->cache_es,
and splits and re-merges extent_status nodes in __es_remove_extent() and
__es_insert_extent() for a no-op status change.  Tracking whether the lookup
already found EXTENT_STATUS_CONVERT_PENDING would let cache hits skip this
path.

[Severity: Medium]
Why drop down_read(&i_data_sem) and jump back to an unlocked retry when
map->m_seq is stale?

Under concurrent direct I/O writes to a preallocated file, every endio
conversion on any offset of the same inode runs
ext4_convert_unwritten_extents() -> ext4_map_blocks() under
down_write(&i_data_sem) and bumps i_es_seq:

CPU0 (write submit)               CPU1 (endio conversion)
ext4_es_lookup_extent()
  map->m_seq =3D S
                                  ext4_convert_unwritten_extents()
                                    down_write(&i_data_sem)
down_read(&i_data_sem) [blocks]
                                    ext4_es_insert_extent() /* i_es_seq++ */
                                    up_write(&i_data_sem)
  map->m_seq !=3D i_es_seq
  up_read(&i_data_sem)
  goto retry;                     <-- re-queues behind next writer

Every submitting thread that blocks behind an endio writer is guaranteed to
wake up with a stale map->m_seq, release i_data_sem, and loop back to an
unlocked lookup.  Re-looking up or re-querying the extent while i_data_sem =
is
already held for reading would avoid this retry cascade.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-ext4-endio=
-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com?part=3D7
