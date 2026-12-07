Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796651924;
	b=sIi8kqLYHTcihVbtCytB8yVykhqC5YsYyCtp7iB20l3ZnwA1KC4aevJOVunCEG3FPbHG
	 er8SvDvT77dmgovC1PO/uj88pA+g7kvC6/GkBEs76wyJu83kQVBUmURKBAw5q0r19OEPx
	 1wpNVRJ0rX2p5CJ+7slizJ/3FPBW52/9fWOzFEDsDLsEOk2yj6fRgLJdyR3WxNBZNB+fj
	 1C/U31jJ68flMmi0sdB1vbrZXWj7wj9MZVR63HLtlQ3ow7qsss4N/GbAV4vkOfM6WVmTO
	 yftY446n5ly5LxnxhPJRKJjZqOrWWPyKi3ypu2JfxAY98lyku+27favYGx1FXha8/2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=aOwBWLXG7f9sJnPI4nbMhyLDnpAEDOs8Xjxk1h8VWjU=;
	b=GHabDV2RaUYIxr4ery8b58TQ1mUEDundSp2g5mmfeVrCx4HfqImfcg3Zy3t7owF97QI0
	 HCgoOaxH9Eocr4ShpozNMbrFJo8Q5cyHCXCd8H78kBbNnGX8a94GAQ843syNeEmZ4RPQt
	 UjGK1pFpT54ll3JDVXxzxyYxuUvdcSAA23QmuHotFKRAqd1/WsXgGbCaK9UhZldnW5jvc
	 StdsD/slOG3F1lpxZcsqD8SeLYlY9YSPXEU/3RjtYR7cOQT0JSPNoZO5MF+vJ1NpEccRm
	 mZSgguU4XgjBcE5N+FfdJo9c34OYSwajX1jCM4FPP7kttc/i6ZPhf1qoCHsDxuAsgLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=QnCZCs36;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A215A606A334
	for <linux-ext4@vger.kernel.org>; Mon,  7 Dec 2026 13:58:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A215A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=QnCZCs36
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so4831910a12.1
        for <linux-ext4@vger.kernel.org>; Mon, 07 Dec 2026 05:58:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796651922; cv=none;
        d=google.com; s=arc-20260327;
        b=e5Xj1pIH+NJK2PQ6T5YNfB42zkNxeW8QR8dlmVprPFFSj2c5q2M+8tgeFp6TpFjkjp
         SrIn5ckhUY/vDQE79mecM3gwRkqdjv0j4n4golbhHzkMrxYiNEmRa0VjMbmiLy1Qvyvj
         ubhCTGOC9YySPVX/Y2+EbwjsXQl9TyfAeSQZ0N9jG3M+On/WwOOkRKUcgLigSce2Krw0
         6FIwNc7vnqpd8tIhOz/9WBg9s6h6vBcwnEb/ONf+/YULUZT1Hi6rPL5SCWB1D4YtLSL1
         HaA4r8WqIJ7t25KNQpuMNoLh9tyzXZP6z06KJahPx+mj08NEapj55MWvYhOqnEn5MWD6
         2AoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aOwBWLXG7f9sJnPI4nbMhyLDnpAEDOs8Xjxk1h8VWjU=;
        fh=Si6J7aZSpytN8/EYrRjJiKUNQaMN86j+Ompq0+idjHg=;
        b=Yoi+YM0AyZMP+IYuatqyaII2gdysHUX+am9hvDOk00Xd7lnzU3IIlWnO+KghgVV9or
         W420e+dT8HKQVEQWoCf+G9kd66sp7mBwwC8Gu3/mmszX1XaeINw51/lx+4uBuuqkL5Xq
         G2km+nrXOT0LRIdSV+V1QcLChwlDNdDJW4G3Kf5FdlLDERvsdoOHdvZZKrZp43mL5qG1
         rRfmxOG2TtnV6zBZAiidw5mRwF3sj5sMS4j+1OlzEC+G9o7WJGPV3kiTb6Rptkgq2vjR
         SwgQgpF3u/29RW055eIcGvZ6Cehx6u27hW1e8l5G1oYwKx6HF1bjT9UGigzxa2xTaUg1
         WL5w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796651922; x=1797256722; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aOwBWLXG7f9sJnPI4nbMhyLDnpAEDOs8Xjxk1h8VWjU=;
        b=QnCZCs36RUqffcJadmQYFXbfC7DNGO/9oPgQ8DUE90MksVIdIB5pqWbxy6id7JTaKq
         D+IaRQWqej3zdz52cA3gu/sHStKvMmXFEW2MSj4WTRRuIGXURKk1bOQlJfpO/gLAJBcV
         imoVImK2SQgdknKy3bZQrrAfguh1H3d4UFkTo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651922; x=1797256722;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aOwBWLXG7f9sJnPI4nbMhyLDnpAEDOs8Xjxk1h8VWjU=;
        b=F0IpeNCae+TwOGp9ORfk/rGfH9Nlhc8sidc4DbB26VWyM/TKFCo9j97T2LXvd8Zl/G
         vk9kK6c+p74J5DIjoUVhLgpcyIJNEeAfzw5eM4Q0o/D7DEuqxFoDvUglTpjruV+NjOKK
         R39vzt+yds821X900BWLzJu2853xhFTnqt9FDCFnoFAQxgsawfwcaIlm6n3E/QoNq9iF
         WasEhmxVYs51f0bx2a+rAdhsEK7gzQ+H09XFJzTdOrmB2dOHcUVERXOA0ldHKxKhudnj
         g6UP2Hyg/6Xqz+McFcsy7xEudlgFl2eUhMM3hBx93t+pGg1DtWWX+z4YUDsEn0hS+xuH
         85Nw==
