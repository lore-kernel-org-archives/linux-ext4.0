Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798730292;
	b=e5EkdMW+plS51adqAVUjhcSIUHNBKEGQnwyHNAqH/5eiT8kBNWQ27DK+G6ycaZghi1pk
	 4VxElvLsMNapLKgcHp+S2vGz+gPgGhYhpXMjYYe4RgV/EzoZEcvg57g2zeCM1wHQMxhIQ
	 rDHrAYR8a8CdII6f83IOnnDUC9EUbMVclAUW4pOnmGQcF86lozRg1npKFrDat3q+rsOGL
	 FLwwhLeEGxFOkiImqGaCnq1WHl8oK6Z6SwW+dRkAFDrTyC5fxGZgbZlqk9yeckETp2rXY
	 gs9q1r/7iuh/F1RAqvBBK0xUcRboaLX7tAU3KkncP4JL9dPfS7StIk7AyBdssDBlV7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=s4PhBxP8+3MKmkf8hoQW76Da6QckAqCz0GSwf3vmwkw=;
	b=coVXamMibzYRHQdG1YL0AAQIww4l6zVCjH92EigsQC9achVQ/7R+4cqjnxv6acKJWAx4
	 ruVWpp05hY4+Y+3j6B1TcGXGK97UGkMIhJ4aeb2CayXAf2XYgS9Ar7uMqQAvL11yHu9Yq
	 gyCJ3RbwVzbpNYPK74JzoG3ncXmWAHhG1mZTtWhwrDzLls7JNGpzAcdxkPDTCPNbMkx3a
	 Unwmz8m0msmZlRvFCNNZtkcLG0S/1lPs4Cy15mAtyz10VnmhxlTyjPTIPpkpVMLjLaAcX
	 CeErGlL+YZWKSntquyK1j0lt2Tx4hl5fwxqYIroOGr1lcCJnDNNPBLfRZADD0ZXejiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=drpetric.com;
	spf=pass smtp.mailfrom=petric.cc;
	dkim=pass header.d=drpetric.com header.i=@drpetric.com header.a=rsa-sha256 header.s=google header.b=avLn92l5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5201E606A683
	for <linux-ext4@vger.kernel.org>; Thu, 31 Dec 2026 15:18:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5201E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=drpetric.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=petric.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=drpetric.com header.i=@drpetric.com header.a=rsa-sha256 header.s=google header.b=avLn92l5
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-68081eb31cfso6256067d50.0
        for <linux-ext4@vger.kernel.org>; Thu, 31 Dec 2026 07:18:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798730290; cv=none;
        d=google.com; s=arc-20260327;
        b=XQAlGO3tBV5ncZ6eVGwHeOBunuKDjSlMldlk8wYGAsyWashb9bBY4yvKCBQrDQXnEw
         MLZbHYnFzAD+xY4LUCCeqkjrWyD0ypTi8xVaglNHZvbB6LR8ylkjJXn+UoJiecgTxqIq
         GO4Qe0dohKkk0tvZujrjCfPInix2Oaoh9BsY6kHX0dfD8YE/mLJr7O7ZVG45pgrVqJDq
         IA1OPD92H+kxLbeqqFe07gkV6VLyXDEneJOYMaQYMlGYbOsHU8V63LDkwfjgC739EUYK
         5IzxieoBdtWk1X872AIQg+Os5v0ZpTsLTZqJxiAxEHaogxl23BZ7Uh8H7ApCAmMwhDV5
         /SyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=s4PhBxP8+3MKmkf8hoQW76Da6QckAqCz0GSwf3vmwkw=;
        fh=Z00RuUghqJ8npMVVTFs0D59+gI8Y7GN7xuB0CbBrYCw=;
        b=nkldbJwEDgkKcYx2AcicLddSNn/hR6FZ1/ppJzE0Pid53Yqtb8jsLOQi0+5b6pA3Ko
         NTu6aSM3p9u0UDONaCo2AGFuDl/QKLXR/xN6cvu8V1auq5X1g4Bcddck6RKIR36X3BSU
         gibx7CXjOcQd1XN0q3D0rAYsGp/5CH3pUauCPzusLA7R9SZ7ojqYqx59gclJi/xOW1G8
         CZZqe/sErW6HUdKM3mnPKXR6pkeJmAMnkCYYNbZbLtTeF0kz6421abZpyXigV1qsoS77
         jcGuae5vC3aAe0fZ9myyjJ9kIsAvpHZFi5GocvkNNAiNua6Jk+gQRTd2i1zNd8PGuW6m
         oESA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=drpetric.com; s=google; t=1798730290; x=1799335090; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s4PhBxP8+3MKmkf8hoQW76Da6QckAqCz0GSwf3vmwkw=;
        b=avLn92l5bIklbGOogb8fst/tbAbddOWwBwVpL1IcSfDAIzXiuppesp7FlAJLrqdG7K
         4YNSH1ttkGVtot/0RLONE3w65BIL/09dnbS1dlRRuS6xhlBerCJy+Amxl+BSElF2IIbi
         y4hxZcu7XruaLi2GwRlt8V+S3O1+ToR2fuwGaYuDQcgLB8uOfDVqhweyUNzjx11jEwIY
         DWGhDHPnotc9sNTS8v0HsZm9qOH3v365+dJ9H6wYgG0hXE7FD7w7hmA7vc4xqB1ot59B
         d1nmPy9+KwB3vtNOgNvi8i229X63Tm1AlpA5RYHBUJP3x+VL5EzhLZ6ljJZIRCAPonRA
         gDxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730290; x=1799335090;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=s4PhBxP8+3MKmkf8hoQW76Da6QckAqCz0GSwf3vmwkw=;
        b=f0KG6tqWLei+ej5ULzOXFQKTp0anFz3809kOTiEH25qW28l1vWVu5DEN5wFfksdmJq
         +ZQRoCAdJDb4WscSzgHJl2rOeAUd/BbCOqJtYsKsD50mOwn2V16C2kDSQT4RwjSrlB4T
         9sI80GrGesHHKgUlR0+/BQ0a5MRnjrWh2mbBUTYifWv+m0O5ArPILyQj+OelaOI/xMuk
         6ppo0tx5d95soacJDXe/nsUtTabd7+MwEI/oCmEFEaMDilve8hqARGPo69cm2Fw4KBj5
         YZwOEzL2Ou48zE2gmNYHA9ehKSlkBHFBLT/zN/ohhsk9laLS5HNrZbVHgT5dkmXyn+AX
         WCFA==
