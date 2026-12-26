Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798292990;
	b=Gaa7inQlq3BH4yzZ1bnuKC5G1u1hZJchJQdG2hpog9Ucv3UOIduVipLGwwKQNlyvr18v
	 ctmX1Jq95FIxPUjAfI6rI8DwxBcLDReuBMVcZNLCPXxm5A7Z5sHT8dEPbK6e+kbcBKGY2
	 7qQ0burD7lSXk1iiW3CfQSsGOGgQMEECRRXtv3wxPhmotqDwaz+UevekNiK71nsUSMRW+
	 m3Fr7SjpUgu7eI0dufXAHlUJkKvSHQ8B61qQfuen2m57+q9fEVie364myzorBYAv2gQkB
	 NfbrDfiNCue9z3FtHKhAzj4XMJ7D/RBut6n7i6yjO4k7bpdmwYQwdmKZ45QHvXfC67A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292990;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pG81AVWgzyOLIEjCyQCh27024a3WQM4PjerWN8cIbQ8=;
	b=GfYK8wSnez1QdrLE/Gd2GDSwe6CXhxks4dxu8Vnj1irWBR9scy13Fa6rwHC9y6ajKezP
	 loIor0gv8J/usUTMCY19SY0a59Lnecv2EO9Vw3rnTSe2KmeUE3W+x8ecnQ7Raje9q1MP2
	 DlWcigyO1ZOlFfgiFfcjuhT/4ntK2r8fThI2wUmMelcBO06J2sYjXu3Qx4FuwQPRXeSn8
	 aHkqz01po+A0QqHI28cAp6bNmGAGjbEF4SQVw/LN81XRtPivG4+Vvr2MjtEaDIJmm6QQQ
	 4cpH9r6xLpMxP6ceaXPP/AgTul6rS5te9vQ45iEDPr6/rTN+YALlrjudd0ynYHXGWIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=epTQDOz5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19627606A31A
	for <linux-ext4@vger.kernel.org>; Sat, 26 Dec 2026 13:49:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=epTQDOz5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA9F71F000D9;
	Sat, 26 Dec 2026 13:49:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798292989;
	bh=pG81AVWgzyOLIEjCyQCh27024a3WQM4PjerWN8cIbQ8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=epTQDOz5Jwhieh9EH+S+rT5K/ujvqevnSER74/Zey5eLdV5qTLBZ2dHlJtsPPnRdM
	 jRAhXch4JkliLE5eeq02WQjK56bYM2jkVlP4ZlKIQxkvIJZKA1LrjwRoXdxtn97VpU
	 T9QmLDAjQGX8X7zbB85UMlWzDaX6UDE+TZj221sSuDuuc/u/RUoRSpRNr6a8t2KD2B
	 coX0DvZUS7NSIfTRx+pWM/gXT41DBfqiKCfVgewmWOhtEQEMuE/f1GWc0Ct2Dxz6a9
	 lgEgQgZxVCwIXGwynPD6LL9eAfDtCHKwf8ALJkyuDsoH6OBnyh+fnbxQeOc/HsHic3
	 wRLxO4X8OHYDg==
Message-ID: <sashiko-outbox-288988@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] jbd2: drop an incomplete last transaction with
 async commit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Miroslav Cimerman" <mc@raidlab.org>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261226132951.290114-2-mc@raidlab.org>
References: <20261226132951.290114-1-mc@raidlab.org>
 <20261226132951.290114-2-mc@raidlab.org>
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
Date: Sat, 26 Dec 2026 13:49:49 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] jbd2: read or allocation failures in jbd2_trans_incomplete()
  fail open
- [Medium] jbd2: unbounded loop without header checks in
  jbd2_trans_incomplete()
- [Low] jbd2: jbd2_data_block_in_place() skips magic check on escaped
  blocks
- [Low] jbd2: missing inner loop break in jbd2_trans_incomplete() wastes
  disk reads
--

commit 04fb6d357181a25370d206bb5175dbad3697a7f4
Author: Miroslav Cimerman <mc@raidlab.org>

jbd2: drop an incomplete last transaction with async commit

This commit adds a check at the end of PASS_SCAN for journals with
journal_async_commit and v2/v3 checksums to drop the last transaction
when it has a bad data block and its good blocks are not already on
disk.

