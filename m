Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801334;
	b=23bUzPkZI0CoIeOeJgxGeNkt+CgYs3xf1DhTY/IF/kKd04yXrCaBcsgAuajmaofS+hk5
	 0UIR3V5bUkSwN0kyThG0me0LENVDO2jd8K2X+m2seYziy97ks+blDsBGvfOjllrKWbmYq
	 AHF82MbqMBya4YRR6WRqJD3PmKTJeec43crT169J4Vlz6Yz12Vl6qrvXKslCYsOqt2rdx
	 MAo6L/kXq2LW5zuvYmnesmtqNmSblIN5dCKTMI1MV4LQMIU6vgh0EUTjj0zS/yj9hmuSs
	 U3+33lP/7SYdeeOtLrP/wXzW8JVl520yh2G1fUwAdIxOJkicj3bgEnmwJFr0Gviydqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801334;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UpmNF4HpVQt1rkM4TGwZGVUD23hxn4TkvtnUgDmbejU=;
	b=EDOyKEYJR9tBMBfAyv6fI7TG3/J68aydN5B0RE1CYgA1emsfKX5HxKqvmx7jU/k1gH3P
	 qnZAyNrc9XeOtmQwtiYL+rrIMATEg234bryxjrJk73eaM1/6cCxLsGMYj2eGDeMtINwjt
	 IgLue5II2tYKVfsR2pBem7wt0Z6g8lyDs2BbK9nnBGwSeQaR8x35/z0KpeJ8KwupUvZd4
	 LqZzv743fUvgzZZ39NxeZyPH6XPQ4+KHf9O0EOlHZwHwrLYO2YhxylHdL8GsMSUwn+JZu
	 +des9QW5q1gsOxsAluDRiedsNXv59gjNUXAAdRf+PkGbCfuG8c1jJ1wUNCd5D7U2CrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QEHOiJ4u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D32ED606A680;
	Wed,  9 Dec 2026 07:28:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QEHOiJ4u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D3B71F00A04;
	Wed,  9 Dec 2026 07:28:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796801334;
	bh=UpmNF4HpVQt1rkM4TGwZGVUD23hxn4TkvtnUgDmbejU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QEHOiJ4uySA67zG3MwiEYLmzke+LsNcplxmimLG7QwGQwySdyR/EHEnviYTYZAH7X
	 5usyldjgTq6KnWPAsrfAH43f6Pg8gqayYprUTkrLHyNs3WRxCm6phXfnXTCsgtQC8/
	 wm7Cjr+UzBfHB68zmMkpO7S1e+bf4NrbRmqZuzn88JUTSx5SUAdCW9h47OrTabSo9E
	 KjIFotrhCXHJJb740If9X8dwnhfuU2A83lK4Je0OEdVWqYQEnm9aotSNG+mi51l10T
	 M5fpTuxHsF0HjtKB57EN7pnQD/1Z4/VijO7zpnT1qSTwXpO1pVrJawot9BTsLkeZcf
	 tVieJaXXWxHlg==
Message-ID: <sashiko-outbox-258248@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] ext4: reject fast commits for non-extent inodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lingxing Guo" <lingxing.guo@linux.dev>
Cc: linux-ext4@vger.kernel.org, linux-trace-kernel@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261209070814.4177524-1-lingxing.guo@linux.dev>
References: <20261208153129.2989381-1-lingxing.guo@linux.dev>
 <20261209070814.4177524-1-lingxing.guo@linux.dev>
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
Date: Wed, 09 Dec 2026 07:28:54 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ext4: skipping i_fc_list breaks O_DIRECT O_DSYNC for non-extent
  files
- [Medium] ext4: unconditional s_fc_lock contention on non-extent
  tracking paths
- [Low] ext4: unlocked inline/extent flag race in
  ext4_fc_is_non_extent_inode()
--

commit 06c39036dc7d94d35b791df18c399d2abf2e2d7e
Author: Lingxing Guo <lingxing.guo@linux.dev>

ext4: reject fast commits for non-extent inodes

This commit rejects fast commits for non-extent inodes in the create, inode,
and range tracking paths, adds the EXT4_FC_REASON_NON_EXTENT ineligibility
reason and tracepoint counters, and extends the fast commit KUnit tests.

