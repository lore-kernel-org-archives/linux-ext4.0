Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796642945;
	b=5hYw+BxpoPZjdR+gTnaEkorMs2uWdJ+hC/K7NnRcoSs7Z608oU5JyQm7l4o2DzN2Mtan
	 V0yCjyeppo9qZL+OP2mQLuUBK/tU1RmFUiSzLVoF6upabdZzjyupOBiL9wQxNa6OyYdbx
	 X1MMyx/EihyFPxnlyotT5CX2/Ig7IvszqsH5zl9uRPzjluSVJLIYq2Q5DPiyjZyhHWNWM
	 gPXFExCVjKFEnHJLIfQ69OVbnbcxs4Dz+MNFbF+7SWxC+2PvyNA2RGP017tImH9kWg3YB
	 8dS17OM/BZNDHVM+MGxjrLZNq+CYw8jgetqiN+8HjkZldqV84fHaRr6FwljT3GFwH0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=yupek7tPe4pQz5S6Uf81bHsR52zzqg3olekbnLlM0+c=;
	b=UhbTN3xhCwuElnrg9N0MQmu1tbXvekmB89X0dAyQ48ywHwWhcJOJnMbjddg6PEebKiKy
	 I9lE0Mlh2AgL1H/poTz4iXmvz38EbSNtwqalDBFgiSzYGo7qvedKhCmFQvuggp0dq3ozL
	 Wlp+TKeZ4ti1ntffmOpMuM8idls5NR/8XdhuypqRq+18b8vzi31tgYmSsyZkLKslywfxt
	 D3kmqc21+xJovmkc86v8IrQqdjLAyJ4hcHC9fEAlcYrhyEkvGpxaKdPoEjIIGhE+X8zjW
	 Wjx/bZRgCIbOuER32Z/JezgqdBBTHvWgVPT/j1bqRob47y/CbUP12ZfXVVzjYW3jAmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=SvLfISpo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A20D606A31F
	for <linux-ext4@vger.kernel.org>; Mon,  7 Dec 2026 11:29:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A20D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=SvLfISpo
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c516a192844so429159566b.1
        for <linux-ext4@vger.kernel.org>; Mon, 07 Dec 2026 03:29:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796642944; cv=none;
        d=google.com; s=arc-20260327;
        b=kRo+W7+YtoJgmxLkxdNeM5VWVzXTxpdvZBfHWwcySup7qiy12YnCFyLw3itJd/jsID
         tiHkYDqUHqzuZ2NhuN+ISTuEgueZwzD6oymY7n1QAqz6jkrEf5mpvAA4GLeipaZjtH2L
         T4B5Q4v6lWT1CC5r/FmSCzVdF/MW/tepJmRH51HiOqDhqWgUq+HaBOlE44MJrxdF73Lz
         pwgp6WbGdd+kyRBsQHaFnaNDcMsjb2J6PXK5nKtiK9cgqxDmUokj0TaVarqsxd/e1miT
         JqqD31Zycldfm53/bXZZgVz8sXKdAcNlZcNHfbX/FaTf5+3MEc1hssX3s8ftMDa6z3hq
         /Dkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yupek7tPe4pQz5S6Uf81bHsR52zzqg3olekbnLlM0+c=;
        fh=xBw+xI1W0sqn8Te1aJKtlv6MH2BlJgMUqhOQaX+flAU=;
        b=c9+r9eM4NK0KyCDLbPjORb9/9ha3ucH3lbZ24p4CrDkw+Ow/mkEAtjVPPkWWCOsoMK
         XbuYMSm7I+k9Hsao8WPThQSVX3C9GLelDp1bhpV/akAaqkzO8ln8kgA2XN6L3pPu27D+
         gGKLCop99wwnRfzntqwDqhIJgJGYm5hydebAGIKH7cd6JRXIQLeR2TBcwXNwZKMZ6MpS
         4SIrCQscLN1N/XoDZDiDkjg9w8euVjsMBgFKAGrCWp83aWYdEyWt8L/es/nvyh/qEVMt
         PMKyFU9Mu9QWsALrxbu9Y1jmFxFA4QW8KLVq8e7liIB15884Ya/q5+gTkjwRAuvufoeL
         rIrw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796642944; x=1797247744; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yupek7tPe4pQz5S6Uf81bHsR52zzqg3olekbnLlM0+c=;
        b=SvLfISpoXXXDqRLVKWUeeCDoM+MvxqXh4WbzvUvDm7Fp1LmogRE1F5zwixpaWv8BIK
         0MzXpZFY57ee3RWv82how4z6h1rXH3CRiSArp80qkOwArh8+c+njwtLsG42zRr4amykL
         F90t8+YghIIeHG1wJs217KUjrL22W6tKrjiPY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796642944; x=1797247744;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yupek7tPe4pQz5S6Uf81bHsR52zzqg3olekbnLlM0+c=;
        b=jkOgixXbZMXUqORYUxzU63Zqg0/+MxHksqrDjZVmZwIqlyw4xwWmkGUGphhrH82MbL
         pT+myX19AeFT5mEr7nIZvPmsdpiM53Nzj/ySkdpGV/XRvZO1pcUtOMhPGocT0wv7D1r+
         GLBCLSXn6yucZIR9rAtXT8uKVenowHVYxfpMNDtH9ttdX+W47OXEcr8J6slxuso6eYI7
         yYJpUyTflwapu0Kcc4a96nELoR6vz7yT0rPQlGSuHNCxJqDmMuavIQKkGiJyYhf4tUSx
         YMfLAvj3zsMtQt6NilZRvTONz7SktD7DSIS0kThJolThVVgyx6y0vdyZd8Dts5YGA7fK
         d08g==
