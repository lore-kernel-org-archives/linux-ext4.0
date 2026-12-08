Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745596;
	b=M+YLHAimXNoOefVplyu99yZH50gu7R019xeyDzQouZZw/C086lDchfkFufRuqqmydhOp
	 07of7Ws84jUOLhzxomH47OVTJgDjFmVKEMKpjDQsM0Rv6CljcS8Kzzlp+NPKbS1XdqBQD
	 TXTH1nhVEtcEdH2w1VuWrvSptX/abmNKX4MAUCBjI2zdG+WSooUloUnz7yZqNlCPylmwH
	 WHqTwDLOdsB8QHUpfTBDMZ1uhM917va7UvaPrAh/QIk59f8wdBICckE04701UnAlUrXH5
	 V8Lf/wPhlhvv6XJcbyQXQtldvFa2t9WHT+tZRZr09FgSor1moW321vCfngKuadZM84w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745596;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=R+ZpNmJxTvJU2lFc0BWfb6OkN6UQ6Zr24RprSPUUpSo=;
	b=qlLuNb0/XnvQkLqsuB9MwBTLliz2WzWy1BNMs+7JsjCELO7FZ/8c9nJawkQkKCsc3GYR
	 L0zeNPWK9fgkGt7MzcCcULqASMfrX2Pio2+TaH0Ox0Te1T1sdj+1yk/KlRm6bryCFp4CP
	 /0pXLS0cxUcLJljgWvXslLmbfjNcn0kf7LSNWEC16iiBUDYmUuAOhL2rIMdBsjd3EU1RZ
	 YSyl8Z9hgwpk5Pu+HEdSHt6AvVna41vpxH/YPtdJICuDEt96JiQf89Y9U6/S6Oe+yXSnQ
	 UDyymaGDu6AHOp3IRc3UjXmeudrVjOU45GNoql7y0jexJ9WtjfnKFMRlr/FREjLR8dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dq7tyY2x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33520606A31D;
	Tue,  8 Dec 2026 15:59:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dq7tyY2x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A7031F00A04;
	Tue,  8 Dec 2026 15:59:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745595;
	bh=R+ZpNmJxTvJU2lFc0BWfb6OkN6UQ6Zr24RprSPUUpSo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dq7tyY2xwg3yN3VMcqFgNRpjQTa7Aacrwe6C24xRwvykHeRPUe/k7oFrPD/URi2hF
	 1k9svvnM2AMTERQW6oUIv7o1C1AhManbWlo64RlEaiTYCcoY9gbn1CbcsPBxCmWxC0
	 82Iz3Xr1gRDRiE/Yhp83h6+VUjJvAV0qxb8vJvklIZOvjWfws4F+muXgyp9fP7gtvw
	 WEOT7jAn8oP7qOU6seicWRd/Nx2TcYLIF/dqGDzY8JskMO/Jfruj8CCxv/pvOEGLs+
	 1asoO2jfzFts4Sm2kKvYVUkIDona9zk6VgRgdpv9TAark7ehW4bPLa01W+lHu92M/k
	 rvxh+WQwmdZhw==
Message-ID: <sashiko-outbox-256969@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] ext4: reject fast commits for non-extent inodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lingxing Guo" <lingxing.guo@linux.dev>
Cc: linux-ext4@vger.kernel.org, linux-trace-kernel@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261208153129.2989381-1-lingxing.guo@linux.dev>
References: <20261208031501.1917290-1-lingxing.guo@linux.dev>
 <20261208153129.2989381-1-lingxing.guo@linux.dev>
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
Date: Tue, 08 Dec 2026 15:59:55 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ext4: __ext4_fc_track_create() lacks non-extent check for
  RENAME_WHITEOUT
- [Medium] ext4: unconditional s_fc_lock contention on non-extent
  tracking paths
- [Low] ext4: unlocked inline/extent check race in
  ext4_fc_is_non_extent_inode()
--

commit cde37f4df06bd52bb520c59795c6f8f4b536cf0a
Author: Lingxing Guo <lingxing.guo@linux.dev>

ext4: reject fast commits for non-extent inodes

This commit marks non-extent inodes without inline data as fast commit
ineligible in the inode, range, and create tracking paths, adds the
NON_EXTENT ineligibility reason, and extends the fast commit stats
tracepoint and KUnit tests.

> diff --git a/fs/ext4/fast_commit.c b/fs/ext4/fast_commit.c
> index 9beb423b208f8..c8f67e522e096 100644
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

[Severity: Low]
Can ext4_fc_is_non_extent_inode() race with ext4_create_inline_data() and
falsely classify an inline-data inode as non-extent?

ext4_fc_track_inode() is reachable from ext4_dirty_inode() without holding
i_rwsem or xattr_sem (for example via filemap_read() -> file_accessed() ->
touch_atime()).  Meanwhile, ext4_create_inline_data() writes i_inline_off
with a plain store and clears EXT4_INODE_EXTENTS before setting
EXT4_INODE_INLINE_DATA:

