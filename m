Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796870195;
	b=tCT0+ckZWL9H6ldwXctRWaVzI4zEGWY8Fvd6wH0aqTpfxL8u9h7/H+ImEysuZ9b0zluc
	 mnPFVxZ7aaHFQn63/yVXHM1V+pX1bVi2EVCkOmuTofas+QLMBJiYVzPhAKHSqfEWVrUoB
	 cLK27jrPBTWxyPNacw0tuwhRC45lC4VfJNaq54EAU3xiB5bKcHAfDf49C86UKYr9nJU3F
	 mny6yQwocrP2vW0pfZyKsFJF+w4+LJQVoO/7gkge3zQSQ6qRlSCkUaBYFi2GWvL0nL2dL
	 g0EQsPrSkegiBgCfuLAJky0HMiEpwsZf4UrN4kr+TD9Zd01GGghz5Vq2r9wolcZkYfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/2uxkDsRWpOy8GppKUdSBrXgExDHOC1GGZKvvTeNuuc=;
	b=WumUln0Q2xeBI6awz+S0TgKTKPK3k7SZqaMVibYzqpCn79n6zghXmm73cwHw066k0RNe
	 SXNgFf+2Y7xOaWGZhT0HahkEAf826XWwNoRmdC/YjoY0yx/wsNGBwYILf5REaiDjTQEPX
	 XfiL/9bxMoWkmgVuHA75ymYqSxAPIsXtvlGHKGVnAu/Co4wIgyboZ0cmcY+UhBfX+SqlX
	 3XMvZlsOpNpaHUQCF/KL6OEn9nkGM/FlHx+BL+8ErwcAHWcoGjFnG1MXcB6Ns8QWHkKep
	 vFdIkPSeJsYtm6eeL2UbWW1zX0E8f1FAJqO+HZwPHlxR6fzElluv03fTIwv2JjbSv3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d3EBUaWV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA806606A31A
	for <linux-ext4@vger.kernel.org>; Thu, 10 Dec 2026 02:36:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA806606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d3EBUaWV
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67da7d18f2fso649222d50.0
        for <linux-ext4@vger.kernel.org>; Wed, 09 Dec 2026 18:36:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796870194; cv=none;
        d=google.com; s=arc-20260327;
        b=hPsQ7xhFmI7ya7r2maM1nnpQp0IsMnWqG0Gz+T2g2EAy5FP6qH/SWmB3N82M+4aQ2l
         qs3rUQBAOAP2xMcKEQHnaVBUn3/sNei9lT/E62z83GR9Q/BAzzNVa/xjcggVaG/UAvPe
         +2sX33rVpz9Upw9J92bf75sx+kssk7KZqWQ4qjhxkLuvl5rNINs2J1ErRBIKkzmGmjJQ
         QXbxeOKf/exEOlJwjIs3XEOmxhG8EwuBF/SfL5L2oMTY6NyeQE8S8gh56yFpmHriduBF
         DZeVEFhCga2+nFSEl1U0Gxdc/jMePNIr/mJQD7aL5a1jEqesXoOxZJI5v8N2rO4Nit7X
         zxBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/2uxkDsRWpOy8GppKUdSBrXgExDHOC1GGZKvvTeNuuc=;
        fh=Mx6o+Vt+FyynjXecgpc52WftQRqAk5UxeGdN2ovcC9U=;
        b=XwUTZ91P6saVTAYmBX4/eP8jJ3cxZFd371mnjucAK0rl0pjiiCO6wMH19gKf7q2277
         xlozeMlzOZFeadCyG1XCso76WHz0qI+pZnGlktU+/MQp3bxYphu7U/ksxNXzYf/+btdO
         S0AR6BEFzLt/gErHu7bemSS8Axigwnbvm0AvrBcCUs5FcBlxQ/4Hkdm6gXz1ljp3MB39
         A5pJIuGFwZ9mYZX49ZvRVgEGzMCMTuDkDl2olhGJP+ZfXc7JCpXdCskzHkGIrDzBBJHH
         FWBBU0Y8SFIARw/n2Cs0yAQUu63iTsRP1yXCtOzBzcuKCy1s8cAc4sSEYxzVH5ES4iR7
         Mjkw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796870194; x=1797474994; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/2uxkDsRWpOy8GppKUdSBrXgExDHOC1GGZKvvTeNuuc=;
        b=d3EBUaWVDx3OgNJEc7O0eRiL3FkaFa5dBZurfJ4XGhspJAbMM6sTDJfEmImsRLOJM4
         jRwObZJLoR/D/0w2cJcuDSptBM8MtCxJc8bvWNgr+rGTWyPQsMSKp1A8ojTfOy1obL4G
         fxfmsgD6/rMSq+miRF2eagk3OMwQUV6pWdItApI7fE/D045cKUGdXc+uv+Z/iOJe3PbS
         JYshxNqYgeSiQzCUVLrv2XZjE4TTqv1VEmV1vS9cBMKeAXnEnKnAlLpcukvjo7wS5UtY
         6EFCXrdXOsd4MqfJHOXjMyXOayYA4cWjey7sPYdLcqnRRprUANLBjq4oweBji8P1jYGk
         dS3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796870194; x=1797474994;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/2uxkDsRWpOy8GppKUdSBrXgExDHOC1GGZKvvTeNuuc=;
        b=gEPZwfrq3d0Ae0jDbw2KPW9y41x+Ccs9R2/u68pebzvI9mvXX+dIeiKEMAvyTs5gsV
         SxoPc7fXl/mpI5HnnFkiaQ33k0AJzI0+ov1dO96E64Yaoq/856qJnZjoqLfrsvLSm1r4
         gqPUA86W+FJfHvf/QU2jy3mdnNG1tKkRnlJ2CF+RLryPiWAqgznWMEWC0uWxG60Tmrew
         KHiR9sYx+8UCZftE3+w0RXGX0rLei/SbhEIuPxpJYm9Z618xZ3Zn6wpFyF9i3S7kR67b
         zyIZOK2Ae/I/VelN2p/5S/e7CYHi83V/FIyASuo4EN8viVoltLX86jQzxx6U2lHmgDSz
         XL0w==