X-Gm-Message-State: APuU4Z/wh5FVEWTEh3CeCyaFKiYEg73eCdXzrZmdFuUwblPOpOz1Hmqf
	MdcYZMn6j6z6ylEsfjdkrSu2jvW31PJwtMztbvtqwylR9hGoGDknr+fxL6Rvr+8qcTYBkaOtINf
	z9/eUhjULTxF8gfoeAIUyP01OKIFJqYtFLldRX8ebvg==
X-Gm-Gg: AZFdTZd0j/6HntqoYvEs9ddIJqIzzlPqQry2YZUv5430mLertd+afLVQaquhsTPncfw
	0aewVHam15iQNJJdfgU1apNYZG1ui7FEaj6Y2Kq1c9Fhr3VqupolDmysEvtThh75uV3N8TkSY9/
	qDZWqfKzQbKepkbH8wzNh2aSbTrckwm19veEDL43FsdqFYTcdPdq1V+O+x2q7IbMjicJRjgCdLi
	mD5gLS4eUl/mtcwUPjmV6EedZmBYwBTo0gPRLp/gF9M/Jp4FGL74tHGaSysU+IP9ZEZHOefBrtD
	Y1RUjUXyskYrrCw9wd5jQOFBS+aFXj3ePeR54NxRe6pQAZGEEiW3vsnRNh2KJAVtepHdt1aVrCK
	PHehUqt1zlY0wozxf1pjw+qdnMPYafHho9VlihChXCXsCdN/n1/4vFJd+tpb/0/OgkK8Sa4J8i1
	a4ME6XgdSLK6AXwIuvjk/YAbtri0x1hT3tpNk11WpxVeU4uHXPMINTQmw=
X-Received: by 2002:a17:907:961e:b0:c55:7046:e095 with SMTP id
 a640c23a62f3a-c557046e1f0mr5790366b.2.1796642943771; Mon, 07 Dec 2026
 03:29:03 -0800 (PST)
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ext4-xattr-cache-cmp.20261206@iiitd.ac.in> <20261206183029.1771074-1-piyus@iiitd.ac.in>
 <sashiko-outbox-252735@kernel.org>
