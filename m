Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075142;
	b=JDowRZx974CXmMsxQmt2fFQtAB6ZQldyoI5+ao4a3fBMC4NGaHg1kzGeYtZnQsU1ITQo
	 6+Q/K37gfgQERH2A5sIVeCM4SCVY8QDyFhUXjX1iwVwAKK+KlbBE0n64xxWL4CWxINOu/
	 hpiB66k9fFQD8XjpryLDCTz8lAKQarMLLp+ttW9iik6joZugPKWY4iapBvlgrlwEpK0OB
	 3SnjFk9jaAf+9aIEv77Xbic3cIIi2JlomHtp1qHfxbYW1F9SiLtjhM7ec8NdYdA3hjiTF
	 lbNRl9CpEVYMXg68WN8TLlY0bCiBgh8s2MizYAvOrU4dDtMmdov+0uEdQdiiZ0A9Hwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075142;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Pn0SJjKgT6nD05v53h1G5hVFh+UWCNoGzCysIA+A+UY=;
	b=3hq6qnuNKeLcBfdNpUuUHLzKxqerdu+VnBns/yklu2RTB9c2E4teuol5ZuEAdZc+RO0x
	 0qlvF6gFQEjOaFd642JWVm3dRqbcc3hdDHI9IZ8w+YfyYgrVzhEHRPgweKTMRTBYdhZPV
	 kGM0cA650teCxZXOI+16c3w6J4DClRFTIKYykzSye8kb75Jjo+zR8boPxaPlbZimaq0hp
	 hF3Sk1SmIGWL8gkHbYXIYkTIvB5FLkEox+Il4bQExzWHJxnu7ENFb778TnSEx3RKgUC29
	 bWQkvX5U/Czbuq4EZMBC8GE0OAOOKEXtRMsrfB/Cit4v3cYPequnVBE42F2UBMHFxZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BVIBHZUc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C2AA606A31A
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 01:19:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BVIBHZUc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 367071F000D9;
	Thu, 24 Dec 2026 01:19:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798075142;
	bh=Pn0SJjKgT6nD05v53h1G5hVFh+UWCNoGzCysIA+A+UY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BVIBHZUcg5G4xw4QOX+7vhljT1Q9hqg0Upjl6vN3GpLyvQTQfJx1hnB6+ndXpp7UC
	 cWx2K1UpK9cJ1cIy1tKSmHa/sXlU67Ev/qn4J0ltnr1iB1e4Qlq19/L9WD6kJwSBrU
	 C05mgYRwxIBuzOEAq3Fv2OGVzaKW7+C7RNBR5QbPYzZJMHEfGP3M+8AjmK5LUzMJmV
	 5E3UBUr/TPsMAtkKnZU9TQss6UAkSBz8ZcjEIa8KzoQB5iEZAa8X2vpz90ILOQ4ckj
	 5El4iYRC97RO5oM2Mz3nQYWdvb6brVlmcSyf8M7Ts4oxwwVMgnYZex3aoFZCxpWy88
	 lLU/+0eDUgSjQ==
Message-ID: <sashiko-outbox-286693@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/7] ext4: don't allocate a block twice in fast commit
 replay
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daejun Park" <daejun7.park@samsung.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261224-ext4-fc-replay-blocks-v1-4-d7d9c0b6c54f@samsung.com>
References: <20261224-ext4-fc-replay-blocks-v1-0-d7d9c0b6c54f@samsung.com>
 <20261224-ext4-fc-replay-blocks-v1-4-d7d9c0b6c54f@samsung.com>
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
Date: Thu, 24 Dec 2026 01:19:00 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ext4: EXT4_FREE_BLOCKS_METADATA check un-excludes dir/symlink
  tree blocks
- [Medium] ext4: fc_regions tombstones cause O(N^2) replay scans and
  GFP_NOFS krealloc
- [Low] ext4: EXT_MAX_BLOCKS sentinel in ext4_fc_replay_forget_alloc()
  collides
--

commit 6d154e3474046eba1bdd538e1a9cb44bf36fab54
Author: Daejun Park <daejun7.park@samsung.com>

ext4: don't allocate a block twice in fast commit replay

This commit records blocks returned by ext4_mb_new_blocks_simple() in
fc_regions during fast commit replay and forgets them when
ext4_free_blocks() frees them as metadata on non-EA inodes.

> diff --git a/fs/ext4/fast_commit.c b/fs/ext4/fast_commit.c
> index 14de6744c1b08..867bbe10ff241 100644
> --- a/fs/ext4/fast_commit.c
> +++ b/fs/ext4/fast_commit.c

[ ... ]

