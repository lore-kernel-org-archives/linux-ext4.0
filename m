Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259578;
	b=MYKpr3/ioWHZ8P+ggFbFMu+8M+ujPkRdBxE3pLuz2in84kpy3NIXDSwCRyr7PROvmCkz
	 cfGmsUz9ZVB/xfQxrkUL0w7PAksQUywdd+D9EooLZ4RNY1gETDmwG4/y7VxrMK3MYwZrg
	 7YZaRLe+SmSIuir/zVv6P42C4P9jmbs3Xuq48KNTGVZSbws10PypNqDvTQ1A0UrxhJS8Q
	 Rb8BxZMx1EX9dGpTp70/3dleUFgq4guHZ45UppRjfg5SifwHCLVJ6IHF0YFxOc1EIHnru
	 F12Rr7Wd8DLFL/cpkX/r1oJhYTZZI7L/YPlLABfpS2TsLkpz+feDH4+H+cz6er5J4sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259578;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-SRS-Rewrite;
	bh=FGmngtxygzoQ+9wxTRHWoSIaXqu92ucEQqboaPCUox0=;
	b=AwyTB7hNF6NrA4lJVwsG71PFrKFu1FUsfPKoFaLxbavY+tr26W54slj5mVTaT4ZDsoHS
	 HMINcMOsdbVM+jZ2lbB7azxsKbv3qpoKf+HhoNFnxodqwkpjlHJqcwPxfUi55PxkMd1xa
	 STG6C8s80n/ztFYH16GQH2DggqpON0gQBXT1HFCRy0WO5wUNOP47Nd/f6MYKwJfmSaC9O
	 zbOs7oNRGSaEFRmOfw45Ym4zvO5B/aJXUBSMWRvhSuFX3nLBBHyRiCHNLtqbEpiuL85Hi
	 jdi0h9J7Nmpc4kzrEztFHzun+X5kZ6nBR1eQmoVLEY8DO8C9ZcBpwJ1MNe2JmE7pqUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=lst.de;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fEEHlycP;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53C9B606A6B2;
	Mon, 14 Dec 2026 14:46:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53C9B606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fEEHlycP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=FGmngtxygzoQ+9wxTRHWoSIaXqu92ucEQqboaPCUox0=; b=fEEHlycPNvjOOzYSbiBu+ZDgfT
	ktPxfrfyWmuuj0nJA3JT1fFOzZM1zINz+d3QC6T8LVgTsIqCXrRa8wpwMaIUXC8nQ03TKK7dfCrsz
	s3KD6o2htJfsOVQyvF9Hd56UCUsTO5y1EiBauvZBwIDvkGP70AZPvvQHlscIyB+8Ybk8SOYYtp7TF
	obPE/s3lFE83JqmZc0d6xDOM/xrvP+utoGv+txzILepWFTRK1MPdZgmvWvsgLSsuaNIUQU7Mx2sqy
	EgJlYe9Ui0Y0+79iIuY2hX4VR6fubsGVhXMdfvNViFP6rbLgS1Yr3M3rpPmuKaLMde6F/aMcQ3o9F
	8Fj7Kdsg==;
Received: from 2a02-8389-2301-9f00-31e8-efb6-e973-61ca.cable.dynamic.v6.surfer.at ([2a02:8389:2301:9f00:31e8:efb6:e973:61ca] helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7Jg-00000007sBK-2Mu9;
	Mon, 14 Dec 2026 14:46:16 +0000
From: Christoph Hellwig <hch@lst.de>
To: Eric Biggers <ebiggers@kernel.org>,
	Christian Brauner <brauner@kernel.org>
Cc: Al Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	"Theodore Ts'o" <tytso@mit.edu>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	fsverity@lists.linux.dev
Subject: [PATCH 1/3] fsverity: add support for offloading bios onto fsverity_read_workqueue
Date: Mon, 14 Dec 2026 15:45:40 +0100
Message-ID: <20261214144609.436320-2-hch@lst.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214144609.436320-1-hch@lst.de>
References: <20261214144609.436320-1-hch@lst.de>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

Currently all users of fsverity_read_workqueue have to embed a
work_struct into a dynamically allocated structure to offload the end I/O
processing.  Provide an interface to offload a bio onto it by providing a
version of the block layer bio task-completion interfaces that can queue
up a bio.

This is a relatively straight forward copy of the code from commit
77e73fa61b38 ("block: add task-context bio completion infrastructure")
that uses the fsverity workqueue and fsverity_ prefixed naming.  The
major difference is that the flag based interface can't be supported,
and that there is not easy way to query if an end_io handler already
runs in the right context - instead each callers needs to manually
override bi_end_io for the queued up bio.

Signed-off-by: Christoph Hellwig <hch@lst.de>
---
 fs/verity/verify.c       | 75 ++++++++++++++++++++++++++++++++++++++++
 include/linux/fsverity.h |  1 +
 2 files changed, 76 insertions(+)

diff --git a/fs/verity/verify.c b/fs/verity/verify.c
index db8c350234bb..be6dbdb87ea0 100644
--- a/fs/verity/verify.c
+++ b/fs/verity/verify.c
@@ -471,6 +471,76 @@ void fsverity_verify_bio(struct fsverity_info *vi, struct bio *bio)
 	bio->bi_status = BLK_STS_IOERR;
 }
 EXPORT_SYMBOL_GPL(fsverity_verify_bio);
