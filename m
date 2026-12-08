Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701348;
	b=0NpP5myE4BCZq/0tsYfojRF4zNU3pqh3eMlnf6xQmqD2gnIupSm+q2ZYeQM6zg8qyKqe
	 tGTBvq8CElnm3A08GONgV6VOoA5gD7x9HtRXSCj/JxKwG/K4P9jXqFolfHyVsWIhd+iME
	 f+k/s5z7AbMhTDZ/hdGhhG2NGmQpyosrsR0GA0T6YnIvqexbFk5/KLsTf7KyomLIC/WOt
	 glj8nXPAf9XtrAjPCo5hhUsEWC2vO8WgAvE+MvQnQ8FsaTcCX8jTT2pDYnNb+Px96pbwD
	 ptV0+iKtLRSB4ZWYd7v3vEv538jLuPmB3+8/1aXPh6BClH7GgFZYK4tGsbPFDo2cybQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701348;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uhKvfPFLW/Hj65fTU2LD41cN620ltkUasxzoZ2mwlnQ=;
	b=wulMO2pQdsH3uo+SWutEB8TtnrGDpbgn/zGZ5y5wDVteNm++C2m/wd+53u0PIEcCywfb
	 041pO3wldgmw/e+mUJSs+tNKWRfLTLAr1RdZARAiy8eZa3IG4p3e/ufHK5k/jW8aAeEBy
	 Q9C0YJyxlqtQ/ri3j74rcSOP0YNb9zVtUE0DTwnPpKxMsVojVa22xld2CeWy4na1+t8G+
	 swovGhbzpIfpKKFykE2RLYNnE1VRONG5ax2MZl7N8yBoQ8V5XyN8/9ugtyqeSqJTRaWjU
	 ml1eZ9l/9eQIY3VSYjLWb/GVFKR1MFSIf9nU/DQZ4LG/MJy5rh4O6s40mJxM5qiJv9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eJg3biyp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0478D606A31D;
	Tue,  8 Dec 2026 03:42:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eJg3biyp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80F751F0092B;
	Tue,  8 Dec 2026 03:42:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796701347;
	bh=uhKvfPFLW/Hj65fTU2LD41cN620ltkUasxzoZ2mwlnQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eJg3biypq6igb/BxpUVUNGKAkLzN0MbTh2ZIJHmQmxJ3jHQc4se+PTakvINfVmRJQ
	 Ma7qRW57R91Dweri+O5YTMLbEXurTr/MJ9bdIWez4uP7gF6CfOm1DsJp+G7PmGVSJ8
	 XqK85yVWoyDdnKkxkGL/Etd1Y+3NBL7I3xGoDnjQOrhmM4Lq47KPy9zP+Rjxs3Aub3
	 YXWvIK61GJGdbW53jelyF7hB1HyncMW77UuYh8AxgRqNCde6lAnm0sV4WQUGV0Bw9r
	 sqxqijdCqj2R+x22ukNKyFZbM7jmL+2emkqKaNdUXMUzk0louhQx3zlsL2Cqc+OXMx
	 M9W2BSxK3ycOw==
Message-ID: <sashiko-outbox-255700@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: reject fast commits for non-extent inodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lingxing Guo" <lingxing.guo@linux.dev>, linux-ext4@vger.kernel.org
Cc: linux-trace-kernel@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261208031501.1917290-1-lingxing.guo@linux.dev>
References: <20261208031501.1917290-1-lingxing.guo@linux.dev>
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
Date: Tue, 08 Dec 2026 03:42:27 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] ext4: ext4_fc_eligible() before non-extent check skips
  s_fc_ineligible_tid
- [High] ext4: non-extent directories from ext4_mkdir() bypass fast
  commit checks
- [Medium] ext4: non-extent check breaks inline-data tracking and
  shadows check
- [Medium] ext4: ext4_fc_track_inode() disables fast commit on
  special/symlink inodes
- [Low] ext4: ext4_fc_stats tracepoint omits EXT4_FC_REASON_NON_EXTENT
--

commit 19d9b75fc8b758e8be4af4aae870b6492e38c3c4
Author: Lingxing Guo <lingxing.guo@linux.dev>

ext4: reject fast commits for non-extent inodes

