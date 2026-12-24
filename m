Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798145161;
	b=1eKEEqtG4y8BQuwVWJpCBBRsM6IqilV7vJXR3NUhtgbX2ztH4HyB9vu3nM5JTARSSqQh
	 NzIvMzhhKxOt+CVAj8GPTfioB5LX9NY5Flqa4r2NqqsfJpxcXsc25rRnCiFnrlPu/luJo
	 suhLwWe51GXJvoRilKIHf/CRYfaJGGO6dltgZwDl40m5yj1Kfze1OE5/mejzLLZU+ghOa
	 oWLZvwwqvWhBkdwBZhS4L4GbrAgwhS6z2zG339HIx7Y2IyFh535o+TYh8/r1uQpev96c0
	 Sj9r3xL271Y+idtjSBAviPxoZmqbeF38FwSPa1ND4SjDNmu2PGcFy9Xr1EQzEIyDgyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798145161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=LLEwKg1mRtedfPSEpnRYvdNnYCUMQipEHxt/NX0MKbM=;
	b=RXQsbJd3P8wsEdn/d+NuCGsbHNNwkrqzjm9KHFqYle/dVRzC1zOUr/AuKyo7i/xjqbb1
	 dgSHiq3RAHl4x8xPos+uRQjskzEX7g3dLa06JBhzMvNApUOvHSZEdoIh8ZwMGjnpVo3ky
	 vpehmOrkJ5Q8ew291yybTIzhLcy6FA6EYlrPB1sC2Sib1LbJq0Ki0gb1pvgr1FzAjVI5H
	 kp7R67HEArXCdGuLNLZXrs69pR962Y+5o+LLnJr/JMceOMeHMxeG+6j9mRjwP+AvCTOHG
	 Ola12n84MIOXWXwp+qsCzHj4PH/m4+pEmalTLtyL2oELCo6/efgtaSUsvI1l3dRVc/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iF8PCKQx;
	arc=none smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 142D2606A322
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 20:46:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 142D2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iF8PCKQx
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-681dc3c31ddso3000665d50.0
        for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 12:46:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1798145160; x=1798749960; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LLEwKg1mRtedfPSEpnRYvdNnYCUMQipEHxt/NX0MKbM=;
        b=iF8PCKQx9v0/r27T6ZRePKupxMCZOOCFcS9XuEfxjk7CqJG5Hr9Mthpg+JlaiZilJd
         XtfRy8fj3WZy/9CSuANYYJbhcoCx7RU/k6SaWiK9adbGxhsBlT+2Zjl70mOG4zBOe2V7
         W0cmid9+Sxz1I9fZhN/pVs1xm3DV84IwCC4XnbnFN/BbvLh0hMacrcBjb24hOnaK0VKI
         g+StUZVH4Ze0m+W+f+4Yz+CCNVfSGXDMoBi3g//Hbqrvs8llLFp9KXi8RqERB1IdDCRo
         3FwUQBXRPzhwzHyNl4nGA7MSvPJYZjyQkL4p1xxJCBy+A44Gs33PlXHVhbFQIYQOewHu
         7iLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798145160; x=1798749960;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LLEwKg1mRtedfPSEpnRYvdNnYCUMQipEHxt/NX0MKbM=;
        b=bwVui5zf+bp6MOLT+LCLOX9lexJamAdGONtjdyiGaQN1uxIcw5eYWC1UYAPH4kllC7
         Qeft1yCARHnKWF+vfj188JXLNjd8SnEOwG3symtY3Hc2Q8fsq8FKFGPBn8AOFcTWpXnv
         r5gNEZNYuzWgXTZzt+MlKrcs+krSLjfX+ST4S8aZU9gy1u9xRZIAfss8WnDjc6bC22sX
         4fE4w8WoDiTO1dfS6qXe8ljfausyDMgAzZldFwDqX/Y9ANk1P3e6p+FG9Htn6cH3he/o
         dZNvaJUaiuZ7OTX9NyqsE4Ui4/MaIccZLVJApzokfE8x8hANklkh2m9jHk6yKIqVVSSy
         2JVA==
