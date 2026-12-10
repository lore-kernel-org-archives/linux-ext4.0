Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904948;
	b=WQsY3q8f33pFaKqbAT2+wkSyMOv/r/OeCrPZeC7ptE1XTc1VWdADGD0zT8sVqKux3nL6
	 5M9u6FWvPXdAHfBq3eGgwUhEQV4wpk7pL/53m2b7NSGKfhxaqpifShfNmomSqWsU1v/6j
	 fzTYMFJ5oYkIQQxwZloY3GQkJcIUxEI8Zv6MgcTxaXFceFvxti+2IfBequLKJB3yYe0Tm
	 uNlX4WeEyO9nfRCPWNNjAdZpvWVF9FmC1krVtoGk8nBXbpQRR/P7E3ohSQAlwWGtizjT9
	 ZpZx/CXyS9ixU/kqou04G3kbdcPSIpvNwpJmkhFwLBMWfcJuPy3R4sjF9IHpSWUkXGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=vroHdntbh8/cE78GOMeXclDKrT3PLAa7t+aBUtm5kFg=;
	b=Enp0uJ8LM5BbkZmERtDqL82L5wrJxCf+mII23hgWTeNk0eNtA8U/7y0VjAT8DvqEzgcJ
	 SYogLt3cqqLPXsm0Fah4Q3hWzcRXHkof07QYPpdqqVsZFNSGHlh3A0S97EXXQrcplgxLi
	 kfr6byu5lwRahprNYRciIkNEUZzp0TfGilJJwT68VaV9D54fYR4snSxaHM9BQOzJm724F
	 ynOuel75jyZbIu0GQ4liHDYzfX1oYdujIAdP472E/iLvNW/yX60FpKihlwAgDOrBeHHcI
	 u3rQINbs9xT7VzPDFVwNWlCtGG3WqyxY4Iexql4nkApg7zl+gdt/7BvGiU7y2/4Tbmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=e0TwuGbG;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21FB8606A327
	for <linux-ext4@vger.kernel.org>; Thu, 10 Dec 2026 12:15:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21FB8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=e0TwuGbG
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so286005a91.1
        for <linux-ext4@vger.kernel.org>; Thu, 10 Dec 2026 04:15:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796904947; x=1797509747; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vroHdntbh8/cE78GOMeXclDKrT3PLAa7t+aBUtm5kFg=;
        b=e0TwuGbGrr1lYAlqrlgbvQjTFwW5tDeY0PwVmeNehHXTEWnCTaGfF2HXMegjvNj75s
         Kd6isDHPCbqc5xGe9nWuBiFwZNJ4nxQ9E9bj5f6uKvcNtlylM9kXgtEUlNpBZhGXB3q5
         gvRW00EcaPnzqbi/vgdbvt9s4u0fUxnTr7MEkDxruWZi0LrDjyQvn7jUlhQ2Zd5FZN5a
         MM7+P9egPVIyjUA3uTqyOrf+LImCO38IvoHJncIlkvt5SuZTf8rAlCSot9pIzzxLJiWB
         wEsbreC61P8XPY9qIiCnm8mT9qXC3rhwVBiUrhZQitgsyVBpfz3iuMH3FpqqNNUW8Tr2
         fNlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796904947; x=1797509747;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vroHdntbh8/cE78GOMeXclDKrT3PLAa7t+aBUtm5kFg=;
        b=d5R9fwmR7XMPx4kmbQmrlDDDpPGiNUSdwGq2SByu3+p1S8yPyOETkCectnknA5Ihbr
         1t07SXzA2IIVx/E05eXbTVl1ffZ19Pm1yQF6GVFhts0uZCgEQ/67h+B4Qh/Wlhmlk3Ao
         UO9NNHyFUKW1As1nvgsimCO3LYNWOv7ut9GY9SwUdMp4NBhrqmmOLDQcO8BGM98bzVln
         rNcpsi9WoVYC0TxxozVRI5cYN1gG+nr7lP4vAVwjVD2lIl1JWVsq6xBAi6SA5DK5XgVs
         vCCIgWISxvwI7IWjmv+xS1McG6j9XaffHjJmGO71sJvFlco9nvCtE65qRFTw7uIDsWTw
         nMAA==
X-Gm-Message-State: AB4q+uFflKR0kNLZwF6HcdK5aF9m+TKm5BeWcRnqZqxULwF6K4VNJJCx
	+1zC62UkEjBSbxrkN+evFGvFiTPjF2nlFE4j5yzOkv4hIOCzzFY/tRTEIONAQsDPuY48U6TTUhQ
	vu09ZOl8=
