Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797140636;
	b=saejMqjbqgFC3SczR6q6Y2HOytBMVehsssejF5ktT2Wb9U20X1lQH0v5ZMT/s+OVo8Qh
	 NjZhWQAYLtFaoTK0xKFNN+0kiUPbsq0/tEmLqjReqIOwgtXrRrcHAUPc+MG4JaokIL+qj
	 VHUG9y6cVH8+kMObhN/hFVxdyM3IqTrxRla8bU2oNLJ5idPQSB/LTRgUEaxrm6zSADFC6
	 cThuT3BjQSFiNdJ8zLrV8StoxruzgadSBbJhK1MiFV/j1Ze4nR8l/AWt3+Xx3UqgJyZ+R
	 4pGXMwtz7B4OfSogSsgOG4IMw46OriFHD0wFxjXmzqFuhJmmqcdy6XjH0TIaev1BbzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797140636;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=X9UNeS7g+oWv7LdI0v6sGmltxyeWkQmwSmeilwXNL/Y=;
	b=hJw0F5v39B4cim5Hk6rOrepYpSWTqsnmvvGL/PxE8sFRK4XQHKx4Pz1BCzJAhVmP5rvl
	 +EHqBGqQjf2mP2dXm2Mf9Dfi2eisdPQlBzOOJzmuKsx+dFrnB9IpfN7oewQF/3jwOUx8T
	 ES705+EHCntI3PNaof++ONTrAab4nuI6tzKlYYBjcoZi72O1g6SELFU/ycr5/8tS8etYv
	 fU9MKgoMP4PIY6bVGyQ5vcepApbu41XG/OXGvGQwleL8qeeY7hHE4ztFMyh/dgktYuDMv
	 HRcYIO5euFOeb0r4v+bTeZ3EdMJTMaJTtctavJm12rsVK4aMCq44yrlTx8/gcRBhfXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cLUj94dW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC245606A329
	for <linux-ext4@vger.kernel.org>; Sun, 13 Dec 2026 05:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cLUj94dW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E9301F01563;
	Sun, 13 Dec 2026 05:43:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797140636;
	bh=X9UNeS7g+oWv7LdI0v6sGmltxyeWkQmwSmeilwXNL/Y=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=cLUj94dWiGqATZqODdXBDXxYWGLqQRewDWoGzQwckcG8RaisR8lS+0r98qQonCpt2
	 UWJy3cuA/kDSL6oNSwnhdOuag6xOb2oUC6rZjr5KPdY3MUn2q+6abSULS2KT5Y91Ex
	 UkmUHAQjBIs4SflVkuhyMZ1NftHa/boK7OleJY3DkbmY+fy8R0XRXTGAB5zMb/W8KN
	 TwPahNSxcs9idKdfQNfaiqGMU/vcXjkh9JwBmjAJIVxsk+vysESZgoyFWdtUtuA1Pu
	 fBsLb+OUT6NVl3JkQVZVLKAynTTbp52oBFk2zMgL21Cts2Sv5scQmBOqILVmQ7KYFl
	 8AfoaF1aOdcNA==
Message-ID: <sashiko-outbox-266323@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 02/15] jbd2: reset log head when enabling fast commit
 after cycle record
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhlb2RvcmUgVHMnbw==?= <tytso@mit.edu>, "Ext4 Developers List" <linux-ext4@vger.kernel.org>
In-Reply-To: <20261213052604.3026989-3-tytso@mit.edu>
References: <20261213052604.3026989-1-tytso@mit.edu>
 <20261213052604.3026989-3-tytso@mit.edu>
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
Date: Sun, 13 Dec 2026 05:43:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] jbd2: jbd2_journal_set_features() leaves FAST_COMMIT
  unpersisted on disk
--

commit 4b67d15d7d08b2384246bd1c0acc77d5450e5b76
Author: Theodore Ts'o <tytso@mit.edu>

jbd2: reset log head when enabling fast commit after cycle record

This commit updates jbd2_journal_initialize_fast_commit() to reset j_head
and j_tail to j_first and persist the tail when enabling fast commit with
the log head or tail in the fast commit region.  It also guards against
duplicate initialization and documents the idle-journal requirement.

> diff --git a/fs/jbd2/journal.c b/fs/jbd2/journal.c
> index eb8e944f1f9e6..686b3bb034721 100644
> --- a/fs/jbd2/journal.c
> +++ b/fs/jbd2/journal.c

[ ... ]

> @@ -2289,17 +2294,50 @@ jbd2_journal_initialize_fast_commit(journal_t *jo=
urnal)

[ ... ]

> +	read_lock(&journal->j_state_lock);
> +	new_last =3D journal->j_last - num_fc_blks;
> +	if ((journal->j_flags & JBD2_LOADED) &&
> +	    (journal->j_head >=3D new_last || journal->j_tail >=3D new_last)) {
> +		reset_head =3D true;
> +		if (!(journal->j_flags & JBD2_FLUSHED)) {
> +			update_sb =3D true;
> +			tail_seq =3D journal->j_tail_sequence;
> +			tail_blk =3D journal->j_first;
> +		}
> +	}
> +	read_unlock(&journal->j_state_lock);
> +
> +	if (update_sb) {
> +		mutex_lock_io(&journal->j_checkpoint_mutex);
> +		err =3D jbd2_journal_update_sb_log_tail(journal, tail_seq,
> +						      tail_blk, REQ_FUA);
> +		mutex_unlock(&journal->j_checkpoint_mutex);
> +		if (err) {
> +			kfree(wbuf);
> +			return err;
> +		}
> +	}
> +
> +	write_lock(&journal->j_state_lock);
> +	journal->j_fc_wbuf =3D wbuf;
>  	journal->j_fc_wbufsize =3D num_fc_blks;
>  	journal->j_fc_last =3D journal->j_last;
> -	journal->j_last =3D journal->j_fc_last - num_fc_blks;
> +	journal->j_last =3D new_last;

[Severity: High]
Can this leave JBD2_FEATURE_INCOMPAT_FAST_COMMIT unpersisted on disk while
journal->j_last is already shrunk to new_last?

There are two gaps here.  update_sb is only set when j_head or j_tail is
at or past new_last, skipping the superblock write when both are below
new_last.  Even when update_sb is true, jbd2_journal_update_sb_log_tail()
runs before jbd2_journal_set_features() sets the fast commit feature bit.

After dirty recovery, journal_reset() clears the fast commit feature on
disk and clears JBD2_FLUSHED.  When ext4_load_and_init_journal()
re-enables fast commit with j_head just below new_last, an
ext4_orphan_cleanup() transaction wraps at new_last without updating sb.

If power is lost before ext4_mark_recovery_complete() empties the journal,
journal_load_superblock() keeps journal->j_last at sb->s_maxlen on the
next mount.  do_one_pass() then fails to wrap at new_last and silently
drops the committed orphan-cleanup transaction, corrupting metadata.

Setting JBD2_FEATURE_INCOMPAT_FAST_COMMIT in sb->s_feature_incompat before
persisting the superblock (rolling it back on error), and persisting it
whenever JBD2_FLUSHED is clear rather than only when j_head or j_tail >=3D
new_last, would keep the on-disk superblock consistent with j_last.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213052604.3026=
989-1-tytso@mit.edu?part=3D2
