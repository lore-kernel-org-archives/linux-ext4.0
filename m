Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796799388;
	b=bdCm4Y0HfH7eH9980g97sGCHsFxLbbgGL1r2YqjywGAw87RK+XieJynLWNUW1/1W9Ktz
	 mUBmCVSNsZcIIcwIcO8rh0Osm+w/iFdXkbx1SimR/xctZBpt7Og+OOwrW7CjxRHB2qeyU
	 iaIEmHVAAIsRZRfE2UZ1VlyB9NlnQ9e9W5+mGFhVVuLjb6ZiltZfLMlAqsPcTZtGQOa33
	 51HkQc5lrxZa1lWcP7F94rg4V3jkJ6FUKBVTfE5/AASJXok9gRkSmiIIgigkFKX9EYqMD
	 DJkbuMIBr0SIj3tjwgs0xazp25PJHGXRM+/cmCwubcnf5wuOZyUsZSIO9Er/H9nM1iQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=IyeFRzg53inALHfBmS3zOSagg+hWunS5EHqr69T31/c=;
	b=MWPfbNaS1eaATJ8fUVN9piq6XPXff+bWW7perHRrX/6ziHVsdwBUHyG70j4gKrS7hKI2
	 S5GU2KzcMvzljnnb13lPMtAwSqspOCCPcMwhc4BQD4NoSUTIIljUkxswWY5iru5WYVcEe
	 VYxtpkLr6fk/HKgzxexMS7cJDIs/6k1MuzdGdMatb7u+apanYF2ZUS2loBvFXZ8tgRMkr
	 jQ5F9q2bbVXdSaYX3o2bbd34iF/HxyNbMQeHPbScanEqlmrEWBsk5HfJZzQS2ACDQ86Ct
	 XlilzcoVgbJswl+hmsnhJjdBNePjDopOZ6PILt+/p1pa4CP70YdEDcWoyzUgG+rUZYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h26vB1ek;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E6F5606A32D
	for <linux-ext4@vger.kernel.org>; Wed,  9 Dec 2026 06:56:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E6F5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h26vB1ek
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b0081e51c5so4949491fa.0
        for <linux-ext4@vger.kernel.org>; Tue, 08 Dec 2026 22:56:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796799386; cv=none;
        d=google.com; s=arc-20260327;
        b=bIX/2bKyxJUsKUdZ3eYPr2e5giYO/zADnIfW4qcJbE+2XLXx7fB5HuktsmdMiNXpLb
         AwAypxksU4BVNYHh/gVNjCeK/oVVSGE0LVHhqrvcGp+e0k1BqgxTHhigOeQ1XALXgQ1m
         73xEcSpFpoi7L3ZaUVEpII9PA26+tBcI5LVZ0RUBK5BDCy3BXyY57jQKCi1TPO57joKn
         pycnXjGLUoyfq6FOiGsWV/KP+0gRxcHdV2LezfKnR+OXoC5NlLL1zw8qsY8Zbyy7yULG
         pyjAiFpbR9/1m3lNybKyj/Wr2G9VexC3il3pF4F4CVJDo9uuYmNwfdQ4j2rhIO4WTohf
         jNpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IyeFRzg53inALHfBmS3zOSagg+hWunS5EHqr69T31/c=;
        fh=2uwjezdKYD4IG9SpDBRoZEISQzmsPlB6HNGNppYMrnY=;
        b=SHNxXyjbjgRbCXwIfDk75nEwwKFeAQ8SGLeg+VD0w57gTZUVESdZeMHhRAyddpl41G
         tDvPLdGhgfRKVjfUmKQTy62H5QbxALyxmmGJFApmzCBpTS1uGy6lOOkkx0/GgInOnXTI
         pOZlFj0K4wCP1nyn8L23fKU9dw/cxHD25FiHWqLu+B4UfxPRrXZgG+5EENVm4eSdSnk9
         J4kr3EpsL2kCaJcAhvD15W4owI3N1HuJkerFUw6AWmOGVxRDCd5O8ecAFyDzZMrlbN24
         rh4n7FmguwyX7QKIvW+HSIwmfHab2saumGYu6iefZUv4duZu1MNO+fMy6jcjPmeLAp84
         vvrA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796799386; x=1797404186; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IyeFRzg53inALHfBmS3zOSagg+hWunS5EHqr69T31/c=;
        b=h26vB1ekhZHj5qFsOxfITkXpPndyg9/Max7gMGtb0pwEYnyLEuybb0bl3MWy9bU9S+
         +Z1F4nfGNySDl5p0vQeIZGM61aVSL7mYmMvk3y1388C2SrT2+h7chKw7EG9Zh+NlFQ+y
         jY1tQFou0Ty4/6VZDpnEqdOvIBnQ+Fvd+vzftFyBPyVq/qpHEmMS3JpgcGM8tbmKtGNQ
         PH8uDiEKvU5LHA3N0RGQPuYoU8puYFCnQcW/QE+aJdcBEYZMsmsEACMOYJbShbLPSmBo
         oKEDo8t0ogiS4Cqn/RQNuRPB1lZRLfJfRqQ/SEfKgfbUkZXRucts+Zc4O2d1TwLK1Lwi
         imAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796799386; x=1797404186;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IyeFRzg53inALHfBmS3zOSagg+hWunS5EHqr69T31/c=;
        b=aLWEs9kRC6ujSRt6o3BV2jUVzPH7Tkcp8viBbgb8fhIjRSKtrKcKM7ypP5IWv/kPJq
         zrTiQcjoy5eCZpiKt4kRQdSVz1+Vu/WuwZXsqaaEcZOeQj94m1/C4WRhLanURPRyssXu
         G9XU8KzVs6fW4Ab4rsxwc1TGceYWdHc2jxVnbVhug1EFnBHcVqh5XS6eZtZzazmWg9Da
         8IaWzDjH95KX6/GPRk8KRPM2KvCFCqzd+Y9J79YHC1ahtN5+P3Ifw1vpWYwLMRACt5w4
         8Noh/Jk3RaAHW2aDfpKYTxIBcXRRBNkR35daMHa9UxC2S5wfsKzzA5GbR/5DJHVaeBWp
         sjRQ==
