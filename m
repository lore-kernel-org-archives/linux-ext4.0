Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045808;
	b=KjgmgdZ26zTAg1sucDrq044QmHyVxqi5uV3tnh9OEo6MDzVzpior6mu+46Nbma1nlqJV
	 qVyuaiV3FK2ZM3MtTNmZIxWqUTArvJ9SuR8lgGiD2mIy0Fe7R/UK5mSo3XSixfAXxOE7d
	 ggNuSXj3cjAbHjl361HBcyQmV+L85jyTFYsqv80PC9APRFpR1ZbzSiX2eagB23+JtupE7
	 2ntY7uJ9XDvE/nTuTeK2f9GesHol2P6TTHZAv93O6NG0PJMdEWGmE+0RlutY6ZPslqPvi
	 8uIEOCP09YDqDP/apv6LhabqbST5VGGtjMomngXdSzatpk+GNIghRFeur7sPk35Itog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045808;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4tToomcHU6JU/UR2vEB355OXX09EpFwluhosgxHljBw=;
	b=B+pcz+C0kxENZYK0t2HiEUTWY+9T84yQFA4rfRj1wm2fi+8If0YrUj1e2egVS8hJpz4W
	 KF6Bs2dayu+iueAzWZPEugUKxdwcEEW+wIJ1zI7Hsa1sPiv7DvbILqIeX9CIurSu3miGY
	 Snmo3C8oF30y/L+b01Cdl3HjBFCe3HHTbTZEw+luOZn9LovwsPFtLGCFaTCyThEstFj/v
	 Zkj4ABsE4Wav2nu9KTXqtwEob26y+uVb2Ghfs8wFzA+2YkmuyG1smHKtZdqZ41pyQgPrH
	 L1+zJ3JBM7bM33z4+U7nHF5uKHa5kc7k0xnvbTL/S5I+DK+KVyXXkmPF+EkAHPOxt2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RwFPKAij;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91642606A31A
	for <linux-ext4@vger.kernel.org>; Wed, 23 Dec 2026 17:10:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RwFPKAij
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 394071F000D9;
	Wed, 23 Dec 2026 17:10:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798045808;
	bh=4tToomcHU6JU/UR2vEB355OXX09EpFwluhosgxHljBw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RwFPKAijM9gKKIxXKaF72nu02PS7WZgeMiJhH3s3//b1ziYW4UoPltzft/6ert49e
	 7CV6R3mrYsPVGVZLHsI3w/l43nWM7djoerjpuZ8qYeFQjNl0u2v6y8NcYyqik0lno0
	 xHMRob9hp0eubmyt0DXtqxwrnAI5nw682bgzDPQZZYO9Xfh2AyeHl/DY0ABqJFdhuA
	 wb0ZFxgQ0+reUrQH+zOi+rFf9KzTSRoGNcP+gFDoxu7uZnJ2j+lxj/8Ablg69aGbha
	 EWmL2zpEjG2bJUi9fT+zS8XC919b5StbhwSMZECfEtQork0BZ0lCNgM6nSuUvhbp9P
	 5zYdAeRWOxn7A==
Message-ID: <sashiko-outbox-286455@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: keep disksize grow pending until zeroed EOF write
 succeeds
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261223170204.76176-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261223170204.76176-1-zhuruofan.zrf@alibaba-inc.com>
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
Date: Wed, 23 Dec 2026 17:10:07 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Critical] ext4: workqueue self-deadlock in ext4_iomap_finish_ioend()
- [High] ext4: stuck DISKSIZE_GROW_PENDING state on writeback error or
  discard
- [Low] ext4: missing Fixes trailers for bug-fix commit
--

commit f8e69555dfef40ef180021a987abedffcee75cd4
Author: Ruofan Zhu <zhuzhuzhuzai@gmail.com>

> ext4: keep disksize grow pending until zeroed EOF write succeeds
>
> ext4_iomap_end_bio() clears EXT4_STATE_DISKSIZE_GROW_PENDING before
> checking the bio status, and ext4_iomap_discard_folio() clears it when
> the zeroed folio is discarded.  If the write of the zeroed EOF block
> fails, i_disksize can subsequently be extended and crash recovery
> exposes the stale contents of the block.
>
> Only clear the pending state in the ioend worker after confirming the
> write succeeded, and leave it armed when a folio is discarded.  This
> keeps disksize growth blocked until the zeroed block has actually been
> persisted.
>
> Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>