> @@ -2438,6 +2438,27 @@ bool ext4_fc_replay_check_excluded(struct super_bl=
ock *sb, ext4_fsblk_t blk)
>  	return false;
>  }
> =20
> +/*
> + * Let the simple allocator return blocks again that it allocated and th=
at the
> + * replay then freed as metadata. Keep the regions that tags recorded. W=
ithout
> + * them, a second replay after a crash can give a tree block in use to a=
nother
> + * file.
> + */
> +void ext4_fc_replay_forget_alloc(struct super_block *sb, ext4_fsblk_t bl=
ock,
> +				 unsigned long count)
> +{
> +	struct ext4_fc_replay_state *state =3D &EXT4_SB(sb)->s_fc_replay_state;
> +	struct ext4_fc_alloc_region *region;
> +	int i;
> +
> +	for (i =3D 0; i < state->fc_regions_valid; i++) {
> +		region =3D &state->fc_regions[i];
> +		if (region->lblk =3D=3D EXT_MAX_BLOCKS &&
> +		    in_range(region->pblk, block, count))
> +			region->len =3D 0;
> +	}
> +}

[Severity: Low]
Can region->lblk =3D=3D EXT_MAX_BLOCKS collide with a tag-recorded region f=
rom
PASS_SCAN?

ext4_fc_replay_scan() passes the raw on-disk le32_to_cpu(ex->ee_block) from
EXT4_FC_TAG_ADD_RANGE straight into ext4_fc_record_regions() without checki=
ng
that it is below EXT_MAX_BLOCKS.  On a corrupted or crafted journal with
ee_block =3D=3D 0xffffffff, an earlier metadata free overlapping region->pb=
lk
would zero region->len and un-exclude that tag region, letting replay
allocations reuse its blocks before the tag is processed.

Since region->lblk is not read anywhere else, an explicit flag in
struct ext4_fc_alloc_region (or rejecting ee_block =3D=3D EXT_MAX_BLOCKS du=
ring
scan) would avoid the sentinel collision.

[ ... ]

> diff --git a/fs/ext4/mballoc.c b/fs/ext4/mballoc.c
> index 322b4d42f19f3..3d825173d43aa 100644
> --- a/fs/ext4/mballoc.c
> +++ b/fs/ext4/mballoc.c
> @@ -6220,10 +6220,14 @@ ext4_mb_new_blocks_simple(struct ext4_allocation_=
request *ar, int *errp)
>  	}
> =20
>  	block =3D ext4_group_first_block_no(sb, group) + EXT4_C2B(sbi, i);
> +	/* Replay can clear this bit again. Keep the cluster excluded. */
> +	*errp =3D ext4_fc_record_regions(sb, ar->inode->i_ino, EXT_MAX_BLOCKS,
> +				       block, 1, 1);
> +	if (*errp)
> +		return 0;
>  	ext4_mb_mark_bb(sb, block, 1, true);
>  	ar->len =3D 1;
> =20
> -	*errp =3D 0;
>  	return block;
>  }

[Severity: Medium]
Will appending every replay allocation to fc_regions without reusing
forgotten slots cause quadratic scans and high-order GFP_NOFS allocation
failures on large fast commit logs?

ext4_fc_replay_forget_alloc() leaves region->len =3D 0 tombstones in place,=
 and
ext4_fc_record_regions() always appends to fc_regions_valid.  Every candida=
te
zero bit in ext4_mb_new_blocks_simple() scans all of fc_regions_valid via
ext4_fc_replay_check_excluded(), and every non-EA metadata free scans it
again, giving O(N^2) work during crash recovery with many directory or exte=
nt
tree splits.

Because ext4_fc_record_regions() grows a physically contiguous kmalloc array
in 4-entry steps under GFP_NOFS, a large replay can also hit costly
high-order allocations or -ENOMEM mount failures (and repeated tail zeroing
in __do_krealloc() under init_on_alloc=3D1 once the buffer exceeds 8 KB).
Compacting or reusing forgotten slots and switching to kvrealloc() with
geometric growth would avoid both.

[ ... ]

> @@ -6759,6 +6763,10 @@ void ext4_free_blocks(handle_t *handle, struct ino=
de *inode,
>  	}
> =20
>  	if (sbi->s_mount_state & EXT4_FC_REPLAY) {
> +		/* A worker frees EA inodes. The region list has no lock. */
> +		if ((flags & EXT4_FREE_BLOCKS_METADATA) &&
> +		    !ext4_test_inode_flag(inode, EXT4_INODE_EA_INODE))
> +			ext4_fc_replay_forget_alloc(sb, block, count);
>  		ext4_mb_mark_bb(sb, block, count, false);
>  		return;
>  	}

[Severity: Medium]
Can the EXT4_FREE_BLOCKS_METADATA check un-exclude a live extent tree block
when freeing data extents of a directory or symlink inode?

In fs/ext4/extents.c, get_default_free_blocks_flags() sets
EXT4_FREE_BLOCKS_METADATA for S_ISDIR and S_ISLNK inodes, and
ext4_remove_blocks() passes those flags to ext4_free_blocks() when freeing
leaf data extents.

ext4_fc_replay_del_range() does not restrict DEL_RANGE replay to regular
files.  On a crafted or corrupted journal with a DEL_RANGE tag targeting a
directory or symlink inode, ext4_ext_remove_space() can split an extent usi=
ng
a block from the cleared range and then free the data range with
EXT4_FREE_BLOCKS_METADATA set, un-excluding the live tree block and allowing
the next allocation to overwrite it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-ext4-fc-re=
play-blocks-v1-0-d7d9c0b6c54f@samsung.com?part=3D4