> diff --git a/fs/jbd2/recovery.c b/fs/jbd2/recovery.c
> index cac8c2cd4a92a..a87917e347cc2 100644
> --- a/fs/jbd2/recovery.c
> +++ b/fs/jbd2/recovery.c
> @@ -487,6 +487,102 @@ static int jbd2_block_tag_csum_verify(journal_t *j,=
 journal_block_tag_t *tag,
>  		return tag->t_checksum =3D=3D cpu_to_be16(csum32);
>  }
> =20
> +/* Is a data block of the journal already in its place in the file syste=
m? */
> +static bool jbd2_data_block_in_place(journal_t *journal,
> +				     journal_block_tag_t *tag,
> +				     struct buffer_head *data_bh)
> +{
> +	unsigned int skip =3D 0;
> +	struct buffer_head *fs_bh;
> +	bool equal;
> +
> +	fs_bh =3D __bread(journal->j_fs_dev, read_tag_block(journal, tag),
> +			journal->j_blocksize);
> +	if (!fs_bh)
> +		return false;
> +	/* The first word of an escaped block is not the one in the journal. */
> +	if (tag->t_flags & cpu_to_be16(JBD2_FLAG_ESCAPE))
> +		skip =3D sizeof(__be32);
> +	equal =3D !memcmp(fs_bh->b_data + skip, data_bh->b_data + skip,
> +			journal->j_blocksize - skip);
> +	brelse(fs_bh);
> +	return equal;
> +}

[Severity: Low]
For an escaped block, should this also verify that the first 4 bytes of
fs_bh->b_data equal cpu_to_be32(JBD2_MAGIC_NUMBER)?

jbd2_do_replay() restores JBD2_MAGIC_NUMBER into the first word on replay.
If the on-disk block had a different first word while the remaining bytes
matched, this returns true falsely and jbd2_trans_incomplete() can refuse
to drop an incomplete transaction, failing the mount with -EFSBADCRC.

[ ... ]

> +again:
> +	while (!not_in_place && !jread(&bh, journal, next_log_block)) {
> +		cond_resched();
> +		next_log_block++;
> +		wrap(journal, next_log_block);
> +
> +		header =3D (journal_header_t *)bh->b_data;
> +		if (header->h_blocktype =3D=3D cpu_to_be32(JBD2_DESCRIPTOR_BLOCK)) {
> +			nr =3D count_tags(journal, bh);
> +		} else if (header->h_blocktype =3D=3D cpu_to_be32(JBD2_REVOKE_BLOCK)) {
> +			nr =3D 0;
> +		} else {
> +			brelse(bh);
> +			break;
> +		}

[Severity: Medium]
Can this loop run forever on a crafted journal image?

The loop has no stopping bound and checks only header->h_blocktype, not
h_magic or h_sequence.

With FAST_COMMIT (j_last < j_total_len), PASS_SCAN skips data blocks with
a single wrap() after adding count_tags(), so a descriptor with more than
j_last - j_first tags can land on a commit block in the fast-commit area.
Wrapping per tag here then lands back on that descriptor and loops forever.

Stopping the scan at head_block (or bounding the block count) and
verifying h_magic and h_sequence would prevent walking past the
transaction.

> +
> +		tagp =3D &bh->b_data[sizeof(journal_header_t)];
> +		for (; nr > 0; nr--) {
> +			memcpy(&tag, tagp, sizeof(tag));
> +			if (!jread(&data_bh, journal, next_log_block)) {
> +				if (!jbd2_block_tag_csum_verify(journal, &tag,
> +						(journal_block_tag3_t *)tagp,
> +						data_bh->b_data, sequence)) {
> +					if (!found_bad) {
> +						/* now check the good ones */
> +						found_bad =3D true;
> +						brelse(data_bh);
> +						brelse(bh);
> +						next_log_block =3D first_log_block;
> +						goto again;
> +					}
> +				} else if (found_bad) {
> +					/* second walk, this block is good */
> +					found_good =3D true;
> +					if (!jbd2_data_block_in_place(journal,
> +							&tag, data_bh))
> +						not_in_place =3D true;
> +				}
> +				brelse(data_bh);
> +			}

[Severity: Low]
Should this inner loop break once not_in_place is set?

The outer while loop checks !not_in_place to exit early, but the inner
for loop keeps running through all remaining tags in the descriptor
block, issuing unnecessary jread(), checksum, and synchronous __bread()
calls on journal->j_fs_dev.

> +			next_log_block++;
> +			wrap(journal, next_log_block);
> +
> +			tagp +=3D tag_bytes;
> +			if (!(tag.t_flags & cpu_to_be16(JBD2_FLAG_SAME_UUID)))
> +				tagp +=3D 16;
> +		}
> +		brelse(bh);
> +	}
> +
> +	return found_bad && (not_in_place || !found_good);
> +}

[Severity: Medium]
Do read or allocation errors fail open here and drop the transaction?

In jbd2_data_block_in_place(), a __bread() failure (I/O error or
out-of-range block) returns false, setting not_in_place to true so
jbd2_trans_incomplete() returns true.

Likewise, if jread() fails on the second walk after found_bad is set, the
error is ignored and found_good stays false, so the return expression
still evaluates to true.

In both cases do_one_pass() drops the last transaction and mounts the
filesystem instead of failing closed, which can leave a half-replayed
transaction from an older kernel applied on disk.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226132951.2901=
14-1-mc@raidlab.org?part=3D1
