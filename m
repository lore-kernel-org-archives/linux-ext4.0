Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795963036;
	b=n4rHUDZITAUZgEGbPNsJFN+/wahiYEUQr/ljqcQnVOUXbgq6nd65785mS67L6Wqyxu/X
	 br7o2tB2z1bPCiMM17QMFWgAZnNBkzEz+qM/7m+uFV09M+nXU2om6JJHn1UF9u2QRC5eZ
	 gbeAe8c5pq+H7VfRv6y6gNkUpIU57fiqqcRr9CI/HR7Y9Iei65QI9n1M+0+0TQd+SIlB4
	 PHkm7y8eB++h3EMe+Ev+Q2YLSTswVrXjiN95JgEd+9y0ynpzDD0nrY/Mfn63nKwNDjj48
	 3fIYiPBTPCj6W7reyroiZOTSDhWSBUidYORH32nG9YEF5M4WuoE8eC0etUSESr9k2Og==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795963036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=q1FDswpNXeBVDh3Z5ey7J4Xp6IFpD/lIdiJNyCVUxm8=;
	b=t/tWqkiHUFs+tt9OheQzty6puYlKFcvZhj2Mm6XL9y2AK9yHlGMkT5ZDCBrFy+eoQuyA
	 zUW6VnOp0+r3YnFqIQMpWRFVpn+Ou8SXckhBJ2jsvuqvx04Q5iqAF2bWSCxO+SaA0CZ3f
	 MZUVQ1TfG/pfYVxAJzAVn6XtcitafpbtxTRnNgLiVHXgb9oWBkgQbMrfwLJ2B6CohqNM2
	 w1+ZOaVN8Z4zXLVcDhbGVolEbztqE+ZI0BfKJfDLag0WigjhNxbuncqgtScWFPi6cyFRK
	 ZOUHsrzzSe4QLstREYUTm4h5JZ5Laze6QhSsdX9zLHLmZHdW2B7jxPq00nSkbTvTAdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=northecho.dev;
	spf=none smtp.mailfrom=northecho.dev;
	dkim=pass header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CLLo15ds;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C877606A31C
	for <linux-ext4@vger.kernel.org>; Sun, 29 Nov 2026 14:37:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C877606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=northecho.dev
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=northecho.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CLLo15ds
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-4bdbc87e007so257825fac.1
        for <linux-ext4@vger.kernel.org>; Sun, 29 Nov 2026 06:37:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795963035; cv=none;
        d=google.com; s=arc-20260327;
        b=WpZ3E7EInOdarhoq4klVcxZ61gpy+fzKyjX9JUjqYfZV7ZQuR57/xTnseQfL/XcQHo
         ql/mWfLNYqohQKqiueDyxNOD7CHMeeEMvRoCiio7hpPKY8c5e2I2xZ4i/h9bCuDCojsN
         T8gr2WMF/tVnyTNjeraT9g2C1hMFvhpSXJPqxMuOIZ8mV7bC75sZ+JXB4poxi4eq8M84
         tcDIzIFKGTenItZC1KiGLbAnwSglzilfZs+23pHQYDOb2wpKzrv/fgKE0vsHFSN+Zwib
         tQMvrgLj3v6Vho7r5nRXZl+oql82nRth8QPAe2eUBMXYVx8uy6cPdNeaCLtp6ghz0ybe
         MWyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=q1FDswpNXeBVDh3Z5ey7J4Xp6IFpD/lIdiJNyCVUxm8=;
        fh=Necl0CGf8xSCpIZ6iv8+GAQKt6qZIvE/fv3YOKNU6o4=;
        b=kQ9WbCcSwPUZ8SQ3R771yFka8ZzMvjBPDrmr8Eypf9joSEpbZMGtrfa4vfuhxjgdzl
         dRh0qBoZZNHd+6rSj8R8aS11VfD3ZJCphRJhuB5DU4OWq3dXyqxIkRoRYwhBqL48OIfO
         2Dq2XbTKd+QsdpMDpKznXPNe1LEjwwjnXIjQOGyV+Am0HPurKFWZG7I3msiAd0ypn2Zd
         /XAZ+mfCJMmGf98e2hrqiZagR/PdcBiJ4/Otx4KEIGLCE4e04VzIuxf7ZWcfQng2THJk
         +KDHgUqAZ7NtdH9x6RA1WP3eXozfeK+tpmP6VmZBszZvBh/X0UyffXWQ3L3O5OJ4cSsP
         Y12w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=northecho-dev.20260707.gappssmtp.com; s=20260707; t=1795963035; x=1796567835; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q1FDswpNXeBVDh3Z5ey7J4Xp6IFpD/lIdiJNyCVUxm8=;
        b=CLLo15dshmHVASIsLNFTNZpckWauukjx+Guzi1Jox47hsx3mkdXUsWBF1Yu6bGTItz
         l7DjmS9yzbHA7JsdNFMlz86PDMiBugGcS8BTT+YSRWiM+5ZTWuxfObliBsRoV7hK2fge
         K4h1PIG7YVPNqKvISgKh0HM9F2jRFZlks0443m54WQGwkzm8C3WJoYsVHMNjWJt5A1X6
         Hd/hljlEXuL3NvgsfnBNr2dbtnPKf1Fg7drDIKBZ1pDGxbZ6ZyNdqP/rN9JXNrrSd54+
         43/jR/8SgPFQB9AR322reogTUBEUP/2s1HoxPToYCzl8pJiO05eueJA6KjgZLRRijtXL
         7BDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795963035; x=1796567835;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q1FDswpNXeBVDh3Z5ey7J4Xp6IFpD/lIdiJNyCVUxm8=;
        b=SnBG80bplRwDRwuj2cZPwaZLWA8ZKefkfivXYECpKO9qy2ndo82bQyuiW6VpD6UNhm
         Aw3VHsoU/fD58Jj/p8l1y5zgGaMiKB2FcK9rE6GEPwLuyt0R+BfwqRKLlsQz7MPsvnWj
         GmrY5DsXvgX1tN+ceSrXsH9RzR/jDAuR+3j/fesmRfn9+9IoWgaRKfQ4UjYcF1U0pXmC
         ItF9eM+s099oxXrtmX57MfGudpKoRhEBAvOX14qPL7AvRCNGVNrgDZ4MFVt/dAIV7vV4
         SOV1UuAZEzn4QM7SJQ5ayeOmpBHDvPIjPXuR6NKcZZU1C4szCNVX12Jtpbmf5zGjQXRp
         skwg==