X-Forwarded-Encrypted: i=1; AL+hErGLoi97Oh9CtAnuiL6CSFL8b75rN8TQx8H6nNH5r8CF8hWrEEPUkBTq3tOQtneeKZXN1GCO1PzmqxHw@vger.kernel.org
X-Gm-Message-State: APuU4Z+TqntlfG8puNf+ykid4T07ntF+pQEPdv4ZR4wlL5KITvP4eh2x
	Vcy/zQwUW7hvAN8s572ieVRKHNzqaTp0jnPHc77M7VrVkQ7AtZ6/wFDvzf+ZWzG6FYM1BuaDE8e
	Sasy/cp/fXQ0lyq/PMNJFyErvQW5bjtw=
X-Gm-Gg: AZFdTZfUNCdCoKYVI/KWdDfwfABMt/FuodwX0QXtsej1VnuQnFuzdn7UhXUSUvFDqig
	ZzkD8t9cruGztPKObj/FXjHEBAeHM0y59XHVB8FNHOkFxsLKZ9CFGLbdHNyh67ef0DRUkQUs2d0
	0rjrr8R8o92dvcz6EW9vBa91zNNy1Mxko6AYlTOyLT9//bE0XdAPVr3B9zFQHsaH324mzbUmTj9
	cCbmhOORk/eEqjtxXKeUayP5aGcDxpJaaPFFqW5+8URiGVJDmtmFqDVXGfbUMz4ZUIE9rat822V
	1VWHOjxzV5ODwDzdq+4U9LboV3jD0S/J5j/SkKrqpChFLuhgcFEEFlAjM3CL/GCpUeczngMwQb1
	DT1gQ9mp/C526/7pUysXCfeB754yedRaOHxrmyg==