> diff --git a/fs/ext4/fast_commit.c b/fs/ext4/fast_commit.c
> index 9beb423b208f8..1f1a2f0a365f1 100644
> --- a/fs/ext4/fast_commit.c
> +++ b/fs/ext4/fast_commit.c
> @@ -235,6 +235,16 @@ static bool ext4_fc_eligible(struct super_block *sb)
>  		!(ext4_test_mount_flag(sb, EXT4_MF_FC_INELIGIBLE));
>  }
> =20
> +/*
> + * Fast commit replay requires extent-based block mappings, except for
> + * inline-data inodes, which have dedicated replay handling.
> + */
> +static bool ext4_fc_is_non_extent_inode(struct inode *inode)
> +{
> +	return !ext4_has_inline_data(inode) &&
> +		!ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS);
> +}
> +
>  /*
>   * Wait for an inode fast-commit state bit to clear while dropping the
>   * fast-commit lock around schedule().

[Severity: Low]
Can ext4_fc_is_non_extent_inode() race with ext4_create_inline_data() and
spuriously mark an eligible inline-data transaction ineligible?

On a filesystem with inline_data and fast_commit enabled, the first small
buffered write to a new file clears EXT4_INODE_EXTENTS before setting
EXT4_INODE_INLINE_DATA under xattr_sem and i_rwsem.  A concurrent read()
updating atime reaches ext4_fc_track_inode() without either lock:

CPU0 (write)                        CPU1 (read)
ext4_create_inline_data()           filemap_read()
  i_inline_off =3D ...                  ... -> ext4_dirty_inode()
  clear EXT4_INODE_EXTENTS              ... -> ext4_fc_track_inode()
                                          ext4_fc_is_non_extent_inode()
                                            <-- both flags clear
  set EXT4_INODE_INLINE_DATA

In that window (or on weakly ordered CPUs if i_inline_off is not yet
visible), ext4_fc_is_non_extent_inode() returns true, forcing an unnecessary
full JBD2 commit and inflating the NON_EXTENT counter.  The unlocked plain
read of ei->i_inline_off in ext4_has_inline_data() also introduces a KCSAN
data race against the plain stores in ext4_create_inline_data() and
ext4_destroy_inline_data_nolock().

[ ... ]

> @@ -544,6 +554,15 @@ void __ext4_fc_track_create(handle_t *handle, struct=
 inode *inode,
>  	struct __track_dentry_update_args args;
>  	int ret;
> =20
> +	if (ext4_fc_is_non_extent_inode(inode)) {
> +		ext4_fc_mark_ineligible(inode->i_sb, EXT4_FC_REASON_NON_EXTENT,
> +					handle);
> +		return;
> +	}
> +
> +	if (!ext4_fc_eligible(inode->i_sb))
> +		return;
> +
>  	args.dentry =3D dentry;
>  	args.op =3D EXT4_FC_TAG_CREAT;

[Severity: Medium]
Does calling ext4_fc_mark_ineligible() before ext4_fc_eligible() here (and
in ext4_fc_track_inode() and ext4_fc_track_range()) introduce global lock
contention on sbi->s_fc_lock?

ext4_fc_mark_ineligible() has no lockless fast path when the transaction is
already ineligible: every call takes the global mutex sbi->s_fc_lock, runs
set_bit() on sbi->s_mount_flags, and updates s_fc_stats.  On hot paths such
as __ext4_mark_inode_dirty() (which calls ext4_fc_track_inode() twice, via
ext4_reserve_inode_write() and ext4_mark_iloc_dirty()) and
ext4_map_blocks(), this serializes unrelated non-extent inode updates on
s_fc_lock and bounces the cacheline containing s_mount_flags (shared with
read-mostly fields like s_inode_size and s_desc_per_block_bits) across CPUs
for the entire transaction.

Adding a lockless fast path in ext4_fc_mark_ineligible() when
EXT4_MF_FC_INELIGIBLE is already set for a TID >=3D tid, and only calling
ext4_set_mount_flag() when not already set, would avoid this contention
while still advancing s_fc_ineligible_tid across transactions.

[ ... ]

> @@ -576,12 +592,24 @@ void ext4_fc_track_inode(handle_t *handle, struct i=
node *inode)
>  {
>  	int ret;
> =20
> -	if (S_ISDIR(inode->i_mode))
> +	if (S_ISDIR(inode->i_mode)) {
> +		if (ext4_fc_is_non_extent_inode(inode))
> +			ext4_fc_mark_ineligible(inode->i_sb,
> +						EXT4_FC_REASON_NON_EXTENT,
> +						handle);
>  		return;
> +	}
> =20
>  	if (ext4_should_journal_data(inode)) {
>  		ext4_fc_mark_ineligible(inode->i_sb,
> -					EXT4_FC_REASON_INODE_JOURNAL_DATA, handle);
> +					EXT4_FC_REASON_INODE_JOURNAL_DATA,
> +					handle);
> +		return;
> +	}
> +
> +	if (ext4_fc_is_non_extent_inode(inode)) {
> +		ext4_fc_mark_ineligible(inode->i_sb, EXT4_FC_REASON_NON_EXTENT,
> +					handle);
>  		return;
>  	}

[Severity: High]
Does returning early here (and in ext4_fc_track_range()) break O_DIRECT |
O_DSYNC durability for non-extent regular files?

Because non-extent regular files now skip ext4_fc_track_template(),
EXT4_I(inode)->i_fc_list remains permanently empty.  However,
JOURNAL_FAST_COMMIT stays set even when EXT4_MF_FC_INELIGIBLE is set, so
ext4_inode_datasync_dirty() only checks i_fc_list and ignores
i_datasync_tid:

fs/ext4/inode.c:ext4_inode_datasync_dirty() {
    ...
	if (test_opt2(inode->i_sb, JOURNAL_FAST_COMMIT))
		return !list_empty(&EXT4_I(inode)->i_fc_list);
    ...
}

After an extending write allocates indirect blocks and updates i_size in an
uncommitted JBD2 transaction, a subsequent aligned O_DIRECT | O_DSYNC
overwrite within i_size calls ext4_set_iomap() ->
ext4_inode_datasync_dirty(), gets false, and omits IOMAP_F_DIRTY.  On a
FUA-capable or non-volatile-cache block device, iomap_dio_bio_iter() then
keeps IOMAP_DIO_WRITE_THROUGH with REQ_FUA, which clears
IOMAP_DIO_NEED_SYNC and skips generic_write_sync() / ext4_sync_file().  The
O_DSYNC write returns success without committing the transaction holding
the block allocations and i_size update, causing silent data and metadata
loss on a crash.

Checking !ext4_fc_eligible(inode->i_sb) in ext4_inode_datasync_dirty() and
falling back to the JBD2 transaction check (or returning true) would close
this gap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209070814.4177=
524-1-lingxing.guo@linux.dev?part=3D1
