Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973792;
	b=iO9vgxu8NS5RQnM/4Uk7jXiijtxLOZxzOfMZplF+5hwejTb2+5voStKPW4nzYdynI/C0
	 DQVAmhJdzcJ1KNADRH6suxgAtWEhCFT8NOc85b/idP43+jkjOwRPREiTFg8RD4avLcrYS
	 LcbHuS0HT/am3V29Fhu9A497d05ZRp2AHRJrUSzPZ+mTBWddILRR549MVSA9X794xIrcS
	 tW2XFT6oo4MB2vYV7dw7Yb8pcEwHhhuzIcWp6+V5cDljmDZGf5qL0ME/STSP3Hp1wjYjZ
	 Tze21QAbEjVKhiTWkXZIcBepoL1pYvvyrQtcLOuC1PcrOEYLaUYj3YbC3P7rY/hEUMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973792;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=L3ryz6sn+zJxE44fo5LcJEtfkVaCpk4EqIplbEKldOo=;
	b=PtSQFJH7doYJPVGYGIJZEXk3gC+t45JTaIGilwY+k1xinfvcpn/NRN4sm8UaSzJYdSxS
	 DscF6h8zVhC0qbL7jHPoJgZA7/bnRVVfDs96z+LSvWLsJQzjE5e+GUwGEDP27l3PXs+v5
	 AYljc1tjCf3KpIpcHJyTj/w1SQKUBOBAH31hoU7xIsTedeyCbY2mM+uePPwZEjHvwy/KT
	 3AVl4N3ZDLuDdqyTpjuTG4N3Yy7hHBk+I5WL+0iFfw+bPRLSzhwTXZLY0xt89M2ca2lOB
	 B6kH8QA3cJvhqyktx5zAG6jfzggZrRSPwBjCmzpGrAazQ0h7j2vhLk5DHAJ6xeUJyNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.112
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C273606A325;
	Fri, 11 Dec 2026 07:23:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C273606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.170])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jm1HT5DTjz1yYs;
	Fri, 11 Dec 2026 15:22:29 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id C87C24056B;
	Fri, 11 Dec 2026 15:23:01 +0800 (CST)
Received: from [10.174.179.19] (unknown [10.174.179.19])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgA3IZjUpBtrN8qLAg--.41566S3;
	Fri, 11 Dec 2026 15:23:01 +0800 (CST)
Message-ID: <0f0b2e1c-0549-4e90-beb4-117e47c8932b@huaweicloud.com>
Date: Fri, 11 Dec 2026 15:22:59 +0800
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC/Question] ext4: should writeback clear pre-existing dirty
 folios in emergency state?
To: Julian Sun <sunjunchao@bytedance.com>
Cc: linux-ext4@vger.kernel.org, Theodore Ts'o <tytso@mit.edu>,
 Andreas Dilger <adilger.kernel@dilger.ca>, Jan Kara <jack@suse.cz>,
 Baokun Li <libaokun@linux.alibaba.com>, linux-fsdevel@vger.kernel.org
References: <20261210121541.1588704-1-sunjunchao@bytedance.com>
 <6a2ec228-4da0-4f46-aec9-b1205753e5d5@huaweicloud.com>
 <5eb52846-5a3a-495e-9080-299db585e74b@bytedance.com>
Content-Language: en-US
From: Zhang Yi <yi.zhang@huaweicloud.com>
In-Reply-To: <5eb52846-5a3a-495e-9080-299db585e74b@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:cCh0CgA3IZjUpBtrN8qLAg--.41566S3
X-Coremail-Antispam: 1UD129KBjvJXoW3Jr13tr17GFy3ZryrZw1UJrb_yoWfWr47pF
	Wvk3Wqkr48t3Wq9rn2va4SgF18KryxZr4UXFy3Ganxurn09ryxKFWfK3Wj9FW8Crs3Gw4j
	qr40yr97XFWjyFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUylb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJr0_GcWl84ACjcxK6I8E87Iv6xkF7I
	0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40E
	x7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x
	0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_JF0_Jw1l42xK82IYc2Ij64vI
	r41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8Gjc
	xK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0
	cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8V
	AvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E
	14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUwxhLUUUUU
X-CM-SenderInfo: d1lo6xhdqjqx5xdzvxpfor3voofrz/

