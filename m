Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798796602;
	b=1gk6KRfNlcFqKsbs++SNITTMWULqEVlVSPlSfkjDsxEW5p+OIH6cWOnpv+2RdWaH3CeS
	 8c6orNKWyutgy/GwA2Q0x/vwCACnrZNkNzvi0C3Iqn1DkJJ5LGbIyIFOBoXDU8awdKGNY
	 L7BDygqSZM+dRJJiFUm0snIeWFE++Ew6jCBHgqY3KZotPdGq1R5ishnomB46aFlDvo9qN
	 LbtwxCZ/1cqOMKrFTEPJbYq2z/q6NUzEP/uf+hqa2mpnQ8osHYpX96nhu2eJ+IKsY826/
	 MBOmA0jzUKLQRe6mGnb9fIrPP60lu2US0ge/gdKu0Oj2JBCvG9Zs5l3hXjShcxa4boA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798796602;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0EgCCAAxdutupn8Hs/olzN4lseZZwcSuANrTmyuLJag=;
	b=nxF9yDkjE7zu4vAuA4O/fCInJJrCIfhNDTW6MQU5ICmCV1oluEL4Wa3m4M78SXlBfT00
	 pnXoHEpIPrxppNDSRDPihwLw7ddb4SfaTJJJl5FKAJfoHaXDxcLnNBtvG6NbkaapYCM7W
	 BkS4SGfaaXCRWfn2gMENq+7buYJNOiCUybP2/CfujumPSP/CnrHNcqAYik3Tq3W7mSFWJ
	 Scp9g+RVnynoVGe3BFKKqD70krKKiqi+F8sxNzzAqUa+NP3vDRWf1j5+2izVgGld34HJP
	 d6+aI/AHS0w8dfAKhDsSmT6ejpCy4tZemRL4VfxKJgI71SGEW1fF809w2TlGkdSHUVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dwLXF44H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 984FB606A31F
	for <linux-ext4@vger.kernel.org>; Fri,  1 Jan 2027 09:43:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dwLXF44H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BBDB1F000C4;
	Fri,  1 Jan 2027 09:43:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798796602;
	bh=0EgCCAAxdutupn8Hs/olzN4lseZZwcSuANrTmyuLJag=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dwLXF44HtPbEctAp5Uht079UlqlI3XbGwQVyIRfFvW9oI+1h/b1My3KpKuiaMA0PC
	 I6wmAG0dIXZ/VjDQpLUiRYn2kJqfzQtncufQ9suAOUk/OFfdCa93Nj6+ue1m2QALz+
	 qmQBV/rP7zGCL4dhLghRZiEAC4CTYb9y7A1wuPRqprErz6xgJCjQZWNbAXi++dQBL8
	 Kol+aeJMf5smcNtEVEn+WgwSaI8nQjkFKtXjTSBuPoCYAy/jhpBo6DrxBLc1Cgd8iF
	 i7e4wOdk6PDdU+rCuAhfbXjj58Kc+jTrfkC00B0cXCuCdFM57vkdQr0jdMR44iMKsz
	 psBvuh6uBjMNg==
Message-ID: <sashiko-outbox-294642@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: Fix missing set of trimmed flag in jbd2 discard
 path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jinke Han" <jinkehan@didiglobal.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20270101092836.GA28901@didi-ThinkCentre-M920t-N000>
References: <20270101092836.GA28901@didi-ThinkCentre-M920t-N000>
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
Date: Fri, 01 Jan 2027 09:43:21 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ext4: ext4_try_to_trim_range() sets WAS_TRIMMED over PA or
  transient blocks
- [Medium] ext4: stale trim_from_head across group-lock drops clobbers
  CLEAR_TRIMMED
--

commit 44790f2639206d83aea8694a0a986d1d494c93a5
Author: Jinke Han <jinkehan@didiglobal.com>

ext4: Fix missing set of trimmed flag in jbd2 discard path

