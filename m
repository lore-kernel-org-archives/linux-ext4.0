Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798714092;
	b=GOxYKvSnocsnp/m3ydHv0UiLPnedkpvKbfKGx/rzW5QKsM46nEmjsQIAEAmiC6DSbzGD
	 0UPZY/THwrHaxSyvlxSrJxzrNPiNoxYcDjO61E73Rup2LWJLW4oFuubsdceWu9akW1iR9
	 HLV/V9NceBW4tP+0ywVIyqQdfx6odWkD/TeRmDV+9ttVbTyU/GeTOlJ7T8MpkKFOCBUug
	 uEtTnaQmvgIEPcYlFF0CiK+HVlYZTj1Z5z5tFrayp+HRQiZjkVEx0bT4rHQN3zbuI+3XL
	 5SwyHus2fKnj+tGpOACmHGMxbk0S0gLf3nam3Yip7lB/6ZW3NnrmnVvlTkHH4RaGmvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714092;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Rr6RW9CsCy32XwGB1UFM8GmF9MATSMA0VwFDUdo+wj4=;
	b=HuztJyj3mOBfeV0CBqzmgGfo5uExJ20/oeZKQTkfDWAJ8kYW/QBKBERoHqq8EACTIKwg
	 4NFG9QGfoRf+RpAr5j6cdq40NQXzPskfLaa0AXIcW7qeIogmvk1xE7Kg2P1fCsAC3LKfQ
	 YRxUXY2ZgLhXDtCvCmfOCxWRQLJV8PH7HxIV27Zqt3xCAsdPAwLPVeIQRtK4Eux580qmi
	 6ASeE58VoJlI7HiNfqbLbZHDxe1PslJgB8geL4YojCRus4euGQDmdMfIOPB9svRINFKWW
	 f6G+4aCfT6JSg+kMIsY6wqZd2sS9gF7ZJbaks+OwmajTLLQ7vWignBveVX+nHoRei5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fGEe6bXj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6CD4606A31F
	for <linux-ext4@vger.kernel.org>; Thu, 31 Dec 2026 10:48:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fGEe6bXj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CBEF1F000DA;
	Thu, 31 Dec 2026 10:48:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798714092;
	bh=Rr6RW9CsCy32XwGB1UFM8GmF9MATSMA0VwFDUdo+wj4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fGEe6bXj61wBMfSW1B6S6KCwYV8F9/83m4i6SCUhIeA2Zm0IbU9WWAXM3KyckZ+nH
	 xjefjT3i8WPPgqASU8K6kTacXqqfcbvN7y31UDI5FyZWqJbEAkRdsdlIPpSX4zJkCE
	 pyT80eD5USpSe1WEOIv3Ue01eP9FTQo6mAiBPSByuzFxaynF9R/r7ClojZfm99Btk9
	 Hwry6BSyJoJW4I5Poa22jEBqvipMoixtDcKu317qo3SvpOvFSfatpjMdbDtQA3WYr+
	 fo57QToNpVS0Y4zWt++jeBYH+VXx0E3ta9998+RuOpC5PciEeB88q/igVLuZBoCZNq
	 JfzhnS/fAmimg==
Message-ID: <sashiko-outbox-293863@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] ext4: preserve physical s_resv_clusters while frees
 are pending
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julian Sun" <sunjunchao@bytedance.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261231102756.2988662-3-sunjunchao@bytedance.com>
References: <20261231102756.2988662-1-sunjunchao@bytedance.com>
 <20261231102756.2988662-3-sunjunchao@bytedance.com>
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
Date: Thu, 31 Dec 2026 10:48:11 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] ext4: writeback livelock or data loss when pending frees meet
  s_resv_clusters
- [Medium] ext4: ext4_alloc_branch() drops EXT4_MB_USE_RESERVED for
  indirect blocks
- [Medium] ext4: proactive -ENOSPC breaks callers without working retry
  paths
- [Medium] ext4: watermark fast-path skips EXT4_MB_HINT_NOPREALLOC on UP
  and small SMP
- [Medium] ext4: TOCTOU in ext4_mb_limit_alloc_for_resv() allows reserve
  overcommit
- [Medium] ext4: s_mb_free_pending decremented before mb_free_blocks()
  frees blocks
- [Medium] ext4: unordered s_mb_free_pending/s_freeclusters_counter
  double-subtracts
- [Medium] ext4: 32-bit overflow of s_mb_free_pending bypasses reserve
  cap
- [Medium] ext4: unconditional EXT4_MB_HINT_NOPREALLOC disables PA below
  watermark
- [Medium] ext4: ext4_mb_limit_alloc_for_resv() duplicates
  percpu_counter_sum() scans