X-Gm-Message-State: APuU4Z81Qsoq7N1l1jjEqB0VUel3cp7YYo+S4fYNRTodkDcptm0Osj6R
	wVo8mEmGN8MkMJeIrn3p/vm/TOZcg5wfrFoLcyAMpayciB068xpaqVqvr2SsEr/fZMXRcLkYdGl
	ziY/Nny5jBIMqncbg3LHwlMu6TXD+0NWAhJFJvo+Zpc0=
X-Gm-Gg: AZFdTZeXjpzJrAxyoSl0EiPHDG4YOeo/ZStuZ44dcLIEiUaubzrXgawAHyQehNNVbWk
	hf+Ydq9hSMdBSchCDP8Vna2fbvswFBZA+n8GE9oOT9gAyTyVDqzL3I82oFQKCCdVjayLI1Mm+gG
	VjMJ2zuxl3WnEapzovl/C/Kw7DPdGaSKzM7+H+/uV0oikyjpa+YWNdwV3voORtN337dZZEw+pu2
	7jEkIDfuBt5xznGw94MINB/4cDLjOQdTe4fuKZUqAFz5GrcBn/sH1aqgo5dADPQNb4pZq9y4AbM
	bz/wUXqsCUAFV1FJ8tmJNVz9rapgKEuPLQxHe/9ETH4xTAqvn8375FpUdBy6prFENx4gaNKWqc7
	H3l+ydVoqQOy2fAUV0ncDwK8hOuWNDyxxZ70=
X-Received: by 2002:a05:6870:390c:b0:4ad:2118:4adb with SMTP id
 586e51a60fabf-4bc82489bbdmr43319958fac.4.1795963034845; Sun, 29 Nov 2026
 06:37:14 -0800 (PST)
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128-b4-ext4-eintr-v1-1-dc38ab39d1e7@northecho.dev>
 <sashiko-outbox-239322@kernel.org> <CALgo1C9+s+g35HRv2krQaM8LO7-1Yo15d0nAVoze7ncfn31E2w@mail.gmail.com>
