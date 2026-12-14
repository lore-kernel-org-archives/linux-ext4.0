Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260572;
	b=gxiRUUt8gHw1ISrTM5jtPd+BvPNhdB1134sj+FJMNzVMhhbicobE/fyyUTx5tFwUmhoF
	 YQrOPslcTrL1Ye7ezb3z88lKpWP+3AbErEy7j2yzemn/DgGf4IdHIeNMPfLeQbbXuUg07
	 n6qUexJyr+cSMjsPQZikHQzjsPNa1MnVXoQNLyPNliXBshtOVXOySxF0RLl6Jht5lVmOw
	 4SxoDgkIX4oclU2/rr/5+QTr/og5ofdEQDOHLCEVuoZuAsk5fPjOLSMBjblu1edOdDD6J
	 bG7js05jPMyZgiDDdqfCILN6YXF+6IvU6GM+v9gy4h4YFC7bFNPbIvTPuO+5YTqoLAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260572;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZW4gYlYBB71yg3qsdeYyienTsuW3ScuYGlaQQ2X5YUE=;
	b=bhSCnbK72ineEJ+Y7xZKYKx2mo9VJqcEJAloukpo1XRnwSTjL80TNSDuqdps1ZKn9Cs+
	 9AoUibR706cqx2ev8FTBOLKgj1CcHjd8RLf7hm5ZctuccQgMPk1ca9XS+wqHQ0ltCTd04
	 EfjchBk/u2d4H5JBUUCa7THu6MMzu+uf5BJ5K7niTEoAkJ+6opwN1Ai3uxozBDApnI8oU
	 fy9NGnjOd9itc34PJPj9qK3rfk9ECbzveW0dIsAimApqva7P7AKXWRNo8LIHQgS83F6/I
	 kahjJdUYam2wc/udWTO2G8YnzqhF5RGMmPPQ2V9sKEMhiS47o74r3xSBcTTdTXmg7Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kO7NS+jS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE8A7606A6BA;
	Mon, 14 Dec 2026 15:02:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kO7NS+jS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 115FE1F01567;
	Mon, 14 Dec 2026 15:02:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797260572;
	bh=ZW4gYlYBB71yg3qsdeYyienTsuW3ScuYGlaQQ2X5YUE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kO7NS+jS960vBXCxalTIUkTaBRmjNPjg8mcbCaL1AMmyXRqo3LyktoTIBlYg3cHIu
	 3NRnmu425RuMg+7U1xVyPFljqIyI+Adni61f7Cq8gVWZJo+J/wZDsx0Ynn5MBRlIgf
	 HNhekZ9HS4ShsgxAqPrDd3gu2LqvctFwMw7qt+2tVp8Rj/7NOONaR+Jfxcg5EzpzHc
	 U8VmNv+iB6VcI3THSpBKJOLBN+WrbWu+TXBiErOzOTI0PR4k5xtEPLlNbEju6bitJ5
	 NCYXyjp4HPAt7/pU7UEK/tSlqRLml4E0CMmKUv62CzPKhhMXKJfxlIzmJMd9UvAqge
	 8hG/XGk9/AHEA==
Message-ID: <sashiko-outbox-268801@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] fsverity: add support for offloading bios onto
 fsverity_read_workqueue
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christoph Hellwig" <hch@lst.de>, "Eric Biggers" <ebiggers@kernel.org>, "Christian
 Brauner" <brauner@kernel.org>
Cc: "Al Viro" <viro@zeniv.linux.org.uk>, "Jan Kara" <jack@suse.cz>,
 =?utf-8?b?VGhlb2RvcmUgVHMnbw==?= <tytso@mit.edu>, "Andrey Albershteyn" <aalbersh@kernel.org>, linux-ext4@vger.kernel.org, fsverity@lists.linux.dev
In-Reply-To: <20261214144609.436320-2-hch@lst.de>
References: <20261214144609.436320-1-hch@lst.de>
 <20261214144609.436320-2-hch@lst.de>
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
Date: Mon, 14 Dec 2026 15:02:51 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] fsverity: missing CPU hotplug callbacks in
  fsverity_init_workqueue()
- [High] fsverity: self-deadlock on stacked fs-verity via single per-CPU
  work
- [Medium] fsverity: per-CPU concurrency collapse in
  fsverity_bio_complete_work_fn()
- [Medium] fsverity: missing !CONFIG_FS_VERITY stub for
  fsverity_bio_complete_in_task()
- [Medium] fsverity: fsverity_bio_complete_work_fn() lacks
  cond_resched() in drain loop
- [Low] fsverity: duplicated bio task-completion batching from
  block/bio.c
--

commit 2e491b7d93fc443f478eef1db8a6f86d2e61eb26
Author: Christoph Hellwig <hch@lst.de>

