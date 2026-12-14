Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262008;
	b=ryNLQExZQg0ikBEfrRioYmtTxtY/JVY8gz6v97i84SM82+CObozsyfTxvUYY5U25xC8Z
	 ojORG+LsYFKkySSbUZHk+dOPsLkfBUiKUWiIKxL/dFLpF1DPkQMtAN4j5CW6sA+K4fW8q
	 XXaZWlJqJi0kkbvGt8/p1EpV6nXoWWwldFiGkWebIs8I1Yp84fHxYTWo1pkL8US0LS24j
	 mk7Y687SJvITQEvYOIWjemrz18L/BoFjLJUl9hwtBMzP/cApeqWzG9rVCPWh7abfuC5n/
	 M8fmYi/xt9+NonS0eWFkZ6vHz7rGPERnOHx7cZiyCejQwaiPDfSX/Xv4Vf9pOnK6++A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262008;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6sVRgiJe/W04WCwOgdKnBR9KR5s36d5nsw83wqBeHto=;
	b=lHJbyQd0vEzz6u3LDXBQz1ANlXdu7HhEIulYcOKUQiaIDCDwuay6Rj0tKrFux+IOw2SG
	 CdqpaKLHX5Ds/yyBRCoW5wsh68tTgYxoUWXxjqXnsTvV+pemFglpQUMSr/jkyeOujXIXg
	 OQb535jJBV17xyQG785AdsIUCMC0ddrQfUgWGF7bybck6v5K4O9+0xOeLboDX8fVbM8F+
	 gnFzfOGquim7gPCm+KgKUx3VZNfTiLaqs8q8yUlZMF5NLD6qIpVQX5nlb0gcG3PS2AdTi
	 3cLs+sQOv2tLnbvAC0CoRncoewtbNY5GyJMJDYXb+h8+kpjvuh/znf/hYTXLQY8B8Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fPT2BcQX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FEEC606A31D;
	Mon, 14 Dec 2026 15:26:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fPT2BcQX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8D141F00936;
	Mon, 14 Dec 2026 15:26:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797262008;
	bh=6sVRgiJe/W04WCwOgdKnBR9KR5s36d5nsw83wqBeHto=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fPT2BcQXPjq8PugoLGD0tOiQng2/sPany5qeHqzDc+/W1AcmjFJLAoSOhFFP4karu
	 VXH994yEuQLIcIc6m1CpbUdvn/TQ2gikb9wiMUjEYTjY69MT0NbzBgLUdmRdHDtj0L
	 bJuiBJJdo4QzabuoweLPRklrWS/knGvq3uQxzVtwBg2a7eCinB4Xg0mG2DgS0cZrwU
	 jeQZTmIgcLujqDeVukGNZ2JU/gfvjiU+i2KYgH3hLDuLXx5SZLt+8zxqkcRkMtMPd1
	 mD5FYxZ+7dJswpfbDl3hf4hjVYkG5hNbxN2BxJwfsyb31tXV+NzzzY5wT6qs8l3O2Q
	 3Qe2UCHn1DkSA==
Message-ID: <sashiko-outbox-268865@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] ext4: use fsverity_bio_complete_in_task for read
 fsverity processing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christoph Hellwig" <hch@lst.de>, "Eric Biggers" <ebiggers@kernel.org>, "Christian
 Brauner" <brauner@kernel.org>
Cc: "Al Viro" <viro@zeniv.linux.org.uk>, "Jan Kara" <jack@suse.cz>,
 =?utf-8?b?VGhlb2RvcmUgVHMnbw==?= <tytso@mit.edu>, "Andrey Albershteyn" <aalbersh@kernel.org>, linux-ext4@vger.kernel.org, fsverity@lists.linux.dev
In-Reply-To: <20261214144609.436320-4-hch@lst.de>
References: <20261214144609.436320-1-hch@lst.de>
 <20261214144609.436320-4-hch@lst.de>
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
Date: Mon, 14 Dec 2026 15:26:46 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] ext4: missing !CONFIG_FS_VERITY stub for
  fsverity_bio_complete_in_task()