+
+/*
+ * Infrastructure for deferring fsverity bio completions to task-context via
+ * a per-CPU workqueue.
+ */
+struct fsverity_bio_complete_batch {
+	struct bio_list list;
+	struct work_struct work;
+	int cpu;
+};
+
+static DEFINE_PER_CPU(struct fsverity_bio_complete_batch,
+		fsverity_bio_complete_batch);
+
+static void fsverity_bio_complete_work_fn(struct work_struct *w)
+{
+	struct fsverity_bio_complete_batch *batch =
+		container_of(w, struct fsverity_bio_complete_batch, work);
+
+	while (1) {
+		struct bio_list list;
+		struct bio *bio;
+
+		local_irq_disable();
+		list = batch->list;
+		bio_list_init(&batch->list);
+		local_irq_enable();
+
+		if (bio_list_empty(&list))
+			break;
+
+		while ((bio = bio_list_pop(&list)))
+			bio->bi_end_io(bio);
+	}
+}
+
+void fsverity_bio_complete_in_task(struct bio *bio)
+{
+	struct fsverity_bio_complete_batch *batch;
+	unsigned long flags;
+	bool was_empty;
+
+	local_irq_save(flags);
+	batch = this_cpu_ptr(&fsverity_bio_complete_batch);
+	was_empty = bio_list_empty(&batch->list);
+	bio_list_add(&batch->list, bio);
+	local_irq_restore(flags);
+
+	if (!was_empty)
+		return;
+	queue_work_on(batch->cpu, fsverity_read_workqueue, &batch->work);
+}
+EXPORT_SYMBOL_GPL(fsverity_bio_complete_in_task);
+
+static void __init fsverity_bio_complete_batch_init(int cpu)
+{
+	struct fsverity_bio_complete_batch *batch =
+		per_cpu_ptr(&fsverity_bio_complete_batch, cpu);
+
+	bio_list_init(&batch->list);
+	INIT_WORK(&batch->work, fsverity_bio_complete_work_fn);
+	batch->cpu = cpu;
+
+	if (!cpu_online(cpu))
+		disable_work_sync(&batch->work);
+}
+#else /* CONFIG_BLOCK */
+static inline void __init fsverity_bio_complete_batch_init(int cpu)
+{
+}
 #endif /* CONFIG_BLOCK */
 
 /**
@@ -487,6 +557,8 @@ EXPORT_SYMBOL_GPL(fsverity_enqueue_verify_work);
 
 void __init fsverity_init_workqueue(void)
 {
+	int i;
+
 	/*
 	 * Use a high-priority workqueue to prioritize verification work, which
 	 * blocks reads from completing, over regular application tasks.
@@ -500,4 +572,7 @@ void __init fsverity_init_workqueue(void)
 						  num_online_cpus());
 	if (!fsverity_read_workqueue)
 		panic("failed to allocate fsverity_read_queue");
+
+	for_each_possible_cpu(i)
+		fsverity_bio_complete_batch_init(i);
 }
diff --git a/include/linux/fsverity.h b/include/linux/fsverity.h
index 087a9855a64a..7cf92b5bdc3d 100644
--- a/include/linux/fsverity.h
+++ b/include/linux/fsverity.h
@@ -205,6 +205,7 @@ void fsverity_readahead(struct fsverity_info *vi, pgoff_t index,
 bool fsverity_verify_blocks(struct fsverity_info *vi, struct folio *folio,
 			    size_t len, size_t offset);
 void fsverity_verify_bio(struct fsverity_info *vi, struct bio *bio);
+void fsverity_bio_complete_in_task(struct bio *bio);
 void fsverity_enqueue_verify_work(struct work_struct *work);
 void fsverity_fill_zerohash(struct folio *folio, size_t offset, size_t len,
 			    struct fsverity_info *vi);
-- 
2.53.0

