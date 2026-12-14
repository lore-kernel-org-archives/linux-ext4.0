Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797275419;
	b=iEdGFcUQ8oqqE3XQ6eedSiOv2LbqK7WJjmDOUCJACXPKD9ir5tfrHVYsiPas7UtwaVGX
	 WImbVfXYhNljlCoE6TTTNrTQxskKij59g2dkK0LKSqpLG38dUmkiVTMbTLZyqw2VOVfJK
	 f4yQBoi6d/3Y24vody8kVYi1BZAyWKgbEZTOk+LFmNtG/N3Ay36pGcdSiV1zf0K4M0mwF
	 vytEygTQugxelwfO4KEEiFVec9VmUj0otTPt9n14znLJsCwlcXh8YYsm7Q2h0hi7z4Ixt
	 2PJRqwcG1eAvtdIjosBc/Z9jiTxY3sdR5Go3Vy3rCxgJ/edFQ9Dauu1MZAz0xAv+JvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275419;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=rFGFrHMzrIwUp0z5JtUv/l4GAJUG4a/Hv3ndyo+Fs6Y=;
	b=YqBKApeCZ3W2aq2a6nCVze1+BLqSe6XhJ1oKdNUwDU+DdXlfZFKnP3h5mcoFtmhXctRG
	 gKY232EB2TjHu3KhsjjmR0A4JCvWeAokGnRnbE//BBc/LMHlFHRYXWWiEdvD2vMGf1SL4
	 J66bZDT58J8pTS9LaN3rGjz9EgVaZHQ1M1csomJeccKUMWjYdEo/XRj7aHkprrirMQiph
	 onuam9ni5gkHzpUhPW0+6mEFOKVcsyperF11M77ExBUwEeLKerveQcl0/qGZy1x9fjEeE
	 VvVbFnkqXHmT80xuYhrxx2XAOZgMJ8THtFBbCvltGsXeMqBMuaeX/cgEynhk31V4ltA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=R9rxTkwS;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Mmt6un5b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94ED3606A33B
	for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 19:10:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94ED3606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=R9rxTkwS;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Mmt6un5b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797275417;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=rFGFrHMzrIwUp0z5JtUv/l4GAJUG4a/Hv3ndyo+Fs6Y=;
	b=R9rxTkwSERwNsdZLOoGFEZHjTm1+UoCX88BXuC31cGBDlOLWBdMXUmB1RTAt2GHu/cLQ/N
	eW3Q3TcNdF9ed0LBRrIzDTzoUECfFnKIlFosfsj+H/8jBp5rswq+2SY5sdtHTPH9mFjhCW
	KxyaM++Esd+mx+n+WOA2EklkRQKF6lo=
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com
 [74.125.224.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-372-HA8dvlHrNkKTrIEx5vmkEQ-1; Mon, 14 Dec 2026 19:10:15 +0000
X-MC-Unique: HA8dvlHrNkKTrIEx5vmkEQ-1
X-Mimecast-MFC-AGG-ID: HA8dvlHrNkKTrIEx5vmkEQ_1797275415
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-67dcb5f084cso5534d50.1
        for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 11:10:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797275415; cv=none;
        d=google.com; s=arc-20260327;
        b=Yms0n0OzSl0ERLyeTXRlfJx8LXrhPARef4IcEzgUBuhQHSaW3sRZX7wi3U87ja54oa
         GMakmJixDYsWt7ylddsE2H89OU8VR7cREIN3S4rc567o54Ks5uLpzmVoFxEU5G0gEU2b
         5aegdo8OgrfAhYQgOws/Qe86KSerL6fRHntwzut9Kmj/8b46pl7MnnZG4gbaeBdhH2CV
         Kc6ZBjbRH0I5ffg8WTkLuWU2l3GnT7E7sDOvrv7VOEwHtjrsouHwD/ghSjhIAZMOSVcF
         rrOzvkJRQBF1T9oMUhYFoXZ152eAArwrF2DuBQ6EyOEQLm1DILeLGVs/kYNbxLoPNvyb
         D81Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=rFGFrHMzrIwUp0z5JtUv/l4GAJUG4a/Hv3ndyo+Fs6Y=;
        fh=mwp8LG7BkIsdBCC4h/IbeoUJjuzEEV+WHmdi234Omxs=;
        b=EWTcx9cZBKwaOg18tl2zf2V3ilXgscd1wYE/y1sdnh0UNBOoQ9hXher3Uk0XXpMHtZ
         x76Vs2vUXv0Cq6ySAp/zCYA3GHNBw74yfqhFBnigy2zTaDsoAvg/6UAjgFWLJONdl4iB
         8Z0PNO6UV6HrZmbwKgD+Y+WIIZwEMa/7RFQHFwOx4SUHdFB3Se0oOmfj+9WKJ1Q7aLEQ
         hg2C5rnIcYG9T+hYDtgvRighj+WNOnu74Ux9zk60Jp36kneKRm0poxWtsn53juCwhEyM
         3dR+MaNJtyYeD5Kz8ifHIt5BcZ1bWVmmmJXWOBlp0lu3x1vR9ss8L4A+4AS4nJW9LZIO
         Vgug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797275415; x=1797880215; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rFGFrHMzrIwUp0z5JtUv/l4GAJUG4a/Hv3ndyo+Fs6Y=;
        b=Mmt6un5bCmG+yfdUML0DvZuvGVsIXFm3diG3yhro/9i2dadGMB9gY7rTIJsf8qslct
         FZUcmu0aKh6KdITLHm5H3lD1rLP2QoPiyngALa5kPpjt6HqtO0Y0B7GIgPNawK3K2aW8
         8SquG5+W4CWNkDZjc//KpQOGpyQ24BU9iYXT6wX6u3nchybioVzJ7o9rKKQviXZA22Ur
         g/QeB66hautuz2uoN+nQvHV2SpKKTpRc3PsRHIDLtwr/J+Xwq6dBTscUlCRupje4oqK2
         ULw2hQ3DtAe2j37WJgXz/07VoSaWaR3KaDbNoG69IOzj9VJ+SBBOnQZ7zbALGBH1jO6N
         qyeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275415; x=1797880215;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rFGFrHMzrIwUp0z5JtUv/l4GAJUG4a/Hv3ndyo+Fs6Y=;
        b=0zPxjSvBA0NgplsOoady67Me32TWLk3Buz+jXcOCt+DCbfJSb3rEGucy/yorxtQCUp
         cM0zOgN9kabfuCKSiTbbv6g354x4H2oNtJDvRUIadIRHaFOXM11MkXSsARonmVIMWLq7
         6zF/5nxJkEqds51zDtwr3TU5w/GuemIvVqtGyhISG4/HBy5+xatSlZNMS/CyJHkzFHNX
         LY9v6rnTGTCgUp+bEcGFfqG/tnU8bEbl0t1vlYg4/WJhC+1lLRpKI2/e5HryR+KzikQC
         rOXTbM4jvE6QW7uCs5k0XWXFRrjpfP4q5UTszg0r3Vs1tUORWhfgKmaqRPxOonswQ+xW
         bA1Q==
X-Forwarded-Encrypted: i=1; AL+hErH6kFuuSTDz5t1GYTZTTgErjCiMzDF9huoN78iYPvzX3rXTzIuwR/Ty43B1OoTMPsHLbsP/p6W6lRId@vger.kernel.org
X-Gm-Message-State: AB4q+uEmYvsI3qwXt2lpf4IJfP/01Hiev/PR9s+EmLuau+Ab6K42y4xg
	xXjVzngfHZEPnG7ue1iidHu6MJIrX7Vs1WuHOX74P0kauMahe4MmMRbm3Hx+X+PK12QfK+qUEZQ
	Egpq34tLRuyOERS2FhuW+2E5hSNy9RJjAkh01SsxErSHkhByhZGMTnfOv7+xbb8rrL7Wf41rCaU
	wbH5uaeKKyoUH6U44FGfdmnO0y9W1o7U5j9f+ZFQ==
X-Gm-Gg: AZFdTZdImZ3gAYSmOG0s1oab1Mfb/WALo/AxOba3BeateqxsgL15giZN6aNkVxRs/vC
	QTv4LF/q6TGYj5vL6zr7cRX0Qe0cYS4VeKfCZi6EfrG/Da1Xp33iz2xdw3qBbP5HAB9E+Ns8ene
	nuQmc+9icNwCbnuZel/v3JueBVNNeqfTAwgiKI4pd9MAxev9x5kBqdWJmDBER9XdkDNg6Hve0JD
	EU9Rrp1imvWHvOlgYWi0EfTKzUHR0BMpyunsNvoRdjuOg==
X-Received: by 2002:a05:690e:11c1:b0:67d:b995:a5af with SMTP id 956f58d0204a3-68067e16295mr2466111d50.116.1797275415150;
        Mon, 14 Dec 2026 11:10:15 -0800 (PST)
X-Received: by 2002:a05:690e:11c1:b0:67d:b995:a5af with SMTP id
 956f58d0204a3-68067e16295mr2466098d50.116.1797275414715; Mon, 14 Dec 2026
 11:10:14 -0800 (PST)
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-work-fiemap-kbuf-v1-0-f7b64765130b@kernel.org> <20261214-work-fiemap-kbuf-v1-6-f7b64765130b@kernel.org>
In-Reply-To: <20261214-work-fiemap-kbuf-v1-6-f7b64765130b@kernel.org>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Mon, 14 Dec 2026 20:10:02 +0100
X-Gm-Features: Aa3M54q81AxzK5q0CBe70u0xA38VaSitncQ2tERB40OCIFM9ArxO8ZAEkeKLYJU
Message-ID: <CAHc6FU7xaLucNpiwT_MXLVU98uozRnKOCHcH4-YcroRN8rQ8Tw@mail.gmail.com>
Subject: Re: [PATCH 6/9] gfs2: don't handle page faults in gfs2_fiemap()
To: Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, Christoph Hellwig <hch@lst.de>, linux-fsdevel@vger.kernel.org, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, linux-btrfs@vger.kernel.org, 
	linux-ext4@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev, 
	ocfs2-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 17:43, Christian Brauner <brauner@kernel.org> wrote:
> Commit e411d74cc5ba ("gfs2: fiemap page fault fix") disabled page faults
> around iomap_fiemap() and faulted in the extent array by hand because a
> page fault on the extent array could take the inode glock recursively.
>
> The extents are copied to userspace after ->fiemap() returned now so
> there can't be a page fault under the glock anymore. Remove it again.
>
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
> ---
>  fs/gfs2/inode.c | 16 ----------------
>  1 file changed, 16 deletions(-)
>
> diff --git a/fs/gfs2/inode.c b/fs/gfs2/inode.c
> index 2c2dc459c037..fccfa8d42873 100644
> --- a/fs/gfs2/inode.c
> +++ b/fs/gfs2/inode.c
> @@ -2206,14 +2206,6 @@ static int gfs2_getattr(const struct mnt_idmap *idmap,
>         return 0;
>  }
>
> -static bool fault_in_fiemap(struct fiemap_extent_info *fi)
> -{
> -       struct fiemap_extent __user *dest = fi->fi_extents_start;
> -       size_t size = sizeof(*dest) * fi->fi_extents_max;
> -
> -       return fault_in_safe_writeable((char __user *)dest, size) == 0;
> -}
> -
>  static int gfs2_fiemap(struct inode *inode, struct fiemap_extent_info *fieinfo,
>                        u64 start, u64 len)
>  {
> @@ -2223,22 +2215,14 @@ static int gfs2_fiemap(struct inode *inode, struct fiemap_extent_info *fieinfo,
>
>         inode_lock_shared(inode);
>
> -retry:
>         ret = gfs2_glock_nq_init(gl, LM_ST_SHARED, 0, &gh);
>         if (ret)
>                 goto out;
>
> -       pagefault_disable();
>         ret = iomap_fiemap(inode, fieinfo, start, len, &gfs2_iomap_ops);
> -       pagefault_enable();
>
>         gfs2_glock_dq_uninit(&gh);
>
> -       if (ret == -EFAULT && fault_in_fiemap(fieinfo)) {
> -               fieinfo->fi_extents_mapped = 0;
> -               goto retry;
> -       }
> -
>  out:
>         inode_unlock_shared(inode);
>         return ret;
>
> --
> 2.53.0

Reviewed-by: Andreas Gruenbacher <agruenba@redhat.com>

Thanks,
Andreas
