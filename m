Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798662559;
	b=23f2e57J+jHs2Hz/QeR1XkQzZa4+iYl/4J2ncx1Ns2ITxXlwdMfUE31x4LIyc1R/2NEy
	 HRyTh/h3yAovQ7SnFN7zUd7xEdvXViOdnFUHdMB+UOMR8NzO/lXFiRx/Kv0/1cu7Z2f4E
	 ptXQsUG0lN7OZJKg65yrVB2A3TGv/H+QEhoA4KzUglkQntkl9vNvs7YNtwQeMpvHzUS3B
	 giTqZz7sqJKCk01AgsBDqOaQpc3+WRkdkSFPJCr0Co6+GXmoWs+lY75N5K9dAmKmbXYIv
	 Z6Dr8WZVmoQZqgE6bGK7Gszow7Q+sdf5TZ2gHcxeJw039ZZiLQ9Hg17kiKjpOhkcTfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798662559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=gEZ8GZrsSc8GxbaO6G6fo/1KtVveiVBi29zMNaKJHe0=;
	b=WarroMFxozeEj4hxEfFugN8Xoyk5L2IveQPn9l2V39HFDgslzDBPtASvCjEn/lP/U33f
	 dzeXvOH5pUcNSiYr44CUP31rLd6vORBOHPB1ghDLlV7MgW+tPoTAPA9IOT5CEf0eB9ibX
	 kdLJx3LLbnSHFRjMTv1d/GJEEtA9RBei7OFojfUPiVIWs0m8/MVwSlCdOudliyeWj9iCY
	 4VZnrvoh0U97kwO7XPsXueBfX53EUBzoVNYZakZQ2getfnQiTw874QdiBthZVs4tTgVyY
	 uPsSIoAiGCQIJfoGEPoXxcfLpKbTl73zahb3eyFkHg/NNGvg/wJdVBg1k4s3yyMHBTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--domhuh.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FLg2Hy5q;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E89BE606A31F
	for <linux-ext4@vger.kernel.org>; Wed, 30 Dec 2026 20:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E89BE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--domhuh.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FLg2Hy5q
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38aac41160eso3213174eec.1
        for <linux-ext4@vger.kernel.org>; Wed, 30 Dec 2026 12:29:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798662558; x=1799267358; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gEZ8GZrsSc8GxbaO6G6fo/1KtVveiVBi29zMNaKJHe0=;
        b=FLg2Hy5q8upKxMLcDxzbx1iVX+IiMFK/VgqeLJIrkeMl/1xMF1GkJrwZrLVfUyb+ry
         pQNL4tVM/vcz9L7nwAgW8F53C2q04tyCjur6orI+r68lzvp8+vAqrxvy53HSvKI9K0nJ
         cuVqpDUlPg1d6Br+2YZbPPDgh186gU5jkNZf6JAskDwFtWp7hnwZFDnkoAzEY+bmJqRg
         zWko/sCFj+ZWMAlrXaXt2xX8AZnICFLifreFdP0G/PZJik/7a+hI70gYs3vdog1TN7LT
         +ScxitF9ROAB5iIVes3qzS5sd+WcDEIFSwc67QDsGY8x29fsdkguYvLZhgyNtxNMlQR8
         qkaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798662558; x=1799267358;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gEZ8GZrsSc8GxbaO6G6fo/1KtVveiVBi29zMNaKJHe0=;
        b=ZZ1HWiIoZq3LNUfObN9Yu3ylncZMFb2ddQsCIYhrCbnmNtWBMXlBQxc00HG3pFzqqs
         Hf8CJU90L6ZrGUaz+DKg9QR3kFhwpawtPLoP5zyzS2pSoic+ZskK1gseCnMQEUBxwkPN
         FZHAbjceeAnLnZpibiKrt3422AZzRFb7lMXHo/JnLYztPq1BjcgSVHR1422x/GOyymqV
         qRMn6vMa08E1TnWehfrpTw1kfx3gsrQ9Xue4nlO/pcyMk3sd27bKgH6xLWxuGCGZ3ENE
         oVbDmIBFa5dUjF9eJrmmAHnwxgJ/e0CCW+Buh7Y6o1+t3/61MQNNHDze7pjadDc75zXq
         ux/A==