On 12/11/2026 11:40 AM, Julian Sun wrote:
> On 12/11/26 11:28 AM, Zhang Yi wrote:
>> On 12/10/2026 8:15 PM, Julian Sun wrote:
>>> Hi all,
>>>
>>> We recently ran into an issue in production where ext4 still allowed new
>>> dirty pages to be created after turning read-only on error, which has
>>> already been fixed upstream by Baokun Li's series [1].
>>>
>>> That led me to wonder about a related question: what should happen to
>>> *pre-existing* dirty folios that are already in the page cache when ext4
>>> enters an emergency state (EXT4_FLAGS_SHUTDOWN or EXT4_FLAGS_EMERGENCY_RO)?
>>>
>>
>> Hi Julian,
>>
>> IIRC, this topic was discussed before, ext4 does this intentionally,
>> because we wants users to be able to recover as much data as possible
>> when the filesystem goes into emergency state. That is, users can read
>> and back up data from the dirty pagecache, reducing the possibility of
>> data loss. Then there was a hope to have an independent switch to let
>> users choose to give up this part of the data, but it seems this has
>> never been implemented. Maybe Ted and Jan can provide more details and
>> thoughts. :)
> 
> Hi Yi,
> 
> Thanks for the explanation. That makes sense: if we cleared PG_dirty
> and only kept PG_uptodate (as XFS/iomap currently does), kswapd could
> reclaim those clean folios under mild memory pressure and subsequent
> reads would silently fall back to stale on-disk data (or zeroes for
> punched delalloc). Keeping them pinned under EXT4_FLAGS_EMERGENCY_RO
> unless explicitly opted out is reasonable.
> 
> However, what about EXT4_FLAGS_SHUTDOWN? Once the filesystem enters
> shutdown (e.g. via EXT4_IOC_SHUTDOWN or surprise device removal),
> ext4_file_open(), ext4_file_read_iter(), ext4_file_splice_read(), and
> ext4_file_mmap_prepare() all return -EIO directly, so users can no
> longer read and back up those dirty folios anyway.
> 
> In that case, would it make sense to distinguish the two states
> (similar to how F2FS drops dirty pages on shutdown but keeps them under
> errors=remount-ro): clear dirty folios on EXT4_FLAGS_SHUTDOWN, while
> keeping them pinned on EXT4_FLAGS_EMERGENCY_RO (unless an explicit
> switch is added)?

Yes, that makes sense to me. It seems that keeping dirty folios really
doesn't help in the shutdown case. But shutdown is currently used mostly
in testing, and it seems rarely used in production. Do we really care
about the leftover pagecache in the shutdown case?

Regards,
Yi.