X-Forwarded-Encrypted: i=1; AL+hErGkP6VDZ2cg5IiO76EmUSfZNoiGtEtVp91bWMdkd6NOiYPOYjIe4Cq+OLG3tI3xO0OxuN+34xHkgfpH@vger.kernel.org
X-Gm-Message-State: AB4q+uH2SOpSUjs4YWnf6M14GzaZrb4Yg1G6HYP6jhJlFtW/p79K8/WK
	uFoPHQRfsLQcFyP07jYVGf0LN7kqPERs9dhCuae8sU5Ne3U34Lqgu3UxpNmyIJl/P4xx8U+XKjP
	n6XYRkcBaeNMZcxbtBgxMes+wO0RrbfoQIJ/oJBhZfw==
X-Gm-Gg: AZFdTZeJ2IxHGTxBnc1ZgLTqAZMc/rVyGFzPGil+yphvpikBtzrBQig1EFdy2ZeqLpk
	ixOF3KTzq5IdpwBpFdirQLLkwb3uMiMtWiN0WQjwX5C9qNGP3CGlC5ytIuFEPW56ZZClNh2xxJi
	moQ/r2ZjKh2vFpTcyKKrNqid/p+w3wnRtZZPqrLnEe/8DqI20onzln8doYQHbK4LM0pedvtc40b
	kylPOJfazwfDhtpdwDkzRlKiHMp6cBvxlc+asTjWu9y0EK9Oc/j2vcgefDDtHUl81DX5MBFODAP
	Y/idT93gxTFDMNvnV6z/dNG/U+/WksVqI1EQU7ELnRB29J+hvLQ8ev9N0dUZgkbjAtRBBkS1n7O
	HfRCciqFKN/bp8RpkY887eHigy3xy3CsI52Z5DJ9YeabcqyovniwOo0KWGP2UuRiwMsiEJIPHsL
	zIAiVd8XFOpHdFuqHv6T6VCK5r6NeypVjuUNhPWHxdw7hpo/e4MVizr/nA7FgaJTrwMlDR+7MSA
	QfMYWGUoNXVMonPZ6bqY5EAjSoGTafenNhJ+rCbCl8rqwTKZwQ9xedt7t6K5wDWsiiDhHwFiXc1
	ECxmtUt1SeoZHLsEC5rABbUAIYnGkbG/ZYawD7NLRg7gbq43GUNq69G88JM1TzwfbpF+QLcrIrI
	=
