Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798681620;
	b=HJV/YFHMvUpluu6mPXXw/HhqjDnNZ1Bxg5lOc9zojx8A757UfxfOecmPOig3tdNE4IEV
	 adrWHFdv57tDOW/zAfGdjLmdAPn0mlx5jwS43mFaCch6tXXLJn1ztfiKM0sESywwFxCZT
	 +Vb6rhtc8Wyyjj20+yQ72I4AcWX8KF7fldxxxtSVBbzTYan/UmSPkbpW7VFZPYZXOHf9e
	 V76Q8Qaf0Pn9kT8wXc84ncGI899cfhhT/E50nPcLvWeDmd69rrR9D1VbYfBFGJlZRmaZb
	 vbwp3KoV768LhN7ct5st/mS8dcq5RF7gQ9FfOxaWQIDEtsSs02lG1YlZ5oEwvvUsWjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798681620;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rh1ZvPWL0ZEvJamwPYLO/Q3XjKrIsxbiXtebHqu8gaQ=;
	b=aG3x+WbZFF9WRtAHFkecUQKLJb+Aq+rFLPBtO/baz6071edegjs4GO7HwRK6nW+RLclo
	 uG8urSPvciq/IwszE+Ib6GqngRgKz4aoiFuVSgCezMgraj2jksEoivtAjz08QOh5Vx0YM
	 6823sMBccbWyzRCt0ivMDVJMOy7vE/VcS+u1zDmcyZiN6XIr90mWaK0G2hVevmdzfpNYC
	 rGxPEhAsc/bGEEVdgsJ2z47Lr19dPFKBIUS2EIBl6c+8YhrlRp7yeUY2be/EaoqGKNDEX
	 +1rN30Tfy/v4oF+5m034iQxSeINFwVHciRZd9DsF0jHckQgFm3xpWK04izAqZBmST1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A6B5EVdH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 403C0606A31F;
	Thu, 31 Dec 2026 01:47:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A6B5EVdH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADB8A1F000DA;
	Thu, 31 Dec 2026 01:46:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798681620;
	bh=rh1ZvPWL0ZEvJamwPYLO/Q3XjKrIsxbiXtebHqu8gaQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A6B5EVdHkhhQClTqdd+ZoEuwsVhGo1izS/khLg4t/DUc69RhVljHO0GWrSR7pRZza
	 qt3XWdQ/nM7iIu8D4xrqktMXCnIvQ1CQ529uLgjgSVEbPUXuSp+R0iE2CtKs3GIlpN
	 FCH26syIX2qjSkhzdd9OKaPF2e365kQbujrSFCByh8R54W9TMBqFzU0PTSo7bK0D6j
	 j7KkAzjxj6lSpb/TULpPwS8CQBDNpt6TpfpROZCrtyDpWM2E+iHAUlqBIakuCPB0iX
	 i0NO1yia//8WnJRbDTF9AzDFgDGE9qzoBSYYyD8v/ZMW63UWBNeW7udlpLAiGactA6
	 RYkCBYDIESwgQ==
Message-ID: <sashiko-outbox-293475@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] jbd2: use BH_Verified instead of NULL j_sb_buffer for
 superblock validity
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joseph Qi" <joseph.qi@linux.alibaba.com>
Cc: linux-ext4@vger.kernel.org, ocfs2-devel@lists.linux.dev, tytso@mit.edu, "Mark
 Fasheh" <mark@fasheh.com>, "Joel Becker" <jlbec@evilplan.org>
In-Reply-To: <20261231013641.1686263-1-joseph.qi@linux.alibaba.com>
References: <20261231013641.1686263-1-joseph.qi@linux.alibaba.com>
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
Date: Thu, 31 Dec 2026 01:46:59 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] jbd2: BH_Verified on superblock aliases ext4 metadata causing
  OOB read
- [Low] jbd2: unconditional -EIO overwrite of writeback err in
  jbd2_journal_destroy()
- [Low] jbd2: inaccurate commit message rationale for superblock writer
  guards
--

commit 3d13539b196a515bcf4160a96c4c7e056068ce07
Author: Joseph Qi <joseph.qi@linux.alibaba.com>

jbd2: use BH_Verified instead of NULL j_sb_buffer for superblock validity

