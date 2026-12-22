Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939006;
	b=MAxiOVaLRhWk9u69JKVhFZ3nFhdyUXJBmYZh1lySdili83F9uMAh+h8rAaTPIEI3Z8e4
	 EmQDToMJbR9eDrCA3kaO03cytEVurSCesKRM4UFh1631wPbwvROZj91j43KR/jndEWSm1
	 1rZY8NUSOtnYw17ZG9uwXKg+4XlxbT7X5WihUgqqzs98PC7j5kAtzuTXTigw13IRwOFZ4
	 2+Qf/TkRqfi7gMgpAR0zu3tKQHEZIt8AUoDs948NWWITMyKq1xgOlr5K1xiCa0VPGoKaB
	 OKrKIzz+ozbFLbmO1raXwdKsijYdWRDm5Oru2M+d0c3GgMbIK3irsONUWvHgXiNpizw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939006;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QGMbMmyLDutOpEWUWsOM8yrAUVEE64gMN8R8Q3H6tJs=;
	b=Z6LkUG1SpTQPMAdsZ3qVcExp2NHq67+9JCUni1P4d7CEinoXezwIZCofNc33J4Lr8lV0
	 0UxgZHWGAE/iWPrcOt+IHvnp9f+a4/JblH8SjhRaprYZlT1g5UsABLUT5kNMiwUQJsrhM
	 o4151du43Hi+g6qLXEBcDfPGSwR07QjwPXePLHrOjUYelngm2GFfJaS/XekQaNR6/XG3E
	 Zc8OpM1cu5Pnp1MPCeQbKDtbnzLHj2lfynNpsRzOT9mfo/RkddFCI85z+dSQaANDUcTeP
	 Ool62sRrHJBTVope5hIeALwVaW5i5H+ZplmjwPO2LBUB8mYrHMwRsh2eKxbx0XSKHTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gP1TOhcs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECEA0606A336;
	Tue, 22 Dec 2026 11:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gP1TOhcs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CA321F000DA;
	Tue, 22 Dec 2026 11:30:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797939005;
	bh=QGMbMmyLDutOpEWUWsOM8yrAUVEE64gMN8R8Q3H6tJs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gP1TOhcsCfUqEEFjRkjzkvRKieeaYJATZ13j0dbavr/NjenMVRrkUO84C7ZlAznCI
	 7VrK1ZkBJMPFRrVSeaJbrbLwZ6PHHIFjTRns/qu4CKw4Y2xugyV/GQVZe6PpjIDqna
	 rrZm4ybhaaTJGjP1j07OL4br/lM0pHymlZyioaDi85Cnh2yuRGdZaXbK5WyUfUktfb
	 AyBlggv2Ly3mwEhRJLKB3kxyfG408hg2ZiuLSqGJJIpIXTTMeWYMQbHbExaKnCEBNn
	 XPFFuYRSh2M29vtB1DArX9SZkaBB2IU6TAUgFy30lYRpadJzwsyZdm3jC4V4xlf7nh
	 /hXhk4bAubgig==
Message-ID: <sashiko-outbox-284198@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] fs: verify holes in block_read_full_folio
Reply-To: sashiko-reviews@lists.linux.dev
To: shaos <shawnq1@163.com>
Cc: "Alexander Viro" <viro@zeniv.linux.org.uk>, "Christian Brauner" <brauner@kernel.org>, "Jan
 Kara" <jack@suse.cz>, "Eric Biggers" <ebiggers@kernel.org>, fsverity@lists.linux.dev, linux-ext4@vger.kernel.org,
 =?utf-8?b?VGhlb2RvcmUgVHMnbw==?= <tytso@mit.edu>
In-Reply-To: <20261222111501.216609-2-shawnq1@163.com>
References: <20261222111501.216609-1-shawnq1@163.com>
 <20261222111501.216609-2-shawnq1@163.com>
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
Date: Tue, 22 Dec 2026 11:30:05 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] fs: per-hole spinlock fan-out in block_read_full_folio() on
  large folios
- [Low] fs: end_buffer_async_read() on unmapped holes logs bogus buffer
  I/O errors
--

commit d8a460dd5eef1f6601d977e14ca96801a6273f13
Author: Shawn Shao <shawnq1@163.com>

fs: verify holes in block_read_full_folio

This commit verifies zero-filled hole buffers against fs-verity in
block_read_full_folio() before completing the folio read.

> diff --git a/fs/buffer.c b/fs/buffer.c
> index f951559e7d32c..faeb407ea83b8 100644
> --- a/fs/buffer.c
> +++ b/fs/buffer.c

[ ... ]

> @@ -2325,8 +2330,14 @@ int block_read_full_folio(struct folio *folio, get=
_block_t *get_block)
>  			if (!buffer_mapped(bh)) {
>  				folio_zero_range(folio, bh_offset(bh),
>  						blocksize);
> -				if (!err)
> +				if (!err && vi) {
> +					/* Keep the folio locked until this hole is verified. */
> +					lock_buffer(bh);
> +					set_buffer_async_read(bh);
> +					verify_holes =3D true;
> +				} else if (!err) {
>  					set_buffer_uptodate(bh);
> +				}
>  				continue;
>  			}

[Severity: Medium]
Does locking and marking every hole buffer as async read cause excessive
spinlock contention on large folios?

On ext4, EXT4_MAX_PAGECACHE_ORDER() allows up to 2048 blocks per folio on
regular fs-verity files, and ext4_mpage_readpages() falls back to
block_read_full_folio() when a hole is followed by a mapped block.

Each hole buffer is then completed individually via
end_buffer_async_read(), taking first->b_uptodate_lock with IRQs disabled
and scanning the buffer ring up to 2048 times per folio while contending
with concurrent verify_bh() completions.

Verifying hole runs before submitting prev (which already holds BH_Lock
and BH_Async_Read), or pinning only a single sentinel hole buffer, would
avoid per-hole locking and async completions.

[ ... ]

> +			valid =3D fsverity_verify_blocks(vi, folio, len,
> +						       bh_offset(first));
> +			for (j =3D 0; j < nr_holes; j++) {
> +				last_hole =3D first;
> +				if (valid)
> +					set_buffer_uptodate(first);
> +				first =3D first->b_this_page;
> +			}
> +		}
> +
> +		/* Complete holes only after every run has been verified. */
> +		for (i =3D 0, bh =3D head; i < nr_buffers; i++, bh =3D bh->b_this_page=
) {
> +			if (bh !=3D last_hole && buffer_async_read(bh) &&
> +			    !buffer_mapped(bh))
> +				end_buffer_async_read(bh, buffer_uptodate(bh));
> +		}
> +		end_buffer_async_read(last_hole, buffer_uptodate(last_hole));

[Severity: Low]
Will passing unmapped hole buffers to end_buffer_async_read() log bogus
block-device I/O errors when verification fails?

When fsverity_verify_blocks() returns false, end_buffer_async_read() is
called with uptodate =3D=3D 0 and unconditionally calls buffer_io_error().

Unmapped buffers from folio_alloc_buffers() have b_bdev =3D=3D NULL,
b_blocknr =3D=3D -1, and BH_Quiet clear.  This emits "Buffer I/O error on d=
ev
(null), logical block 18446744073709551615, async page read" even though
no I/O was submitted and fsverity_err() already reported the failure.

Verifying holes before submitting prev avoids passing unmapped buffers to
end_buffer_async_read(); otherwise, setting BH_Quiet on unmapped hole
buffers would suppress the spurious message.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222111501.2166=
09-1-shawnq1@163.com?part=3D1
