Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798802760;
	b=mLx8cgPu3eoz1F7I/vG/IDbI0y3VuTfYPKD60lpPt9Va6UUS1TH7R1U6Em+J19UT7R7G
	 T6SZEV43dn9cNIiZ3f8e8zrd81/y8Ze+30c9FWmVxPtDNTR5JmC/R6sVYtUmxvuUt+qXj
	 +7X3W7/RXcp+QGXRA3wf58tgKYxZpf0FPUes6INaGvGVUcka5AN/PHinQ+wnlBvdVNTW+
	 uClCuL2j2j2UbgkNdfYDPPekhEr97hQkPA7N55mtzMoyIklYXq/ovjQLj0KBAYxyhj5FX
	 uszElNl6JSNmQ0uZqLn+ofW1SffOFd0II0Io6qWO7QCc1FTFsV5gDK22OunO9x98I0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798802760;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=n8cuKjmWQmf12by/EWaG6QnYq1J9DdxSAqt+tN1uiG0=;
	b=Bvki4L4C8emC/KM8xvDD2ErKDmG/MutvSwI5Iixz4oJ5nI76Zud/3TAkJVPXgzfQBq7O
	 SpJe1XhdhvQmdXu1ZCYsTx1VAk9B2rpNNiRaAVvkqGLp6qQh00dNZkprJliVy4a1iwlUr
	 chMKFXU9TPJDT0zcjKT0NptjgKphIyozreWi3t0wy+LqPBAw6Fl05OHZSfgEH3ltoom1h
	 1/jw9ZIJoACB5leW19zflDjcej1ul1FbkkHCgzLB93tGiVboZIgoO+XLMFoxkoO3yvWnW
	 dSpcMlICqlwlH79mmdfW5hB8njogqQULGOJiXLV3LLzIbCdjQf1i+5bDOOP6nPC3btA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=faBApNPO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3564606A31F
	for <linux-ext4@vger.kernel.org>; Fri,  1 Jan 2027 11:26:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=faBApNPO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2080A1F000C4;
	Fri,  1 Jan 2027 11:26:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798802760;
	bh=n8cuKjmWQmf12by/EWaG6QnYq1J9DdxSAqt+tN1uiG0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=faBApNPO+RUNDFz8K0KZDi9/aSKfOLQCvSssBncVRo4mmKQv+Za85UuY31nZEwaj1
	 p7KyghvYZWiWEw7iI7AVlY/0RtPVr9r2iHNJJiJ2THPoaZtzgHaN8c5F2ZxPuVQAaG
	 2lXW4w3hOZqdW++2y4FYrQuAanXED6TqvAPbK5H3T4He5bkd2HI6/RwcEYa02rnyBH
	 Q+mMUPiSzRmmNQuQvtghL5bqCOfVFbM9lHTHIr309na6ZUKiX9k4/SUFl8T2J8T/Zr
	 rTLuDgV5X0I+Ze/Z3GoOhleR/qHvKlsMIRhs58FiXzpHXI6Xd9uaPqXVeLdcUgvdxo
	 lAwLCw4sU7v2g==
Message-ID: <sashiko-outbox-294679@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: Fix missing set of trimmed flag in jbd2 discard
 path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jinke Han" <jinkehan@didiglobal.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20270101105643.GA17779@didi-ThinkCentre-M920t-N000>
References: <20270101105643.GA17779@didi-ThinkCentre-M920t-N000>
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
Date: Fri, 01 Jan 2027 11:25:59 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ext4: stale trim_from_head across lock drops clobbers
  CLEAR_TRIMMED
- [Medium] ext4: ext4_try_to_trim_range() sets WAS_TRIMMED over
  PA/transient blocks
--

commit 4238ca1ba327b0174171f431bbad22229d113da6
Author: Jinke Han <jinkehan@didiglobal.com>

ext4: Fix missing set of trimmed flag in jbd2 discard path

This patch changes ext4_try_to_trim_range() to track whether trimming
started at bb_first_free instead of cluster 0, so that
EXT4_GROUP_INFO_WAS_TRIMMED_BIT can be set when a discard range covers
from bb_first_free through the end of the block group.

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
>  	count =3D 0;
>  	free_count =3D 0;

[Severity: Medium]
Can setting trim_from_head based on bb_first_free mark a group trimmed
while earlier untrimmed clusters are hidden by a preallocation?

mb_mark_used() advances bb_first_free past in-core preallocations, not
just on-disk allocations.  If a preallocation covers untrimmed clusters
[10..99] and moves bb_first_free to 100, ext4_discard_work() trimming
[100..last] sees start =3D=3D bb_first_free and sets the trimmed bit.

When those unused preallocated clusters are later released in
ext4_mb_release_inode_pa() or ext4_mb_release_group_pa(),
mb_free_blocks() frees them without calling EXT4_MB_GRP_CLEAR_TRIMMED().
Subsequent fstrim runs in ext4_trim_all_free() then skip the group.

> @@ -6954,7 +6956,7 @@ __releases(ext4_group_lock_ptr(sb, e4b->bd_group))
>  			break;
> =20
>  		next =3D mb_find_next_bit(bitmap, last + 1, start);
> -		if (origin_start =3D=3D 0 && next >=3D last)
> +		if (trim_from_head && next >=3D last)
>  			set_trimmed =3D true;
> =20
>  		if ((next - start) >=3D minblocks) {

[Severity: Medium]
Does caching trim_from_head across group-lock drops allow
EXT4_MB_GRP_SET_TRIMMED() to clobber a concurrent
EXT4_MB_GRP_CLEAR_TRIMMED()?

Inside the scan loop, ext4_trim_extent() drops ext4_lock_group() around
ext4_issue_discard() (and cond_resched() drops it as well).  Another
CPU can free lower-offset clusters while the lock is dropped:

CPU0                                 CPU1
ext4_try_to_trim_range(start=3D100)
  bb_first_free =3D=3D 100
  trim_from_head =3D true
  ext4_trim_extent()
    ext4_unlock_group()
                                     ext4_free_data_in_buddy([50..99])
                                       ext4_lock_group()
                                       mb_free_blocks()
                                         bb_first_free =3D 50
                                       EXT4_MB_GRP_CLEAR_TRIMMED()
                                       ext4_unlock_group()
    ext4_lock_group()
  next >=3D last -> set_trimmed =3D true
  EXT4_MB_GRP_SET_TRIMMED()          <-- clobbers cleared bit

When CPU0 reacquires the lock, trim_from_head and set_trimmed are not
revalidated against the new bb_first_free.  Clusters [50..99] stay free
and untrimmed while the trimmed bit is set, so subsequent fstrim calls
in ext4_trim_all_free() skip the group.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101105643.GA17=
779@didi-ThinkCentre-M920t-N000?part=3D1