X-Forwarded-Encrypted: i=1; AL+hErFXjUrr8ZsaMtUPzUqD1lJ98F7S4hitE+495w9F9B3qdJvqcJSF4fAnnVYels4+y1jlMK71aV40rC0Z@vger.kernel.org
X-Gm-Message-State: AB4q+uGyl4TNQBqwuFs3wfj8idwdeJW6+Ga1U/RtGnOtEJS0ULkXvsDq
	F2hMDZWvFC/cfcSoSSknmfvM8RD4kzZdFagiemtPn8YbxCncpziZZQyDvF3rwe0Gu0kNi74utKF
	dJKUacw==
X-Received: from dyax21-n1.prod.google.com ([2002:a05:693c:4195:10b0:38c:7ed7:1b27])
 (user=domhuh job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:4351:b0:389:e2ab:16e2
 with SMTP id 5a478bee46e88-38b1820840emr44257085eec.11.1798662557618; Wed, 30
 Dec 2026 12:29:17 -0800 (PST)
Date: Wed, 30 Dec 2026 20:29:04 +0000
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261230202907.2066132-1-domhuh@google.com>
Subject: [PATCH 0/2] ext4: prevent writepages starvation from concurrent
 FS_EXTENT_FL toggling
From: Dom Huh <domhuh@google.com>
To: "Theodore Ts'o" <tytso@mit.edu>
Cc: Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, 
	Jan Kara <jack@suse.cz>, Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
	Ritesh Harjani <ritesh.list@gmail.com>, Zhang Yi <yi.zhang@huawei.com>, 
	Eric Biggers <ebiggers@google.com>, linux-ext4@vger.kernel.org, 
	Dom Huh <domhuh@google.com>
Content-Type: text/plain; charset="UTF-8"

On ext4, concurrent unprivileged processes repeatedly toggling
FS_EXTENT_FL via ioctl(FS_IOC_SETFLAGS) (or EXT4_IOC_MIGRATE) on files
they own can starve writeback on the entire filesystem for minutes and
trigger hung-task panics when kernel.hung_task_panic=1.

Commit cb85f4d23f79 ("ext4: fix race between writepages and enabling
EXT4_EXTENTS_FL") reused the filesystem-wide percpu_rw_semaphore
s_writepages_rwsem in ext4_ext_migrate() and ext4_ind_migrate(). Unlike
EXT4_JOURNAL_DATA_FL (CAP_SYS_RESOURCE) or remount (CAP_SYS_ADMIN),
toggling FS_EXTENT_FL requires only file ownership. While other readers
hold s_writepages_rwsem across blocking writeback (jbd2_log_wait_commit()
or wbt_wait()), each writer drains active readers and forces subsequent
readers onto the FIFO wait queue. This stalls:

  1. sync() / flusher writeback, which drops and re-acquires
     s_writepages_rwsem on every inode in b_io (even metadata-only dirty
     inodes with no dirty pages), while sync_inodes_sb() holds
     wb_switch_rwsem.
  2. Foreground callers such as fallocate(FALLOC_FL_INSERT_RANGE) calling
     filemap_write_and_wait_range() while holding inode->i_rwsem,
     blocking sibling writers.

This series fixes both in two patches:

  - Patch 1 skips s_writepages_rwsem in ext4_writepages() when the
    mapping has no dirty pages (!mapping->nrpages ||
    !mapping_tagged(mapping, PAGECACHE_TAG_DIRTY)). By itself this only
    relieves metadata-only dirty inodes, but it also eliminates the new
    per-inode atomic on no-op writepages calls.
  - Patch 2 moves ext4_ext_migrate() and ext4_ind_migrate() off
    s_writepages_rwsem onto a per-inode atomic_t i_writepages_cnt paired
    with wait_var_event() / wake_up_var(), packed into the existing
    4-byte padding hole between i_last_alloc_group and i_pending_tree
    (0 bytes added to struct ext4_inode_info on 64-bit). An alternative
    using a per-inode struct rw_semaphore would get native lockdep edges
    but grows struct ext4_inode_info past 1024 bytes. The ext4 migrate
    KUnit tests are updated to hold inode->i_rwsem to match real callers.

ext4_iomap_writepages() is left untouched: iomap buffered-I/O inodes
always have EXT4_INODE_EXTENTS set, and ext4_ind_migrate() rejects them
with -EOPNOTSUPP. s_writepages_rwsem remains for privileged
EXT4_INODE_JOURNAL_DATA and remount changes.

Testing:
  - Mainline v7.4 (base 87b69755cfd3; also applies identically to
    ext4/dev):
    * x86_64 defconfig + EXT4_FS + FS_DAX W=1 build of fs/ext4/:
      0 warnings; pahole confirms struct ext4_inode_info remains 1024
      bytes (16 cachelines), with i_writepages_cnt at offset 900.
    * KUnit ext4_migrate_test (UML, CONFIG_PROVE_LOCKING=y,
      CONFIG_DEBUG_ATOMIC_SLEEP=y): 11/11 passed, no warnings.
    * QEMU/KVM (8 vCPU, 8 GiB RAM, 250 GB ext4 throttled to 7500 IOPS /
      120 MiB/s, 16 fdatasync writers, 90s timeout, standalone C
      reproducer):
      - 200k x 0B, 0 flippers: 3.51s (base) -> 3.09s (patched)
      - 200k x 0B, 64 flippers: STARVED >90s (base, 197,699 on b_io,
        recovered in 2.70s after stopping flippers) -> 2.78s (patched,
        4.98M flag changes)
      - 5k x 4 KiB, 64 flippers: STARVED >90s (base, 4,235 on b_io,
        recovered in 4.33s after stopping flippers) -> 2.57s (patched,
        5.94M flag changes)
      - 5k x 4 KiB, 64 flippers (uid 65534): 2.46s (patched, 6.09M flag
        changes)
      - 20k x 4 KiB, 64 flippers: 9.83s (patched, 13.83M flag changes)
      - 30s 18-worker writepages vs. FS_EXTENT_FL race test: passed
        with no warnings (EXIT 0).
    * Not yet run on v7.4: lockdep-enabled QEMU race run, xfstests, and
      non-x86 cross-builds.
  - Prior runtime verification on 6.18.67 (same QEMU/KVM setup):
    * Patch 1 alone: 200k x 0B, 64 flippers dropped from >90s to 0.99s;
      5k x 4 KiB still stalled >90s.
    * 30s 18-worker writepages vs. FS_EXTENT_FL race test with
      CONFIG_PROVE_LOCKING=y and CONFIG_DEBUG_ATOMIC_SLEEP=y: no
      warnings.

Disclosure:
  A Gemini-based AI coding assistant was used to help investigate the
  starvation mechanism, draft the standalone reproducer, port the
  patches from 6.18 to v7.4 (including adapting to the current
  ext4_inode_info layout and KUnit locking), and draft the commit
  messages and cover letter.

Dom Huh (2):
  ext4: skip s_writepages_rwsem when mapping has no dirty pages
  ext4: synchronize extent migration with writepages via per-inode
    atomic

 fs/ext4/ext4.h         | 60 +++++++++++++++++++++++++++++++++++++++-
 fs/ext4/inode.c        |  7 +++++
 fs/ext4/migrate-test.c | 63 ++++++++++++++++++++++++++++--------------
 fs/ext4/migrate.c      |  8 +++---
 fs/ext4/super.c        |  1 +
 5 files changed, 113 insertions(+), 26 deletions(-)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.98.0.rc2.307.g244b56dba8-goog