This commit replaces the NULL j_sb_buffer sentinel with the BH_Verified
buffer bit to track whether the journal superblock passed validation,
guarding superblock writes and teardown with buffer_verified().

> The other two writers only run on a loaded journal, and
> jbd2_journal_destroy() already checks the bit before calling
> jbd2_mark_journal_empty(), so they need no extra guard.

[Severity: Low]
Is this rationale accurate for jbd2_mark_journal_empty() and
jbd2_journal_update_sb_log_tail()?

jbd2_journal_wipe() calls jbd2_mark_journal_empty() while asserting
!(journal->j_flags & JBD2_LOADED), and journal_reset() calls
jbd2_journal_update_sb_log_tail() during jbd2_journal_load() before
JBD2_LOADED is set.  They remain safe because jbd2_journal_wipe() runs
before journal_reset() can fail and journal_reset() returns -EINVAL
before updating the log tail, not because they only run on a loaded
journal.

> diff --git a/fs/jbd2/journal.c b/fs/jbd2/journal.c
> index 1351d6d012cc5..7833c62aadfad 100644
> --- a/fs/jbd2/journal.c
> +++ b/fs/jbd2/journal.c

[ ... ]

> @@ -1492,6 +1491,7 @@ static int journal_load_superblock(journal_t *journ=
al)
>  		journal_fail_superblock(journal);
>  		return err;
>  	}
> +	set_buffer_verified(bh);
> =20
>  	journal->j_tail_sequence =3D be32_to_cpu(sb->s_sequence);
>  	journal->j_tail =3D be32_to_cpu(sb->s_start);

[Severity: High]
Can setting BH_Verified on the journal superblock buffer bypass ext4
metadata verification and cause an out-of-bounds read?

For an internal ext4 journal, jbd2_journal_init_inode() shares
sb->s_bdev's buffer cache with ext4, where BH_Verified is already used as
an untyped flag indicating a block passed ext4 metadata checks (in
__read_extent_tree_block(), ext4_validate_block_bitmap(),
__ext4_read_dirblock(), and ext4_xattr_check_block()).

On a corrupted image whose journal inode extent tree has a second index
entry pointing to the journal superblock physical block,
ext4_setup_system_zone() -> ext4_protect_reserved_inode() maps that block
via __read_extent_tree_block(), sees buffer_verified(bh) set, and skips
__ext4_ext_check().  ext4_ext_binsearch() then interprets bytes 2..3 of
JBD2_MAGIC_NUMBER (0xc03b3998) as eh_entries =3D 0x9839 (38,969) and reads
~228 KB past the 4 KB buffer.

Conversely, ext4 paths calling clear_buffer_verified() on an aliased
buffer will cause subsequent jbd2_write_superblock() calls to fail with
-EIO.  Tracking superblock validity in a journal->j_flags bit instead of
BH_Verified would avoid cross-layer aliasing.

[ ... ]

> @@ -2186,7 +2193,8 @@ int jbd2_journal_destroy(journal_t *journal)
>  	}
> =20
>  	if (journal->j_sb_buffer) {
> -		if (!is_journal_aborted(journal)) {
> +		if (!is_journal_aborted(journal) &&
> +		    buffer_verified(journal->j_sb_buffer)) {
>  			mutex_lock_io(&journal->j_checkpoint_mutex);
> =20
>  			write_lock(&journal->j_state_lock);

[Severity: Low]
Does keeping journal->j_sb_buffer non-NULL make the else branch
unconditionally overwrite err with -EIO?

Since journal_fail_superblock() no longer clears journal->j_sb_buffer,
journal->j_sb_buffer is always non-NULL here.  When
jbd2_check_fs_dev_write_error() returns a non-zero error right above this
block, it calls jbd2_journal_abort() and sets err =3D ret, so the else
branch always runs and overwrites err (such as -ENOSPC or -EROFS) with
-EIO, making err =3D ret dead code.

Also, after a journal_reset() failure with no writeback error,
jbd2_journal_destroy() now returns -EIO instead of 0, which is not
mentioned in the commit message.  Guarding the assignment with
"if (!err) err =3D -EIO;" would preserve the original writeback or
checkpoint error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231013641.1686=
263-1-joseph.qi@linux.alibaba.com?part=3D1
