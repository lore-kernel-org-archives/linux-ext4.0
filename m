Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795960095;
	b=TDGtdxJ3wsmjC47QTHFa9WnLaMi/c99cmkgWraXS8PUxVrtxjj99e8kpla3SUDSTGMuz
	 d3xAMiNU6BGxwmcZETbq8Pa2w1CN1yFRWgJtMlvo+LeiRKZX3QbZtgczHACPOX7WSJZ1C
	 JpHi75W60Nm+wwLEBMSYfYUnCxtKWIzV0iU6FzpKbT2byfAphRKzvWIaDTplWeRee2Wl3
	 3llkpW+GOGXJyMegHzvx+UlMLIJhoyVqqcCjzzrfxyYhIKTxAcMMqYZqs5Xy/uJTCVhh9
	 I+gPlOMwpss91xScwVX38iTogb3X6EElCKVgsfaNMCfxm/ieCBmjmrUe1EOUZBOANqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=8cyQurQT/YdXlOHUeZCW9euNugabC88zZJ7ivKhuemM=;
	b=oTb0zE68DVX6tL8zMSIhQbS3lBAE8uQjcQdyXIrWFuKmZZC00FTKnLBZG75RboB16KEn
	 6lOsD/VgLIHYiZxwtvu4wiqUnpfgZhxPDlzXnzBaiKnOZz6AX9E9scmUrYJJc3bCRfWa0
	 Yx9guNCcVQpT5tB6UL/Zg4hv7ZGYpAbs8sQV3xnDMfgvKfIUbI7XagvYJxXURI7YehjMq
	 DdOTf5dfbzPwP3jgLiz6FVbP8xJdU1tTYzhTXd774G3LEP+/g/aq7PKHRtku6W1c9OvhL
	 W9rUBoa6pjkmW7wI34MDr8biX+KO18fSDd6PKMTIRM4qAbV8XSf9gwvod1HAn9JTiDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=northecho.dev;
	spf=none smtp.mailfrom=northecho.dev;
	dkim=pass header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=YHwUPSso;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82EC8606A32A
	for <linux-ext4@vger.kernel.org>; Sun, 29 Nov 2026 13:48:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82EC8606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=northecho.dev
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=northecho.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=YHwUPSso
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-8634e43bbc1so926842a34.0
        for <linux-ext4@vger.kernel.org>; Sun, 29 Nov 2026 05:48:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795960094; cv=none;
        d=google.com; s=arc-20260327;
        b=lDxEP7FMiBaLnrJeLt/iUun34AuLX5Fb/v77Fr9JnmYn3RiIza0Zq1MHIF/iGk7ttS
         ybvHPP5XRUj3V4n63Ig0qRCG1VwiYXIHToK9+1IKqJqSVeQDV9qYBpuYXpMc7538A9Zh
         YEA2So/bUDUfReSC7pPBfcptrTopjXgW8OaCCvXqqFSlngUE3Y1TSWNpWT3d2nGSNDfe
         G+UHjIYJ2v5DX1GHH67b9k75NifouA0/z2bmeh6NJoU6JKY8xxQHp9ke9OySinGARajw
         3/FKzEoVkytPC8zizFgtWwBQ3/LW3L34yq8e7iPfAvVW7jEkEDmFJh3BpsmHmJSNehq4
         n3Og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8cyQurQT/YdXlOHUeZCW9euNugabC88zZJ7ivKhuemM=;
        fh=Necl0CGf8xSCpIZ6iv8+GAQKt6qZIvE/fv3YOKNU6o4=;
        b=rIExgstqBpbOF/e18EelBA/QRvrp008wirnzi9UJ78LYu8NJY6T6+LdQoiRjd9GjbV
         vxPRat7dgHuFVGv41AkFB8Bj0OG63WX0UCy2RuiqTD/TMRBBWvZAmlHiHdlzyWVo82jh
         et7NJfvK1QATzLxUvRxUifFiccKDTO2KMym6Ju9IPdtdNLPP6NRLidsVYCq0v+5DLFmi
         OchDe/+VNLWnz1GF2FUD+h8gibhpN6k/JyOzded6+7xB8kyiqupk0NRnI/6LcNiFFJZs
         IExrNGTjdPectXEO3kjE0V2/0qmcdWLwTHI+sA/BZn2iP2tOt9iJiXhSVTI2jrhY8EQA
         NiqA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=northecho-dev.20260707.gappssmtp.com; s=20260707; t=1795960094; x=1796564894; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8cyQurQT/YdXlOHUeZCW9euNugabC88zZJ7ivKhuemM=;
        b=YHwUPSsojZMIxrRED8U6HJ69QPQL116zagCpJIak3R9Vl6ZB/1ZtmXVJ3D/u4D8ctx
         0slDdLWk1M5jfKYgHWl7PGDIt411Rh2TlPDMUnXPx/55ChKHcPgF018E+n2O2a7Jc8x1
         Mm0rUXWNICzlJpOwHJNWB+D91nTHfNAU7G353gMqROT5F17n4QoM3J+MC+eZ4sSzBNnL
         J2F1BsEBHflq5E7ODvbWIq4o2bWmoFVuOdwjgBaeRfAYMhEDHKvNqcbdNAo83huuHeD7
         +JeKlWW0Ub2LZw3ggkcpUPpBa+QKDJFG8AqM6g5pVp7dUW0muMStKaHQ6w/SBo58mCBq
         IRVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795960094; x=1796564894;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8cyQurQT/YdXlOHUeZCW9euNugabC88zZJ7ivKhuemM=;
        b=CRCLRcoRpopk4nzZohT7eTSNewIDP34SeVC5OZSVq8nilWIQmsmTyQNbSadlTjRpB0
         LihrgBDNfNLa3ge/u8MiVHAxxS52zNtnwclHj5WOsusQWaurQJt+MchTnJTE18vSG9JG
         GDfMva5boyoqe+9EcRmasgdgqgRPXghAa5675FLcyG5JRW/xD5MJxML2R+y3atNugR4L
         kJcr8JEVk8dFNkc1l8yqFQlxZDFWlBpNBGbMa4nMmDQNPd6SlZhQirssELtPNXpBndew
         3uJaUdGT50PNxGpI1CcNffgEe0LTbLTKustz9XaIp2iyQCO+xc3sinKuLb8ZZ8AEU0jj
         c81g==