X-Gm-Gg: AZFdTZd17RqGYRhVJVV8xiUzMK6bRy8pVFFu5u4x0V/05TdR60T+NL4fNwEG3NIjiWI
	I1bE/xpTZrdBqowM2ayxx8JX5+pZ1oFactut95eOyPU6/co1cK/UCp8lao6VI6VbzrwZAAZpfOv
	28MdeQIc5fpo64cym7QUvoA1A/28HmaaU6Qso93DImdVqRCEjb6vAITqrU6eN5yuxRala8D2oH4
	Px2sqL3rkwTYkFFbDFnVxHPEzPlE8MWhFqdA+eqkliwecqk6QWckcJpKOr5SaOG8s4uPI6jZJy8
	AeLzDVs7xBYixLUmdYGei9HWCzlz1rsIIq60etDBrWBivH7MEszl1N6wLxGDqaJF+udhmnphRbk
	7tLOSIl8umDM5gTvd2SNKEvGAsG12F1hWfrqzRFpi5aWZqqdhoG2WqE5YuvXokn559sLfu14sAy
	RYz/dF1ZXyk9qF0caGp733GPTm2T6jyTNnmKjEyNJZgMG1K6yC+tadp9KPyIR/L7O9AWb/mUydj
	bkwg+cyooomL2mNR5ovA55ArpCHgcAkzh+eNCycHzaG+GUMGNy8o9IPCi72XZV7c2+vyaPvMVAW
	Z/Lz7DI3bXo/rG0zz8v3ytKwI4GDI4wRU5E=
X-Received: by 2002:a17:90b:4b8d:b0:3b3:ae0b:4e01 with SMTP id 98e67ed59e1d1-3b86f6ce7a0mr6212255a91.13.1796904946978;
        Thu, 10 Dec 2026 04:15:46 -0800 (PST)
