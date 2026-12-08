Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718129;
	b=I6KK/L3b8/vUEiCRXmzc6+2yH/wGr4sM6lHvVCbatRWZuWCheBlKky7yPfSSZ/jSOtDo
	 +nxqcYuXpXYhlaFaBl6KDc5KS8AIqdgJ115bKfDNVPYkgXiRu/mEIZFjLP2TU4wmyEBDa
	 9SY2MEBRXXOuHHnT/7vv4WyktYw/K+aWQGvMynGFpiUZp7C8hXeFQEYy9xhKkLuc67ll1
	 990xnhPna+3wDnUl2TnK/cYomMMBW644ITXpTYaN8rQqUOXUpu/useArjXCkbMNsHlGd0
	 TISL0iAYSdPCUUtMu7tqE0Kj4Zx5Bs0bECcYrJ/QiSZhSusSM3fVhy73909PspvWyxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718129;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=f9tyfyBaEbPUODl9FJytWOJVyM8PSjqENTJe4xyw5x8=;
	b=rSiDgQfo/lE5Qzq2JOhvaH/pf9bnIjQJ/AzCItRvagE4OBVMZAXMT42u/NDq9b8e6wWn
	 bivx7PlzUwEDl8WZDddOqxully1Kc0Ua8gAsyECNjEl1XET46z0XTKg+EHj/S7civHd8p
	 ItLwEuP6WzoGrKwGUSHvtGxTGoV6ZM2Frn58diapMsu7EDopmGzQyjt6HBiwKK6SjO4HY
	 y+e6JLnbXN5lfBaoRglMlCi/2d6LVlWm281rSBYE4uNt86JUSMOEnuDtbzSEEhpvgJXq9
	 ziTyDojR+pBh0cOZ7ucAe/Idh5KFGMQ2YZ+dwa1f5zDvEViL9PUMoWPitvpHnl1wv6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JSyL81/E";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DFE5606A31D;
	Tue,  8 Dec 2026 08:22:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JSyL81/E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8422D1F0092B;
	Tue,  8 Dec 2026 08:22:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796718128;
	bh=f9tyfyBaEbPUODl9FJytWOJVyM8PSjqENTJe4xyw5x8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JSyL81/EYz1dagJLQ2MqRiPudeWCCn/87/hClNbogbB+zY5T19GZi3RpINxpuPkKw
	 hlrKJEd0TIey6r7ETTpmVJS5+rv/89NBMGP/LfgHeClvLP/fQigTjJgqnJ4NQHGj0s
	 riJ9SnxVHSaeXrH8z9GZkm6R23zL8U93/PxDzpooYQjDlsT+3AQCHKJlMnb3v/4c2I
	 2sxxbm9E/wOJPjHIUXtRffdaGXVhc6LxKD+e5Mmwo6sME6ATl2hNW6ON/jvxKQAZoe
	 RfZIXoJcbZY6iYgcYUZ9cG3ECNATvd7fgQO2ok7zs8hYHxYzff3AGNTo66/KEHPrY3
	 VwZZHk3ytE6sQ==
Message-ID: <sashiko-outbox-255971@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ext4: reject fast commits for non-extent inodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lingxing Guo" <lingxing.guo@linux.dev>
Cc: linux-ext4@vger.kernel.org, linux-trace-kernel@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261208075528.2310678-1-lingxing.guo@linux.dev>
References: <20261208031501.1917290-1-lingxing.guo@linux.dev>
 <20261208075528.2310678-1-lingxing.guo@linux.dev>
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
Date: Tue, 08 Dec 2026 08:22:08 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ext4: S_ISDIR bypasses non-extent FC check after inline dir
  conversion
- [Medium] ext4: ext4_fc_track_create() breaks fast_commit KUnit test
  for subdir
- [Medium] ext4: unconditional ext4_fc_mark_ineligible() locking on
  non-extent tracking
--

commit 09fe5bd25e5ae070c0695a2b10aca64fd03de0fd
Author: Lingxing Guo <lingxing.guo@linux.dev>

ext4: reject fast commits for non-extent inodes

This commit rejects non-extent, non-inline-data inodes during fast-commit
create, inode, and range tracking before checking global fast-commit
eligibility, and updates ext4_fc_stats to print all ineligibility reasons.

> diff --git a/fs/ext4/fast_commit.c b/fs/ext4/fast_commit.c
> index 9beb423b208f8..bfed18f6bc1f4 100644
> --- a/fs/ext4/fast_commit.c
> +++ b/fs/ext4/fast_commit.c

[ ... ]

> @@ -556,6 +567,12 @@ void ext4_fc_track_create(handle_t *handle, struct d=
entry *dentry)
>  {
>  	struct inode *inode =3D d_inode(dentry);
> =20
> +	if (ext4_fc_is_non_extent_inode(inode)) {
> +		ext4_fc_mark_ineligible(inode->i_sb, EXT4_FC_REASON_NON_EXTENT,
> +					handle);
> +		return;
> +	}
> +
>  	if (ext4_fc_eligible(inode->i_sb))
>  		__ext4_fc_track_create(handle, inode, dentry);
>  }

[Severity: Medium]
Does this check cause a regression in the test_fc_replay_inode_and_dentries=
()
KUnit test?