In-Reply-To: <CALgo1C9+s+g35HRv2krQaM8LO7-1Yo15d0nAVoze7ncfn31E2w@mail.gmail.com>
From: Christopher Lusk <clusk@northecho.dev>
Date: Sun, 29 Nov 2026 09:37:03 -0500
X-Gm-Features: Aa3M54pyL0GxzDA3_LFtOpAgQ7ybkSoosc2sqYgeNuS4Nhya27egGOlCLJA1Wxw
Message-ID: <CALgo1C_Yc59vzJax_t1rwAVbkUM0z4ynjUXMMetUX=E7BBOHag@mail.gmail.com>
Subject: Re: [PATCH] ext4: do not report interrupted truncate as filesystem error
To: sashiko-reviews@lists.linux.dev
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu, adilger.kernel@dilger.ca, 
	libaokun@linux.alibaba.com, jack@suse.cz, ojaswin@linux.ibm.com, 
	ritesh.list@gmail.com, yi.zhang@huawei.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 8:48 AM Christopher Lusk wrote:
> I think the zeroing should move before that point, as
> ext4_truncate_up() already does. Zhang Yi, does that match what you
> intended for the iomap path, or would you prefer a different approach?

Some lab data on the two options. Each result is three runs in which a
kernel probe confirmed that ext4_block_zero_eof() returned -EINTR. Every
hit was a truncate-down, not the truncate-up that v1 described. The base
was the ext4 dev tree at aceadbccd428, mounted with buffered_iomap.

Returning -EINTR from ext4_setattr() without ext4_std_error(), leaving
the orphan record for the next mount:
- orphan_file: a later remount,ro logs "Orphan file not empty on
  read-only fs"; deleting the file and remounting logs "bad orphan
  inode". Both leave the filesystem read-only.
