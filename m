Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261359;
	b=fH5j4FM6iha/Xv6zIMyJ0GgzISuSUtCOLXNGxibeCxtivz7xbMOmfnFh35Wi+2ron6HB
	 D6jcBwY+lbcIhzLPES7cMjR6HNfytbOgTDViBrFQm2l4oejUlAO+iNXCtEhPPyCQlm+Ie
	 HgnybWJ0cvDhfesZ5HzsLMe2nNi933iTxwSn8egd1edvSvevVO6r5VtQ3luNvxdf6DkD/
	 OD7h5UPQCvKe24W13vTFI8MH+ZJXZ+l6mM+DJi+29E9BfN8in354G2xhC7UrRldr3aP/Y
	 4JM186a7PgNrx6/jhotG+afkdV5e40H8mVAfqUZUMhtqrHbB9OOJad5zc4+2qaCgahQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261359;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=z2+/OQOSzs0C6xuwd4Y5S6Pp6a+sxwN1G2Mty2Ibiu0=;
	b=b7q+AMluVQtHvR//E6+ZUKxIHUuZ/z1OLmNjQd9WfhqfV//3y/J5IRpkx5gozTZDHqPG
	 ME/ALK21uf9fmg9fWUPV3PG222A7BJXJrxMEWKkWh9nG369BtWK7NMMyUoUqbi89sFc7E
	 /SaSmhuEQIY8gXeZloGIlv82sAIBTFaEOr08Z11AUehqQg2NEozs45oo2iuX6P+mAoN4P
	 TCKdyJi7YSahmECp09mFZ9C7i7mmuYrQ/RKtojMutoUozc1mS81mHfna6WfbCR8FtnMT8
	 2LXH4HYiyCNwxm4uv5uzZ7VEzT9zNGh6InWOKxkXlc41RXCAllacrPKJVs7vIIBg3sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RVH4OR5Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9E81606A327;
	Mon, 14 Dec 2026 15:15:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RVH4OR5Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5A1C1F01563;
	Mon, 14 Dec 2026 15:15:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261359;
	bh=z2+/OQOSzs0C6xuwd4Y5S6Pp6a+sxwN1G2Mty2Ibiu0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RVH4OR5Zq77QTKmFVbFEIV7sctW9sNrj9tFnOWArwMQqyfK3WpAwe14XaNe9yU5qw
	 Q2HXKHng0GvF/wN8V0qI5TGKcllhqO9dJUdMhHIiROuDU/+C32zW+Nqhb6WXlaTf20
	 04V6DmHJStYijhRmwbeVsbPrdl4CnPsw4p5tiXL6OM+MjHgsIgpc7d8cBOhKJ3QVr+
	 BgBxXrWqB+aHSdW9q8+il9AYgLj7sBeniJUU73DTJ8Eof3YQK6LidZBkQhVxyFAxLq
	 5ioMvtbZ5olKjsaxKviTMNaRMs4jrKtySCQuEVkmibB4sP4P+NPhODguUUF0nZCP/Z
	 JLzsTfjxFqvjA==
Message-ID: <sashiko-outbox-268836@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] fs: use fsverity_bio_complete_in_task for
 buffer_head fsverity processing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christoph Hellwig" <hch@lst.de>, "Eric Biggers" <ebiggers@kernel.org>, "Christian
 Brauner" <brauner@kernel.org>
Cc: "Al Viro" <viro@zeniv.linux.org.uk>, "Jan Kara" <jack@suse.cz>,
 =?utf-8?b?VGhlb2RvcmUgVHMnbw==?= <tytso@mit.edu>, "Andrey Albershteyn" <aalbersh@kernel.org>, linux-ext4@vger.kernel.org, fsverity@lists.linux.dev
In-Reply-To: <20261214144609.436320-3-hch@lst.de>
References: <20261214144609.436320-1-hch@lst.de>
 <20261214144609.436320-3-hch@lst.de>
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
Date: Mon, 14 Dec 2026 15:15:58 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] fsverity: missing !CONFIG_FS_VERITY stub for
  fsverity_bio_complete_in_task()
- [High] fs: deferring bio_put() in bh_end_async_read() can deadlock on
  fs_bio_set
- [High] fsverity: missing CPU hotplug callbacks for
  fsverity_bio_complete_batch
- [Medium] fs: fsverity_bio_complete_in_task() serializes buffer_head
  verity I/O per CPU
- [Low] fs: commit message misdescribes prior allocation failure as
  skipping verity
- [Low] fs: Fixes trailer cites fscrypt commit instead of fsverity
  commit
--

commit fbe2ed4520bb27dfc976315a0498c7a5db3a751f
Author: Christoph Hellwig <hch@lst.de>

> fs: use fsverity_bio_complete_in_task for buffer_head fsverity processing
>
> Use the new fsverity_bio_complete_in_task interface to directly queue up
> the bio for fsverity processing instead of allocating a separate context,
> which can fail under memory pressure and skip the verity metadata
> verification.

[Severity: Low]
Is this description of the prior allocation failure accurate?

When kmalloc_obj() failed in bh_end_async_read(), it set uptodate to false
and passed that to end_buffer_async_read(), which clears BH_Uptodate and
fails the folio read with an I/O error rather than skipping verification.
Also, this path verifies file data blocks below i_size, not verity
metadata blocks (which live past i_size in ext4).