> 
> Looking forward to Ted's and Jan's thoughts as well.
> 
>>
>> Regards,
>> Yi.
>>
>>> Currently, both ext4_writepages() and ext4_iomap_writepages() return
>>> -EIO/-EROFS immediately when ext4_emergency_state(sb) is set, without
>>> clearing PG_dirty. As a result, pre-existing dirty folios cannot be
>>> reclaimed and remain pinned in memory until all open file descriptors
>>> are closed and the inodes are evicted. I reproduced this locally after
>>> forced shutdown / emergency RO: large amounts of pre-existing dirty
>>> pages stay pinned across background writeback and sync, and can trigger
>>> memcg or system OOM under memory pressure.
>>>
>>> Looking at how other filesystems handle this, XFS (iomap), F2FS,
>>> NILFS2, and Btrfs all clear dirty state rather than leaving dirty
>>> folios pinned indefinitely:
>>>
>>> - XFS / iomap: xfs_vm_writepages() does not short-circuit at entry. It
>>>   calls iomap_writepages() -> writeback_iter(), which clears PG_dirty
>>>   before mapping; xfs_map_blocks() then returns -EIO on
>>>   xfs_is_shutdown(), and iomap clears per-block dirty bits and calls
>>>   mapping_set_error() while keeping PG_uptodate intact (see commits
>>>   e9c3a8e820ed "iomap: don't invalidate folios after writeback errors"
>>>   and 7ea1d9b4a840 "iomap: clear the per-folio dirty bits on all
>>>   writeback failures").
>>>
>>> - F2FS: commit db198ae0f823 ("f2fs: drop page cache after fs shutdown")
>>>   clears dirty data pages on f2fs_cp_error() to "mitigate memory
>>>   pressure of whole system, in order to keep other modules working
>>>   properly", while deliberately keeping dirty data pages in
>>>   errors=remount-ro mode (commit b62e71be2110).
>>>
>>> - NILFS2: commit 8c26c4e2694a clears all dirty pages in the mapping at
>>>   nilfs_writepages() entry when sb_rdonly(), originally because leaving
>>>   dirty pages in RO mode led to the flusher spinning indefinitely
>>>   ("flush kernel thread occupies 50% - 99% of CPU time; system can't be
>>>   shutdowned without manual power switch off").
>>>
>>> - Btrfs: commit 9b2839451dfc ("btrfs: introduce a new shutdown state")
>>>   deliberately checks btrfs_is_shutdown() inside cow_file_range(),
>>>   run_delalloc_nocow(), and compress_file_range() rather than returning
>>>   early at btrfs_writepages(), "so that dirty ranges will still be
>>>   properly cleaned without being submitted". For metadata,
>>>   write_one_eb() likewise clears dirty state and fails the bio
>>>   immediately when BTRFS_FS_ERROR() is set (commit 2618849f31e7).
>>>
>>> By contrast, ext4 (similar to exfat and ntfs3) returns early at
>>> writepages() entry and leaves dirty folios pinned. Notably, on ext4's
>>> iomap writeback path, the early return in ext4_iomap_writepages() also
>>> bypasses iomap's standard writeback-failure cleanup.
>>>
>>> Before writing a formal patch series, I'd like to get your thoughts on
>>> two questions:
>>>
>>> 1. Policy:
>>>    Should ext4 clear PG_dirty (while preserving PG_uptodate and
>>>    recording the error via mapping_set_error()) for pre-existing dirty
>>>    folios in emergency state so they become reclaimable?
>>>
>>>    And should EXT4_FLAGS_EMERGENCY_RO be treated the same as
>>>    EXT4_FLAGS_SHUTDOWN, or kept distinct like F2FS? Since
>>>    EXT4_FLAGS_EMERGENCY_RO is irreversible until unmount, pre-existing
>>>    dirty pages can never be written back anyway; keeping PG_uptodate
>>>    still lets users read/salvage cached data as long as memory is not
>>>    under pressure.
>>>
>>> 2. Mechanism (legacy ext4_writepages() vs. ext4_iomap_writepages()):
>>>
>>>    a) On the iomap path, ext4_iomap_map_writeback_range() already checks
>>>       ext4_emergency_state(sb), and ext4_iomap_writeback_range() calls
>>>       ext4_iomap_discard_folio() on error (punching delalloc and
>>>       clearing DISKSIZE_GROW_PENDING). So simply letting
>>>       ext4_iomap_writepages() enter iomap_writepages() when the mapping
>>>       still has dirty folios reuses iomap's standard error path:
>>>
>>>         ret = ext4_emergency_state(sb);
>>>         if (unlikely(ret)) {
>>>                 if (!mapping->nrpages ||
>>>                     !mapping_tagged(mapping, PAGECACHE_TAG_DIRTY))
>>>                         return ret;
>>>         } else {
>>>                 ext4_iomap_wb_submit_zeroed_eof(inode, wbc);
>>>         }
>>>         /* ... proceed to iomap_writepages(&wpc) ... */
>>>
>>>       One caveat with writeback_iter() here is that while WB_SYNC_ALL
>>>       clears all tagged folios in one pass, WB_SYNC_NONE breaks on the
>>>       first error and only clears one folio per writepages() call
>>>       (which XFS also hits when folios are small or below bg_thresh).
>>>
>>>    b) On the legacy ext4_writepages() path, we cannot easily fall
>>>       through into journal handle / mpage allocation, so we would need
>>>       an explicit cleanup helper at entry, roughly:
>>>
>>>         while (filemap_get_folios_tag(mapping, &index, end, tag, &fbatch)) {
>>>                 for_each_folio(folio, &fbatch) {
>>>                         folio_lock(folio);
>>>                         if (folio->mapping != mapping ||
>>>                             !folio_test_dirty(folio)) {
>>>                                 folio_unlock(folio);
>>>                                 continue;
>>>                         }
>>>                         if (folio_test_writeback(folio)) {
>>>                                 if (wbc->sync_mode == WB_SYNC_NONE) {
>>>                                         folio_unlock(folio);
>>>                                         continue;
>>>                                 }
>>>                                 folio_wait_writeback(folio);
>>>                         }
>>>                         if (!folio_clear_dirty_for_io(folio)) {
>>>                                 folio_unlock(folio);
>>>                                 continue;
>>>                         }
>>>                         /*
>>>                          * Clear BH_Dirty / BH_Delay on folio buffers
>>>                          * and release any delalloc reservations
>>>                          * (extent status tree / s_dirtyclusters_counter).
>>>                          */
>>>                         mapping_set_error(mapping, err);
>>>                         wbc->nr_to_write -= folio_nr_pages(folio);
>>>                         folio_unlock(folio);
>>>                 }
>>>                 ...
>>>         }
>>>
>>>       Here, would you prefer bounding the cleanup by wbc->nr_to_write
>>>       under WB_SYNC_NONE, clearing the whole mapping in one go (like
>>>       nilfs_clear_dirty_pages()), or something else? And should the
>>>       legacy and iomap paths behave consistently?
>>>
>>> (As a side note, while investigating this I noticed that
>>> ext4_page_mkwrite() is missing an ext4_emergency_state() check and can
>>> still dirty folios through pre-existing writable MAP_SHARED mappings;
>>> I will send a small standalone patch for that separately.)
>>>
>>> [1] https://lore.kernel.org/all/20250122114130.229709-1-libaokun@huaweicloud.com/
>>>
>>> Thanks,
>>> Julian
>>>
>>>
>>
> 
> Thanks,