X-Received: by 2002:a05:690e:138e:b0:680:abd7:d4ae with SMTP id
 956f58d0204a3-6820eb9e6e0mr7838607d50.94.1798730290173; Thu, 31 Dec 2026
 07:18:10 -0800 (PST)
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261231102756.2988662-1-sunjunchao@bytedance.com> <20261231102756.2988662-3-sunjunchao@bytedance.com>
In-Reply-To: <20261231102756.2988662-3-sunjunchao@bytedance.com>
From: Vlad Petric <vlad@drpetric.com>
Date: Thu, 31 Dec 2026 10:17:58 -0500
X-Gm-Features: Aa3M54p1q1mO7u0g29bsWP3IzT-9Nb45I89fsQRmN7b-X2ywtovixZ6ycIIw6mw
Message-ID: <CAJuH0wBTw6nMAAXaVwRSfgMKSJcDmSpCrM9zSHuFsv0uaCbzUQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] ext4: preserve physical s_resv_clusters while frees
 are pending
To: Julian Sun <sunjunchao@bytedance.com>
Cc: tytso@mit.edu, linux-ext4@vger.kernel.org, vlad@drpetric.com, jack@suse.cz, 
	libaokun@linux.alibaba.com, yi.zhang@huawei.com, ojaswin@linux.ibm.com, 
	linux-kernel@vger.kernel.org
Content-Type: multipart/mixed; boundary="000000000000fe87500663ef87f1"

--000000000000fe87500663ef87f1
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Julian,

Thanks for the quick fix! I tested it on 7.4 with a distribution's config,
in a VM with 20 CPUs: my script, four seeds, up to 25 rounds each.

 - unpatched: zero pages for all four seeds
 - patch 1 only: no silent zeros; syncfs() fails for all four seeds, and
   the log has "failed to convert unwritten extents to written extents --
   potential data loss!" (error -28)
 - patch 2 only: 25 of 25 rounds clean, for each seed
 - both: 25 of 25 rounds clean, for each seed

I also ran eight parallel writers on the nearly full filesystem, 40 seconds
for each of four seeds. No hangs, no bad data and e2fsck was clean on all
four kernels. Patch 2 completes about 18% fewer writes there (some 81,000
against 99,000 per run).

Two problems with patch 1, both also raised by the Sashiko review:

 - Direct writes into preallocated space now fail with EDQUOT when the user
   is at their hard block limit. With the attached script, which writes
   every other block of a 32 MB fallocated file, 4095 of 4096 writes fail
   with patch 1. None fail without it, nor with patch 2 alone. Buffered
   writes with fsync() were fine.
 - Three KUnit cases in ext4_extents_test fail: 7, 8 and 9 of
   test_split_convert (endio, zeroout).

To run the attached script, as root (it overwrites the device):
    python3 ext4-quota-repro.py /dev/vdX direct

I'm happy to test a v2.

Vlad