This commit adds a new EXT4_FC_REASON_NON_EXTENT ineligibility reason and
marks transactions fast-commit ineligible in ext4_fc_track_inode() and
ext4_fc_track_range() when an inode lacks EXT4_INODE_EXTENTS.

> diff --git a/fs/ext4/fast_commit.c b/fs/ext4/fast_commit.c
> index 9beb423b208f8..eaddb59b3e195 100644
> --- a/fs/ext4/fast_commit.c
> +++ b/fs/ext4/fast_commit.c
> @@ -588,6 +588,12 @@ void ext4_fc_track_inode(handle_t *handle, struct in=
ode *inode)
>  	if (!ext4_fc_eligible(inode->i_sb))
>  		return;
> =20
> +	if (!ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS)) {
> +		ext4_fc_mark_ineligible(inode->i_sb, EXT4_FC_REASON_NON_EXTENT,
> +					handle);
> +		return;
> +	}
> +
>  	/*
>  	 * Fast commit snapshots inode state at commit time, so there's no need
>  	 * to wait for EXT4_STATE_FC_COMMITTING here. If the inode is already

[Severity: High]
Can returning early on !ext4_fc_eligible() here (and in
ext4_fc_track_range() below) skip advancing sbi->s_fc_ineligible_tid and
silently drop non-extent inode updates on fsync()?

When an earlier ineligible transaction T1 is committing,
EXT4_MF_FC_INELIGIBLE stays set until jbd2_journal_commit_transaction()
invokes ext4_fc_cleanup() for T1.  Meanwhile, handles in running
transaction T2 return early on !ext4_fc_eligible() without calling
ext4_fc_mark_ineligible(), leaving s_fc_ineligible_tid at T1:

CPU0 (committing T1)              CPU1 (running T2)
jbd2_journal_commit_transaction()
  (EXT4_MF_FC_INELIGIBLE set,
   s_fc_ineligible_tid =3D T1)
                                  ext4_fc_track_inode(T2, inode)
                                    !ext4_fc_eligible() -> return
                                    (s_fc_ineligible_tid stays T1)
  ext4_fc_cleanup(journal, 1, T1)
    tid_geq(T1, T1) -> clear
      EXT4_MF_FC_INELIGIBLE
                                  fsync(inode)
                                    ext4_fc_commit(journal, T2)
                                      <-- fast commit omits inode

Because EXT4_MF_FC_INELIGIBLE was cleared when T1 finished,
ext4_fc_commit() executes a fast commit without the untracked non-extent
inode instead of falling back to a full commit, losing committed data on a
crash.  The same window also allows ext4_fc_track_create() to queue a newly
created non-extent inode for fast commit if T1 completes right after
ext4_fc_track_inode() returns early.

Moving the !EXT4_INODE_EXTENTS check ahead of ext4_fc_eligible() in both
functions matches ext4_should_journal_data() right above, which runs before
ext4_fc_eligible() for this reason as noted in commit 0f5f14f334c8 ("ext4:
add ext4_fc_eligible()").

[Severity: High]
Can newly created non-extent directories from ext4_mkdir() still bypass
these checks and corrupt fast commit replay?

Both ext4_fc_track_inode() and ext4_fc_track_range() return early on
S_ISDIR(inode->i_mode) before reaching the new check, and
ext4_fc_track_create() does not check EXT4_INODE_EXTENTS.  On a filesystem
without extents, ext4_mkdir() still queues EXT4_FC_TAG_CREAT for the
non-extent directory, so a subsequent fast commit writes EXT4_FC_TAG_INODE
and EXT4_FC_TAG_CREAT for it.

During crash recovery, ext4_fc_replay_create() calls ext4_init_new_dir(),
storing a raw physical block number in i_data[0], and
ext4_fc_set_bitmaps_and_counters() then unconditionally calls
ext4_find_extent().  Because ext4_find_extent() does not verify
EXT4_INODE_EXTENTS or eh_magic, ext4_cache_extents() reads i_data[0..1] as
an extent header, causing out-of-bounds slab reads past i_data or
-EFSCORRUPTED mount failure.

Checking EXT4_INODE_EXTENTS in ext4_fc_track_create() (or before the
S_ISDIR early returns) would cover non-extent directories as well.

[Severity: Medium]
Does marking every inode without EXT4_INODE_EXTENTS ineligible in
ext4_fc_track_inode() disable fast commits for unrelated files on standard
extent-enabled filesystems?

__ext4_new_inode() never sets EXT4_INODE_EXTENTS on FIFOs, Unix sockets, or
device nodes, and ext4_symlink() clears it for fast symlinks (<=3D 60 bytes=
).
Routine operations such as writing to a named pipe (fifo_pipe_write() ->
file_update_time() -> ext4_dirty_inode() -> ext4_fc_track_inode()) now set
the superblock-wide EXT4_MF_FC_INELIGIBLE flag, forcing concurrent fsync()
calls on unrelated extent-based regular files in that transaction to fall
back to full JBD2 commits.

Note that simply restricting the check to S_ISREG is not safe on its own:
replay currently drops i_block for device nodes and fast symlinks in
ext4_fc_replay_inode() and fails with -EIO on FIFOs and sockets in
ext4_fc_set_bitmaps_and_counters().  Preserving fast_commit performance on
extent-enabled filesystems would require teaching replay to handle
blockless special and fast-symlink inodes, as it already does for
EXT4_INODE_INLINE_DATA.

> @@ -648,6 +654,12 @@ void ext4_fc_track_range(handle_t *handle, struct in=
ode *inode, ext4_lblk_t star
>  	if (!ext4_fc_eligible(inode->i_sb))
>  		return;
> =20
> +	if (!ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS)) {
> +		ext4_fc_mark_ineligible(inode->i_sb, EXT4_FC_REASON_NON_EXTENT,
> +					handle);
> +		return;
> +	}
> +
>  	if (ext4_has_inline_data(inode)) {
>  		ext4_fc_mark_ineligible(inode->i_sb, EXT4_FC_REASON_XATTR,
>  					handle);

[Severity: Medium]
Doesn't checking !EXT4_INODE_EXTENTS before ext4_has_inline_data(inode)
make the inline-data branch dead code and regress inline-data fast commits?

EXT4_INODE_INLINE_DATA and EXT4_INODE_EXTENTS are mutually exclusive
(ext4_create_inline_data() clears EXT4_INODE_EXTENTS, and __ext4_iget()
rejects inodes with both flags).  Every valid inline-data inode now returns
early here with EXT4_FC_REASON_NON_EXTENT instead of reaching the
EXT4_FC_REASON_XATTR branch.

In ext4_fc_track_inode() above, rejecting all inodes lacking
EXT4_INODE_EXTENTS also disables existing fast commit support for
inline-data regular files, even though fast commit snapshot and replay
already handle EXT4_INODE_INLINE_DATA.  Exempting EXT4_INODE_INLINE_DATA
(and checking ext4_has_inline_data() before !EXT4_INODE_EXTENTS here)
avoids both regressions.

[ ... ]

> diff --git a/include/trace/events/ext4.h b/include/trace/events/ext4.h
> index 92048da9dae43..3f52f73b60bf5 100644
> --- a/include/trace/events/ext4.h
> +++ b/include/trace/events/ext4.h

[ ... ]

> @@ -141,7 +142,8 @@ TRACE_SNAP_ERR
>  		{ EXT4_FC_REASON_ENCRYPTED_FILENAME,	"ENCRYPTED_FILENAME"}, \
>  		{ EXT4_FC_REASON_MIGRATE,		"MIGRATE"},	\
>  		{ EXT4_FC_REASON_VERITY,		"VERITY"},	\
> -		{ EXT4_FC_REASON_MOVE_EXT,		"MOVE_EXT"})
> +		{ EXT4_FC_REASON_MOVE_EXT,		"MOVE_EXT"},		\
> +		{ EXT4_FC_REASON_NON_EXTENT,	"NON_EXTENT"})

[Severity: Low]
Should TRACE_EVENT(ext4_fc_stats) also be updated to print
EXT4_FC_REASON_NON_EXTENT?

show_fc_reason() is only consumed via FC_REASON_NAME_STAT() in
ext4_fc_stats, whose TP_printk still hardcodes only the first ten reasons
through EXT4_FC_REASON_ENCRYPTED_FILENAME.  As a result, the new counter is
copied into the trace buffer but never printed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208031501.1917=
290-1-lingxing.guo@linux.dev?part=3D1