- [Low] ext4: hot-path atomic_read of s_mb_free_pending bounces dirty
  cacheline
--

commit af4fa59a753ab50468fb0919dd2165ad26eee064
Author: Julian Sun <sunjunchao@bytedance.com>

ext4: preserve physical s_resv_clusters while frees are pending

This commit stops setting EXT4_MB_USE_RESERVED on regular non-quota data
allocations and adds ext4_mb_limit_alloc_for_resv() in ext4_mb_new_blocks()
to cap non-reserved allocations when s_mb_free_pending is positive so that
physical free clusters in the buddy bitmaps stay above s_resv_clusters.

> diff --git a/fs/ext4/indirect.c b/fs/ext4/indirect.c
> index fd6d60f0323da..1501b612f0107 100644
> --- a/fs/ext4/indirect.c
> +++ b/fs/ext4/indirect.c
> @@ -632,7 +632,8 @@ int ext4_ind_map_blocks(handle_t *handle, struct inod=
e *inode,
>  		ar.flags =3D EXT4_MB_HINT_DATA;
>  	if (flags & EXT4_GET_BLOCKS_DELALLOC_RESERVE)
>  		ar.flags |=3D EXT4_MB_DELALLOC_RESERVED;
> -	if (flags & EXT4_GET_BLOCKS_METADATA_NOFAIL)
> +	if ((flags & EXT4_GET_BLOCKS_METADATA_NOFAIL) &&
> +	    (!(ar.flags & EXT4_MB_HINT_DATA) || ext4_is_quota_file(inode)))
>  		ar.flags |=3D EXT4_MB_USE_RESERVED;
> =20
>  	ar.goal =3D ext4_find_goal(inode, map->m_lblk, partial);

[Severity: Medium]
Does ext4_alloc_branch() still strip EXT4_MB_USE_RESERVED when allocating
indirect metadata blocks?

fs/ext4/indirect.c:ext4_alloc_branch() {
    ...
		ar->goal =3D new_blocks[i] =3D ext4_new_meta_blocks(handle,
				ar->inode, ar->goal,
				ar->flags & EXT4_MB_DELALLOC_RESERVED,
				NULL, &err);
    ...
}

Because EXT4_MB_USE_RESERVED is masked out here, ext4_mb_limit_alloc_for_re=
sv()
can now reject an indirect-block allocation for an indirect-mapped quota fi=
le
with -ENOSPC.  ext4_quota_write() runs inside an active JBD2 handle
(current->journal_info !=3D NULL), so ext4_should_retry_alloc() ->
jbd2_journal_force_commit_nested() cannot commit the running transaction to
drain s_mb_free_pending, and all retries fail even while s_resv_clusters are
physically free.  Indirect metadata blocks for regular files during writeba=
ck
also miss EXT4_MB_USE_RESERVED, unlike extent-tree blocks.

> diff --git a/fs/ext4/mballoc.c b/fs/ext4/mballoc.c
> index 81a4f45906d33..67b5d54ef979c 100644
> --- a/fs/ext4/mballoc.c
> +++ b/fs/ext4/mballoc.c
> @@ -6227,6 +6227,48 @@ ext4_mb_new_blocks_simple(struct ext4_allocation_r=
equest *ar, int *errp)
>  	return block;
>  }
> =20
> +/*
> + * s_freeclusters_counter includes s_mb_free_pending blocks that remain =
busy
> + * in the buddy bitmaps until the freeing transaction commits.  Keep
> + * non-reserved allocations from draining buddy free space below
> + * s_resv_clusters while frees are pending, so EXT4_MB_USE_RESERVED
> + * allocations (e.g. end-IO extent splits) still have physical blocks.
> + */
> +static int ext4_mb_limit_alloc_for_resv(struct ext4_sb_info *sbi,
> +					struct ext4_allocation_request *ar)
> +{
> +	struct percpu_counter *fcc =3D &sbi->s_freeclusters_counter;
> +	s64 pending, resv, free, avail;
> +
> +	if (ar->flags & EXT4_MB_USE_RESERVED)
> +		return 0;
> +
> +	pending =3D atomic_read(&sbi->s_mb_free_pending);
> +	if (pending <=3D 0)
> +		return 0;

[Severity: Medium]
Can a non-reserved allocation bypass this guard because
ext4_free_data_in_buddy() decrements s_mb_free_pending before mb_free_block=
s()
makes the freed clusters visible in the buddy bitmaps?

CPU0                     CPU1                      CPU2
ext4_free_data_in_buddy()
  atomic_sub(...,
    &s_mb_free_pending)
                         ext4_mb_limit_alloc_for_resv()
                           pending =3D=3D 0 -> bypass
                         allocates remaining clusters
                         in other groups
                                                   ext4_mb_new_blocks()
                                                     ...
                                                     grp->bb_free =3D=3D 0
                                                     <-- -ENOSPC
  ext4_lock_group(...)
  mb_free_blocks(...)

When ext4_lock_group() is contended on CPU0, CPU1 sees pending =3D=3D 0 and=
 drains
the remaining physical clusters in other groups, leaving CPU2's
EXT4_MB_USE_RESERVED allocation with -ENOSPC.  Moving the atomic_sub() after
mb_free_blocks() under ext4_lock_group() would keep s_mb_free_pending
elevated until the clusters are physically free.

[Severity: Medium]
Can 32-bit s_mb_free_pending overflow to a negative value and bypass the
guard?

sbi->s_mb_free_pending is a signed 32-bit atomic_t, unlike 64-bit
s_freeclusters_counter and s_resv_clusters.  On a multi-terabyte filesystem
with a large journal (a 1 GiB journal allows 87,381 buffers per transaction=
),
unlinking 8 TiB or more at 4 KiB blocks across the running and committing
transactions overflows INT_MAX, sign-extends negative into s64 pending, and
returns 0 at pending <=3D 0.  Converting s_mb_free_pending to atomic64_t av=
oids
the wrap.

[Severity: Low]
Does reading s_mb_free_pending unconditionally on every non-reserved
ext4_mb_new_blocks() call add cross-CPU cacheline bouncing on mixed
write/unlink workloads?

In struct ext4_sb_info, s_mb_free_pending sits next to s_freed_data_list[2]
and is dirtied on every extent free and journal commit.  Previously it was
only read on the -ENOSPC retry path in ext4_should_retry_alloc(), whereas n=
ow
every non-reserved allocation, including preallocation hits with ample free
space, pulls that cacheline into shared state.

> +
> +	resv =3D atomic64_read(&sbi->s_resv_clusters);
> +	free =3D percpu_counter_read_positive(fcc);
> +	if (free - pending - (resv + (s64)ar->len) >=3D
> +	    EXT4_FREECLUSTERS_WATERMARK)
> +		return 0;

[Severity: Medium]
Does this fast path skip setting EXT4_MB_HINT_NOPREALLOC on !CONFIG_SMP and
small SMP systems?

EXT4_FREECLUSTERS_WATERMARK measures per-CPU counter drift, not preallocati=
on
size.  On !CONFIG_SMP it is 0, so whenever free - pending - resv >=3D ar->l=
en
(including every 1-cluster request), this returns 0 early and
EXT4_MB_HINT_NOPREALLOC is never set; on 1-4 CPU SMP systems (128-512
clusters), it is still smaller than ext4_mb_normalize_request() (up to 8 Mi=
B)
and s_mb_group_prealloc.  Without EXT4_MB_HINT_NOPREALLOC, non-reserved
allocations can preallocate physical clusters out of s_resv_clusters, and
active preallocations (pa_count !=3D 0) cannot be discarded by
ext4_mb_discard_group_preallocations(), re-exposing EXT4_MB_USE_RESERVED
allocations to transient -ENOSPC.

> +
> +	free =3D percpu_counter_sum_positive(fcc);
> +	pending =3D atomic_read(&sbi->s_mb_free_pending);
> +	if (pending <=3D 0)
> +		return 0;

[Severity: Medium]
Can reading s_freeclusters_counter before s_mb_free_pending double-subtract
newly freed clusters and return spurious -ENOSPC?

CPU0                                  CPU1
ext4_mb_clear_bb()
  ext4_mb_free_metadata()
    atomic_add(N, &s_mb_free_pending)
  ext4_unlock_group(...)
  dquot_free_block(...)
                                      ext4_mb_limit_alloc_for_resv()
                                        free =3D percpu_counter_sum_positiv=
e()
                                        pending =3D atomic_read(...)
                                        avail =3D free - pending - resv
                                        <-- double-subtracts N, -ENOSPC
  percpu_counter_add(fcc, N)

ext4_mb_clear_bb() increments s_mb_free_pending before ext4_unlock_group()
and dquot_free_block(), and only updates s_freeclusters_counter afterward
(or even later in ext4_rereserve_cluster() when
EXT4_FREE_BLOCKS_RERESERVE_CLUSTER is set).  Pairing the pre-free
s_freeclusters_counter with the post-free s_mb_free_pending subtracts the
freed clusters twice, triggering unnecessary journal commits or immediate
-ENOSPC failures.

> +
> +	avail =3D free - pending - resv;
> +	if (avail <=3D 0) {
> +		ar->len =3D 0;
> +		return -ENOSPC;
> +	}

[Severity: High]
Can rejecting EXT4_MB_DELALLOC_RESERVED writeback here cause permanent data
loss on -o buffered_iomap mounts or an unbounded writeback livelock on
default mounts?

Because ext4_ext_map_blocks() and ext4_ind_map_blocks() no longer set
EXT4_MB_USE_RESERVED on regular-file data allocations, delayed-allocation
writeback now hits this check.  EXT4_MB_USE_RESERVED metadata allocations
(such as unwritten-extent splits) can legitimately drive
s_freeclusters_counter at or below s_resv_clusters while dirty delalloc pag=
es
exist, since ext4_has_free_clusters() allows reserved allocations down to
dirty_clusters.

Once free <=3D resv, any concurrent 1-block unlink or truncate sets
pending >=3D 1 and avail <=3D 0, rejecting writeback with -ENOSPC.  Forcing=
 a
journal commit does not lift free above s_resv_clusters, so another
concurrent free in the next transaction immediately re-arms the rejection.
On -o buffered_iomap mounts, ext4_iomap_map_writeback_range() stops after 3
retries and ext4_iomap_writeback_range() discards the dirty folio via
ext4_iomap_discard_folio(), losing already-accepted user data; on default
mounts, ext4_do_writepages() retries indefinitely, livelocking writeback,
fsync(), and umount().

[Severity: Medium]
Does returning -ENOSPC proactively here break callers that lack a working
commit-and-retry path?

ext4_rename() (when ext4_add_entry() allocates a directory block) and
ext4_convert_inline_data() (called from ext4_fallocate(), ext4_page_mkwrite=
(),
ext4_setattr(), ext4_set_context(), and ext4_begin_enable_verity()) have no
ext4_should_retry_alloc() loop, so they fail immediately with -ENOSPC even
when up to s_resv_clusters are physically free.  In addition,
ext4_map_blocks_atomic_write_slow() turns -ENOSPC into -EFSCORRUPTED with an
inode warning, bypassing ext4_iomap_alloc()'s retry check.

> +	if (avail < (s64)ar->len)
> +		ar->len =3D avail;
> +	ar->flags |=3D EXT4_MB_HINT_NOPREALLOC;
> +	return 0;
> +}

