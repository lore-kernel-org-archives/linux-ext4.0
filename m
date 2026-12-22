Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938705;
	b=U+XiEEZCTQ50wdkUg5abg1zh0ipCtne4WZADwQxwiI0dTIAOljPwmD2iSsFUbiQMCo0u
	 mwng1LxWW7/T4aO4NN4V6iWEKfIzmrEuwDQJesZOHDcWJD0xtSn60IjneDZTShYbgVM9i
	 Q8JbxYdShIxbqSFevOOdJf3WFo90daHI7GO6w1fDDpKmH2rw23giaRklBhWiJroY1AKbG
	 kC0langKMCw2tVFLx9a/aF/GeiMIvvrhNnyKArAYwA+krCclzUu/eg/J4z20ixQ3C2VT/
	 rV5Wcgg1s5CzH1esopfNXHWi3z/a0VS/F3guGOVk95AMGryBPzaMXSQKNJAmaiOVKvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938705;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CUX10YDJ4qcfcUP1DraSafrmyoq7WPitiosepWq+9MI=;
	b=D4SeM1lvYuPcROXRWkJ3B3m0AeE8MTk4bNfMbg/H+vbv9O9sMb+TSRbBp+BXiMZnzheW
	 jQH6KjoirpzoF7J8/LYMJ4ENUpdsQg0lQ0Pttxi2O1YdphbDHj4zcCRkVgY4+GAuR33et
	 lnlDKd25pCKsVILwdRvDLzYY3bF3peT7wm8LVtRayrrlJZJHJ/m8AfFHs+Nxcz+qpMVYI
	 OwTlLTr4OSlZdkLv0jWfglHQPDt5IeF5hDjO4gk3Q93rMDZ0LoRxiFCIumC02xSm7gZqP
	 Lp/TlNRQA7mDaPvgLuNKtELIn1efUP7nxlTZKSI2oN+LliHbUrg3AH4uIknEhAFqebw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AH2sR9kk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A060B606A333;
	Tue, 22 Dec 2026 11:25:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AH2sR9kk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80F091F000DD;
	Tue, 22 Dec 2026 11:25:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797938705;
	bh=CUX10YDJ4qcfcUP1DraSafrmyoq7WPitiosepWq+9MI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AH2sR9kkCXI34V5Xi3b5YfAMB6K21kGYM4+A/eNIOAVoLBIfhRQrmwD4C3IEfGUhG
	 1wvXR2GOoK8boV99HsIKvTtXQDAKbvaJpID4smStPR+dOw3Jn2YxN5H+wdqB82ISje
	 bSnY76kM2rnFU7IO3T8v/jj4E+jSyXqM+Jv7DchveddPYSAnbgWsFGHuNgQzC6mgPG
	 elmC4/ZTc90CqpmoCVzNCLIsrN/rcxrtVzaosv0S+TP+AzHiWPtE4gucWtHQhsZ/iY
	 ASVaRjdxZ4Tc6kemVXiSvaX2FK3eu/jOQMJeq/RfPcQwzeFxpThcTmyepzmddT7UaE
	 se49dSU3mCNhA==
Message-ID: <sashiko-outbox-284192@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] ext4: verify hole ranges in mpage reads
Reply-To: sashiko-reviews@lists.linux.dev
To: shaos <shawnq1@163.com>, linux-ext4@vger.kernel.org
Cc: =?utf-8?b?VGhlb2RvcmUgVHMnbw==?= <tytso@mit.edu>, "Andreas Dilger" <adilger.kernel@dilger.ca>, "Baokun
 Li" <libaokun@linux.alibaba.com>, "Jan Kara" <jack@suse.cz>, "Ojaswin Mujoo" <ojaswin@linux.ibm.com>, "Ritesh
 Harjani" <ritesh.list@gmail.com>, "Zhang Yi" <yi.zhang@huawei.com>, "Eric
 Biggers" <ebiggers@kernel.org>, fsverity@lists.linux.dev
In-Reply-To: <20261222111517.216640-1-shawnq1@163.com>
References: <20261222111501.216609-1-shawnq1@163.com>
 <20261222111517.216640-1-shawnq1@163.com>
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
Date: Tue, 22 Dec 2026 11:25:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ext4: ext4_mpage_readpages() splits EOF bio and hashes
  post-EOF zeroes
--

commit f72b96292c80d9b9d143d3c0bf79965dba43210f
Author: Shawn Shao <shawnq1@163.com>

ext4: verify hole ranges in mpage reads

This commit updates ext4_mpage_readpages() to flush any pending bio and
call fsverity_verify_blocks() on the zero-filled hole range of a folio
when fs-verity is enabled.

> diff --git a/fs/ext4/readpage.c b/fs/ext4/readpage.c
> index c7b6cdb2e1243..06db84ceccd09 100644
> --- a/fs/ext4/readpage.c
> +++ b/fs/ext4/readpage.c
> @@ -252,11 +252,19 @@ static int ext4_mpage_readpages(struct inode *inode=
, struct fsverity_info *vi,
>  			}
>  		}
>  		if (first_hole !=3D blocks_per_folio) {
> -			folio_zero_segment(folio, first_hole << blkbits,
> -					  folio_size(folio));
> +			size_t hole_offset =3D (size_t)first_hole << blkbits;
> +			size_t hole_len =3D folio_size(folio) - hole_offset;
> +
> +			/* Any bio below only covers mapped blocks. */
> +			if (vi && bio) {
> +				blk_crypto_submit_bio(bio);
> +				bio =3D NULL;
> +			}
> +			folio_zero_range(folio, hole_offset, hole_len);
> +			if (vi && !fsverity_verify_blocks(vi, folio, hole_len,
> +							  hole_offset))
> +				goto set_error_page;

[Severity: Medium]
Should the bio flush and fsverity_verify_blocks() call be skipped when the
hole starts at or past i_size?

On filesystems with block size smaller than the page size, reading the tail
folio of a contiguous fs-verity file with a non-page-aligned i_size enters
this path with the whole hole past i_size.  Flushing bio stops its mapped
prefix from merging, adding an extra bio and verity workqueue submission.

It also wastes synchronous hashing on the freshly zeroed tail:
fsverity_verify_blocks() -> fsverity_verify_pending_blocks() hashes each
block before verify_data_block() checks data_pos >=3D inode->i_size and
discards the digest.

Only flushing bio and calling fsverity_verify_blocks() when
pos + hole_offset < i_size_read(inode), with the length clamped to
round_up(i_size_read(inode), blocksize) - (pos + hole_offset), would avoid
both regressions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222111501.2166=
09-1-shawnq1@163.com?part=3D2
