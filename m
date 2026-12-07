Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618046;
	b=vRxupNaPZwvW0W2EihujYWg3rGRbV45gKHrFOI2p960QB+bNJYJOppKPLbkBu4YE4ZFi
	 bFboKPF/UAOwySCXQtOcu4nxJlNXC28ECZAB1n9Pkc4cWq6QXixuGsOuhLeSi3kv+lr45
	 79f8F0NB+Ojb4gfN7SsJQkGxxPfyEUqdrW8KdegrRwh5CDgk5C6JJP7Zxm5aJLNCKiCjj
	 0pH6JQYD1tdnmr1XnbJOlMvbaUl1L9eSbHIYH9tN0FbDE2KrCs/PPGDGFP9gxI012ZcWI
	 GSsuGOlS1rXHeQgadiaZVHX02AtWqTdgSb8u7aNGmrgbMOLfMIa5lsw8nCZQWUD1d+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=5qzKr05U0HUiMJBtUZfJLupPLl3jJW4pPqKtTxQ3Vpc=;
	b=5IWegrMQyNqVsQyAR4diHeUxOIsAwUMh71s5XfmEuTC3IptDX1IX5uGYGAOZB1TDH3E+
	 oGINJrcYqp7NbV6F9AzK9IjJKpI7nMmy/UXsmua3aVtOHDONpn1pnAmgsmv164JVJjf+W
	 F9UuOidsSSpvrPwyLUK5Wk65Rfh5dNqd4n2ZYmw1/8ILMq4vSPx4oHWEiEJXq1kaawyyH
	 Yu7PrF5lIUyURCSd5q9oDNAEg7r0QeaSYHAzvyZ2okdZSddaO1UDQQIiSYfgBjl7lsKuU
	 eFskNsUKvPLUIqI0NozO9aRZZry9NemKX49oaR0KOZewyLMAghiR5QCaF/KY2Wll+wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rJygboBY;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B548C606A321
	for <linux-ext4@vger.kernel.org>; Mon,  7 Dec 2026 04:34:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B548C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rJygboBY
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f04bea9a93so28183315ad.3
        for <linux-ext4@vger.kernel.org>; Sun, 06 Dec 2026 20:34:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1796618045; x=1797222845; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5qzKr05U0HUiMJBtUZfJLupPLl3jJW4pPqKtTxQ3Vpc=;
        b=rJygboBYjlhjNURxwkgqpCNDsY9X0/2suSaZEFj4ISieklbr6QV9H7cY8Hj6n1Pl0h
         WMwrwKZO566H8giZ3fX9M26AIv7Oy4Ee36+Asz8bNzJzIKu1fiH/xrxs7Hv0sPfRvlW7
         J7wU1FMknznW+o04LbWggCWpWK8ZO3zdv+xthCL+ivEsbVOHox/wuL6GyD858Xmr6+mZ
         FCyF65Uua6o0bWMJpHJ9xlO4/rNwmIWW3BoJiXzOqNP+BBZoKM7IAYHx7lnWebZUZZPl
         7tu/hKDbH+MC4OFB05bRHL0XwuinWrNo63t788dELLF9LGN10VuFI5rh3gM+Lzil6bpd
         AaWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618045; x=1797222845;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5qzKr05U0HUiMJBtUZfJLupPLl3jJW4pPqKtTxQ3Vpc=;
        b=keKiurTj86Lp1NZEnXgg/l72gY6823BMp6jiSVvRZNrUG32+545c9yam6KG70esWWO
         +9D9fz3Xf/+y8b9dT52VrorIW40WsruAgZVzb4p9rHKfcQGEQJh08kOSxEOErQKRqGv4
         jEaYoPvHEtGmzhvALtqcP5RrKln82+j7T58J/7qszbuj1e69SoIsVVLxLLvFZRofYVeK
         T2335USD3lR38qQ71IbL4Y3ddr1e4ekePXeEBG3DMu5uhOYVNhltZCl6XCtZX3CIDvn8
         zly7AI345jmUw2WiWC8FUssuZK/5tVLokVDYplFXs9D1FEnS9WMBXqAL09qbqWZGs8sJ
         LEMg==
X-Forwarded-Encrypted: i=1; AL+hErHDqyLzhgxvPDteNLbX6/tGAuAVI/vb/pTAt0ktfEsKHNvy5zxScj0zDDbG8O2uAyDHwAn+0CBmD3p+@vger.kernel.org
X-Gm-Message-State: AB4q+uEQ6qkmvtgjDgpIN7huC8kZAqJyYMAV7mRFwmXKgk726+G/Ej0b
	7suTrD4t9Qjh/xzFRvo+tO0i4AYNcSUNO8OqFq7aW9f+eGBJxe7OjLbs4BAE0sDSrWU=