[Severity: Medium]
Can concurrent non-reserved allocators race here and still drain physical
buddy space below s_resv_clusters?

ext4_mb_limit_alloc_for_resv() runs locklessly at the start of
ext4_mb_new_blocks() without tracking in-flight allocations, while
s_freeclusters_counter is not decremented until ext4_mb_mark_diskspace_used=
()
after group scanning and journal access.  Multiple concurrent callers can
each observe the same avail, cap ar->len to avail, and together allocate up
to N * avail clusters, draining physical buddy space down to zero before the
freeing transaction commits.

[Severity: Medium]
Does setting EXT4_MB_HINT_NOPREALLOC unconditionally on this slow path
regress write throughput and fragmentation whenever frees are pending below
the watermark?

EXT4_FREECLUSTERS_WATERMARK scales quadratically with CPU count
(4 * percpu_counter_batch * nr_cpu_ids), reaching 512 MiB at 128 CPUs and
2 GiB at 256 CPUs at 4 KiB blocks.  Below this watermark, ext4_nonda_switch=
()
already demotes buffered writes to 1-block non-delalloc allocations, so
disabling preallocation unconditionally even when exact avail is still large
forces every 1-block write through full buddy group scanning and
ext4_lock_group().

[ ... ]

> @@ -6258,6 +6300,10 @@ ext4_fsblk_t ext4_mb_new_blocks(handle_t *handle,
>  	if (ext4_is_quota_file(ar->inode))
>  		ar->flags |=3D EXT4_MB_USE_ROOT_BLOCKS;
> =20
> +	*errp =3D ext4_mb_limit_alloc_for_resv(sbi, ar);
> +	if (*errp)
> +		return 0;
> +
>  	if ((ar->flags & EXT4_MB_DELALLOC_RESERVED) =3D=3D 0) {

[Severity: Medium]
Does calling ext4_mb_limit_alloc_for_resv() here add global spinlock
contention from percpu_counter_sum_positive() on delalloc writeback and
duplicate the scan on non-delalloc allocations?

percpu_counter_sum_positive() takes s_freeclusters_counter.lock with
interrupts disabled and iterates over all online CPUs.  Previously delalloc
writeback skipped ext4_claim_free_clusters() altogether, and non-delalloc
allocations summed the counter at most once in ext4_has_free_clusters().
Below the watermark with pending frees, delalloc writeback now triggers this
scan even on preallocation hits, and non-delalloc allocations run it twice
back-to-back, hurting multi-core scalability.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231102756.2988=
662-1-sunjunchao@bytedance.com?part=3D2