X-Forwarded-Encrypted: i=1; AL+hErFfm4qujy5giJZh20cmyNqe3D39cwDPlZgAno7DC3ps9h0zv8biscDCtT/DA9bPw+i+SsjA5qT4pqbN@vger.kernel.org
X-Gm-Message-State: AB4q+uGNVLE5YDzi3TmmJmjwpw99Tzx0cBuusuXaDyT1tGWpFxl+WUEn
	t66UAiApP8Pj7T++Y3RXKhALDy61xeKhnhbWSA1R3HD9q4tT8nj+qDFldm72JVhpkrI=
X-Gm-Gg: AZFdTZf0h2PO8QTtGe9A1vlNBDTZ1paOH7QpjYtM/Qy+0xZgieulY85QJyQXodjQEg0
	450HXLGN+Be/jsVIXWfuoZOMAMyUFTWObVMJ7z4cnf2Kw9Gsz1+ySZiGxPkCeEtvd+Pm0iEEVsw
	rA35Xf3v/nEPjnUffmePUC8JYMg93GTAYuK1OnZja/1ccncjWQZeeZG9MNY0SBL8rH5rgNecZgo
	wDcDplAd1PMt1Cj8lPZtmxCQW//TUmtrLrk4Vl0iNZpe4C3ahSJAKf+JZEqbcviN4BYPEo8mzNk
	1eqTOIhI+9pmMngEArBPnRF3HqJj7IomYiVFubcf1DCC18/HCIHNis5dgcIGBUp3cLk1lcT3ceW
	3zVFF2agzo5Hxlsde4JUKCowC77txTacdwXQmLnGVprr+nNzROiv1KsiewWegHXnJhtq2BLWY/M
	LzLuhry5wxJ80e3lrIS1C6TWgkhAQSyoUk8aoFITQ63m+peZtpF9rgg4dad4+CUPfwQ8Gp6Zi1J
	5teHpxyrL7JPiJwenBI0Rmq/bmBdq0inmqasVlxgOFepkFW5uWlRXeh69NhEILpXv608GtxQRu3
	WUopZuUU2rM3hVUHIULfkhHsPd+sjMgFlFeCfBuhZynShmENNixIpo4Bi3Ye3IS2UyXIrr88gpB
	lponTsJfeCpvPa/GOS+gsKGANsJl2XNE0F+4aYqZ7L9Sjehcj94zOwRLcPwKAYoBLNh6my5ZZmD
	5y+YAAJJYko1o6ALUQcon+wwLhoaDvGBpyrFDLClFbDdpQUDez9/d0XT5w4PB9Bw==
X-Received: by 2002:a05:690e:449a:b0:681:e221:9f52 with SMTP id 956f58d0204a3-68208a9d3a8mr3036003d50.12.1798145159986;
        Thu, 24 Dec 2026 12:45:59 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:95d9:7534:f9c0:a9e0? ([2600:1700:6476:1430:95d9:7534:f9c0:a9e0])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94d6800sm7425993d50.17.2026.12.24.12.45.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:45:59 -0800 (PST)
Message-ID: <38949bb896fa5649eac4a146ee9dafc088a5bee6.camel@dubeyko.com>
Subject: Re: [PATCH v2 03/10] nilfs2: fix 32-bit truncation of directory
 page offset
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Nikolai Dokutovich <ndokutovich@gmail.com>, jack@suse.cz, 
	konishi.ryusuke@gmail.com, brauner@kernel.org, viro@zeniv.linux.org.uk, 
	willy@infradead.org
Cc: linux-nilfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, 	stable@vger.kernel.org
Date: Thu, 24 Dec 2026 12:45:57 -0800
In-Reply-To: <20261223225121.304-4-ndokutovich@gmail.com>
References: <20261223225121.304-1-ndokutovich@gmail.com>
	 <20261223225121.304-4-ndokutovich@gmail.com>
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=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
 NFdvziOa4FgUBC4X71upsZIoZJeii2V/Jtc3B4g==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-24 at 01:51 +0300, Nikolai Dokutovich wrote:
> nilfs_last_byte() computes the valid byte count in a directory page
> as:
>=20
> =C2=A0=C2=A0=C2=A0 u64 last_byte =3D inode->i_size;
>=20
> =C2=A0=C2=A0=C2=A0 last_byte -=3D page_nr << PAGE_SHIFT;
>=20
> On 32-bit kernels the shift is evaluated in 32-bit unsigned long and
> truncates modulo 4 GiB before subtracting from 64-bit last_byte.=C2=A0
> This
> becomes reachable for directories of 4 GiB or larger when dir_pages()
> is
> fixed; fix the helper first so bisection never exposes the
> truncation.
>=20
> Compute the last-byte offset in u64 from one i_size_read() snapshot,
> returning zero for a page at or past EOF; the ext2 fix later in this
> series adds the same check.=C2=A0 Use i_size_read() in nilfs_check_folio(=
)
> and skip pages whose last_byte is smaller than the minimum entry size
> in
> nilfs_readdir(), nilfs_find_entry() and nilfs_empty_dir(), releasing
> the
> kmap with the original mapped address.=C2=A0 Use i_size_write() when
> nilfs_rmdir() clears the directory size so the lockless exportfs
> lookup
> path sees a consistent value.=C2=A0 Reject directory sizes that are
> negative
> or exceed s_maxbytes in nilfs_read_inode_common().=C2=A0 On a failed page
> read in nilfs_readdir(), advance ctx->pos to the next page or clamp
> it
> to i_size on the final page so ctx->pos cannot wrap in loff_t.
>=20
> nilfs_check_folio() also formats (folio->index << PAGE_SHIFT) + offs
> in
> its error messages, which wraps for pages at or above 4 GiB on 32-bit
> kernels.=C2=A0 Print folio_pos(folio) + (loff_t)offs with %lld instead.=
=C2=A0
> The
> Eend diagnostic also read p->inode at an offset that can be fewer
> than
> sizeof(p->inode) bytes before the folio end, crossing the folio
> boundary
> when a malformed entry stops near the page end; print only the offset
> there, as UFS does.

All these changes look correct to me, but this patch does too many
independent things now. Only the first paragraph is about the 32-bit
truncation. The rest fixes other issues, and some of them are real bugs
even without patch 10:

- the out-of-bounds read of p->inode in the Eend message,
- the race between nilfs_get_parent() and nilfs_rmdir() (see below),
- the size_t underflow of limit in nilfs_check_folio() for a folio
  beyond i_size.

Could you split it, please? Something like this:

(1) nilfs_last_byte(): the u64 arithmetic and the check for a page at
    or past EOF.
(2) nilfs_check_folio(): the limit underflow, the offset format in the
    messages, and the Eend out-of-bounds read.
(3) i_size_write() in nilfs_rmdir() together with the last_byte checks
    and the kmap release in nilfs_readdir(), nilfs_find_entry() and
    nilfs_empty_dir().
(4) The directory size check in nilfs_read_inode_common().

Then every patch can have its own Fixes tag, and (2) and (3) can go to
stable on their own. Also, please, describe nilfs2 in the commit
messages without the reference to the ext2 patch.

>=20
> Fixes: 2ba466d74ed7 ("nilfs2: directory entry operations")