- [High] ext4: workqueue self-deadlock on stacked fsverity via single
  per-CPU work
- [High] fsverity: permanently disabled per-CPU work hangs ext4 reads on
  hot-added CPUs
- [High] ext4: unbounded verity drain loop omits cond_resched() causing
  CPU starvation
- [Medium] fsverity: missing CPUHP teardown causes cross-CPU batch->list
  race on offline
- [Medium] ext4: per-CPU verity work item collapses concurrency and
  causes HOL blocking
--

commit b24ec9e23a794d7644856ba66977181c0fa5095c
Author: Christoph Hellwig <hch@lst.de>

ext4: use fsverity_bio_complete_in_task for read fsverity processing

This commit replaces ext4's per-bio ext4_verity_work allocation and mempool
with fsverity_bio_complete_in_task() for deferring fs-verity read bio
verification to task context.

> diff --git a/fs/ext4/readpage.c b/fs/ext4/readpage.c
> index c7b6cdb2e1243..ca2f6746e975c 100644
> --- a/fs/ext4/readpage.c
> +++ b/fs/ext4/readpage.c

[ ... ]

> -static void verity_work(struct work_struct *work)
> +static void ext4_verity_end_io(struct bio *bio)
>  {
> -	struct ext4_verity_work *ctx =3D
> -		container_of(work, struct ext4_verity_work, work);
> -	struct bio *bio =3D ctx->bio;
> -	struct fsverity_info *vi =3D ctx->vi;
> -
> -	/*
> -	 * Free the ext4_verity_work right away, since it's no longer needed.
> -	 * This relieves the pressure on the mempool as much as possible.
> -	 */
> -	mempool_free(ctx, ext4_verity_work_pool);
> -	bio->bi_private =3D NULL;
> -
> -	fsverity_verify_bio(vi, bio);
> -
> +	fsverity_verify_bio(bio->bi_private, bio);
>  	__read_end_io(bio);
>  }

[ ... ]

> @@ -104,28 +78,13 @@ static void mpage_end_io(struct bio *bio)
>  {
>  	if (IS_ENABLED(CONFIG_FS_VERITY) && bio->bi_private &&
>  	    !bio->bi_status) {
> -		struct ext4_verity_work *ctx =3D bio->bi_private;
> -
> -		INIT_WORK(&ctx->work, verity_work);
> -		fsverity_enqueue_verify_work(&ctx->work);
> +		bio->bi_end_io =3D ext4_verity_end_io;
> +		fsverity_bio_complete_in_task(bio);
>  		return;
>  	}
>  	__read_end_io(bio);
>  }

[Severity: High]
Does this fail to build when CONFIG_EXT4_FS is enabled and CONFIG_FS_VERITY
is disabled?

IS_ENABLED(CONFIG_FS_VERITY) is a C conditional, so the compiler still
checks fsverity_bio_complete_in_task(bio).  In include/linux/fsverity.h,
fsverity_bio_complete_in_task() is declared under #ifdef CONFIG_FS_VERITY,
but the !CONFIG_FS_VERITY stub section omits it.  Adding a matching static
inline stub calling WARN_ON_ONCE(1) fixes the build.

[Severity: High]
Can switching ext4 to fsverity_bio_complete_in_task() self-deadlock on
stacked fs-verity filesystems?

Previously each bio queued its own work_struct on fsverity_read_workqueue,
so another worker on the same CPU could run while one slept on Merkle tree
reads.  Now all bios completing on a CPU share a single non-reentrant
per-CPU batch->work.

On a stacked setup (such as an fs-verity ext4 filesystem on a loop device
backed by an fs-verity ext4 image file), an upper read that misses the page
cache on a Merkle tree page can deadlock if the lower bio completes on the
same CPU:

fsverity_bio_complete_work_fn()   /* running CPU0's batch->work */
  ext4_verity_end_io(upper_bio)
    fsverity_verify_bio()
      ext4_read_merkle_tree_page()
        read_mapping_folio()      /* sleeps waiting on lower_bio */
  <bio completion on CPU0>
    mpage_end_io(lower_bio)
      fsverity_bio_complete_in_task(lower_bio)
        queue_work_on(0, ..., &batch->work)  <-- blocked on itself

Because batch->work cannot re-enter until the running invocation returns,
lower_bio is never popped and both bios hang with their folios permanently
locked.

[Severity: High]
Will ext4 fs-verity reads hang permanently on CPUs that were offline at boot
and brought online later?

In commit "fsverity: add support for offloading bios onto
fsverity_read_workqueue", fsverity_bio_complete_batch_init() calls
disable_work_sync(&batch->work) for offline CPUs, but
fsverity_init_workqueue() registers no CPU hotplug callbacks to call
enable_work() when a CPU comes online or to drain batch->list when a CPU
goes offline.

When an ext4 verity bio completes on a hot-added CPU, queue_work_on()
silently drops the disabled batch->work.  The bio is never completed or
freed, leaving its folios permanently locked and leaking every queued bio.
Bios still queued when a CPU goes offline are similarly stranded and leaked.

[Severity: Medium]
Can CPU offline race fsverity_bio_complete_in_task() against an unbound
fsverity_bio_complete_work_fn() on another CPU and corrupt batch->list?

Both paths protect batch->list only with local_irq_save() or
local_irq_disable(), and fsverity_init_workqueue() does not register a
CPUHP_AP_ONLINE_DYN teardown callback to call disable_work_sync(&batch->wor=
k)
before workqueue_offline_cpu() unbinds workers:

CPU0                                CPU1
fsverity_bio_complete_work_fn()
  ext4_verity_end_io() /* sleeps */
workqueue_offline_cpu(0)
  unbind_workers(0)                 /* worker migrates to CPU1 */
mpage_end_io(bio2)                  fsverity_bio_complete_work_fn()
  fsverity_bio_complete_in_task()     local_irq_disable()
    local_irq_save()                  list =3D batch->list
    bio_list_add(&batch->list, bio2)  bio_list_init(&batch->list)
      <-- races without a shared lock

Because bio_list_add() updates head and tail non-atomically while CPU1
clears the list and frees bios, this race can cause a NULL pointer
dereference, a use-after-free write to bi_next, or list corruption that
drops bio2 and leaves its folios locked forever.

[Severity: Medium]
Does serializing all verity bios on a CPU into a single work_struct cause
head-of-line blocking and collapse Merkle tree read concurrency?

Previously, per-bio work items on fsverity_read_workqueue (allocated with
max_active =3D num_online_cpus()) let another worker run on the same CPU
whenever one worker slept in do_read_cache_folio() waiting for a Merkle tree
page.

With a single per-CPU batch->work, fsverity_bio_complete_work_fn() runs
each bio->bi_end_io(bio) strictly serially.  Whenever one bio blocks on an
uncached or in-flight Merkle tree page, every other bio completing on that
CPU (including unrelated files with cached Merkle tree pages) stalls behind
the storage round-trip, reducing cold or random Merkle tree reads to queue
depth 1 per completion CPU.

[Severity: High]
Can the unbounded drain loop in fsverity_bio_complete_work_fn() starve a CPU
on non-preemptible kernels?

Previously, process_one_work() called cond_resched() after every bio's
verity_work().  Now fsverity_bio_complete_work_fn() drains batches in a
while (1) loop on a WQ_HIGHPRI workqueue with no cond_resched() between bios
or batches.

When Merkle tree pages are cached and uptodate, ext4_verity_end_io() never
sleeps.  Under sustained high-rate reads where completions arrive on an IRQ
CPU faster than hashing finishes, batch->list keeps refilling and the worker
never yields, starving other tasks and risking stop_machine() hangs, RCU
stalls, or softlockups on CONFIG_PREEMPT_NONE and CONFIG_PREEMPT_VOLUNTARY
kernels.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214144609.4363=
20-2-hch@lst.de?part=3D3
