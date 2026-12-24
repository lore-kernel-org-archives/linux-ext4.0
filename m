Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798137812;
	b=5rnoghvfL1Xry8sCE5nf1fb2TjUkm5IbYSCtXnZDErKi3YCx/uAWq8BY5VJeb2e22Ehq
	 e/OstZxnJkJi7AM33DMl69c4Xrs9DbmIUtapziJMxe2iexhfj02qWTZmAjpaRNrRoWeoz
	 iW6h78hpDvZSzqeeyDFup3RR3nSHLM6NdwibQJd+pmOrhH5/DPfs474QWQ1nZy6hLb6TE
	 2RUs0YAE0AwJUZhnRyh75MSzQ6HjpvDqALbSFX23aBu13P25UzV0eugKFELcV1zYEEjxd
	 JxNN0b1dpZCJFzWOmvk56guefj+PuPplAo0RHp/6bqhSSeYHAneeJQm+uS8AKfk7AVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798137812;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=k/9JO4lsyr9abl4481JRGslIz0GJbbK4rZN6UC4e3l4=;
	b=P3D85dHmQoJIg7Ar5W5vffWwMYWCWHPYe/bLYoMSRIAqj81GkuZL4trEXw4wWIk3JfR2
	 WyMaCew4RUc7Wzpqf5B7Rn61RxrUgpRRqG9SAPJP+EZTBSQ0c2edBGcGV4pqdXC6OpP7m
	 UlLdCtD9nqa3x/ua03N8G/xUA2CODlYFzosKjTmfNQ6nJ4OR9qXD4GV6EBJS2i1bc7YSI
	 jgHqzfmhXmcAhRjHNJeH/fyX+0M/Uj2mGmZxVgyzIqJBscd0JepCg6sELs8CcjCYC4OEQ
	 VlWhbeyAxbH4mMkPGXG381K64N/x0+mytGGG3BgFVQZM1dvENyu4UgBoHaFf73GZs6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=itgVCf6v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B1E4606A32A
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 18:43:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=itgVCf6v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9208A1F000D9;
	Thu, 24 Dec 2026 18:43:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798137811;
	bh=k/9JO4lsyr9abl4481JRGslIz0GJbbK4rZN6UC4e3l4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=itgVCf6vJPH9txmlo51CgvasP1RQdxgEYbwY921NRfPQ49inytLkMAFtruFrfo7yK
	 OkNUDaQYRv6GYUayyCRxf8b/DbL+weyJqlEGfSM+dlQ/Z9q1SO+bqyQRp4VL/jYBs7
	 GtKrkvX7isDtNM0kS1OHnEk5dpfyFuL6BtbYelpumnHe+BbcixxGtySAWb5Cv44k40
	 qTYro7UpgRqMh9BR2O0USHcjqlEpcxaYOujv+TMRaC2tddepVprsskBmIJeSpLPzhU
	 aaRjcXgrXB8vEJhA08Y3dl3qJO5Mx7yH8zeN7RhZSXFxbOanIgiHAFcDGTvT5dnMtv
	 iRwsk/mQ1H3IA==
Message-ID: <sashiko-outbox-287603@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: fix inline data creation race
Reply-To: sashiko-reviews@lists.linux.dev
To: "Forest Huang" <foresthhys@163.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261224180146.3171463-1-foresthhys@163.com>
References: <20261224180146.3171463-1-foresthhys@163.com>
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
Date: Thu, 24 Dec 2026 18:43:31 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ext4: missing i_raw_lock in ext4_create_inline_data() races raw
  inode update
- [Medium] ext4: missing memory barriers in ext4_create_inline_data()
  for lockless reads
--

commit bc9908353406a8a636fbb35fc00b96a6bb6041e4
Author: Forest Huang <foresthhys@163.com>

ext4: fix inline data creation race

This commit takes i_data_sem for write in ext4_create_inline_data(),
clears ei->i_data alongside raw_inode->i_block, and sets
EXT4_INODE_INLINE_DATA before clearing EXT4_INODE_EXTENTS.

> diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
> index acdc65ce47960..cea3fec5be178 100644
> --- a/fs/ext4/inline.c
> +++ b/fs/ext4/inline.c
> @@ -327,16 +327,19 @@ static int ext4_create_inline_data(handle_t *handle,
>  		goto out;
>  	}
> =20
> +	down_write(&EXT4_I(inode)->i_data_sem);
>  	memset((void *)ext4_raw_inode(&is.iloc)->i_block,
>  		0, EXT4_MIN_INLINE_DATA_SIZE);
> +	memset(EXT4_I(inode)->i_data, 0, EXT4_MIN_INLINE_DATA_SIZE);
> =20
>  	EXT4_I(inode)->i_inline_off =3D (u16)((void *)is.s.here -
>  				      (void *)ext4_raw_inode(&is.iloc));
>  	EXT4_I(inode)->i_inline_size =3D len + EXT4_MIN_INLINE_DATA_SIZE;
> -	ext4_clear_inode_flag(inode, EXT4_INODE_EXTENTS);
>  	ext4_set_inode_flag(inode, EXT4_INODE_INLINE_DATA);
> +	ext4_clear_inode_flag(inode, EXT4_INODE_EXTENTS);

[Severity: Medium]
Can lockless readers on weakly ordered architectures still see this inode as
indirect block-mapped?

ext4_set_inode_flag() and ext4_clear_inode_flag() wrap set_bit() and
clear_bit(), which provide no memory ordering relative to the plain stores
to i_inline_off and i_inline_size.  Lockless readers such as
ext4_iomap_begin_report() call ext4_has_inline_data(), which reads
EXT4_INODE_INLINE_DATA and i_inline_off without smp_rmb() or READ_ONCE():

fs/ext4/ext4.h:ext4_has_inline_data() {
	return ext4_test_inode_flag(inode, EXT4_INODE_INLINE_DATA) &&
	       EXT4_I(inode)->i_inline_off;
}

CPU0 (pwrite)                     CPU1 (fiemap)
ext4_create_inline_data()
  ei->i_inline_off =3D ...
  ext4_set_inode_flag(INLINE_DATA)
  ext4_clear_inode_flag(EXTENTS)
                                  ext4_iomap_begin_report()
                                    ext4_has_inline_data() -> 0
                                      (reads stale i_inline_off =3D=3D 0)
                                    test_inode_flag(EXTENTS) -> 0
                                      <-- treated as indirect blocks

A concurrent fiemap or read on arm64, PowerPC, or RISC-V can then report
transient holes or skip inline-data reads.  Adding smp_wmb() before setting
EXT4_INODE_INLINE_DATA (and pairing it with smp_rmb() and READ_ONCE() in
ext4_has_inline_data()) would preserve the ordering for lockless readers.

>  	get_bh(is.iloc.bh);
>  	error =3D ext4_mark_iloc_dirty(handle, inode, &is.iloc);
> +	up_write(&EXT4_I(inode)->i_data_sem);

[Severity: High]
Can this race with ext4_do_update_inode() because ei->i_raw_lock is not hel=
d?

Concurrent callers such as touch_atime() during read() reach
ext4_do_update_inode() -> ext4_fill_raw_inode() without i_rwsem, xattr_sem,
or i_data_sem, synchronizing only on ei->i_raw_lock.  Zeroing
raw_inode->i_block before ei->i_data opens a window for data corruption:

CPU0 (pwrite)                     CPU1 (read -> touch_atime)
ext4_create_inline_data()
  memset(raw_inode->i_block, 0)
                                  ext4_do_update_inode()
                                    spin_lock(&ei->i_raw_lock)
                                    ext4_fill_raw_inode()
                                      copies stale ei->i_data into
                                        raw_inode->i_block  <-- corrupt
                                    spin_unlock(&ei->i_raw_lock)
  memset(ei->i_data, 0)
  ext4_set_inode_flag(INLINE_DATA)
  ext4_clear_inode_flag(EXTENTS)
  ext4_mark_iloc_dirty()          <-- skips i_block (inline data set)

Because ext4_has_inline_data() is true by the time ext4_mark_iloc_dirty()
runs, ext4_fill_raw_inode() skips copying ei->i_data, leaving the stale
extent header bytes permanently in raw_inode->i_block as inline file data.

If ext4_fill_raw_inode() instead runs between setting EXT4_INODE_INLINE_DATA
and clearing EXT4_INODE_EXTENTS, it writes both flags into raw_inode->i_fla=
gs.
If that buffer reaches disk (in nojournal mode or if ext4_mark_iloc_dirty()
fails), __ext4_iget() later rejects the inode with -EFSCORRUPTED.

Holding ei->i_raw_lock across the non-sleeping updates (and zeroing ei->i_d=
ata
before raw_inode->i_block) before releasing it prior to ext4_mark_iloc_dirt=
y()
would close both races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224180146.3171=
463-1-foresthhys@163.com?part=3D1