fsverity: add support for offloading bios onto fsverity_read_workqueue

This commit adds per-CPU bio completion batching to fs/verity/verify.c so
callers can offload bio end_io processing onto fsverity_read_workqueue
via fsverity_bio_complete_in_task() without embedding a work_struct.

> diff --git a/fs/verity/verify.c b/fs/verity/verify.c
> index db8c350234bb7..be6dbdb87ea0e 100644
> --- a/fs/verity/verify.c
> +++ b/fs/verity/verify.c
> @@ -471,6 +471,76 @@ void fsverity_verify_bio(struct fsverity_info *vi, s=
truct bio *bio)
>  	bio->bi_status =3D BLK_STS_IOERR;
>  }
>  EXPORT_SYMBOL_GPL(fsverity_verify_bio);
> +
> +/*
> + * Infrastructure for deferring fsverity bio completions to task-context=
 via
> + * a per-CPU workqueue.
> + */
> +struct fsverity_bio_complete_batch {
> +	struct bio_list list;
> +	struct work_struct work;
> +	int cpu;
> +};

[Severity: Low]
Can this share the per-CPU batching infrastructure in block/bio.c instead
of copying it?  The IRQ-disabled list draining and CPU hotplug state
machine are subtle to maintain in two places, as shown by the missing
hotplug callbacks below.  Exposing a small block-layer helper parameterized
by workqueue_struct would avoid duplicating this logic.

> +
> +static DEFINE_PER_CPU(struct fsverity_bio_complete_batch,
> +		fsverity_bio_complete_batch);
> +
> +static void fsverity_bio_complete_work_fn(struct work_struct *w)
> +{
> +	struct fsverity_bio_complete_batch *batch =3D
> +		container_of(w, struct fsverity_bio_complete_batch, work);
> +
> +	while (1) {
> +		struct bio_list list;
> +		struct bio *bio;
> +
> +		local_irq_disable();
> +		list =3D batch->list;
> +		bio_list_init(&batch->list);
> +		local_irq_enable();
> +
> +		if (bio_list_empty(&list))
> +			break;
> +
> +		while ((bio =3D bio_list_pop(&list)))
> +			bio->bi_end_io(bio);

[Severity: High]
Can funneling all bios on a CPU through a single batch->work deadlock on
stacked fs-verity storage?

Consider an fs-verity filesystem mounted on a loop device backed by an
fs-verity file on the host.  When bio_outer verifies a block whose Merkle
tree page is not cached, bio_outer->bi_end_io() synchronously reads the
backing file via loop and waits for bio_inner to complete:

fsverity_bio_complete_work_fn(&batch->work)
  bio_outer->bi_end_io()
    ... -> read_merkle_tree_page() -> read_mapping_folio()
      (sleeps waiting for bio_inner)
  <bio_inner completion on same CPU>
    fsverity_bio_complete_in_task(bio_inner)
      queue_work_on(batch->cpu, ..., &batch->work)
        assign_work() -> find_worker_executing_work()
          defers &batch->work onto collision->scheduled  <-- deadlocks

Because workqueue forbids concurrent execution of the same work_struct,
another worker on that CPU cannot run batch->work to complete bio_inner
while bio_outer's worker is blocked.  This wedges both the read and the
CPU's entire fsverity_bio_complete_batch, which is a regression on SMP
compared to per-bio work items on fsverity_read_workqueue.

[Severity: Medium]
Does draining all bios through a single per-CPU batch->work serialize
Merkle tree reads and cause head-of-line blocking?

Previously, each bio had its own work_struct on fsverity_read_workqueue,
so when a worker slept in read_merkle_tree_page(), wq_worker_sleeping()
woke another worker on that CPU to verify cached bios or submit more
Merkle tree reads in parallel.  With one shared batch->work per CPU, a
single cold Merkle tree read stalls every other bio queued on that CPU
until the disk read completes, collapsing per-CPU verification concurrency
and Merkle tree I/O queue depth to 1.

> +	}
> +}

[Severity: Medium]
Can this unbounded while (1) loop starve the CPU or trigger RCU stalls on
non-preemptible kernels?

Previously, each bio ran as its own work_struct, so process_one_work()
called cond_resched() between bios.  Here, fsverity_read_workqueue is
WQ_HIGHPRI and warm-cache fsverity_verify_bio() hashes blocks without
sleeping, so sustained read completions from fast storage can keep
refilling batch->list and trap the high-priority kworker in while (1)
without yielding.  Calling cond_resched() per bio or bounding the number
of bios processed per invocation would avoid this regression.