X-Gm-Gg: AZFdTZehjOV93wMhTp4u3F5n4akauacorc362hq0daD1vSdy/ebYXjOMYiF8hLblgFB
	YWhZWGieGtGcXG+bcb7E2rTIX1+TE/BsZ50OulN8kSKV6bAZrJZonC/sPUypmcy5ez8cprA3o/+
	Y69W2yaQZz3Lkl/Pz4ksSwoHoolQ9+L2PLsjlUfSSFZl2lGdcQRj0tHDjBoGx4WhSZ+CH4kMtbM
	xR+LwiM9kxZGvThKyPpKuEzWhWHhcvJLqsmJUX624uRdgQPmKoGmzFthBGF6lrGHRojrkOCZhU8
	d2l8122cG/jyuWuwvb96TGIc0XgiuoN2VSN1emmXCwAbG5/AbsgYr8neO2q6Bddr+vZE1eTOopU
	XeNXJi0XNTnFsCwGL5WpiZZflFy79MoM2gjIapjdto++WyD0fPFT210rMvnRmyCKUUUdPDUfDd7
	WELDSiQjHEnyUcDtUzy5/khxusLCLdt31Qn3njf7ZsxZETKQ443L+PbMhgeP+61W75lj8Dt/V1Y
	3dgyPzRSebMPqVcTF6OleMptlJeJTk2tGugJvN5zam1Vy+tJe8JVEzKeHG0Z54Vm3Dyu1+Rrn9E
	/zbRbPQ/1n/NwqFc5AV7eU1YONwt2J8jroDJiOShbM9tXArgi84KBDOM+dj6YT/M6IUmHHZio5+
	MuwL856A=
X-Received: by 2002:a17:902:e80d:b0:2ed:916:2a98 with SMTP id d9443c01a7336-2f1ba1dcd50mr101718135ad.45.1796618044682;
        Sun, 06 Dec 2026 20:34:04 -0800 (PST)
Received: from smtpclient.apple (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c186sm41829305ad.31.2026.12.06.20.34.03
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 06 Dec 2026 20:34:03 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.3\))
Subject: Re: [PATCH] ext4: bound dot and dotdot of dx_root by the dirent tail
From: Andreas Dilger <adilger@dilger.ca>
In-Reply-To: <20261206125921.1326009-1-piyus@iiitd.ac.in>
Date: Sun, 6 Dec 2026 22:33:52 -0600
Cc: Theodore Ts'o <tytso@mit.edu>,
 linux-ext4@vger.kernel.org,
 Baokun Li <libaokun@linux.alibaba.com>,
 Jan Kara <jack@suse.cz>,
 Ojaswin Mujoo <ojaswin@linux.ibm.com>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Zhang Yi <yi.zhang@huawei.com>,
 "Darrick J . Wong" <djwong@kernel.org>,
 linux-kernel@vger.kernel.org,
 Kapil Vaswani <kapil@presceralabs.ai>
Content-Transfer-Encoding: quoted-printable
Message-Id: <4F02173F-EEF2-4A74-9558-1649AC421C56@dilger.ca>
References: <ext4-dx-root-dotdot.20261206@iiitd.ac.in>
 <20261206125921.1326009-1-piyus@iiitd.ac.in>
To: Piyus Kedia <piyus@iiitd.ac.in>
X-Mailer: Apple Mail (2.3864.700.51.1.3)