X-Received: by 2002:a05:690e:1c08:b0:67d:bcde:a161 with SMTP id
 956f58d0204a3-6803ca9ab5cmr693774d50.16.1796870192580; Wed, 09 Dec 2026
 18:36:32 -0800 (PST)
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ext4-htree-dotdot.20261206@iiitd.ac.in> <20261206130012.1327058-1-piyus@iiitd.ac.in>
 <axW2tY-HL3xuDjPB@mit.edu>
In-Reply-To: <axW2tY-HL3xuDjPB@mit.edu>
From: Artem Blagodarenko <artem.blagodarenko@gmail.com>
Date: Thu, 10 Dec 2026 02:36:21 +0000
X-Gm-Features: Aa3M54oQTDodsbuMEnYOmlANpZS-ZVrbsAMtSeGyu9fzqeFLa4mYwlAcNbuS-4k
Message-ID: <CA+rD4x-oPocn9Qr4wiKtddkrKrhHdRemmFyHe_r8-32DgSreVA@mail.gmail.com>
Subject: Re: [PATCH] ext4: check dot and dotdot of the htree root before
 readdir uses them
To: tytso@mit.edu
Cc: piyus@iiitd.ac.in, linux-ext4@vger.kernel.org, adilger.kernel@dilger.ca, 
	jack@suse.cz, libaokun@linux.alibaba.com, ojaswin@linux.ibm.com, 
	ritesh.list@gmail.com, yi.zhang@huawei.com, linux-kernel@vger.kernel.org, 
	kapil@presceralabs.ai
Content-Type: text/plain; charset="UTF-8"

On Sat, Dec 06, 2026, Theodore Ts'o wrote:
> 1. We require that '.' and '..' must be the first two directory
> entries in the directory (in that order). and they must fit in the
> first directory block.
> 2. If there are any other '.' or '..' directory anywhere else in the
> directory, which because of (1) means they are duplicate entries.
> we also declare the file system corrupted.
[...]
> What do folks think?

Hi Ted,

I agree with both rules. Lustre FS already works this way.

One request: please keep the dirdata format in mind when the checks
are written. With the dirdata feature, '.' and '..' can carry a LUFID
record after the name, so they are longer than 12 bytes. Current
Lustre FS writes a LUFID only on '..', but filesystems formatted by
Lustre FS 2.0 to 2.3 can still have one on '.'. Both entries stay in
the first block, so rule 1 does not change for dirdata. But the checks
should take the entry length from the name and the dirdata records,
and not assume a fixed size for '.' or for '..'.

The dirdata series (v15, patch 06) already changes ext4_check_dx_root()
to find '..' and the next entry from the real rec_len of '.' and '..',
not from a fixed-size struct, and to keep them before the checksum
tail. This function is used when a directory becomes an htree root,
not in readdir, but the same length rules apply. If it helps, I can
rebase these checks on top of your rules, or send them as a separate
patch.

Patches 01-08 of the dirdata series do not add the feature flag and
do not change what ext4 writes to disk (patch 05 adds only the
definitions). They are useful for ext4 without dirdata too:

- 01 fixes an out-of-bounds read in ext4_dx_csum_verify/_set(): a
corrupted dx count made the checksum read past the block.
- 02 fixes a mismatch with e2fsck in the index node limit for
casefolded+encrypted directories, where e2fsck and the kernel
reject each other's index nodes.
- 03 and 04 make namei.c use only struct ext4_dir_entry_2, and
replace the open-coded checks of the dirent tail with a helper.
- 06 and 07 remove struct dx_root with its fixed offsets of '.' and
'..'. The htree root is read through the rec_len of '.' and '..',
as the other users of this block already do, and is checked to
have room for dx_root_info, two dx_entry slots and the dx_tail
before it is used. This is close to what your rules need.
- 08 renames ext4_dir_rec_len() to ext4_dirent_rec_len() and
documents when the length comes from the name and when from the
entry itself.

So 01 and 02 are fixes, and the others make the directory code
easier to read and to change later. Could you consider
taking them before the rest of the series? The dirdata series would
then be shorter and easier to review.

Thank you,
Artem