X-Gm-Message-State: AB4q+uEAuhXijBORLPjPFcou3gHmvmO4LrYvY6ncyYkgwBKoN4AwCwyX
	Zry1d0hHC8L+K9WTh5QQZ1cPJHnVJ514uOUnm6dicBvUiFwqKRzmtJPgoUwCoPzhgb6cjDSpETB
	+YmSKVQ1xSdxHAa6NK6PPILkQvsbRUIaH2pXKzRyjiA==
X-Gm-Gg: AZFdTZdEVnC4CUVkZrgA+rO+rp4SHnoCxCShKpsBW23ge43xwTlpKXIL7Kxi8Epzpq4
	QxJefOyGHIZWDOdAKlwbmbF3lc9X04/W+85acEPcNVum7qcX966sd3EryDh7md/hu1vh2abVYMF
	hj5TCjutW07y6Yp8+jMiaAomJ54pZJ4Qav3h0Kx89k4i6u+HjCZRuYkfiataC2B1lro6tMKqNrj
	lcS5axaA95LqEwTH+n022RdeWg2Y8gChcqb0bX+7142M4psXOKdIrAqycUIXFJ/BIPPUQahLuPC
	mMSBFqgOpDi3TIpDlk0JiNYs8HvKf1QzXMGEvMdR4ShPQVxEuG+FkUJZqxNc/9OG0D8QG68FDED
	LPZY6O9NiiHiN1nY51nBlpp9LRS5X0MR+TojOLDEWcIv/e6+1bQ==
X-Received: by 2002:a05:651c:a323:b0:3ac:f258:6199 with SMTP id
 38308e7fff4ca-3b0447e247fmr4073061fa.22.1796799386054; Tue, 08 Dec 2026
 22:56:26 -0800 (PST)
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207141250.120253-1-diangangli@gmail.com> <20261207141250.120253-3-diangangli@gmail.com>
 <sashiko-outbox-254278@kernel.org>