On Dec 6, 2026, at 06:59, Piyus Kedia <piyus@iiitd.ac.in> wrote:
>=20
> make_indexed_dir() moves out of block 0 everything between the end of
> the '..' entry, which it takes at its fixed offset, and the start of
> the dirent tail:
>=20
> fde =3D &root->dotdot;
> de =3D (struct ext4_dir_entry_2 *)((char *)fde +
> ext4_rec_len_from_disk(fde->rec_len, blocksize));
> len =3D ((char *) root) + (blocksize - csum_size) - (char *) de;
> ...
> memcpy(data2, de, len);
> memset(de, 0, len); /* wipe old data */
>=20
> ext4_check_dx_root() only rejects a '..' that reaches the end of the
> block.  With metadata_csum the entries end csum_size (12) bytes
> earlier, so a '..' that ends inside the tail passes, and len, an
> unsigned int, wraps: '..'.rec_len 1004 in a 1 KiB block gives
> 0xfffffffc.  The walk that runs just before, ext4_find_dest_de() from
> add_dirent_to_buf(), checks each entry against the tail, but it steps
> from '.' by '.'.rec_len, which ext4_check_dx_root() also bounds only =
by
> the block end, and a '.' of rec_len 24 steps over '..'.  A crafted
> image with such a block 0, and a create whose name does not fit:
>=20
>  BUG: KASAN: slab-out-of-bounds in make_indexed_dir =
(fs/ext4/namei.c:2114)
>  Read of size 4294967292 at addr ffff888045ea03f8 by task =
syz-executor/9604
>   __asan_memcpy (mm/kasan/shadow.c:105)
>   make_indexed_dir (fs/ext4/namei.c:2114)
>   __ext4_add_entry (fs/ext4/namei.c:2283)
>   ext4_add_nondir (fs/ext4/namei.c:2320 fs/ext4/namei.c:2643)
>   ext4_create (fs/ext4/namei.c:2689)
>=20
> KASAN skips the copy it reports, but reports only once, and the
> memset() is then carried out: it zeroes memory from the directory
> block onwards until the kernel crashes.  Without KASAN the memcpy()
> runs first, for the same length, into the new block's buffer.
>=20
> The bound came with the "invalid rec_len for '..'" check in
> make_indexed_dir(), before there was a dirent tail.  The commit named
> below made len stop at the tail and left the check at the block end;
> commit 50ea741def58 ("ext4: check dot and dotdot of dx_root before
> making dir indexed") moved the check into ext4_check_dx_root() as it
> was.
>=20
> Bound '.' and '..' by the start of the tail when the filesystem has
> metadata_csum, as the walk does; len is then at least 1.  This also
> rejects a '..' that ends exactly at the tail (len 0), which otherwise
> ends in the WARN_ON_ONCE(split =3D=3D 0) in do_split().  A directory =
the
> kernel wrote does not get to make_indexed_dir() with either: its '.' =
is
> 12 bytes long, so the walk checks '..', and a '..' reaching the tail
> would have had room for the new name.
>=20
> We found this with a syzkaller-based fuzzing harness driven by an AI =
tool.
>=20
> Fixes: b0336e8d2108 ("ext4: calculate and verify checksums of =
directory leaf blocks")
> Closes: =
https://lore.kernel.org/r/ext4-dx-root-dotdot.20261206@iiitd.ac.in/
> Cc: stable@vger.kernel.org
> Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>

Reviewed-by: Andreas Dilger <adilger@dilger.ca>

> ---
> Tested on ksmbd-for-next (d70570cf8003), whose fs/ext4 is identical to
> mainline master (9437ee8b6cf6) and to ext4/dev (aceadbccd428), with
> KASAN, the same config before and after.  A 1 KiB-block filesystem
> with metadata_csum, made fresh for every run, a one-block directory
> with '.'.rec_len 24 and the '..'.rec_len below in its block 0, then a
> create that does not fit:
>=20
>  before   '..' 1004: KASAN read of 4294967292 bytes in
>           make_indexed_dir() (:2114) in 6 of 6 boots (the fuzzer's
>           program once); with KASAN's single report the memset()
>           then ran and the kernel panicked (4 of 4); '..' 1000:
>           WARNING in do_split() (1 of 1)
>  after    no report and no warning in 3 boots, each running the
>           fuzzer's program, ours twice and '..' 1000: the create
>           fails with EUCLEAN and "Corrupt dir, invalid rec_len for
>           '..'"
>  control  both rec_lens as written: both kernels index the
>           directory and create the file
>=20
> Before v6.11 the check is in make_indexed_dir() itself (50ea741def58
> moved it into ext4_check_dx_root()); stable trees without that commit
> need the same bound there.
>=20
> fs/ext4/namei.c | 7 +++++++
> 1 file changed, 7 insertions(+)
>=20
> diff --git a/fs/ext4/namei.c b/fs/ext4/namei.c
> index b2753daad49f..5f96e87f49a2 100644
> --- a/fs/ext4/namei.c
> +++ b/fs/ext4/namei.c
> @@ -2017,6 +2017,13 @@ static bool ext4_check_dx_root(struct inode =
*dir, struct dx_root
>  	unsigned int blocksize =3D dir->i_sb->s_blocksize;
>  	char *blockend =3D (char *)root + dir->i_sb->s_blocksize;
>=20
> +	/*
> +	 * make_indexed_dir() moves out what follows '..' up to the =
dirent
> +	 * tail, so '.' and '..' have to end before the tail starts.
> +	 */
> +	if (ext4_has_feature_metadata_csum(dir->i_sb))
> +		blockend -=3D sizeof(struct ext4_dir_entry_tail);
> +
>  	fde =3D &root->dot;
>  	if (unlikely(fde->name_len !=3D 1)) {
>  		error_msg =3D "invalid name_len for '.'";
> --=20
> 2.34.1
>=20


Cheers, Andreas





