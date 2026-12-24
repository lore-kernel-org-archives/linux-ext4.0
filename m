Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798114529;
	b=wITVUoTbUKQEMoiJOXn6gSJq67fVseILgYuSKHCLjDB+1jXfeXpfiuZzr7Dw4oZAEyvz
	 AT3h42nnNlsxSPSr6hHw/bsuFtw7EcqbR9XBdMNbpAWkV3sMvTLtr1vyfE5RZLGHJsuNp
	 9UOHAevhjFFeC0gJYMzdVqpiIPMIRW66CDwvUwdaG0xwIxNmMtMvOMdWxafECUDm212I9
	 l+oGmTRRUgMzJUSRvAtSxIFpIy+p/oZsuaAv2UzAyBgG2yzV3s9HRtj4SvQSc2anbZclH
	 Dom2PduklRTeKEKizYiMAWpZXgkjigaDxpDv8tOFW55pFU94udATd5qIVkXctBe0Ibg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114529;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WNXarrgOE7TtkUbjI/tKkLcVgxvJvqYrqaxO3bIdYS8=;
	b=VIwSXbgpwH02+VCy5ophRGX5/AN1O1b2muhWpccCmLxWhXzRWejepkiEPFKauW6CT2b8
	 ARQ1HrEFitqCbrbVZhEWeA0erv+DmgyMWogHxu5/O7qS4dxLUsLIP5Y6089iSnxfZtPb5
	 t4MUhSMoOjcSMFYepZh1/tnJwSFJcNyn7fabNosrg5ciRhRwnJhch4pw2lS6ztH9HkQBr
	 Qx4QPrB041YAkuNKv7ISIEss6wAsHu/e9FwT2RVnp0KrOIJ9ULzqIVZbRQk5JWKwgx/ZD
	 sD0P011X7Hv1FiBBgOriUwA7s2JYjlgziwFsbuk8VaM0fUOKM1FkniJ7P+2Xx0iDTCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BFRFCKME;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA4CC606A31A;
	Thu, 24 Dec 2026 12:15:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BFRFCKME
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E346D1F000DA;
	Thu, 24 Dec 2026 12:15:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798114528;
	bh=WNXarrgOE7TtkUbjI/tKkLcVgxvJvqYrqaxO3bIdYS8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BFRFCKMEWifSH+pgYXTpoe7lMYQWJAbRjIzc20efNAFD/c19ozZ1PNwG8XyUuz19Z
	 G+q3Z5ykVBqmz34R/i0ROLUcU3HImK8psGTRZ5aKrJ5nekjF0S6e356ao/puxLGzMW
	 1+A1HDiZnX2nNUJg79LkKbwvU8kd75V8CMiE4dpOUNnXPQ+l9pLFmF60+ayn8qo8Dp
	 xFAAUcR95j+pZ/XYAqOL6u9bzsMA70WRPiLxr/Fwb+QRk9W+NnC+fU63IHM7HSW7JD
	 zhSJcvaG+Cd0HII+2kDX60/KTza8vHkkPrgQNnR2WdxVfvRxhwUjEomAr1pz0q8hai
	 Xj+ZwOeVR0TWw==
Message-ID: <sashiko-outbox-287293@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [f2fs-dev] [PATCH v4 12/12] ext4: protect ext4_acquire_dquot
 against freezing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ye Bin" <yebin@huaweicloud.com>, "Jan Kara" <jack@suse.cz>,
 =?utf-8?b?VGhlb2RvcmUgVHMnbw==?= <tytso@mit.edu>, "Jaegeuk Kim" <jaegeuk@kernel.org>, "Chao
 Yu" <chao@kernel.org>, "Mark Fasheh" <mark@fasheh.com>, "Joseph Qi" <joseph.qi@linux.alibaba.com>, "Dave
 Kleikamp" <shaggy@kernel.org>, "Hugh Dickins" <hughd@google.com>
Cc: "Ritesh Harjani" <ritesh.list@gmail.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org, "Al
 Viro" <viro@zeniv.linux.org.uk>, "Christoph Hellwig" <hch@infradead.org>, ocfs2-devel@lists.linux.dev, "Andreas
 Dilger" <adilger.kernel@dilger.ca>, "Ojaswin Mujoo" <ojaswin@linux.ibm.com>, "Heming
 Zhao" <heming.zhao@suse.com>, "David Hildenbrand" <david@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, linux-ext4@vger.kernel.org, "Joel
 Becker" <jlbec@evilplan.org>
In-Reply-To: <20261223115636.275396-13-yebin@huaweicloud.com>
References: <20261223115636.275396-1-yebin@huaweicloud.com>
 <20261223115636.275396-13-yebin@huaweicloud.com>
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
Date: Thu, 24 Dec 2026 12:15:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ext4: inaccurate freeze comment and commit message in
  ext4_acquire_dquot()
--

commit 5dbee6514d45ff600e9e8c7fca46bd63b1cdec8a
Author: Ye Bin <yebin10@huawei.com>

ext4: protect ext4_acquire_dquot against freezing

This commit wraps the journal transaction in ext4_acquire_dquot() with
sb_start_intwrite() and sb_end_intwrite() when no transaction is already
running.

> diff --git a/fs/ext4/super.c b/fs/ext4/super.c
> index c1de068424ef9..309aa21817deb 100644
> --- a/fs/ext4/super.c
> +++ b/fs/ext4/super.c
> @@ -7180,14 +7180,31 @@ static int ext4_acquire_dquot(struct dquot *dquot=
, bool readonly)
>  {
>  	int ret, err;
>  	handle_t *handle;
> +	bool freeze_protected =3D false;
> =20
>  	if (readonly)
>  		return dquot_acquire(dquot, true);
> =20
> +	/*
> +	 * A writable open reaches dquot_initialize() and thus dquot
> +	 * acquisition without any freeze protection.  Take it here so that
> +	 * opening a file does not start a transaction on an already frozen
> +	 * filesystem (which warns and then blocks in jbd2).  Running
> +	 * transactions are already protected from freezing and taking
> +	 * sb_start_intwrite() inside one can deadlock.
> +	 */

[Severity: Low]
Does a transaction started on a frozen filesystem actually block in jbd2?

Both this comment and the commit message say that starting a transaction
after SB_FREEZE_COMPLETE warns and then blocks in jbd2 until thaw.
However, ext4_freeze() calls jbd2_journal_unlock_updates() before
freeze_super() sets SB_FREEZE_COMPLETE, so j_barrier_count is already 0.

ext4_journal_check_start() warns and returns 0, and start_this_handle()
does not check sb->s_writers.frozen.  The transaction therefore proceeds
and can modify the frozen filesystem after needs_recovery has been
cleared.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223115636.2753=
96-1-yebin@huaweicloud.com?part=3D12