> Fixes: 31fb992ce675 ("fs/buffer.c: support fscrypt in block_read_full_pag=
e()")
> Signed-off-by: Christoph Hellwig <hch@lst.de>

[Severity: Low]
Commit 31fb992ce675 ("fs/buffer.c: support fscrypt in
block_read_full_page()") only added fscrypt decryption, which has since
been removed.  Should this cite the commit that added buffer_head fsverity
verification instead:

  Fixes: 4fa512ce7051 ("fs/buffer.c: support fsverity in block_read_full_fo=
lio()")

> diff --git a/fs/buffer.c b/fs/buffer.c
> index f951559e7d32c..91ca3262f5000 100644
> --- a/fs/buffer.c
> +++ b/fs/buffer.c
[ ... ]
> @@ -360,28 +354,19 @@ static void verify_bh(struct work_struct *work)
>   */
>  static void bh_end_async_read(struct bio *bio)
>  {
> -	struct buffer_head *bh;
> -	bool uptodate =3D bio_endio_bh(bio, &bh);
> +	struct buffer_head *bh =3D bio->bi_private;
>  	struct inode *inode =3D bh->b_folio->mapping->host;
> -	struct fsverity_info *vi =3D NULL;
> -
> -	/* needed by ext4 */
> -	if (bh->b_folio->index < DIV_ROUND_UP(inode->i_size, PAGE_SIZE))
> -		vi =3D fsverity_get_info(inode);
> +	bool uptodate;
> =20
> -	/* Verify (with fsverity) if needed. */
> -	if (vi && uptodate) {
> -		struct verify_bh_ctx *ctx =3D kmalloc_obj(*ctx, GFP_ATOMIC);
> -
> -		if (ctx) {
> -			ctx->bh =3D bh;
> -			ctx->vi =3D vi;
> -			INIT_WORK(&ctx->work, verify_bh);
> -			fsverity_enqueue_verify_work(&ctx->work);
> -			return;
> -		}
> -		uptodate =3D false;
> +	/* Verify (with fsverity) if needed - needed by ext4. */
> +	if (!bio->bi_status && fsverity_active(inode) &&
> +	    bh->b_folio->index < DIV_ROUND_UP(inode->i_size, PAGE_SIZE)) {
> +		bio->bi_end_io =3D bh_verity_end_io;
> +		fsverity_bio_complete_in_task(bio);
> +		return;
>  	}
> +
> +	uptodate =3D bio_endio_bh(bio, &bh);
>  	end_buffer_async_read(bh, uptodate);
>  }

[Severity: High]
Does this break builds with CONFIG_BUFFER_HEAD=3Dy and CONFIG_FS_VERITY=3Dn?

fs/buffer.c is compiled whenever CONFIG_BUFFER_HEAD=3Dy, and even though
fsverity_active() folds to false when CONFIG_FS_VERITY=3Dn, C still requires
a visible declaration for fsverity_bio_complete_in_task().
include/linux/fsverity.h only declares it under #ifdef CONFIG_FS_VERITY
and omits a static inline stub in the #else block.

[Severity: High]
Can deferring bio_put() here deadlock on the fs_bio_set mempool under
memory pressure?

Previously, bh_end_async_read() freed the bio via bio_endio_bh() before
queueing verification work.  Now unfreed fs_bio_set bios sit in the
per-CPU batch list while fsverity_bio_complete_work_fn() drains them
serially.

While bh_verity_end_io() runs for one bio, the remaining bios in the batch
stay pinned.  On an ext4 Merkle tree cache miss, fsverity_verify_blocks()
-> verify_data_block() -> ext4_read_merkle_tree_page() allocates a new bio
from fs_bio_set (which reserves only BIO_POOL_SIZE =3D 2 bios).

Under memory pressure, if those reserve bios are pinned in the batch,
mempool_alloc() blocks forever waiting for bios that cannot be freed until
bh_verity_end_io() returns.

[Severity: High]
Can calling fsverity_bio_complete_in_task() here permanently hang reads or
corrupt batch->list across CPU hotplug?

fsverity_bio_complete_batch_init() disables batch->work for CPUs offline
at boot, and fsverity_init_workqueue() never registers CPU hotplug
callbacks or calls enable_work().  Once such a CPU comes online,
queue_work_on() silently fails, leaking the bio and hanging the folio.

On CPU hot-unplug, CPUHP_AP_WORKQUEUE_ONLINE unbinds workers before
CPUHP_AP_BLK_MQ_ONLINE and CPUHP_AP_IRQ_AFFINITY_ONLINE stop block
completions on the departing CPU.  Because batch->list is only protected
by local IRQ disabling, an unbound worker on another CPU can race with it:

CPU0 (going offline)                CPU1
CPUHP_AP_WORKQUEUE_ONLINE
  unbind_workers()
                                    fsverity_bio_complete_work_fn()
                                      local_irq_disable()
<irq>                                 list =3D batch->list
bh_end_async_read()                   bio_list_init(&batch->list)
  fsverity_bio_complete_in_task()     local_irq_enable()
    local_irq_save()
    bio_list_add(&batch->list, bio) <-- data race on batch->list

This can corrupt batch->list or cause a use-after-free once
bh_verity_end_io() frees the tail bio, and without a CPU-dead drain
callback any bios queued after the last worker run remain stranded.
Registering CPUHP_AP_ONLINE_DYN and CPUHP_BP_PREPARE_DYN callbacks (as in
block/bio.c:init_bio()) would avoid both problems.

[Severity: Medium]
Does switching to a single per-CPU work item introduce a concurrency
regression when fsverity_verify_blocks() sleeps on Merkle tree reads?

Previously, bh_end_async_read() queued a separate work_struct per
buffer_head onto fsverity_read_workqueue, so cmwq could wake another
worker on the same CPU whenever one slept in read_merkle_tree_page().

Now fsverity_bio_complete_in_task() funnels all completions on a CPU into
one non-reentrant batch->work draining a local bio_list serially.  One bio
sleeping on a Merkle tree miss head-of-line blocks all other bios on that
CPU, including cached ones, and serializes Merkle tree misses to depth 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214144609.4363=
20-2-hch@lst.de?part=3D2