[Severity: Low]
This is a bug fix for the disksize-grow-pending handling introduced by
53fe71a6bcad ("ext4: submit and wait for pending disksize-grow I/O on
writeback") and 2309d96c93ce ("ext4: clear DISKSIZE_GROW_PENDING on
truncate or error").  Should it include:

  Fixes: 53fe71a6bcad ("ext4: submit and wait for pending disksize-grow I/O=
 on writeback")
  Fixes: 2309d96c93ce ("ext4: clear DISKSIZE_GROW_PENDING on truncate or er=
ror")

> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 07a62d8569d31..f3cecc882c4ab 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -4449,17 +4449,8 @@ static void ext4_iomap_discard_folio(struct folio =
*folio, loff_t pos)
>  {
>  	struct inode *inode =3D folio->mapping->host;
>  	loff_t length =3D folio_pos(folio) + folio_size(folio) - pos;
> -	loff_t pstart, plen;
> =20
>  	ext4_iomap_punch_delalloc(inode, pos, length, NULL);
> -
> -	/*
> -	 * Clear the disksize-grow-pending state if the zeroed EOF block
> -	 * fails to write back and is discarded.
> -	 */
> -	plen =3D ext4_iomap_get_disksize_pending_range(inode, &pstart);
> -	if (plen && pos <=3D pstart && folio_next_pos(folio) >=3D pstart + plen)
> -		ext4_iomap_clear_disksize_pending(inode);
>  }
> =20
>  static ssize_t ext4_iomap_writeback_range(struct iomap_writepage_ctx *wp=
c,

[Severity: High]
Can leaving EXT4_STATE_DISKSIZE_GROW_PENDING armed on folio discard (and on
bio error in ext4_iomap_finish_ioend()) strand the bit permanently on a
clean folio?

When ext4_iomap_writeback_range() fails (e.g. -ENOSPC) and calls
ext4_iomap_discard_folio(), iomap_writeback_folio() clears the folio's
dirty state and ends writeback without re-dirtying it.  A bio error in
ext4_iomap_finish_ioend() likewise jumps to out on a now-clean folio.

Because the EOF folio is now clean, no later writeback will submit another
DISKSIZE_GROW_IO bio.  Any subsequent post-EOF ioend that succeeds then
sleeps forever in ext4_iomap_wb_disksize_pending_wait(), wedging
rsv_conversion_wq (max_active =3D 1) and hanging fsync() and unmount.

Once the mapping error is consumed, ext4_iomap_sync_zeroed_eof() sees a
clean folio, returns 0, and trips WARN_ON_ONCE while leaving fallocate
callers with the bit set.  Evicting an inode with i_nlink > 0 also skips
the cleanup in ext4_evict_inode() and warns in ext4_destroy_inode().

> diff --git a/fs/ext4/page-io.c b/fs/ext4/page-io.c
> index 059827b961ec8..30eea5b676f74 100644
> --- a/fs/ext4/page-io.c
> +++ b/fs/ext4/page-io.c
> @@ -669,6 +669,10 @@ static void ext4_iomap_finish_ioend(struct iomap_ioe=
nd *ioend)
>  		goto out;
>  	}
> =20
> +	/* Keep disksize-grow-pending armed until the zeroed block is on disk. =
*/
> +	if (is_disksize_grow)
> +		ext4_iomap_clear_disksize_pending(inode);
> +
>  	if (!(ioend->io_flags & IOMAP_IOEND_UNWRITTEN) &&
>  	    end <=3D READ_ONCE(EXT4_I(inode)->i_disksize) && !is_disksize_grow)
>  		goto out;
> @@ -743,17 +747,8 @@ void ext4_iomap_end_bio(struct bio *bio)
>  {
>  	struct iomap_ioend *ioend =3D iomap_ioend_from_bio(bio);
>  	struct ext4_inode_info *ei =3D EXT4_I(ioend->io_inode);
> -	unsigned long io_mode =3D (unsigned long)ioend->io_private;
>  	unsigned long flags;
> =20
> -	/*
> -	 * This is a disksize-pending I/O: clear the disksize-pending
> -	 * state set in ext4_block_zero_eof() and wake up all waiters
> -	 * that will update the inode i_disksize.
> -	 */
> -	if (io_mode =3D=3D EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO)
> -		ext4_iomap_clear_disksize_pending(ioend->io_inode);
> -
>  	spin_lock_irqsave(&ei->i_completed_io_lock, flags);
>  	if (list_empty(&ei->i_rsv_conversion_list))
>  		queue_work(EXT4_SB(ioend->io_inode->i_sb)->rsv_conversion_wq,

[Severity: Critical]
Can moving ext4_iomap_clear_disksize_pending() from ext4_iomap_end_bio()
into ext4_iomap_finish_ioend() cause a workqueue self-deadlock during
normal writeback?

When EXT4_STATE_DISKSIZE_GROW_PENDING is set,
ext4_iomap_wb_submit_zeroed_eof() submits the pending EOF block (ioend A)
asynchronously before iomap_writepages() submits post-EOF folios (ioend B).
If ioend B completes at the block layer before ioend A:

kworker (rsv_conversion_wq)     bio completion
ext4_iomap_end_io()
  ext4_iomap_finish_ioend(B)
    ext4_iomap_wb_disksize_pending_wait()
      wait_on_bit(...)
                                ext4_iomap_end_bio(A)
                                  list_add_tail(A, ...)
                                  queue_work(..., work)  <-- deadlocked

Because ei->i_rsv_conversion_work is already running and rsv_conversion_wq
has max_active =3D 1 in __ext4_fill_super(), ioend A can never run to clear
EXT4_STATE_DISKSIZE_GROW_PENDING.  This wedges rsv_conversion_wq for the
entire superblock, pinning folios in writeback and hanging fsync()/umount.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223170204.7617=
6-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