X-Gm-Message-State: AB4q+uHvtCGnlr4k643FjTNRaasb5TaHViqksPE15d3ONJol1EiEy02g
	LiC8H8p/2Rl/YZM5RciTU8/+bNPaVU1oYrcjiOLiP0TqRQ6xkNDb40oM6Jx4N6TDrP5mOoxchBo
	7aiyUHy5WpT5owxZSAPZ2xck4XR6QS6l0OK98hq6nUA==
X-Gm-Gg: AZFdTZczbA0tDGOeLheWBeIPyMtSmMlOQpZps2/06DM/OQ73BE7DFnKISIYEU/IChHi
	U3itA65CqcNkF8DNUgwkKoVUICcFjSrvhNAY2OTxHPyBcY3DR2MG/97di6PLC1Wo7HU35zDEYbK
	VE7/Qyg2CS8Snz9TEKneFES1l1NXF+JMn8sI9/QvdjJ8w+i1Fv0fh7a/D04Kn3Uci6IaHljhhXm
	317DwTahMxA4tpsrTJxXiJVFhgnNwqWJXCmuQOp9ldNKtlK5zKcUvygJngTN91n10ndnh+LNqVH
	EMsBpZh54yE2Hg27vtdk5C6gZR7YhwtM9mbReRYDnUdJvEPTi4FGjepmgWUR6bhyP1AmNXwASel
	H3FTYy5ExsdvHFgEHgiyp/ZgR6al10RhxU04teASINF6HdsaQEpEtzAEGoFNxqqqvq8UA002ETF
	p/2dB06ncNlGyh0TWr/zsdlX8GDfB6ak+R9yZLBeFUixaAIrBqM8Mj2vAoyh2GIKDh/hq3oYCre
	qgN
X-Received: by 2002:a05:6402:1596:b0:6b5:8c7c:d540 with SMTP id
 4fb4d7f45d1cf-6bcc0c63336mr5878182a12.13.1796651922072; Mon, 07 Dec 2026
 05:58:42 -0800 (PST)
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207112652.2350490-1-piyus@iiitd.ac.in> <sashiko-outbox-253946@kernel.org>
In-Reply-To: <sashiko-outbox-253946@kernel.org>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Mon, 7 Dec 2026 19:28:30 +0530
X-Gm-Features: Aa3M54rf2Cr_mP7Fn9HSGClx3riQfWDqkuKNHAwR4tAAIIhMO0SW3AuU3s-LZF0
Message-ID: <CADq=QSytH0KmxhcVYmMK6F1g1rmx1yaRutUvNAeiFHpWEj9Caw@mail.gmail.com>
Subject: Re: [PATCH v2] ext4: check a cached xattr block before comparing it
 for sharing
To: sashiko-reviews@lists.linux.dev
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

We submitted another patch as suggested in the review.

https://lore.kernel.org/all/20261207135714.2574316-1-piyus@iiitd.ac.in/

Thanks,
Piyus

On Mon, Dec 7, 2026 at 5:23=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] ext4: ext4_xattr_block_cache_find() fails setxattr on
>   corrupted cache entry
> --
>
> commit c57e19c1038f7f7c94c5c825cbdd28b2e08986c8
> Author: Piyus Kedia <piyus@iiitd.ac.in>
>
> ext4: check a cached xattr block before comparing it for sharing
>
> This commit validates candidate xattr blocks returned by mbcache with
> ext4_xattr_check_block() before ext4_xattr_cmp() compares them, and marks
> newly written xattr blocks as verified.
>
> > diff --git a/fs/ext4/xattr.c b/fs/ext4/xattr.c
> > index 277731c424a09..5de5fd687c4f0 100644
> > --- a/fs/ext4/xattr.c
> > +++ b/fs/ext4/xattr.c
>
> [ ... ]
>
> > @@ -3196,7 +3198,22 @@ ext4_xattr_block_cache_find(struct inode *inode,
> >                                                (unsigned long)ce->e_val=
ue);
> >                       mb_cache_entry_put(ea_block_cache, ce);
> >                       return bh;
> > -             } else if (ext4_xattr_cmp(header, BHDR(bh)) =3D=3D 0) {
> > +             }
> > +             /*
> > +              * The mbcache entry outlives the buffer: if the buffer w=
as
> > +              * dropped since the block was checked, this is a fresh r=
ead
> > +              * that nothing has checked, and ext4_xattr_cmp() trusts =
the
> > +              * value offsets.
> > +              */
> > +             error =3D ext4_xattr_check_block(inode, bh);
> > +             if (error) {
> > +                     /* Do not offer this block for sharing again. */
> > +                     clear_bit(MBE_REUSABLE_B, &ce->e_flags);
> > +                     brelse(bh);
> > +                     mb_cache_entry_put(ea_block_cache, ce);
> > +                     return ERR_PTR(error);
> > +             }
>
> [Severity: Medium]
> Can returning ERR_PTR(error) here corrupt an unrelated healthy inode
> under errors=3Dcontinue?
>
> On an in-place update of an unshared xattr block, ext4_xattr_block_set()
> modifies and dirties bs->bh before calling ext4_xattr_block_cache_find().
> Returning an error here sends ext4_xattr_block_set() to cleanup: with
> bs->bh already dirty in the live transaction.
>
> With an ea_inode, cleanup: then drops ea_inode's refcount and frees its
> quota while the dirtied bs->bh already records ea_inode->i_ino on disk,
> leaving a dangling ea_inode reference.
>
> When !ext4_emergency_state(inode->i_sb), should this clear MBE_REUSABLE_B=
,
> call brelse(bh), and continue scanning with mb_cache_entry_find_next()
> (matching ext4_xattr_inode_cache_find()) instead of returning
> ERR_PTR(error)?
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207112652.23=
50490-1-piyus@iiitd.ac.in?part=3D1
