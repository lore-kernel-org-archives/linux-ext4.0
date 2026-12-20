Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797758231;
	b=vudUW1w7zb24o/LZWfhAkN1bpHlH3sN358f+bsAQFN3OXZ0c8QLOEHHiCZfm27N0s6DS
	 gNfN8cXwykFo6q/b32fepcvQKst1M8ju2uG3XbyD0+HzQREEE/mqcxkr4rhZR6Ydy/XuY
	 u5b4vrjj142mfzu6jUfvhPTodDFpwmAzb2VDI/oOBbUYV+hBDwUjTf7SkdAnMWMWPdl8v
	 5cJGCE3N1lU9wPyojNceGYaWZogzCeM+jzXTAVNmangYLQ1BnLjGm3TCb8oWQ1h/nzrJw
	 ENT51d4FXW5DcOrwqkFj/MBDH+w24SbjUt2iUb3YuT1LLjrF/pjsmaAP+IIKJylxbBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797758231;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9S3FOLqpcsd0zn6oCeH7dCjCPAxdyjIUfEaqj94VmFM=;
	b=ovRvRiDlJ+XZyu4+jCXI3SBjcUpEwXAfxnU+OMj2pcdku7AfvgD9nPXxJv4QYuXZ+JW3
	 Pz73sP4M06nN7hJW0seokrWChV4uFHtL9FjEQIP4JQs6SWQojkvhJuDbNgRVLIYeW17zY
	 9vHNnxW+WczKwdIZ5R9NP/coMc6Jt/i2/keNDZE74QC5VK3Wmvv/Xk6oe/b+Fo4LjTgso
	 N5Gt0UH9epdBKCicD98kwVMQcFM6ghZ8eTYtaGt06pdrj4vamop2iK/RibzO3B3B/BL4v
	 6AcSvs5OywHcKplqTRtZlt0F3RA3H8mIJDaNvldlxEwQCBqBJ27+MgAEXmHEoY9CE5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hcnquufI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90773606A31A
	for <linux-ext4@vger.kernel.org>; Sun, 20 Dec 2026 09:17:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hcnquufI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A5901F000DA;
	Sun, 20 Dec 2026 09:17:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797758231;
	bh=9S3FOLqpcsd0zn6oCeH7dCjCPAxdyjIUfEaqj94VmFM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hcnquufIb98g2b1vMEAy2HPzp99BOUbUHcTr/Ebex2cL81vSIfAdFjW0loI0kJtEQ
	 VKz6fYwTN3vWFlss5FHZSMiSKR+fGWmTDsby6Ou1EHDZc81/V2Obkq8tIyI3s9b8WB
	 YCIMcPhi8ANrjsXk7JqOP1oTb+aEoDUgHyLq+Q0UYvoUb4jas1fMb715KGgYvb85mg
	 +OIB49QlbhbejFwXC5knz5MR3gRzCA5nMhlZheledrxA3bsf5AVVTraJR0vsmZqGmi
	 LOAT/tNd64ZvW+tvrebrHf2bPoNaSWO4QAO/57P9QhOY32l/RUoxpr6TWVGydIoqgb
	 WnxPU/QasNVkg==
Message-ID: <sashiko-outbox-280213@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 14/14] ext4: re-enable zeroout fallback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ojaswin Mujoo" <ojaswin@linux.ibm.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261220-ext4-endio-zero-bug-v3-14-4c55cd5fb5ae@linux.ibm.com>
References: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
 <20261220-ext4-endio-zero-bug-v3-14-4c55cd5fb5ae@linux.ibm.com>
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
Date: Sun, 20 Dec 2026 09:17:10 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] ext4: unreclaimable CONVERT_PENDING slab leak on O_DIRECT error
- [High] ext4: failed buffered writeback clears concurrent DIO
  CONVERT_PENDING state
- [Medium] ext4: unconditional CONVERT_PENDING scan in
  ext4_ext_convert_to_initialized()
- [Medium] ext4: extent status conflict warning in
  ext4_split_convert_extents()
--

commit 6f70bef33aef8118cec8246b3c540c54c69fc46d
Author: Ojaswin Mujoo <ojaswin@linux.ibm.com>

ext4: re-enable zeroout fallback

This commit removes the temporary early exit in ext4_split_extent() and the
max_zeroout override in ext4_ext_convert_to_initialized() to re-enable
extent zeroout.

> diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
> index c53406314275c..6c5343ce54f36 100644
> --- a/fs/ext4/extents.c
> +++ b/fs/ext4/extents.c
> @@ -3571,9 +3571,6 @@ static struct ext4_ext_path *ext4_split_extent(hand=
le_t *handle,
>  	if (orig_err !=3D -ENOSPC && orig_err !=3D -EDQUOT && orig_err !=3D -EN=
OMEM)
>  		goto out_orig_err;
> =20
> -	/* zeroout fallback disabled temporarily, return the original err */
> -	goto out_orig_err;
> -
>  	/* we can't zeroout? just return the original err */
>  	if (!(split_flag & EXT4_EXT_MAY_ZEROOUT))
>  		goto out_orig_err;

[Severity: Medium]
Can re-enabling the try_zeroout fallback trigger an extent status cache
conflict warning in ext4_split_convert_extents()?

When ext4_split_extent_at() fails with -ENOSPC, it restores ex->ee_len and
leaves the unwritten extent cached in i_es_tree.  ext4_split_extent_zeroout=
()
then removes only the zeroed subranges outside map from i_es_tree and calls
ext4_ext_mark_initialized() on the full on-disk extent.  Back in
ext4_split_convert_extents(), the convert: label calls ext4_find_extent()
with the caller's flags (which lack EXT4_EX_NOCACHE from callers such as
ext4_ext_convert_to_initialized()) before updating i_es_tree for map.