On Thu, Dec 31, 2026 at 5:28=E2=80=AFAM Julian Sun <sunjunchao@bytedance.co=
m> wrote:
>
> In data=3Dordered mode, ext4_mb_free_blocks() queues freed blocks in
> ext4_mb_free_metadata() (counted by s_mb_free_pending) so they stay busy
> in the buddy bitmaps until transaction commit, while immediately adding
> them to s_freeclusters_counter (needed for statfs() and superblock
> accounting).
>
> Because s_resv_clusters is only checked against s_freeclusters_counter,
> unlinking files near ENOSPC allows subsequent regular data and
> non-reserved allocations (including delalloc writeback under
> EXT4_MB_DELALLOC_RESERVED) to drain the buddy bitmaps to zero before the
> freeing transaction commits.  EXT4_MB_USE_RESERVED metadata allocations
> -- notably unwritten extent splits in ext4_end_io_end(), which holds a
> reserved handle and PG_writeback (see commit 6b523df4fb5a ("ext4: use
> transaction reservation for extent conversion in ext4_end_io")) and
> cannot safely force a commit and retry -- then fail with transient
> -ENOSPC even though ext4_claim_free_clusters() succeeded.
>
> First, stop setting EXT4_MB_USE_RESERVED on regular non-quota data
> allocations in ext4_ext_map_blocks() and ext4_ind_map_blocks() when
> EXT4_GET_BLOCKS_METADATA_NOFAIL is passed (quota files still get it).
> Then, in ext4_mb_new_blocks(), cap non-reserved allocations when
> s_mb_free_pending > 0 so they cannot consume physical free clusters
> (s_freeclusters_counter - s_mb_free_pending) below s_resv_clusters, and
> suppress preallocation expansion near the reserve.  Returning -ENOSPC
> lets callers run their existing journal commit + retry path while
> keeping s_resv_clusters physically available in the buddy bitmaps.
> Gating on s_mb_free_pending > 0 avoids livelocking ext4_do_writepages()
> when metadata has already dipped into s_resv_clusters with no pending
> frees.
>
> Reported-by: Vlad Petric <vlad@drpetric.com>
> Closes: https://lore.kernel.org/linux-ext4/CAJuH0wCpN=3DQLvc-XeCst4ZKXCug=
0YWRMdvNxs+nttQnoT3P-BA@mail.gmail.com/
> Fixes: 27dd43854227 ("ext4: introduce reserved space")
> Cc: stable@vger.kernel.org
> Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
> ---
>  fs/ext4/extents.c  |  3 ++-
>  fs/ext4/indirect.c |  3 ++-
>  fs/ext4/mballoc.c  | 46 ++++++++++++++++++++++++++++++++++++++++++++++
>  3 files changed, 50 insertions(+), 2 deletions(-)
>
> diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
> index 1c048c75a82c..f464d34050ad 100644
> --- a/fs/ext4/extents.c
> +++ b/fs/ext4/extents.c
> @@ -4505,7 +4505,8 @@ int ext4_ext_map_blocks(handle_t *handle, struct in=
ode *inode,
>                 ar.flags |=3D EXT4_MB_HINT_NOPREALLOC;
>         if (flags & EXT4_GET_BLOCKS_DELALLOC_RESERVE)
>                 ar.flags |=3D EXT4_MB_DELALLOC_RESERVED;
> -       if (flags & EXT4_GET_BLOCKS_METADATA_NOFAIL)
> +       if ((flags & EXT4_GET_BLOCKS_METADATA_NOFAIL) &&
> +           (!(ar.flags & EXT4_MB_HINT_DATA) || ext4_is_quota_file(inode)=
))
>                 ar.flags |=3D EXT4_MB_USE_RESERVED;
>         newblock =3D ext4_mb_new_blocks(handle, &ar, &err);
>         if (!newblock)
> diff --git a/fs/ext4/indirect.c b/fs/ext4/indirect.c
> index fd6d60f0323d..1501b612f010 100644
> --- a/fs/ext4/indirect.c
> +++ b/fs/ext4/indirect.c
> @@ -632,7 +632,8 @@ int ext4_ind_map_blocks(handle_t *handle, struct inod=
e *inode,
>                 ar.flags =3D EXT4_MB_HINT_DATA;
>         if (flags & EXT4_GET_BLOCKS_DELALLOC_RESERVE)
>                 ar.flags |=3D EXT4_MB_DELALLOC_RESERVED;
> -       if (flags & EXT4_GET_BLOCKS_METADATA_NOFAIL)
> +       if ((flags & EXT4_GET_BLOCKS_METADATA_NOFAIL) &&
> +           (!(ar.flags & EXT4_MB_HINT_DATA) || ext4_is_quota_file(inode)=
))
>                 ar.flags |=3D EXT4_MB_USE_RESERVED;
>
>         ar.goal =3D ext4_find_goal(inode, map->m_lblk, partial);
> diff --git a/fs/ext4/mballoc.c b/fs/ext4/mballoc.c
> index 81a4f45906d3..67b5d54ef979 100644
> --- a/fs/ext4/mballoc.c
> +++ b/fs/ext4/mballoc.c
> @@ -6227,6 +6227,48 @@ ext4_mb_new_blocks_simple(struct ext4_allocation_r=
equest *ar, int *errp)
>         return block;
>  }
>
> +/*
> + * s_freeclusters_counter includes s_mb_free_pending blocks that remain =
busy
> + * in the buddy bitmaps until the freeing transaction commits.  Keep
> + * non-reserved allocations from draining buddy free space below
> + * s_resv_clusters while frees are pending, so EXT4_MB_USE_RESERVED
> + * allocations (e.g. end-IO extent splits) still have physical blocks.
> + */
> +static int ext4_mb_limit_alloc_for_resv(struct ext4_sb_info *sbi,
> +                                       struct ext4_allocation_request *a=
r)
> +{
> +       struct percpu_counter *fcc =3D &sbi->s_freeclusters_counter;
> +       s64 pending, resv, free, avail;
> +
> +       if (ar->flags & EXT4_MB_USE_RESERVED)
> +               return 0;
> +
> +       pending =3D atomic_read(&sbi->s_mb_free_pending);
> +       if (pending <=3D 0)
> +               return 0;
> +
> +       resv =3D atomic64_read(&sbi->s_resv_clusters);
> +       free =3D percpu_counter_read_positive(fcc);
> +       if (free - pending - (resv + (s64)ar->len) >=3D
> +           EXT4_FREECLUSTERS_WATERMARK)
> +               return 0;
> +
> +       free =3D percpu_counter_sum_positive(fcc);
> +       pending =3D atomic_read(&sbi->s_mb_free_pending);
> +       if (pending <=3D 0)
> +               return 0;
> +
> +       avail =3D free - pending - resv;
> +       if (avail <=3D 0) {
> +               ar->len =3D 0;
> +               return -ENOSPC;
> +       }
> +       if (avail < (s64)ar->len)
> +               ar->len =3D avail;
> +       ar->flags |=3D EXT4_MB_HINT_NOPREALLOC;
> +       return 0;
> +}
> +
>  /*
>   * Main entry point into mballoc to allocate blocks
>   * it tries to use preallocation first, then falls back
> @@ -6258,6 +6300,10 @@ ext4_fsblk_t ext4_mb_new_blocks(handle_t *handle,
>         if (ext4_is_quota_file(ar->inode))
>                 ar->flags |=3D EXT4_MB_USE_ROOT_BLOCKS;
>
> +       *errp =3D ext4_mb_limit_alloc_for_resv(sbi, ar);
> +       if (*errp)
> +               return 0;
> +
>         if ((ar->flags & EXT4_MB_DELALLOC_RESERVED) =3D=3D 0) {
>                 /* Without delayed allocation we need to verify
>                  * there is enough free blocks to do block allocation
> --
> 2.39.5
>

--000000000000fe87500663ef87f1
Content-Type: text/x-python-script; charset="US-ASCII"; name="ext4-quota-repro.py"
Content-Disposition: attachment; filename="ext4-quota-repro.py"
Content-Transfer-Encoding: base64
Content-ID: <f_mybpjy0f0>
X-Attachment-Id: f_mybpjy0f0

IiIiQSB1c2VyIGF0IHRoZSBoYXJkIGJsb2NrIGxpbWl0IHdyaXRlcyBpbnRvIHNwYWNlIHRoZXkn
dmUgYWxyZWFkeSBwcmVhbGxvY2F0ZWQuIHF1b3RhLnB5IERFViBkaXJlY3R8YnVmZmVyZWQiIiIK
aW1wb3J0IGN0eXBlcywgZXJybm8sIG1tYXAsIG9zLCBzdWJwcm9jZXNzLCBzeXMKZGV2LCBob3cg
PSBzeXMuYXJndlsxOjNdOyBNID0gIi9tbnQvZXoiOyBvcy5tYWtlZGlycyhNLCBleGlzdF9vaz1U
cnVlKTsgTCA9IGN0eXBlcy5DRExMKE5vbmUsIHVzZV9lcnJubz1UcnVlKQpkZWYgcnVuKCphKTog
c3VicHJvY2Vzcy5ydW4oYSwgY2hlY2s9VHJ1ZSwgc3Rkb3V0PXN1YnByb2Nlc3MuREVWTlVMTCwg
c3RkZXJyPXN1YnByb2Nlc3MuREVWTlVMTCkKY2xhc3MgRFEoY3R5cGVzLlN0cnVjdHVyZSk6IF9m
aWVsZHNfID0gWyhuLCBjdHlwZXMuY191aW50NjQpIGZvciBuIGluICJiaGFyZCBic29mdCBzcGFj
ZSBpaGFyZCBpc29mdCBpbm9kZXMgYnRpbWUgaXRpbWUiLnNwbGl0KCldICsgWygidmFsaWQiLCBj
dHlwZXMuY191aW50MzIpXQpkZWYgcWMoY21kLCBkKToKICAgIGlmIEwucXVvdGFjdGwoY3R5cGVz
LmNfaW50KGNtZCA8PCA4IHwgMCksIGRldi5lbmNvZGUoKSwgMTAwMCwgY3R5cGVzLmJ5cmVmKGQp
KTogcmFpc2UgT1NFcnJvcihjdHlwZXMuZ2V0X2Vycm5vKCksICJxdW90YWN0bCIpCnJ1bigibWtm
cy5leHQ0IiwgIi1xRiIsICItTyIsICJxdW90YSIsIGRldiwgIjMwME0iKTsgcnVuKCJtb3VudCIs
ICItbyIsICJ1c3JxdW90YSIsIGRldiwgTSk7IG9zLm1rZGlyKGYie019L3UiKTsgb3MuY2hvd24o
ZiJ7TX0vdSIsIDEwMDAsIDEwMDApOyBOID0gODE5MgpkZWYgY2hpbGQoZik6CiAgICBwID0gb3Mu
Zm9yaygpCiAgICBpZiBub3QgcDogb3Muc2V0Z3JvdXBzKFtdKTsgb3Muc2V0Z2lkKDEwMDApOyBv
cy5zZXR1aWQoMTAwMCk7IGYoKTsgb3MuX2V4aXQoMCkKICAgIG9zLndhaXRwaWQocCwgMCkKZGVm
IHByZSgpOiBmZCA9IG9zLm9wZW4oZiJ7TX0vdS9mIiwgb3MuT19SRFdSIHwgb3MuT19DUkVBVCk7
IG9zLnBvc2l4X2ZhbGxvY2F0ZShmZCwgMCwgTiAqIDQwOTYpOyBvcy5mc3luYyhmZCkKY2hpbGQo
cHJlKTsgZCA9IERRKCk7IHFjKDB4ODAwMDA3LCBkKTsgZC5iaGFyZCA9IChkLnNwYWNlICsgMTAy
MykgLy8gMTAyNDsgZC5ic29mdCA9IDA7IGQudmFsaWQgPSAxOyBxYygweDgwMDAwOCwgZCkKZGVm
IHdyKCk6CiAgICBlID0ge307IGIgPSBtbWFwLm1tYXAoLTEsIDQwOTYpOyBiLndyaXRlKGIieCIg
KiA0MDk2KTsgZmQgPSBvcy5vcGVuKGYie019L3UvZiIsIG9zLk9fUkRXUiB8IChvcy5PX0RJUkVD
VCBpZiBob3cgPT0gImRpcmVjdCIgZWxzZSAwKSk7IGdvb2QgPSBbXQogICAgZm9yIGkgaW4gcmFu
Z2UoMSwgTiwgMik6CiAgICAgICAgdHJ5OgogICAgICAgICAgICBvcy5wd3JpdGUoZmQsIGIsIGkg
KiA0MDk2KQogICAgICAgICAgICBpZiBob3cgPT0gImJ1ZmZlcmVkIiBhbmQgaSAlIDY0ID09IDYz
OiBvcy5mc3luYyhmZCkKICAgICAgICAgICAgZ29vZC5hcHBlbmQoaSkKICAgICAgICBleGNlcHQg
T1NFcnJvciBhcyB4OiBrID0gZXJybm8uZXJyb3Jjb2RlW3guZXJybm9dOyBlW2tdID0gZS5nZXQo
aywgMCkgKyAxCiAgICB0cnk6IG9zLmZzeW5jKGZkKQogICAgZXhjZXB0IE9TRXJyb3IgYXMgeDog
ZVsibGFzdCBmc3luYyAiICsgZXJybm8uZXJyb3Jjb2RlW3guZXJybm9dXSA9IDEKICAgIG9wZW4o
Ii90bXAvZ29vZCIsICJ3Iikud3JpdGUocmVwcigoZ29vZCwgZSkpKQpvcy5wYXRoLmV4aXN0cygi
L3RtcC9nb29kIikgYW5kIG9zLnVubGluaygiL3RtcC9nb29kIik7IGNoaWxkKHdyKTsgZ29vZCwg
ZSA9IGV2YWwob3BlbigiL3RtcC9nb29kIikucmVhZCgpKTsgcnVuKCJ1bW91bnQiLCBNKTsgcnVu
KCJtb3VudCIsIGRldiwgTSk7IHggPSBvcGVuKGYie019L3UvZiIsICJyYiIpLnJlYWQoKQpwcmlu
dCgiUVVPVEEiLCBob3csICJ3cml0ZXMiLCBOIC8vIDIsICJlcnJvcnMiLCBlLCAiYWNjZXB0ZWQg
YnV0IHdyb25nIiwgc3VtKHhbaSAqIDQwOTY6aSAqIDQwOTYgKyA0MDk2XSAhPSBiIngiICogNDA5
NiBmb3IgaSBpbiBnb29kKSwgZmx1c2g9VHJ1ZSk7IHJ1bigidW1vdW50IiwgTSkK
--000000000000fe87500663ef87f1--