CPU0                                   CPU1
ext4_create_inline_data()              filemap_read()
  ei->i_inline_off =3D ...                 ...
  ext4_clear_inode_flag(EXTENTS)         ext4_dirty_inode()
                                           ext4_fc_track_inode()
                                             ext4_fc_is_non_extent_inode()
                                               <-- both flags clear
  ext4_set_inode_flag(INLINE_DATA)

When CPU1 hits that window (or sees EXT4_INODE_INLINE_DATA before
i_inline_off on weakly ordered architectures), it spuriously marks the
transaction ineligible with EXT4_FC_REASON_NON_EXTENT and forces a full
commit.  The unlocked plain read of ei->i_inline_off in
ext4_has_inline_data() also races with plain stores in inline.c under
KCSAN.

[ ... ]

> @@ -556,6 +566,12 @@ void ext4_fc_track_create(handle_t *handle, struct d=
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

[Severity: High]
Can RENAME_WHITEOUT bypass this check by calling __ext4_fc_track_create()
directly?

ext4_rename() allocates the whiteout as S_IFCHR in
ext4_whiteout_for_rename(), so __ext4_new_inode() never sets
EXT4_INODE_EXTENTS on it even on extents-enabled filesystems.  Although
ext4_mark_inode_dirty() marks the running transaction T ineligible, a
concurrent fsync() falling back to a full commit calls
jbd2_fc_end_commit_fallback() -> ext4_fc_cleanup(journal, 0, T), which
clears EXT4_MF_FC_INELIGIBLE before T commits because ext4_fc_cleanup()
does not check full:

CPU0                                   CPU1
ext4_rename(RENAME_WHITEOUT)
  ext4_whiteout_for_rename()
  ext4_mark_inode_dirty(whiteout)
    ext4_fc_mark_ineligible(T)
                                       ext4_fc_commit(T)
                                         jbd2_fc_end_commit_fallback()
                                           ext4_fc_cleanup(..., 0, T)
                                             clear EXT4_MF_FC_INELIGIBLE
  __ext4_fc_track_create(whiteout)
    <-- enqueues non-extent whiteout

The whiteout is queued on FC_Q_STAGING, spliced to FC_Q_MAIN when T
commits, and written into the next fast commit log.  After a crash,
ext4_fc_set_bitmaps_and_counters() scans the non-extent whiteout up to
EXT_MAX_BLOCKS via ext4_ind_map_blocks(), which fails journal recovery
with -EIO on filesystems with block size <=3D 4 KiB.

Moving the ext4_fc_is_non_extent_inode() guard into
__ext4_fc_track_create() (and only clearing EXT4_MF_FC_INELIGIBLE in
ext4_fc_cleanup() when full is true) closes this gap.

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
> =20
> @@ -642,10 +670,13 @@ void ext4_fc_track_range(handle_t *handle, struct i=
node *inode, ext4_lblk_t star
>  	struct __track_range_args args;
>  	int ret;
> =20
> -	if (S_ISDIR(inode->i_mode))
> +	if (ext4_fc_is_non_extent_inode(inode)) {
> +		ext4_fc_mark_ineligible(inode->i_sb, EXT4_FC_REASON_NON_EXTENT,
> +					handle);
>  		return;
> +	}
> =20
> -	if (!ext4_fc_eligible(inode->i_sb))
> +	if (S_ISDIR(inode->i_mode))
>  		return;
> =20
>  	if (ext4_has_inline_data(inode)) {
> @@ -654,6 +685,9 @@ void ext4_fc_track_range(handle_t *handle, struct ino=
de *inode, ext4_lblk_t star
>  		return;
>  	}
> =20
> +	if (!ext4_fc_eligible(inode->i_sb))
> +		return;
> +

[Severity: Medium]
Does calling ext4_fc_mark_ineligible() unconditionally before
ext4_fc_eligible() introduce global sbi->s_fc_lock contention on
fast_commit mounts?

On filesystems mounted with fast_commit that touch non-extent inodes (such
as -O ^extent,fast_commit mounts or special inodes like FIFOs, sockets,
and device nodes) or inline-data regular files in ext4_fc_track_range(),
every call to ext4_fc_track_create(), ext4_fc_track_inode(), and
ext4_fc_track_range() now enters ext4_fc_mark_ineligible().  For example,
__ext4_mark_inode_dirty() calls ext4_fc_track_inode() twice per dirty
inode via ext4_reserve_inode_write() and ext4_mark_iloc_dirty(), and
ext4_map_blocks() calls both ext4_fc_track_inode() and
ext4_fc_track_range().

Inside ext4_fc_mark_ineligible(), every invocation acquires the
per-superblock sleeping mutex sbi->s_fc_lock and executes an atomic
set_bit() on sbi->s_mount_flags even when EXT4_MF_FC_INELIGIBLE is already
set for the active transaction's t_tid.  This serializes concurrent
metadata and allocation updates across CPUs on s_fc_lock and bounces the
cacheline that s_mount_flags shares with read-mostly fields in struct
ext4_sb_info.

Skipping the lock in ext4_fc_mark_ineligible() when EXT4_MF_FC_INELIGIBLE
is already set and sbi->s_fc_ineligible_tid already covers tid would avoid
repeated contention within the same transaction.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208153129.2989=
381-1-lingxing.guo@linux.dev?part=3D1