For the nilfs_last_byte() part, as I wrote for v1, the truncation
came with 985ebec4ab0a ("nilfs2: fix potential out-of-bounds memory
access in nilfs_find_entry()"). Before it, last_byte was unsigned int,
and the result was correct. The other parts are from 2ba466d74ed7.

> Cc: stable@vger.kernel.org
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---
> =C2=A0fs/nilfs2/dir.c=C2=A0=C2=A0 | 78 +++++++++++++++++++++++++++++++---=
-----------
> --
> =C2=A0fs/nilfs2/inode.c |=C2=A0 3 ++
> =C2=A0fs/nilfs2/namei.c |=C2=A0 2 +-
> =C2=A03 files changed, 56 insertions(+), 27 deletions(-)
>=20
> diff --git a/fs/nilfs2/dir.c b/fs/nilfs2/dir.c
> index 7686ca9228fc..30e2ffc13a33 100644
> --- a/fs/nilfs2/dir.c
> +++ b/fs/nilfs2/dir.c
> @@ -71,9 +71,13 @@ static inline unsigned int nilfs_chunk_size(struct
> inode *inode)
> =C2=A0 */
> =C2=A0static unsigned int nilfs_last_byte(struct inode *inode, unsigned
> long page_nr)
> =C2=A0{
> -	u64 last_byte =3D inode->i_size;
> +	loff_t size =3D i_size_read(inode);
> +	u64 last_byte;
> =C2=A0
> -	last_byte -=3D page_nr << PAGE_SHIFT;
> +	if (size <=3D 0 ||
> +	=C2=A0=C2=A0=C2=A0 page_nr >=3D ((u64)size + PAGE_SIZE - 1) >> PAGE_SHI=
FT)
> +		return 0;
> +	last_byte =3D (u64)size - ((u64)page_nr << PAGE_SHIFT);
> =C2=A0	if (last_byte > PAGE_SIZE)
> =C2=A0		last_byte =3D PAGE_SIZE;
> =C2=A0	return last_byte;
> @@ -116,9 +120,13 @@ static bool nilfs_check_folio(struct folio
> *folio, char *kaddr)
> =C2=A0	size_t limit =3D folio_size(folio);
> =C2=A0	struct nilfs_dir_entry *p;
> =C2=A0	char *error;
> +	loff_t i_size =3D i_size_read(dir);
> =C2=A0
> -	if (dir->i_size < folio_pos(folio) + limit) {
> -		limit =3D dir->i_size - folio_pos(folio);
> +	if (i_size < folio_pos(folio) + limit) {
> +		if (i_size <=3D folio_pos(folio))
> +			limit =3D 0;
> +		else
> +			limit =3D i_size - folio_pos(folio);
> =C2=A0		if (limit & (chunk_size - 1))
> =C2=A0			goto Ebadsize;
> =C2=A0		if (!limit)
> @@ -169,16 +177,14 @@ static bool nilfs_check_folio(struct folio
> *folio, char *kaddr)
> =C2=A0	error =3D "disallowed inode number";
> =C2=A0bad_entry:
> =C2=A0	nilfs_error(sb,
> -		=C2=A0=C2=A0=C2=A0 "bad entry in directory #%llu: %s - offset=3D%lu,
> inode=3D%llu, rec_len=3D%zd, name_len=3D%d",
> -		=C2=A0=C2=A0=C2=A0 dir->i_ino, error, (folio->index << PAGE_SHIFT)
> + offs,
> +		=C2=A0=C2=A0=C2=A0 "bad entry in directory #%llu: %s - offset=3D%lld,
> inode=3D%llu, rec_len=3D%zd, name_len=3D%d",
> +		=C2=A0=C2=A0=C2=A0 dir->i_ino, error, folio_pos(folio) +
> (loff_t)offs,
> =C2=A0		=C2=A0=C2=A0=C2=A0 le64_to_cpu(p->inode), rec_len, p->name_len);
> =C2=A0	goto fail;
> =C2=A0Eend:
> -	p =3D (struct nilfs_dir_entry *)(kaddr + offs);
> =C2=A0	nilfs_error(sb,
> -		=C2=A0=C2=A0=C2=A0 "entry in directory #%llu spans the page
> boundary offset=3D%lu, inode=3D%llu",
> -		=C2=A0=C2=A0=C2=A0 dir->i_ino, (folio->index << PAGE_SHIFT) + offs,
> -		=C2=A0=C2=A0=C2=A0 le64_to_cpu(p->inode));
> +		=C2=A0=C2=A0=C2=A0 "entry in directory #%llu spans the page
> boundary offset=3D%lld",
> +		=C2=A0=C2=A0=C2=A0 dir->i_ino, folio_pos(folio) + (loff_t)offs);
> =C2=A0fail:
> =C2=A0	return false;
> =C2=A0}
> @@ -256,18 +262,22 @@ static int nilfs_readdir(struct file *file,
> struct dir_context *ctx)
> =C2=A0	unsigned long n =3D pos >> PAGE_SHIFT;
> =C2=A0	unsigned long npages =3D dir_pages(inode);
> =C2=A0
> -	if (pos > inode->i_size - NILFS_DIR_REC_LEN(1))
> +	if (pos > i_size_read(inode) - NILFS_DIR_REC_LEN(1))
> =C2=A0		return 0;
> =C2=A0
> =C2=A0	for ( ; n < npages; n++, offset =3D 0) {
> =C2=A0		char *kaddr, *limit;
> =C2=A0		struct nilfs_dir_entry *de;
> =C2=A0		struct folio *folio;
> +		unsigned int last_byte;
> =C2=A0
> =C2=A0		kaddr =3D nilfs_get_folio(inode, n, &folio);
> =C2=A0		if (IS_ERR(kaddr)) {
> =C2=A0			nilfs_error(sb, "bad page in #%llu", inode-
> >i_ino);
> -			ctx->pos +=3D PAGE_SIZE - offset;
> +			if (n + 1 < npages)
> +				ctx->pos =3D ((loff_t)n + 1) <<
> PAGE_SHIFT;
> +			else
> +				ctx->pos =3D i_size_read(inode);

This gives the same position as the old "ctx->pos +=3D PAGE_SIZE -
offset". ctx->pos cannot wrap here: pos is not greater than i_size,
and i_size is not greater than s_maxbytes, especially with your check
in nilfs_read_inode_common(). So, this hunk is a cleanup. I would drop
it or say so in the commit message.

> =C2=A0			return -EIO;
> =C2=A0		}
> =C2=A0		/*
> @@ -289,8 +299,12 @@ static int nilfs_readdir(struct file *file,
> struct dir_context *ctx)
> =C2=A0			ctx->pos =3D ((loff_t)n << PAGE_SHIFT) +
> offset;
> =C2=A0		}
> =C2=A0		de =3D (struct nilfs_dir_entry *)(kaddr + offset);
> -		limit =3D kaddr + nilfs_last_byte(inode, n) -
> -			NILFS_DIR_REC_LEN(1);
> +		last_byte =3D nilfs_last_byte(inode, n);
> +		if (last_byte < NILFS_DIR_REC_LEN(1)) {
> +			folio_release_kmap(folio, kaddr);
> +			continue;
> +		}
> +		limit =3D kaddr + last_byte - NILFS_DIR_REC_LEN(1);
> =C2=A0		for ( ; (char *)de <=3D limit; de =3D
> nilfs_next_entry(de)) {
> =C2=A0			if (de->rec_len =3D=3D 0) {
> =C2=A0				nilfs_error(sb, "zero-length
> directory entry");
> @@ -345,22 +359,27 @@ struct nilfs_dir_entry *nilfs_find_entry(struct
> inode *dir,
> =C2=A0	n =3D start;
> =C2=A0	do {
> =C2=A0		char *kaddr =3D nilfs_get_folio(dir, n, foliop);
> +		char *limit;
> +		unsigned int last_byte;
> =C2=A0
> =C2=A0		if (IS_ERR(kaddr))
> =C2=A0			return ERR_CAST(kaddr);
> =C2=A0
> =C2=A0		de =3D (struct nilfs_dir_entry *)kaddr;
> -		kaddr +=3D nilfs_last_byte(dir, n) - reclen;
> -		while ((char *)de <=3D kaddr) {
> -			if (de->rec_len =3D=3D 0) {
> -				nilfs_error(dir->i_sb,
> -					=C2=A0=C2=A0=C2=A0 "zero-length directory
> entry");
> -				folio_release_kmap(*foliop, kaddr);
> -				goto out;
> +		last_byte =3D nilfs_last_byte(dir, n);
> +		if (last_byte >=3D reclen) {
> +			limit =3D kaddr + last_byte - reclen;
> +			while ((char *)de <=3D limit) {
> +				if (de->rec_len =3D=3D 0) {
> +					nilfs_error(dir->i_sb,
> +						=C2=A0=C2=A0=C2=A0 "zero-length
> directory entry");
> +					folio_release_kmap(*foliop,
> kaddr);
> +					goto out;
> +				}
> +				if (nilfs_match(namelen, name, de))
> +					goto found;
> +				de =3D nilfs_next_entry(de);

This fixes a real race, and I think the commit message should
explain it. nilfs_get_parent() calls nilfs_find_entry() without the
inode lock of the directory, while nilfs_rmdir() sets i_size of the
same directory to zero. Then nilfs_last_byte() returns zero, the old
code moved kaddr before the start of the page, and
folio_release_kmap() got a wrong address. On a 32-bit kernel with
HIGHMEM, this unmaps a wrong kmap slot. Together with i_size_write()
in nilfs_rmdir(), your change fixes it.

> =C2=A0			}
> -			if (nilfs_match(namelen, name, de))
> -				goto found;
> -			de =3D nilfs_next_entry(de);
> =C2=A0		}
> =C2=A0		folio_release_kmap(*foliop, kaddr);
> =C2=A0
> @@ -647,15 +666,22 @@ int nilfs_empty_dir(struct inode *inode)
> =C2=A0
> =C2=A0	for (i =3D 0; i < npages; i++) {
> =C2=A0		struct nilfs_dir_entry *de;
> +		char *limit;
> +		unsigned int last_byte;
> =C2=A0
> =C2=A0		kaddr =3D nilfs_get_folio(inode, i, &folio);
> =C2=A0		if (IS_ERR(kaddr))
> =C2=A0			return 0;
> =C2=A0
> =C2=A0		de =3D (struct nilfs_dir_entry *)kaddr;
> -		kaddr +=3D nilfs_last_byte(inode, i) -
> NILFS_DIR_REC_LEN(1);
> +		last_byte =3D nilfs_last_byte(inode, i);
> +		if (last_byte < NILFS_DIR_REC_LEN(1)) {
> +			folio_release_kmap(folio, kaddr);
> +			continue;
> +		}
> +		limit =3D kaddr + last_byte - NILFS_DIR_REC_LEN(1);
> =C2=A0
> -		while ((char *)de <=3D kaddr) {
> +		while ((char *)de <=3D limit) {
> =C2=A0			if (de->rec_len =3D=3D 0) {
> =C2=A0				nilfs_error(inode->i_sb,
> =C2=A0					=C2=A0=C2=A0=C2=A0 "zero-length directory
> entry (kaddr=3D%p, de=3D%p)",
> diff --git a/fs/nilfs2/inode.c b/fs/nilfs2/inode.c
> index 2fc3adac4955..2c9dd4503485 100644
> --- a/fs/nilfs2/inode.c
> +++ b/fs/nilfs2/inode.c
> @@ -395,6 +395,9 @@ int nilfs_read_inode_common(struct inode *inode,
> =C2=A0	i_gid_write(inode, le32_to_cpu(raw_inode->i_gid));
> =C2=A0	set_nlink(inode, le16_to_cpu(raw_inode->i_links_count));
> =C2=A0	inode->i_size =3D le64_to_cpu(raw_inode->i_size);
> +	if (S_ISDIR(inode->i_mode) &&
> +	=C2=A0=C2=A0=C2=A0 (inode->i_size < 0 || inode->i_size > inode->i_sb-
> >s_maxbytes))
> +		return -EIO;

The s_maxbytes is set in init_nilfs() before any inode is read,
and i_mode is already set here, so the check is safe. A message, for
example with nilfs_warn(), would help to understand why the inode
cannot be read, but this is up to you.

> =C2=A0	if (nilfs->ns_feature_compat_ro &
> NILFS_FEATURE_COMPAT_RO_ATIME)
> =C2=A0		inode_set_atime(inode, le64_to_cpu(raw_inode-
> >i_atime),
> =C2=A0				le32_to_cpu(raw_inode-
> >i_atime_nsec));
> diff --git a/fs/nilfs2/namei.c b/fs/nilfs2/namei.c
> index 4a65f37533c9..5190111f7a85 100644
> --- a/fs/nilfs2/namei.c
> +++ b/fs/nilfs2/namei.c
> @@ -349,7 +349,7 @@ static int nilfs_rmdir(struct inode *dir, struct
> dentry *dentry)
> =C2=A0
> =C2=A0		err =3D nilfs_do_unlink(dir, dentry);
> =C2=A0		if (!err) {
> -			inode->i_size =3D 0;
> +			i_size_write(inode, 0);
> =C2=A0			clear_nlink(inode);
> =C2=A0			nilfs_mark_inode_dirty(inode);
> =C2=A0			drop_nlink(dir);

I tested the series in a KASAN/lockdep VM (x86_64) on top of
204d9a62039b. nilfs2 with 1 KiB and 4 KiB blocks:

- A directory with 3000 entries (47 pages): readdir, getdents() with a
  512-byte buffer and a seek back to the middle of the directory,
  lookups, rmdir of a non-empty and of an empty directory, and growth
  of a new directory. Everything works as before.
- open_by_handle_at() on directory handles after drop_caches, in
  parallel with mkdir/rmdir of these directories, for 30 seconds. It
  runs nilfs_get_parent() -> nilfs_find_entry() against nilfs_rmdir().
  No warnings.
- xfstests -g quick on nilfs2 shows no new failures.

I also built the series for i386 with HIGHMEM4G: vmlinux and the
modules build, no module needs a libgcc 64-bit division for
DIV_ROUND_UP_POW2(), and W=3D1 builds of fs/nilfs2, fs/ext2, fs/ufs,
fs/minix and fs/qnx6 have no warnings.

Tested-by: Viacheslav Dubeyko <slava@dubeyko.com>

Thanks,
Slava.