In fs/ext4/fast_commit-test.c, init_mock_inode_slot() only sets
EXT4_INODE_EXTENTS for S_ISREG mock inodes, leaving S_IFDIR inodes such as
TEST_SUBDIR_INO with neither EXT4_INODE_EXTENTS nor inline data.  When
test_fc_replay_inode_and_dentries() calls ext4_fc_track_create() on d_subdi=
r,
this marks the mock superblock ineligible and drops both the subdir create
record and the following ext4_fc_track_unlink() for file1.

Only 5 fast-commit tags are written instead of 8, failing the test assertio=
ns
and leaking a buffer_head on the failed unlink check.  Setting
EXT4_INODE_EXTENTS for S_ISDIR mock inodes in init_mock_inode_slot() would
fix the test.

[ ... ]

> @@ -585,6 +602,12 @@ void ext4_fc_track_inode(handle_t *handle, struct in=
ode *inode)
>  		return;
>  	}
> =20
> +	if (ext4_fc_is_non_extent_inode(inode)) {
> +		ext4_fc_mark_ineligible(inode->i_sb, EXT4_FC_REASON_NON_EXTENT,
> +					handle);
> +		return;
> +	}
> +
>  	if (!ext4_fc_eligible(inode->i_sb))
>  		return;

[Severity: Medium]
Can calling ext4_fc_mark_ineligible() before ext4_fc_eligible() introduce
lock contention and cacheline bouncing on hot non-extent paths?

On fast_commit mounts, ext4_fc_track_inode(), ext4_fc_track_create(), and
ext4_fc_track_range() now enter ext4_fc_mark_ineligible() on every tracked
update to a non-extent inode (such as files on ^extent mounts or named pipe=
s,
sockets, and device nodes on extent mounts), as well as inline-data inodes =
in
ext4_fc_track_range().  For example, __ext4_mark_inode_dirty() calls
ext4_fc_track_inode() twice per dirty inode via ext4_reserve_inode_write()
and ext4_mark_iloc_dirty().

Every call acquires the global sbi->s_fc_lock mutex and unconditionally runs
set_bit() on sbi->s_mount_flags even when EXT4_MF_FC_INELIGIBLE is already
set and s_fc_ineligible_tid already covers the handle's tid.  Because
s_mount_flags shares its cacheline in struct ext4_sb_info with read-mostly
fields such as s_mount_state, s_inode_size, and s_first_ino, repeated updat=
es
in an already-ineligible transaction serialize on s_fc_lock and bounce that
cacheline across CPUs.

Skipping s_fc_lock when EXT4_MF_FC_INELIGIBLE is already set and
s_fc_ineligible_tid covers the active handle's tid (and avoiding set_bit()
when the flag is already set) would preserve transaction-boundary tracking
without the repeated locking.

[ ... ]

> @@ -645,15 +668,21 @@ void ext4_fc_track_range(handle_t *handle, struct i=
node *inode, ext4_lblk_t star
>  	if (S_ISDIR(inode->i_mode))
>  		return;
> =20
> -	if (!ext4_fc_eligible(inode->i_sb))
> -		return;
> -
>  	if (ext4_has_inline_data(inode)) {
>  		ext4_fc_mark_ineligible(inode->i_sb, EXT4_FC_REASON_XATTR,
>  					handle);
>  		return;
>  	}
> =20
> +	if (ext4_fc_is_non_extent_inode(inode)) {
> +		ext4_fc_mark_ineligible(inode->i_sb, EXT4_FC_REASON_NON_EXTENT,
> +					handle);
> +		return;
> +	}
> +
> +	if (!ext4_fc_eligible(inode->i_sb))
> +		return;

[Severity: High]
Can an inline-data directory converted to indirect blocks bypass these
non-extent checks because both ext4_fc_track_range() and
ext4_fc_track_inode() return early for S_ISDIR?

On a filesystem formatted with -O ^extent,inline_data,fast_commit, a newly
created inline-data directory passes ext4_fc_track_create() because
ext4_fc_is_non_extent_inode() exempts inline data.  When adding entries in
the same transaction overflows the inline space,
ext4_destroy_inline_data_nolock() clears EXT4_INODE_INLINE_DATA without
setting EXT4_INODE_EXTENTS and allocates an indirect block via
ext4_map_blocks(), but the S_ISDIR early returns in ext4_fc_track_inode()
and ext4_fc_track_range() skip the non-extent check so the transaction stays
fast-commit eligible.

A subsequent fsync() on another eligible inode then writes the converted
directory's raw inode and EXT4_FC_TAG_CREAT record to the fast-commit log.
During crash recovery, ext4_fc_replay_create() allocates an indirect block
in EXT4_I(inode)->i_data[0], and ext4_fc_set_bitmaps_and_counters() calls
ext4_find_extent() on that directory inode.

ext4_find_extent() treats i_data[0] as struct ext4_extent_header with
eh_entries equal to pblk >> 16, so for sufficiently large block numbers
ext4_cache_extents() reads out of bounds past i_data and struct
ext4_inode_info during mount recovery (or fails recovery if a second
directory block sets eh_depth).  Checking ext4_fc_is_non_extent_inode()
before the S_ISDIR early return in ext4_fc_track_inode() and
ext4_fc_track_range() would close this bypass.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208075528.2310=
678-1-lingxing.guo@linux.dev?part=3D1