> +
> +void fsverity_bio_complete_in_task(struct bio *bio)
> +{
> +	struct fsverity_bio_complete_batch *batch;
> +	unsigned long flags;
> +	bool was_empty;
> +
> +	local_irq_save(flags);
> +	batch =3D this_cpu_ptr(&fsverity_bio_complete_batch);
> +	was_empty =3D bio_list_empty(&batch->list);
> +	bio_list_add(&batch->list, bio);
> +	local_irq_restore(flags);
> +
> +	if (!was_empty)
> +		return;
> +	queue_work_on(batch->cpu, fsverity_read_workqueue, &batch->work);
> +}
> +EXPORT_SYMBOL_GPL(fsverity_bio_complete_in_task);
> +
> +static void __init fsverity_bio_complete_batch_init(int cpu)
> +{
> +	struct fsverity_bio_complete_batch *batch =3D
> +		per_cpu_ptr(&fsverity_bio_complete_batch, cpu);
> +
> +	bio_list_init(&batch->list);
> +	INIT_WORK(&batch->work, fsverity_bio_complete_work_fn);
> +	batch->cpu =3D cpu;
> +
> +	if (!cpu_online(cpu))
> +		disable_work_sync(&batch->work);
> +}

[ ... ]

> @@ -500,4 +572,7 @@ void __init fsverity_init_workqueue(void)
>  						  num_online_cpus());
>  	if (!fsverity_read_workqueue)
>  		panic("failed to allocate fsverity_read_queue");
> +
> +	for_each_possible_cpu(i)
> +		fsverity_bio_complete_batch_init(i);
>  }

[Severity: High]
Are the CPU hotplug callbacks from block/bio.c missing here?

fsverity_bio_complete_batch_init() calls disable_work_sync(&batch->work)
for offline CPUs, but fsverity_init_workqueue() never registers
CPUHP_AP_ONLINE_DYN or CPUHP_BP_PREPARE_DYN callbacks and never calls
enable_work().  If a possible CPU that was offline at boot is later
brought online, queue_work_on() silently drops the disabled work item and
every bio queued on that CPU stays stranded on batch->list forever,
leaving folios locked and readers stuck in D-state.

On CPU hot-remove, the missing teardown callback also allows a cross-CPU
race and use-after-free.  Without disable_work_sync() in down_prep,
unbind_workers() at CPUHP_AP_WORKQUEUE_ONLINE lets
fsverity_bio_complete_work_fn() run on another CPU while block completion
IRQs still call fsverity_bio_complete_in_task() on the departing CPU, and
local_irq_disable() does not synchronize across CPUs:

CPU0 (offlining)                  CPU1 (unbound worker)
unbind_workers() unbinds CPU0's pool
                                  fsverity_bio_complete_work_fn()
                                    local_irq_disable()
                                    list =3D batch->list (bio1)
fsverity_bio_complete_in_task(bio2)
  local_irq_save()
  bio_list_add(&batch->list, bio2)
    reads bl->tail (bio1)
                                    bio_list_init(&batch->list)
                                    local_irq_enable()
                                    bio1->bi_end_io(bio1) -> bio_put()
    bl->tail->bi_next =3D bio2  <-- use-after-free

This corrupts batch->list and writes to freed bio slab memory, and any
bios remaining after the CPU goes offline are never drained without a
CPUHP_BP_PREPARE_DYN dead callback.

> diff --git a/include/linux/fsverity.h b/include/linux/fsverity.h
> index 61fe96ccdff6a..cdc15ed0e8e6b 100644
> --- a/include/linux/fsverity.h
> +++ b/include/linux/fsverity.h
> @@ -206,6 +206,7 @@ void fsverity_readahead(struct fsverity_info *vi, pgo=
ff_t index,
>  bool fsverity_verify_blocks(struct fsverity_info *vi, struct folio *foli=
o,
>  			    size_t len, size_t offset);
>  void fsverity_verify_bio(struct fsverity_info *vi, struct bio *bio);
> +void fsverity_bio_complete_in_task(struct bio *bio);
>  void fsverity_enqueue_verify_work(struct work_struct *work);
>  void fsverity_fill_zerohash(struct folio *folio, size_t offset, size_t l=
en,
>  			    struct fsverity_info *vi);

[Severity: Medium]
Should fsverity_bio_complete_in_task() also have a static inline stub in
the !CONFIG_FS_VERITY section of include/linux/fsverity.h?  Every other
verify.c helper has a WARN_ON_ONCE(1) stub there so callers gated on
IS_ENABLED(CONFIG_FS_VERITY) or fsverity_active() compile when
CONFIG_FS_VERITY=3Dn; without it, building with CONFIG_FS_VERITY=3Dn fails
with an undeclared function error once callers use this helper.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214144609.4363=
20-2-hch@lst.de?part=3D1
