Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797140237;
	b=NkTRbkwx7YEm7hXv72T+yDspipZRA9CYbC5nLGxHamspL1TxUlX393ilJ6XlUc1EQ386
	 hciEUVqj+YtGkiMBb5Y/8cDI8LXkRXD4iqjwmVYjtQUgL6lNbMycPfvUNlY07dRXwecdc
	 4NWzcNqiiliQ42G5XbrBzHleWCXkqR+p7NF56q1v6jNrCZam3PrqZgpJ13QIR6mX4ObcZ
	 te9md8KqQhPIt4mRhaF1Et8YhVo86cjvqnGTte19nwDM7whwhayyF5fzJhX+hlxPW0d94
	 DJ1enhS+AAOGW83RDyVv2fZ8XLOETFKINp8C6xdinnJZQ5akV7mWmY0g0x1IQcrHrAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797140237;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rquOzkwydbBs/74+qXb3egwcm5s154NITP13VSb8VHg=;
	b=IjNh1pOeoB9Uq5M5n9YcbcO4UILfk/fr406EuOWnXZJiPtxF0z8t19Or4XjCi4z1d8BA
	 v+WBviC5sQaT4mIDarrKNxuDKdVpVhms9kF8avPlvHOB0QKXgCpugUsX7qvTTwA/D3H18
	 rLrgNy40SGfjunHcDJmrxuDiLSCQagM6GwH3E9VtCPZeRFV6II+PMXkNbVhrGb822rbNK
	 UQIXwkdxSWDexjKRX36xgOO6Nzan3ZTsJVWn+etZNSNUEAJTfHSCn1iwnk8gPU/4AVrmI
	 DkGE0VswMRIo3NL1Wz2mTgK2ihZGKxu/N7Nayp0OOeV6UKsfejQgUzLI0/Z4XoGn3Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iGXEggWK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F31606A31D
	for <linux-ext4@vger.kernel.org>; Sun, 13 Dec 2026 05:37:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iGXEggWK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6814D1F01562;
	Sun, 13 Dec 2026 05:37:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797140237;
	bh=rquOzkwydbBs/74+qXb3egwcm5s154NITP13VSb8VHg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=iGXEggWKFnlR75TZ+XS/rpaYwPpz5RPNqnSUrrQntuKynM54kJpP4hQODsyalz5BH
	 CUAm0SFDNDy9qbLANvwupU6oHwYeE4Ou4oI3UIgbLWpW23dLicQhJQ45A+FcvBt44Q
	 e9ZfXBvoJ0gSRzqAR6PataGjYwO5+rZkoGqpL5Hb3ESAjguz50LNlovINUrC/9kXkF
	 8A062AADRkJjL4Xf96wzuKbrD19QzdRsy+rlzObKsonrGv2u4MRVtkZo3p7JHN2OLJ
	 yLw1EeL7PSvCXEG5rQ5e36Ty2j1vvgnFGuCQ+lVrqxxXuUyT7thzjSxliEiNujY9ZC
	 0J4Gu4XJKMM0A==
Message-ID: <sashiko-outbox-266316@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 01/15] jbd2: fix async commit checksum verification for
 csum v2/v3
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhlb2RvcmUgVHMnbw==?= <tytso@mit.edu>, "Ext4 Developers List" <linux-ext4@vger.kernel.org>
In-Reply-To: <20261213052604.3026989-2-tytso@mit.edu>
References: <20261213052604.3026989-1-tytso@mit.edu>
 <20261213052604.3026989-2-tytso@mit.edu>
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
Date: Sun, 13 Dec 2026 05:37:17 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] jbd2: relocated end_transaction check in do_one_pass()
  rejects stale blocks
- [Low] jbd2: commit message omits switch break-to-goto-done fix in
  do_one_pass()
--

commit 2537587c48a954117922d567b7c9716b5d0ddba6
Author: Theodore Ts'o <tytso@mit.edu>

> jbd2: fix async commit checksum verification for csum v2/v3
>
> In do_one_pass(), when a commit block fails checksum verification during
> PASS_SCAN with JBD2_FEATURE_INCOMPAT_ASYNC_COMMIT enabled, recovery
> records info->end_transaction =3D next_commit_ID and falls through to
> inspect the next transaction (N + 1) to distinguish an interrupted final
> commit from mid-log corruption.
>
> This wasn't getting handled correctly for
> JBD2_FEATURE_INCOMPAT_CSUM_V2 and JBD2_FEATURE_INCOMPAT_CSUM_V3
> because the follow-up check for the next transaction was only being
> done for legacy v1 checksums.  Fix this by moving the check so is done
> for all checksum variants.
>
> Cc: stable@kernel.org
> Fixes: 1f56c5890e3e ("jbd2: checksum commit blocks")
> Signed-off-by: Theodore Ts'o <tytso@mit.edu>

[Severity: Low]
Should the commit message also mention replacing the two break statements
inside switch (blocktype) with goto done?

Previously, break only exited the switch and continued the while (1) loop
without advancing next_commit_ID.  Changing the
!jbd2_has_feature_async_commit(journal) path therefore also alters
synchronous commit error handling across all checksum variants.

> diff --git a/fs/jbd2/recovery.c b/fs/jbd2/recovery.c
> index cac8c2cd4a92a..c1970604138c1 100644
> --- a/fs/jbd2/recovery.c
> +++ b/fs/jbd2/recovery.c
> @@ -823,18 +823,18 @@ static int do_one_pass(journal_t *journal,
>  			 * much to do other than move on to the next sequence
>  			 * number.
>  			 */
> +			if (info->end_transaction) {
> +				journal->j_failed_commit =3D
> +					info->end_transaction;
> +				goto done;
> +			}
> +
>  			if (jbd2_has_feature_checksum(journal)) {
>  				struct commit_header *cbh =3D
>  					(struct commit_header *)bh->b_data;
>  				unsigned found_chksum =3D
>  					be32_to_cpu(cbh->h_chksum[0]);
> =20
> -				if (info->end_transaction) {
> -					journal->j_failed_commit =3D
> -						info->end_transaction;
> -					break;
> -				}

[Severity: Medium]
Can this regression fail mount with -EFSCORRUPTED when an interrupted
async commit on a csum v2/v3 journal is followed by a stale commit block?

On a filesystem reformatted with lazy_journal_init=3D1, stale blocks from
the prior filesystem remain on disk with an older h_commit_sec.  When an
interrupted final transaction N fails verification, PASS_SCAN sets
info->end_transaction =3D N, updates last_trans_commit_time, and checks N+1.

If the next block is a stale JBD2_COMMIT_BLOCK with sequence N+1 and no
preceding stale descriptor or revoke block sets need_check_commit_time,
this relocated check sets journal->j_failed_commit and jumps to done
before reaching the commit_time < last_trans_commit_time guard.

jbd2_journal_load() then aborts the mount with -EFSCORRUPTED instead of
ignoring the stale block.  Checking commit_time < last_trans_commit_time
before flagging j_failed_commit would preserve the stale-block handling
from commit fc750a3b44bd ("jbd2: avoid transaction reuse after reformatting=
").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213052604.3026=
989-1-tytso@mit.edu?part=3D1