This commit changes ext4_try_to_trim_range() to track whether trimming
starts at bb_first_free rather than cluster 0, so that
EXT4_GROUP_INFO_WAS_TRIMMED_BIT can be set during partial-range discards
such as the jbd2 discard path.

> diff --git a/fs/ext4/mballoc.c b/fs/ext4/mballoc.c
> index 81a4f45906d33..88d6933289536 100644
> --- a/fs/ext4/mballoc.c
> +++ b/fs/ext4/mballoc.c

[ ... ]

> @@ -6941,10 +6942,11 @@ __releases(ext4_group_lock_ptr(sb, e4b->bd_group))
> =20
>  	last =3D ext4_last_grp_cluster(sb, e4b->bd_group);
>  	bitmap =3D e4b->bd_bitmap;
> -	if (start =3D=3D 0 && max >=3D last)
> -		set_trimmed =3D true;
> -	origin_start =3D start;
>  	start =3D max(e4b->bd_info->bb_first_free, start);
> +	if (start =3D=3D e4b->bd_info->bb_first_free)
> +		trim_from_head =3D true;
> +	if (trim_from_head && max >=3D last)
> +		set_trimmed =3D true;

[Severity: Medium]
Can setting trim_from_head from bb_first_free falsely set
EXT4_GROUP_INFO_WAS_TRIMMED_BIT while untrimmed preallocated blocks sit
below bb_first_free?

bb_first_free reflects in-core preallocations marked via mb_mark_used(),
not just on-disk allocations.  On a -o discard mount, a preallocation
covering untrimmed clusters [10..99] advances bb_first_free to 100, so
freeing [100..last] lets ext4_discard_work() set the trimmed flag.

When ext4_mb_release_inode_pa() or ext4_mb_release_group_pa() later
returns unused clusters via mb_free_blocks(), it does not call
EXT4_MB_GRP_CLEAR_TRIMMED().  Subsequent fstrim runs in
ext4_trim_all_free() then skip the group and leave those blocks untrimmed.

[ ... ]

> @@ -6954,7 +6956,7 @@ __releases(ext4_group_lock_ptr(sb, e4b->bd_group))
>  			break;
> =20
>  		next =3D mb_find_next_bit(bitmap, last + 1, start);
> -		if (origin_start =3D=3D 0 && next >=3D last)
> +		if (trim_from_head && next >=3D last)
>  			set_trimmed =3D true;

[Severity: Medium]
Is trim_from_head stale after ext4_try_to_trim_range() drops the group
lock, allowing EXT4_MB_GRP_SET_TRIMMED() to clobber a concurrent
EXT4_MB_GRP_CLEAR_TRIMMED()?

Both ext4_trim_extent() and cond_resched() inside the loop release and
reacquire ext4_lock_group().  While unlocked, another CPU can free blocks
below the cached bb_first_free:

CPU0                                CPU1
ext4_try_to_trim_range()
  /* bb_first_free =3D=3D 100 */
  trim_from_head =3D true
  ext4_trim_extent()
    ext4_unlock_group()
                                    ext4_free_data_in_buddy()
                                      ext4_lock_group()
                                      mb_free_blocks(..., 50, 50)
                                        /* bb_first_free =3D 50 */
                                      EXT4_MB_GRP_CLEAR_TRIMMED()
                                      ext4_unlock_group()
    ext4_lock_group()
  /* next iteration: next >=3D last */
  if (trim_from_head && next >=3D last)
    set_trimmed =3D true
  EXT4_MB_GRP_SET_TRIMMED()  <-- clobbers cleared flag

On reacquiring the lock, ext4_try_to_trim_range() never checks whether
bb_first_free decreased.  The loop exit unconditionally sets
EXT4_GROUP_INFO_WAS_TRIMMED_BIT, so subsequent fstrim runs skip the newly
freed clusters [50..99].

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101092836.GA28=
901@didi-ThinkCentre-M920t-N000?part=3D1
