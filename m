Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894107;
	b=JOcjSTCGtwDKrM/K9MuA6y4hdT2r4MUUxK1pJc8aGBcMGMX5tK6rl4CfyLO3n+mi7+h1
	 KOwmXoB8VQpVLHaB8hNHQO2cTcBlmddGCEFgEJLniEJsGrCfOuro4pr/VRsCpUOvg+C8m
	 Ddx5K92YMc+Odpj/GcJ2BeUISlRenC4X8X4nMfSnjkn9smZdyefBpUkUfZxyFO33lTuts
	 qdesbFD2yHD+U8ce92nSsyO9jr2/gdOdztLHDoxANe1kZhArf1zZJpu1lBTBOlzO1G5Qv
	 yWmSaNkcTlKaEmlpcljxEmEYfTQyxwz8VppmahyuwU7F3ggatxAUjcvqPqZWiwOg9qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894107;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dK8ItfVBeiDPAiazWZhgj4Ors0APEK1o4lXcfebDevU=;
	b=gI31QL992we46vkQ/oYp5i8425x12dxnUmpKORYuIllyk1t+Rzj5SggRjvEMZQHe5LQQ
	 lyfv2y6hPxety2ZsogASjru2VLLSK2TyyCErZ6oJVNOs3jZBXawoOFgQKEVXWBa/foL+L
	 W8jaM88FvmoFTa9loTTtTg4M8WR/jR6HjKwJNBA7AU+bC38K9FndoPnfZI2ogX3Xkfdrv
	 09S6qXLhFHo/BZtomPQLc6KgCGAJHV5kCzjddDVIw7l+CU0p3vnEroYfLG2kqtBJQYtS7
	 +A+qS2cU3HxzBVlQuonD5zMRHZmbb5yiZE+Fz0XByzZTwY6XGFq9eL2NKAIomojdWNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="c/QWFBiu";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA31C606A334;
	Thu, 10 Dec 2026 09:15:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c/QWFBiu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70E2B1F00936;
	Thu, 10 Dec 2026 09:15:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796894107;
	bh=dK8ItfVBeiDPAiazWZhgj4Ors0APEK1o4lXcfebDevU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c/QWFBiuykzNDW9y8P6CFsOS0tCa3VZtKhIzipmCNatA2ZMpzfPdLQbw0oa807Y3U
	 aOo/g8xX+8R2t598oCZ/Kar0MFUeXUaw5F/xlDXH2dA4yUL98Rxhxx2WW+OvPxAjM6
	 /jZZzxj9oqHdEyfr96rQx/4T+TmaBn8eSv/M7vkt0AtzYpevwzm7SU2YFFTYi6RnlY
	 OFsZuzcCPPWQBqh41kDNfiTG2k0RCK1PoZWgPtBQumJT3M2AdjnRmv5U+mGSP8GbM8
	 lHeBVmc2pzOoQzOmwrrfy2nCnn6HvPebkCZmZxascFIEwBo9FfiAAPTR5pVb2p9JY1
	 EhEPdjNxV/fZA==
Message-ID: <sashiko-outbox-260645@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5] ext4: reject fast commits for non-extent inodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lingxing Guo" <lingxing.guo@linux.dev>
Cc: linux-ext4@vger.kernel.org, linux-trace-kernel@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261210085302.1836366-1-lingxing.guo@linux.dev>
References: <20261209070814.4177524-1-lingxing.guo@linux.dev>
 <20261210085302.1836366-1-lingxing.guo@linux.dev>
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
Date: Thu, 10 Dec 2026 09:15:07 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ext4: unconditional s_fc_lock contention on non-extent
  tracking paths
- [Low] ext4: unlocked inline/extent flag race in
  ext4_fc_is_non_extent_inode()
--

commit 1e322520fbf0217a2e59982410c235ac374676e8
Author: Lingxing Guo <lingxing.guo@linux.dev>

ext4: reject fast commits for non-extent inodes

This commit marks fast commit ineligible when tracking non-extent inodes in
the create, inode, and range tracking paths, and updates the iomap datasync
check to fall back to the JBD2 commit sequence for non-extent inodes or when
fast commit is ineligible.  It also adds EXT4_FC_REASON_NON_EXTENT, updates
the ext4_fc_stats tracepoint, and extends KUnit coverage.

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

[Severity: Low]
Can ext4_fc_is_non_extent_inode() race with ext4_create_inline_data() and
misclassify an inline-data inode as non-extent?

On a filesystem with inline_data and fast_commit enabled, a first small
buffered write converts a new 0-byte file in ext4_create_inline_data() under
i_rwsem and xattr_sem, while a concurrent read() can reach
ext4_fc_track_inode() via touch_atime() -> ext4_dirty_inode() without
holding either lock:

CPU0                                    CPU1
ext4_create_inline_data()
  ei->i_inline_off =3D ...
  ext4_clear_inode_flag(..., EXTENTS)
                                        ext4_dirty_inode()
                                          ... -> ext4_fc_track_inode()
                                            ext4_fc_is_non_extent_inode()
                                              <-- sees both flags clear
  ext4_set_inode_flag(..., INLINE_DATA)

Between clearing EXT4_INODE_EXTENTS and setting EXT4_INODE_INLINE_DATA (or
on weakly ordered CPUs where the plain store to i_inline_off is not yet
visible), ext4_fc_is_non_extent_inode() returns true and spuriously marks
the transaction EXT4_MF_FC_INELIGIBLE with EXT4_FC_REASON_NON_EXTENT,
forcing an unnecessary full JBD2 commit and skewing the reason counter.

The unlocked plain read of i_inline_off in ext4_has_inline_data() also races
with plain stores to i_inline_off in fs/ext4/inline.c under KCSAN.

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

[ ... ]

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

[Severity: Medium]
Does calling ext4_fc_mark_ineligible() before ext4_fc_eligible() introduce
global s_fc_lock contention on every non-extent metadata update?

ext4_fc_mark_ineligible() has no lockless fast path: it always takes the
per-superblock mutex sbi->s_fc_lock and executes an atomic set_bit() on
sbi->s_mount_flags, even when EXT4_MF_FC_INELIGIBLE is already set and
s_fc_ineligible_tid already covers the handle's transaction.

On a fast_commit mount with non-extent inodes (such as a ^extent filesystem
or special inodes like FIFOs, sockets, and device nodes), every
__ext4_mark_inode_dirty() calls ext4_fc_track_inode() twice through
ext4_reserve_inode_write() and ext4_mark_iloc_dirty().  This serializes
unrelated updates on sbi->s_fc_lock and bounces the cacheline containing
s_mount_flags along with hot read-mostly fields in struct ext4_sb_info.

Adding a lockless fast path in ext4_fc_mark_ineligible() when
EXT4_MF_FC_INELIGIBLE is already set and s_fc_ineligible_tid covers tid
(and skipping ext4_set_mount_flag() when already set) would still advance
s_fc_ineligible_tid without per-operation contention.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210085302.1836=
366-1-lingxing.guo@linux.dev?part=3D1