X-Gm-Message-State: APuU4Z//VxixRJuSziPXKQS3aUodJ0h6Q+m00036Xc2cd1rH6SYq/N80
	9no6D2fUeEtSG2zEbD1DCtaguJgX/vPqQlfAY7Fu/rBAsld+n+/kGpymJNIYy0U6Ca6ZQYmDEn4
	73apDnABqiFfyCry1abnhnqd2culvIYIhicp0WfXHfmI=
X-Gm-Gg: AZFdTZfQ3xVNlzzQ0wXHKM8+AcVJHh3T4ExovFVctyKFKAqf4ttvAr20sApHLM/Pw3w
	fsx890nV3Nu9YrdBBQxMnrzeSTdJKKEArZAtYB3lNrON3tKas4PqkBbGEQN4dJZgzem1rEEn0/1
	p77d+HMGI7ViQ92mnmqP//0umXJFClm2Zfqw/rZZrPJSvmPbE1as21HM0KCti9cTYPRajK+Gm7f
	2AmTsLPl+R1D9b3oiP76/VG8SP0yyd3F1PGdMD+b2XKzXK6LM/z1qI6ehVNr5w5JtxNZGpysdlg
	R7fWKv38nAva12g8KnjiTgosz2CHJtb/66qz/tDNKS/8Ye5FX/MgHpKwjUN/wCkUwU+UvvKtvBw
	B366fjDwUl9gQ66QAQWEKHvwbioNhw3yEjB4=
X-Received: by 2002:a05:6830:19e9:b0:85d:4f96:48b3 with SMTP id
 46e09a7af769-863153046c6mr36211735a34.1.1795960094402; Sun, 29 Nov 2026
 05:48:14 -0800 (PST)
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128-b4-ext4-eintr-v1-1-dc38ab39d1e7@northecho.dev> <sashiko-outbox-239322@kernel.org>
In-Reply-To: <sashiko-outbox-239322@kernel.org>
From: Christopher Lusk <clusk@northecho.dev>
Date: Sun, 29 Nov 2026 08:48:02 -0500
X-Gm-Features: Aa3M54rTt9jVxqQkhHG497IW_l81EZ3fTPenZLZv32BlCo8DHvoFKZ5ShKJSKgQ
Message-ID: <CALgo1C9+s+g35HRv2krQaM8LO7-1Yo15d0nAVoze7ncfn31E2w@mail.gmail.com>
Subject: Re: [PATCH] ext4: do not report interrupted truncate as filesystem error
To: sashiko-reviews@lists.linux.dev
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu, adilger.kernel@dilger.ca, 
	libaokun@linux.alibaba.com, jack@suse.cz, ojaswin@linux.ibm.com, 
	ritesh.list@gmail.com, yi.zhang@huawei.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Subject: Re: [PATCH] ext4: do not report interrupted truncate as
filesystem error

On Sun, Nov 29, 2026 at 04:54 UTC, sashiko-bot wrote:
> - [High] ext4: incomplete truncate-down and orphan corruption in
> __ext4_std_error()
> - [High] ext4: infinite loop in ext4_orphan_cleanup() on -EINTR in
> __ext4_std_error()

Both points are correct, so please don't apply this patch.

Suppressing the error in __ext4_std_error() hides it from callers that
rely on EXT4_ERROR_FS. ext4_orphan_cleanup() can then loop forever, and
an interrupted truncate-down leaves the filesystem writable with its
orphan entry leaked.