- ^orphan_file: remount,rw after a remount,ro is refused ("unprocessed
  orphan inode list"); deleting the file and remounting fails the mount
  with "bad orphan inode", although e2fsck -fn reports the filesystem
  clean.

Zeroing the new EOF block in ext4_truncate_down() before the orphan
record and the new size are committed, and skipping the second zeroing
in ext4_truncate() for that caller: the interrupted shrink leaves the
file unchanged, with no errors, clean remounts and a clean e2fsck, for
both orphan formats.

That change also affects the non-iomap path, so I'll run xfstests on it
before sending anything. I can post it as an RFC if the direction looks
right.

Thanks,
Christopher

On Sun, Nov 29, 2026 at 8:48=E2=80=AFAM Christopher Lusk <clusk@northecho.d=
ev> wrote:
>
> Subject: Re: [PATCH] ext4: do not report interrupted truncate as
> filesystem error
>
> On Sun, Nov 29, 2026 at 04:54 UTC, sashiko-bot wrote:
> > - [High] ext4: incomplete truncate-down and orphan corruption in
> > __ext4_std_error()
> > - [High] ext4: infinite loop in ext4_orphan_cleanup() on -EINTR in
> > __ext4_std_error()
>
> Both points are correct, so please don't apply this patch.
>
> Suppressing the error in __ext4_std_error() hides it from callers that
> rely on EXT4_ERROR_FS. ext4_orphan_cleanup() can then loop forever, and
> an interrupted truncate-down leaves the filesystem writable with its
> orphan entry leaked.
>
> The test claim in the notes was also too strong. The validator stopped
> after the first kill without confirming that iomap_write_begin()
> returned -EINTR, so "clean in 3/3 runs" does not show the path was
> exercised.
>
> v2 will handle the error at the caller. Truncate-up fails before
> anything is committed, so ext4_setattr() can simply return -EINTR
> there. Truncate-down zeroes the tail only after the new size and the
> orphan entry are committed. I think the zeroing should move before
> that point, as ext4_truncate_up() already does. Zhang Yi, does that
> match what you intended for the iomap path, or would you prefer a
> different approach?
>
> Thanks,
> Christopher
>
> On Sat, Nov 28, 2026 at 11:54=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
> >
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issues to consider:
> > - [High] ext4: incomplete truncate-down and orphan corruption in
> >   __ext4_std_error()
> > - [High] ext4: infinite loop in ext4_orphan_cleanup() on -EINTR in
> >   __ext4_std_error()
> > --
> >
> > commit 58e5e8252974ec4aca8d6342e1b1e890589567bb
> > Author: Christopher Lusk <clusk@northecho.dev>
> >
> > ext4: do not report interrupted truncate as filesystem error
> >
> > This commit ignores -EINTR in __ext4_std_error() when a fatal signal is
> > pending on current.
> >
> > > diff --git a/fs/ext4/super.c b/fs/ext4/super.c
> > > index 880f664d6c04b..112dfae7a7386 100644
> > > --- a/fs/ext4/super.c
> > > +++ b/fs/ext4/super.c
> >
> > [ ... ]
> >
> > > @@ -1022,6 +1023,9 @@ void __ext4_std_error(struct super_block *sb, c=
onst char *function,
> > >       if (errno =3D=3D -EROFS && journal_current_handle() =3D=3D NULL=
 && sb_rdonly(sb))
> > >               return;
> > >
> > > +     if (errno =3D=3D -EINTR && fatal_signal_pending(current))
> > > +             return;
> >
> > [Severity: High]
> > Can ignoring -EINTR here leave a file half-truncated and leak its on-di=
sk
> > orphan entry when a shrinking truncate is interrupted?
> >
> > Unlike ext4_truncate_up(), ext4_truncate_down() first commits a transac=
tion
> > that adds the inode to the on-disk orphan list and shrinks i_size and
> > i_disksize, and only then calls ext4_truncate().  On buffered_iomap, wh=
en
> > the new size is not block-aligned, ext4_truncate() calls
> > ext4_block_zero_eof() -> ... -> iomap_write_begin(), which returns -EIN=
TR
> > if a fatal signal is pending, aborting before freeing blocks past EOF o=
r
> > removing the on-disk orphan entry:
> >
> > fs/ext4/inode.c:ext4_truncate_down() {
> >     ...
> >         if (ext4_handle_valid(handle)) {
> >                 ret =3D ext4_orphan_add(handle, inode);
> >                 *orphan =3D 1;
> >     ...
> >         i_size_write(inode, newsize);
> >         __ext4_set_i_disksize(inode, newsize);
> >         up_write(&EXT4_I(inode)->i_data_sem);
> >
> >         ret =3D ext4_mark_inode_dirty(handle, inode);
> >         ext4_journal_stop(handle);
> >     ...
> >         truncate_pagecache(inode, newsize);
> >         return ext4_truncate(inode);
> > }
> >
> > ext4_setattr() then runs ext4_orphan_del(NULL, inode), which clears onl=
y
> > the in-memory orphan state and relies on ext4_std_error() to mark the
> > filesystem in error.  Returning early from __ext4_std_error() leaves th=
e
> > filesystem read-write with blocks still allocated past i_disksize, an
> > unzeroed tail block, and a leaked on-disk orphan slot (causing a later
> > read-only remount or freeze to fail with EFSCORRUPTED in
> > ext4_mark_recovery_complete()).
> >
> > [Severity: High]
> > Could returning early here also cause an infinite loop in
> > ext4_orphan_cleanup() if the mount or remount task has a fatal signal
> > pending?
> >
> > When recovering a linked orphan (inode->i_nlink > 0) with a
> > non-block-aligned i_size on the superblock orphan list,
> > ext4_process_orphan() calls ext4_truncate(), which fails with -EINTR in
> > ext4_block_zero_eof() before updating es->s_last_orphan:
> >
> > fs/ext4/orphan.c:ext4_process_orphan() {
> >     ...
> >                 ret =3D ext4_truncate(inode);
> >                 if (ret) {
> >                         ext4_orphan_del(NULL, inode);
> >                         ext4_std_error(inode->i_sb, ret);
> >                 }
> >     ...
> > }
> >
> > ext4_orphan_del(NULL, inode) only unlinks the in-memory list entry, and
> > the while (es->s_last_orphan) loop in ext4_orphan_cleanup() relies on
> > EXT4_ERROR_FS being set by ext4_std_error() to break out.  Without
> > EXT4_ERROR_FS, es->s_last_orphan never advances and the loop spins
> > forever on the same inode.
> >
> > --
> > Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261128-b4-ext=
4-eintr-v1-1-dc38ab39d1e7@northecho.dev?part=3D1