In-Reply-To: <sashiko-outbox-254278@kernel.org>
From: Li Diangang <diangangli@gmail.com>
Date: Wed, 9 Dec 2026 14:56:14 +0800
X-Gm-Features: Aa3M54q0P-_B7ZEAiycvZ7Yb46GeC8oL3Tnm4-QCeIkVgVN6DxJ6N9H_YgTYh-w
Message-ID: <CADPgJOt-CrCzoNa0O1Lfe4GVhTevK=ocuAjg=wDL=C2xFsojEg@mail.gmail.com>
Subject: Re: [PATCH 2/2] ext4: use wakeup_flusher_threads_bdi() in ext4_nonda_switch()
To: sashiko-reviews@lists.linux.dev
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu, 
	Diangang Li <lidiangang@bytedance.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, 7 Dec 2026 at 22:46, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] ext4: ext4_nonda_switch() widens writeback from superblock to
>   shared bdi
> --
>
> commit e5c32757866a933623c58ccc872c20024897572d
> Author: Diangang Li <lidiangang@bytedance.com>
>
> ext4: use wakeup_flusher_threads_bdi() in ext4_nonda_switch()
>
> This commit replaces try_to_writeback_inodes_sb() with
> wakeup_flusher_threads_bdi() in ext4_nonda_switch() so low-space
> writeback is kicked asynchronously without blocking or taking s_umount.
>
> > diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> > index 07a62d8569d31..76822cb159b9a 100644
> > --- a/fs/ext4/inode.c
> > +++ b/fs/ext4/inode.c
> > @@ -3323,7 +3323,7 @@ int ext4_nonda_switch(struct super_block *sb)
> >        * Start pushing delalloc when 1/2 of free blocks are dirty.
> >        */
> >       if (dirty_clusters && (free_clusters < 2 * dirty_clusters))
> > -             try_to_writeback_inodes_sb(sb, WB_REASON_FS_FREE_SPACE);
> > +             wakeup_flusher_threads_bdi(sb->s_bdi, WB_REASON_FS_FREE_S=
PACE);
>
> [Severity: Medium]
> Does switching to wakeup_flusher_threads_bdi() widen writeback from this
> superblock to every partition sharing the same physical disk?
>
> All partitions on a disk share one backing_dev_info via setup_bdev_super(=
),
> and wakeup_flusher_threads_bdi() sets WB_start_all on every dirty wb on
> sb->s_bdi.  wb_check_start_all() then runs writeback with work.sb =3D=3D =
NULL,
> so writeback_sb_inodes() no longer skips inodes from other superblocks.
>
> On a multi-partition disk, buffered writes on a nearly full ext4 partitio=
n
> force immediate writeback on healthy sibling partitions across all cgroup
> wbs, defeating delayed allocation and write coalescing while delaying
> delalloc reclamation on the low-space partition.
>

Yes, on a partitioned disk this will also kick WB_SYNC_NONE writeback on
sibling partitions sharing sb->s_bdi.

Since commit 3c4d716538f3 ("writeback: queue work on stack in
writeback_inodes_sb"), fs-writeback assumes any work with work.sb !=3D
NULL has s_umount held by a synchronous waiter. Doing async per-sb
untagged writeback would need per-sb in-flight deduplication, passive sb
pinning, and super_trylock_shared() handling in wb_writeback() just for
ext4_nonda_switch(). Given this only triggers when free_clusters < 2 *
dirty_clusters, flushing dirty pages on the same disk early doesn't seem
worth complicating fs-writeback superblock lifetime rules.

> Because wb_check_start_all() also leaves for_background and for_kupdate
> unset, wb_writeback() does not yield to queued wb->work_list items such
> as sync_inodes_sb(), and continued writes keep re-arming WB_start_all.
>

try_to_writeback_inodes_sb() -> __writeback_inodes_sb_nr() also leaves
for_background and for_kupdate unset, and additionally sets
tagged_writepages =3D 1 (write_chunk =3D LONG_MAX).

Re-arming WB_start_all cannot starve wb->work_list either: WB_start_all
is only cleared after wb_writeback() returns, and wb_workfn() ->
wb_do_writeback() always drains wb->work_list before checking
wb_check_start_all() again.

So I'd prefer to keep this simple.

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207141250.12=
0253-1-diangangli@gmail.com?part=3D2