The test claim in the notes was also too strong. The validator stopped
after the first kill without confirming that iomap_write_begin()
returned -EINTR, so "clean in 3/3 runs" does not show the path was
exercised.

v2 will handle the error at the caller. Truncate-up fails before
anything is committed, so ext4_setattr() can simply return -EINTR
there. Truncate-down zeroes the tail only after the new size and the
orphan entry are committed. I think the zeroing should move before
that point, as ext4_truncate_up() already does. Zhang Yi, does that
match what you intended for the iomap path, or would you prefer a
different approach?

Thanks,
Christopher

On Sat, Nov 28, 2026 at 11:54=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] ext4: incomplete truncate-down and orphan corruption in
>   __ext4_std_error()
> - [High] ext4: infinite loop in ext4_orphan_cleanup() on -EINTR in
>   __ext4_std_error()
> --
>
> commit 58e5e8252974ec4aca8d6342e1b1e890589567bb
> Author: Christopher Lusk <clusk@northecho.dev>
>
> ext4: do not report interrupted truncate as filesystem error
>
> This commit ignores -EINTR in __ext4_std_error() when a fatal signal is
> pending on current.
>
> > diff --git a/fs/ext4/super.c b/fs/ext4/super.c
> > index 880f664d6c04b..112dfae7a7386 100644
> > --- a/fs/ext4/super.c
> > +++ b/fs/ext4/super.c
>
> [ ... ]
>
> > @@ -1022,6 +1023,9 @@ void __ext4_std_error(struct super_block *sb, con=
st char *function,
> >       if (errno =3D=3D -EROFS && journal_current_handle() =3D=3D NULL &=
& sb_rdonly(sb))
> >               return;
> >
> > +     if (errno =3D=3D -EINTR && fatal_signal_pending(current))
> > +             return;
>
> [Severity: High]
> Can ignoring -EINTR here leave a file half-truncated and leak its on-disk
> orphan entry when a shrinking truncate is interrupted?
>
> Unlike ext4_truncate_up(), ext4_truncate_down() first commits a transacti=
on
> that adds the inode to the on-disk orphan list and shrinks i_size and
> i_disksize, and only then calls ext4_truncate().  On buffered_iomap, when
> the new size is not block-aligned, ext4_truncate() calls
> ext4_block_zero_eof() -> ... -> iomap_write_begin(), which returns -EINTR
> if a fatal signal is pending, aborting before freeing blocks past EOF or
> removing the on-disk orphan entry:
>
> fs/ext4/inode.c:ext4_truncate_down() {
>     ...
>         if (ext4_handle_valid(handle)) {
>                 ret =3D ext4_orphan_add(handle, inode);
>                 *orphan =3D 1;
>     ...
>         i_size_write(inode, newsize);
>         __ext4_set_i_disksize(inode, newsize);
>         up_write(&EXT4_I(inode)->i_data_sem);
>
>         ret =3D ext4_mark_inode_dirty(handle, inode);
>         ext4_journal_stop(handle);
>     ...
>         truncate_pagecache(inode, newsize);
>         return ext4_truncate(inode);
> }
>
> ext4_setattr() then runs ext4_orphan_del(NULL, inode), which clears only
> the in-memory orphan state and relies on ext4_std_error() to mark the
> filesystem in error.  Returning early from __ext4_std_error() leaves the
> filesystem read-write with blocks still allocated past i_disksize, an
> unzeroed tail block, and a leaked on-disk orphan slot (causing a later
> read-only remount or freeze to fail with EFSCORRUPTED in
> ext4_mark_recovery_complete()).
>
> [Severity: High]
> Could returning early here also cause an infinite loop in
> ext4_orphan_cleanup() if the mount or remount task has a fatal signal
> pending?
>
> When recovering a linked orphan (inode->i_nlink > 0) with a
> non-block-aligned i_size on the superblock orphan list,
> ext4_process_orphan() calls ext4_truncate(), which fails with -EINTR in
> ext4_block_zero_eof() before updating es->s_last_orphan:
>
> fs/ext4/orphan.c:ext4_process_orphan() {
>     ...
>                 ret =3D ext4_truncate(inode);
>                 if (ret) {
>                         ext4_orphan_del(NULL, inode);
>                         ext4_std_error(inode->i_sb, ret);
>                 }
>     ...
> }
>
> ext4_orphan_del(NULL, inode) only unlinks the in-memory list entry, and
> the while (es->s_last_orphan) loop in ext4_orphan_cleanup() relies on
> EXT4_ERROR_FS being set by ext4_std_error() to break out.  Without
> EXT4_ERROR_FS, es->s_last_orphan never advances and the loop spins
> forever on the same inode.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261128-b4-ext4-=
eintr-v1-1-dc38ab39d1e7@northecho.dev?part=3D1