On an inline extent tree or unverified leaf block, ext4_find_extent() calls
ext4_cache_extents() -> ext4_es_cache_extent() with EXTENT_STATUS_WRITTEN f=
or
the whole extent, which conflicts with the still-unwritten mapped subrange
and emits an "ES cache extent failed" warning.  If that ext4_find_extent()
fails with -ENOMEM, the mapped subrange is also left stale as unwritten in
i_es_tree while the on-disk extent is initialized.  Passing EXT4_EX_NOCACHE
to ext4_find_extent() at convert: avoids caching before i_es_tree is update=
d.

[Severity: High]
With zeroout re-enabled here and in ext4_ext_convert_to_initialized(), can a
failed buffered writeback clear EXTENT_STATUS_CONVERT_PENDING needed by a
concurrent O_DIRECT write and cause silent data corruption?

An aligned O_DIRECT write within i_size holds only inode_lock_shared() in
ext4_dio_write_iter(), while mmap write faults in ext4_page_mkwrite() take
only filemap_invalidate_lock_shared() and never take i_rwsem.  If buffered
writeback of a dirtied folio over the same unwritten block fails (for
example, due to a bio error or -ENOSPC during endio conversion),
ext4_io_end_clear_convert_pending() and ext4_iomap_clear_convert_pending()
call ext4_es_remove_extent() under down_read(&i_data_sem).  Because
ext4_map_blocks(EXT4_GET_BLOCKS_CONVERT_PENDING) also takes only
down_read(&i_data_sem), the two paths are not serialized:

CPU0 (O_DIRECT write)           CPU1 (mmap writeback)
ext4_iomap_begin()              ext4_end_io_end() /
  ext4_map_blocks(...PENDING)     ext4_iomap_finish_ioend()
    down_read(i_data_sem)
    ext4_es_mark_convert_pending()
    up_read(i_data_sem)
  submit DIO bio to block B
                                  down_read(i_data_sem)
                                  ext4_es_remove_extent(block B)
                                    <-- clears CPU0's CONVERT_PENDING
                                  up_read(i_data_sem)

CPU2 (conversion of another block in the same unwritten extent)
ext4_ext_convert_to_initialized() / ext4_split_extent_zeroout()
  ext4_ext_has_convert_pending() -> false
  ext4_ext_zeroout()            <-- overwrites CPU0's DIO data with zeros

Once CONVERT_PENDING is cleared for block B, a concurrent conversion of
another block in the same unwritten extent zeroes block B on disk and marks
the extent initialized, silently overwriting the in-flight DIO write's data.

> @@ -3829,9 +3826,6 @@ ext4_ext_convert_to_initialized(handle_t *handle, s=
truct inode *inode,
>  	split_map.m_lblk =3D map->m_lblk;
>  	split_map.m_len =3D map->m_len;
> =20
> -	/* zeroout disabled temporarily */
> -	max_zeroout =3D 0;
> -
>  	if (max_zeroout && (*allocated > split_map.m_len)) {
>  		if (*allocated <=3D max_zeroout) {
>  			/* case 3 or 5 */

[Severity: Medium]
Does ext4_ext_convert_to_initialized() scan the entire unwritten extent for
CONVERT_PENDING even when zeroout cannot run?

Before reaching this hunk, ext4_ext_convert_to_initialized() calls
ext4_ext_has_convert_pending() whenever ee_block + ee_len <=3D eof_block,
taking read_lock(&i_es_lock) up to twice and walking the extent status rbtr=
ee
across both sides of the full unwritten extent while holding
down_write(&i_data_sem) and a JBD2 handle.  This runs even when max_zeroout
is 0, *allocated <=3D split_map.m_len, or neither head nor tail fits within
max_zeroout, and it also suppresses zeroout on an eligible side when an
unrelated CONVERT_PENDING entry exists far away on the opposite side.
Computing max_zeroout first and scanning only the bounded zero_ex1 and
zero_ex2 ranges inside their respective branches avoids the unnecessary
locking and full-extent walks.

[Severity: High]
Can failed O_DIRECT writes leak unreclaimable EXTENT_STATUS_CONVERT_PENDING
slab entries in ext4_es_cachep and permanently block zeroout on those
extents?

In __iomap_dio_rw(), ext4_iomap_begin() marks unwritten blocks
EXTENT_STATUS_CONVERT_PENDING via ext4_map_blocks() before iomap_dio_iter()
validates and pins the userspace buffer.  When bio_iov_iter_get_pages() fai=
ls
with -EFAULT, ext4_dio_write_end_io() returns without clearing
CONVERT_PENDING.

Because ext4_es_must_keep() returns true for CONVERT_PENDING, those struct
extent_status entries are excluded from i_es_shk_nr and skipped by both
es_do_reclaim_extents() and EXT4_IOC_CLEAR_ES_CACHE.  Since ext4_es_cachep =
is
not memcg-accounted and allocates with GFP_KERNEL | __GFP_NOFAIL, an
unprivileged local user can issue alternating-block O_DIRECT writes with an
invalid buffer to split a fallocated extent into non-mergeable nodes, pinni=
ng
unreclaimable host slab memory until inode eviction and preventing zeroout =
on
the affected extents.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-ext4-endio=
-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com?part=3D14