In-Reply-To: <sashiko-outbox-252735@kernel.org>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Mon, 7 Dec 2026 16:58:52 +0530
X-Gm-Features: Aa3M54rJR4SrrKgzDSH8IJsWOAVGm2yYa11mU95WYuEN0scZw7BUQpAsSSSIAxo
Message-ID: <CADq=QSwKcxJVrMx5u+hyxDjmuCPVVnLsrg05zu4y7QCjK2gYeA@mail.gmail.com>
Subject: Re: [PATCH] ext4: check a cached xattr block before comparing it for sharing
To: sashiko-reviews@lists.linux.dev
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu, 
	Kapil Vaswani <kapil@presceralabs.ai>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Just submitted another patch:
https://lore.kernel.org/all/20261207112652.2350490-1-piyus@iiitd.ac.in/

On Mon, Dec 7, 2026 at 12:24=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] ext4: newly created xattr blocks omit set_buffer_verified()
> - [Low] ext4: ext4_xattr_block_cache_find() leaves corrupted mbcache
>   entry reusable
> --
>
> commit 44ff28bde766507eb1da04ff97f99ee77e0ca471
> Author: Piyus Kedia <piyus@iiitd.ac.in>
>
> ext4: check a cached xattr block before comparing it for sharing
>
> This commit validates candidate xattr blocks returned from the mbcache
> with ext4_xattr_check_block() before ext4_xattr_cmp() inspects their
> contents, returning the validation error on failure.
>
> > diff --git a/fs/ext4/xattr.c b/fs/ext4/xattr.c
> > index 277731c424a09..cd90595acb997 100644
> > --- a/fs/ext4/xattr.c
> > +++ b/fs/ext4/xattr.c
>
> [ ... ]
>
> > @@ -3196,7 +3197,20 @@ ext4_xattr_block_cache_find(struct inode *inode,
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
>
> [Severity: Low]
> Will freshly created xattr blocks hit the buffer_verified() fast path
> here?
>
> When ext4_xattr_block_set() writes a new xattr block, it calls
> ext4_xattr_block_csum_set() and set_buffer_uptodate(new_bh) before
> inserting it into ea_block_cache, without calling set_buffer_verified().
>
> The first ext4_xattr_block_cache_find() lookup therefore takes
> lock_buffer(bh), recomputes the block checksum under metadata_csum, and
> rescans all entries.
>
> Calling set_buffer_verified(new_bh) alongside set_buffer_uptodate(new_bh)
> in ext4_xattr_block_set(), as ext4_ext_grow_indepth() does, would keep
> newly written resident blocks on the fast path.
>
> > +             if (error) {
> > +                     brelse(bh);
> > +                     mb_cache_entry_put(ea_block_cache, ce);
> > +                     return ERR_PTR(error);
> > +             }
>
> [Severity: Low]
> Should this clear MBE_REUSABLE_B on ce->e_flags before returning the
> error?
>
> On a filesystem mounted with errors=3Dcontinue, leaving MBE_REUSABLE_B se=
t
> keeps the corrupted entry reusable in ea_block_cache.  Even unlinking the
> inode that owns the corrupted block does not remove ce, because
> ext4_xattr_delete_inode() also fails ext4_xattr_check_block() first.
>
> Every later setxattr() on unrelated healthy inodes with the same h_hash
> will then hit this entry first in mb_cache_entry_find_first() and fail
> with -EFSCORRUPTED or -EFSBADCRC until memory pressure evicts ce or the
> filesystem is unmounted.
>
> Calling clear_bit(MBE_REUSABLE_B, &ce->e_flags) before
> mb_cache_entry_put(), as ext4_xattr_block_set() does, would let later
> lookups skip the corrupted entry.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206183029.17=
71074-1-piyus@iiitd.ac.in?part=3D1