Received: from localhost ([116.132.239.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f745b37sm1974475a91.1.2026.12.10.04.15.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:15:46 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: linux-ext4@vger.kernel.org
Cc: Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Jan Kara <jack@suse.cz>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	linux-fsdevel@vger.kernel.org
Subject: [RFC/Question] ext4: should writeback clear pre-existing dirty folios in emergency state?
Date: Thu, 10 Dec 2026 20:15:41 +0800
Message-Id: <20261210121541.1588704-1-sunjunchao@bytedance.com>
X-Mailer: git-send-email 2.39.5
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

Hi all,

We recently ran into an issue in production where ext4 still allowed new
dirty pages to be created after turning read-only on error, which has
already been fixed upstream by Baokun Li's series [1].

That led me to wonder about a related question: what should happen to
*pre-existing* dirty folios that are already in the page cache when ext4
enters an emergency state (EXT4_FLAGS_SHUTDOWN or EXT4_FLAGS_EMERGENCY_RO)?

Currently, both ext4_writepages() and ext4_iomap_writepages() return
-EIO/-EROFS immediately when ext4_emergency_state(sb) is set, without
clearing PG_dirty. As a result, pre-existing dirty folios cannot be
reclaimed and remain pinned in memory until all open file descriptors
are closed and the inodes are evicted. I reproduced this locally after
forced shutdown / emergency RO: large amounts of pre-existing dirty
pages stay pinned across background writeback and sync, and can trigger
memcg or system OOM under memory pressure.

Looking at how other filesystems handle this, XFS (iomap), F2FS,
NILFS2, and Btrfs all clear dirty state rather than leaving dirty
folios pinned indefinitely:

- XFS / iomap: xfs_vm_writepages() does not short-circuit at entry. It
  calls iomap_writepages() -> writeback_iter(), which clears PG_dirty
  before mapping; xfs_map_blocks() then returns -EIO on
  xfs_is_shutdown(), and iomap clears per-block dirty bits and calls
  mapping_set_error() while keeping PG_uptodate intact (see commits
  e9c3a8e820ed "iomap: don't invalidate folios after writeback errors"
  and 7ea1d9b4a840 "iomap: clear the per-folio dirty bits on all
  writeback failures").

- F2FS: commit db198ae0f823 ("f2fs: drop page cache after fs shutdown")
  clears dirty data pages on f2fs_cp_error() to "mitigate memory
  pressure of whole system, in order to keep other modules working
  properly", while deliberately keeping dirty data pages in
  errors=remount-ro mode (commit b62e71be2110).

- NILFS2: commit 8c26c4e2694a clears all dirty pages in the mapping at
  nilfs_writepages() entry when sb_rdonly(), originally because leaving
  dirty pages in RO mode led to the flusher spinning indefinitely
  ("flush kernel thread occupies 50% - 99% of CPU time; system can't be
  shutdowned without manual power switch off").

- Btrfs: commit 9b2839451dfc ("btrfs: introduce a new shutdown state")
  deliberately checks btrfs_is_shutdown() inside cow_file_range(),
  run_delalloc_nocow(), and compress_file_range() rather than returning
  early at btrfs_writepages(), "so that dirty ranges will still be
  properly cleaned without being submitted". For metadata,
  write_one_eb() likewise clears dirty state and fails the bio
  immediately when BTRFS_FS_ERROR() is set (commit 2618849f31e7).

By contrast, ext4 (similar to exfat and ntfs3) returns early at
writepages() entry and leaves dirty folios pinned. Notably, on ext4's
iomap writeback path, the early return in ext4_iomap_writepages() also
bypasses iomap's standard writeback-failure cleanup.

Before writing a formal patch series, I'd like to get your thoughts on
two questions:

1. Policy:
   Should ext4 clear PG_dirty (while preserving PG_uptodate and
   recording the error via mapping_set_error()) for pre-existing dirty
   folios in emergency state so they become reclaimable?

   And should EXT4_FLAGS_EMERGENCY_RO be treated the same as
   EXT4_FLAGS_SHUTDOWN, or kept distinct like F2FS? Since
   EXT4_FLAGS_EMERGENCY_RO is irreversible until unmount, pre-existing
   dirty pages can never be written back anyway; keeping PG_uptodate
   still lets users read/salvage cached data as long as memory is not
   under pressure.

2. Mechanism (legacy ext4_writepages() vs. ext4_iomap_writepages()):

   a) On the iomap path, ext4_iomap_map_writeback_range() already checks
      ext4_emergency_state(sb), and ext4_iomap_writeback_range() calls
      ext4_iomap_discard_folio() on error (punching delalloc and
      clearing DISKSIZE_GROW_PENDING). So simply letting
      ext4_iomap_writepages() enter iomap_writepages() when the mapping
      still has dirty folios reuses iomap's standard error path:

        ret = ext4_emergency_state(sb);
        if (unlikely(ret)) {
                if (!mapping->nrpages ||
                    !mapping_tagged(mapping, PAGECACHE_TAG_DIRTY))
                        return ret;
        } else {
                ext4_iomap_wb_submit_zeroed_eof(inode, wbc);
        }
        /* ... proceed to iomap_writepages(&wpc) ... */

      One caveat with writeback_iter() here is that while WB_SYNC_ALL
      clears all tagged folios in one pass, WB_SYNC_NONE breaks on the
      first error and only clears one folio per writepages() call
      (which XFS also hits when folios are small or below bg_thresh).

   b) On the legacy ext4_writepages() path, we cannot easily fall
      through into journal handle / mpage allocation, so we would need
      an explicit cleanup helper at entry, roughly:

        while (filemap_get_folios_tag(mapping, &index, end, tag, &fbatch)) {
                for_each_folio(folio, &fbatch) {
                        folio_lock(folio);
                        if (folio->mapping != mapping ||
                            !folio_test_dirty(folio)) {
                                folio_unlock(folio);
                                continue;
                        }
                        if (folio_test_writeback(folio)) {
                                if (wbc->sync_mode == WB_SYNC_NONE) {
                                        folio_unlock(folio);
                                        continue;
                                }
                                folio_wait_writeback(folio);
                        }
                        if (!folio_clear_dirty_for_io(folio)) {
                                folio_unlock(folio);
                                continue;
                        }
                        /*
                         * Clear BH_Dirty / BH_Delay on folio buffers
                         * and release any delalloc reservations
                         * (extent status tree / s_dirtyclusters_counter).
                         */
                        mapping_set_error(mapping, err);
                        wbc->nr_to_write -= folio_nr_pages(folio);
                        folio_unlock(folio);
                }
                ...
        }

      Here, would you prefer bounding the cleanup by wbc->nr_to_write
      under WB_SYNC_NONE, clearing the whole mapping in one go (like
      nilfs_clear_dirty_pages()), or something else? And should the
      legacy and iomap paths behave consistently?

(As a side note, while investigating this I noticed that
ext4_page_mkwrite() is missing an ext4_emergency_state() check and can
still dirty folios through pre-existing writable MAP_SHARED mappings;
I will send a small standalone patch for that separately.)

[1] https://lore.kernel.org/all/20250122114130.229709-1-libaokun@huaweicloud.com/

Thanks,
Julian
