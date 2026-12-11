Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960443;
	b=pP1yIrLopUtqu1YN+wxzoj13KHSxVYCLzrreWGRDTsFugpl/URG3kfi6mmoUagxVTMeO
	 a0p1+LrGNrAsvsNh7YEXHUKeGM5a1Jba4PSBaabhP+qB3Yt75LrTB6eG7i+t2tVZ49lZP
	 92tJVUXGCYF4Qq5poDfSFLD0cHycfgHc0CaukDl3n2Xd8pMNH9iEWwMRbkrb7e9DhMhXq
	 6XNE/q5fGSx/vptz0/VS8euSBwmr+8QkmhGgt+dEswgZyKU4wDUyVSqGkhqgbIMDVRr5f
	 +9Ch9Pbisq11RpbRB7ebsu7pSja3qbdW7VOL7qbjDBgix0VSlNW+EBJpoY1xmLhaEdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=c9SNBdBkF/7Ern83u6gbGaqQeCT3wkeCEQdFEJ88GyM=;
	b=yOsUVTzmOx/yj3qGiqQ/Ph9E73EiQp9fEOVV/vGbLNo1ttRVagSHEbf1lLgkXPAfo7as
	 XLWvm/8hlR9fZ6t+eOW//SEojRRXRlj0OjIYcPYGpk6cFvsdgKVcrFBKeko1Tk7RFU+uU
	 SSPcZ2o+DlhDU9wQg2b8Ddq/NzgZL8VAIBAbetYfxRpK8WVEMPPOhOKul+NBzeNM6H0s5
	 TdOEO9GTvbphL/ornSKRjxw/gO0rKAf1B2b4kN8dZ9UEfy0cJ5WW4dz7v5qeUEF9WYybf
	 pYEHYlJ8XHqQbynJI0Y522FJIQXah8hUpMvZYG5qM+0GP8yi4S51jGwMzuIXXybzNtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=FfvyS3kM;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45AB0606A31D
	for <linux-ext4@vger.kernel.org>; Fri, 11 Dec 2026 03:40:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45AB0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=FfvyS3kM
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f05bc71e01so2376635ad.0
        for <linux-ext4@vger.kernel.org>; Thu, 10 Dec 2026 19:40:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796960443; x=1797565243; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=c9SNBdBkF/7Ern83u6gbGaqQeCT3wkeCEQdFEJ88GyM=;
        b=FfvyS3kM0A6H0WIBD1aCttbAKdDB59OihvFAKoCIWS7r5KdaniQueo4jchJ8X8zQlT
         iAb2YgajRGyWSKxc6vVZNNjMmEEfxRX13BLbGZ3uPMf4hKAi8IFHYfGFx6oHssC+nl3V
         AT7jDBC3djvN3OcQyoHVbG6LuYcXaJQoBjmRtByH7OW1dYzgqzrCZXjBKpoYpsd3pG1d
         P3c0lV0di4INgYQxXZGR3QV70PganufYzUx7y0es2SNnqNkQtDp4fA99YswqCGeGuNxD
         DhuBk2ewfw2fbYJeNRMUQwdLc784H4Jj6d7LCK822rOb0lLWfCJQW94OcebfbX7uvtsK
         PivQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796960443; x=1797565243;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c9SNBdBkF/7Ern83u6gbGaqQeCT3wkeCEQdFEJ88GyM=;
        b=IdynH2hlN+FLzub9i/MTO2FjJsd2vDNO6B0GiuQ9jtZRA4D6S6HV6rH4RGZOdiqOhh
         kAFebh29ukGhlm/qigbvPD51tlPz8WH5SAcZlMAHa8iwGjrtIH6IUXOnbOCkwv7kc/FG
         Ya3MrJJ026/WdGAU92KxRGsyUMFVP5GLKLSPyKVtmmW1gwjF4QqWKe85KUtlhlkBDwQ+
         HuO1TqMmJLsuBIPtoMYaTi5jTnDHcR40EHz+STDW5kQgawpa9qtFSmOvh9fFi1GTHrid
         O7mP3NWsLd/udIoOunytwYYq55FD51pBM1ARUAoDHY7n8vB9zjxq6TRjc8zG95lwL1rh
         TSVg==
X-Gm-Message-State: AB4q+uFH7RLDt2YmKZIRoM/8o3O9wjbjAtwICAxbJpHMU6dbP2BXqZoX
	SyKCDf9nQ2VI9BXVUka3p2/lKytMjqO7fh49lfEci8gGaUHUo0uZy526TpJp8j92VJw=
X-Gm-Gg: AZFdTZfAC6mrNj2SiDgpkG22ctSc//+SSysCpYcpgGoy5W/dpAsD44VP2qSn2DqoUVA
	gB+uSKxQZ5lL3YETej875Wzpa7ZapznHWwUZ+odfzMPEhNFQqD7nXO+ooGSFAig0yG0drGj6FSR
	X9LelaEuY9pt96pZNLNeTjjDvaFK5MlQxlSl8r288xfLnE1txl5hArX+5dUsR0ExROtdUJtH8/J
	yE/H7cWLzByeQqiM949tNRoF2REDLr8d3XaTJVSskvUp+DOi8ev2ufwWmZFLM1pd6HhJ/9b4446
	xUaAyErWP4Av8cBgXdZrs9jp4MrD5MKjHQSgmfZ4BbtqV3B45fwZWujiixNRCSNTOziv9Cl9X+8
	hdhQCapYZWBhM+bjldb1SRc7i+DejmR6680tnbEZBOloEPiWeLZ/Y0tQ3NUr8beVsu1fvb7JUQX
	0PVxzOFGUC0pQvTK4PQBrwfjr/6AmC5CG1KPiO88Pzu0jbEFQ9y+ohw/tE1+Ot8+1kUONMzCrmi
	97QidW0+eUCmpdvmBC0X+MUKBbfr+tr2dVaCI7fvkfByJWR/Hbslrb2gja80/Uj6BXVPeZajxdZ
	6LMn9LfywkJPy48qavII/czYRur8TjsTC7xsD8o8v7lbniREA/3Hw0JP3UdRgWeS6qpd2uGCAA=
	=
X-Received: by 2002:a17:903:22d1:b0:2db:733c:fd1f with SMTP id d9443c01a7336-2f47b586b2fmr14696525ad.8.1796960442427;
        Thu, 10 Dec 2026 19:40:42 -0800 (PST)
Received: from [100.81.10.186] ([61.213.176.59])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990c6csm5838995ad.32.2026.12.10.19.40.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 19:40:42 -0800 (PST)
Message-ID: <5eb52846-5a3a-495e-9080-299db585e74b@bytedance.com>
Date: Fri, 11 Dec 2026 11:40:38 +0800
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
To: Zhang Yi <yi.zhang@huaweicloud.com>
Cc: linux-ext4@vger.kernel.org, Theodore Ts'o <tytso@mit.edu>,
 Andreas Dilger <adilger.kernel@dilger.ca>, Jan Kara <jack@suse.cz>,
 Baokun Li <libaokun@linux.alibaba.com>, linux-fsdevel@vger.kernel.org
References: <20261210121541.1588704-1-sunjunchao@bytedance.com>
 <6a2ec228-4da0-4f46-aec9-b1205753e5d5@huaweicloud.com>
From: Julian Sun <sunjunchao@bytedance.com>
In-Reply-To: <6a2ec228-4da0-4f46-aec9-b1205753e5d5@huaweicloud.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/11/26 11:28 AM, Zhang Yi wrote:
> On 12/10/2026 8:15 PM, Julian Sun wrote:
>> Hi all,
>>
>> We recently ran into an issue in production where ext4 still allowed new
>> dirty pages to be created after turning read-only on error, which has
>> already been fixed upstream by Baokun Li's series [1].
>>
>> That led me to wonder about a related question: what should happen to
>> *pre-existing* dirty folios that are already in the page cache when ext4
>> enters an emergency state (EXT4_FLAGS_SHUTDOWN or EXT4_FLAGS_EMERGENCY_RO)?
>>
> 
> Hi Julian,
> 
> IIRC, this topic was discussed before, ext4 does this intentionally,
> because we wants users to be able to recover as much data as possible
> when the filesystem goes into emergency state. That is, users can read
> and back up data from the dirty pagecache, reducing the possibility of
> data loss. Then there was a hope to have an independent switch to let
> users choose to give up this part of the data, but it seems this has
> never been implemented. Maybe Ted and Jan can provide more details and
> thoughts. :)

Hi Yi,

Thanks for the explanation. That makes sense: if we cleared PG_dirty
and only kept PG_uptodate (as XFS/iomap currently does), kswapd could
reclaim those clean folios under mild memory pressure and subsequent
reads would silently fall back to stale on-disk data (or zeroes for
punched delalloc). Keeping them pinned under EXT4_FLAGS_EMERGENCY_RO
unless explicitly opted out is reasonable.

However, what about EXT4_FLAGS_SHUTDOWN? Once the filesystem enters
shutdown (e.g. via EXT4_IOC_SHUTDOWN or surprise device removal),
ext4_file_open(), ext4_file_read_iter(), ext4_file_splice_read(), and
ext4_file_mmap_prepare() all return -EIO directly, so users can no
longer read and back up those dirty folios anyway.

In that case, would it make sense to distinguish the two states
(similar to how F2FS drops dirty pages on shutdown but keeps them under
errors=remount-ro): clear dirty folios on EXT4_FLAGS_SHUTDOWN, while
keeping them pinned on EXT4_FLAGS_EMERGENCY_RO (unless an explicit
switch is added)?

Looking forward to Ted's and Jan's thoughts as well.

> 
> Regards,
> Yi.
> 
>> Currently, both ext4_writepages() and ext4_iomap_writepages() return
>> -EIO/-EROFS immediately when ext4_emergency_state(sb) is set, without
>> clearing PG_dirty. As a result, pre-existing dirty folios cannot be
>> reclaimed and remain pinned in memory until all open file descriptors
>> are closed and the inodes are evicted. I reproduced this locally after
>> forced shutdown / emergency RO: large amounts of pre-existing dirty
>> pages stay pinned across background writeback and sync, and can trigger
>> memcg or system OOM under memory pressure.
>>
>> Looking at how other filesystems handle this, XFS (iomap), F2FS,
>> NILFS2, and Btrfs all clear dirty state rather than leaving dirty
>> folios pinned indefinitely:
>>
>> - XFS / iomap: xfs_vm_writepages() does not short-circuit at entry. It
>>   calls iomap_writepages() -> writeback_iter(), which clears PG_dirty
>>   before mapping; xfs_map_blocks() then returns -EIO on
>>   xfs_is_shutdown(), and iomap clears per-block dirty bits and calls
>>   mapping_set_error() while keeping PG_uptodate intact (see commits
>>   e9c3a8e820ed "iomap: don't invalidate folios after writeback errors"
>>   and 7ea1d9b4a840 "iomap: clear the per-folio dirty bits on all
>>   writeback failures").
>>
>> - F2FS: commit db198ae0f823 ("f2fs: drop page cache after fs shutdown")
>>   clears dirty data pages on f2fs_cp_error() to "mitigate memory
>>   pressure of whole system, in order to keep other modules working
>>   properly", while deliberately keeping dirty data pages in
>>   errors=remount-ro mode (commit b62e71be2110).
>>
>> - NILFS2: commit 8c26c4e2694a clears all dirty pages in the mapping at
>>   nilfs_writepages() entry when sb_rdonly(), originally because leaving
>>   dirty pages in RO mode led to the flusher spinning indefinitely
>>   ("flush kernel thread occupies 50% - 99% of CPU time; system can't be
>>   shutdowned without manual power switch off").
>>
>> - Btrfs: commit 9b2839451dfc ("btrfs: introduce a new shutdown state")
>>   deliberately checks btrfs_is_shutdown() inside cow_file_range(),
>>   run_delalloc_nocow(), and compress_file_range() rather than returning
>>   early at btrfs_writepages(), "so that dirty ranges will still be
>>   properly cleaned without being submitted". For metadata,
>>   write_one_eb() likewise clears dirty state and fails the bio
>>   immediately when BTRFS_FS_ERROR() is set (commit 2618849f31e7).
>>
>> By contrast, ext4 (similar to exfat and ntfs3) returns early at
>> writepages() entry and leaves dirty folios pinned. Notably, on ext4's
>> iomap writeback path, the early return in ext4_iomap_writepages() also
>> bypasses iomap's standard writeback-failure cleanup.
>>
>> Before writing a formal patch series, I'd like to get your thoughts on
>> two questions:
>>
>> 1. Policy:
>>    Should ext4 clear PG_dirty (while preserving PG_uptodate and
>>    recording the error via mapping_set_error()) for pre-existing dirty
>>    folios in emergency state so they become reclaimable?
>>
>>    And should EXT4_FLAGS_EMERGENCY_RO be treated the same as
>>    EXT4_FLAGS_SHUTDOWN, or kept distinct like F2FS? Since
>>    EXT4_FLAGS_EMERGENCY_RO is irreversible until unmount, pre-existing
>>    dirty pages can never be written back anyway; keeping PG_uptodate
>>    still lets users read/salvage cached data as long as memory is not
>>    under pressure.
>>
>> 2. Mechanism (legacy ext4_writepages() vs. ext4_iomap_writepages()):
>>
>>    a) On the iomap path, ext4_iomap_map_writeback_range() already checks
>>       ext4_emergency_state(sb), and ext4_iomap_writeback_range() calls
>>       ext4_iomap_discard_folio() on error (punching delalloc and
>>       clearing DISKSIZE_GROW_PENDING). So simply letting
>>       ext4_iomap_writepages() enter iomap_writepages() when the mapping
>>       still has dirty folios reuses iomap's standard error path:
>>
>>         ret = ext4_emergency_state(sb);
>>         if (unlikely(ret)) {
>>                 if (!mapping->nrpages ||
>>                     !mapping_tagged(mapping, PAGECACHE_TAG_DIRTY))
>>                         return ret;
>>         } else {
>>                 ext4_iomap_wb_submit_zeroed_eof(inode, wbc);
>>         }
>>         /* ... proceed to iomap_writepages(&wpc) ... */
>>
>>       One caveat with writeback_iter() here is that while WB_SYNC_ALL
>>       clears all tagged folios in one pass, WB_SYNC_NONE breaks on the
>>       first error and only clears one folio per writepages() call
>>       (which XFS also hits when folios are small or below bg_thresh).
>>
>>    b) On the legacy ext4_writepages() path, we cannot easily fall
>>       through into journal handle / mpage allocation, so we would need
>>       an explicit cleanup helper at entry, roughly:
>>
>>         while (filemap_get_folios_tag(mapping, &index, end, tag, &fbatch)) {
>>                 for_each_folio(folio, &fbatch) {
>>                         folio_lock(folio);
>>                         if (folio->mapping != mapping ||
>>                             !folio_test_dirty(folio)) {
>>                                 folio_unlock(folio);
>>                                 continue;
>>                         }
>>                         if (folio_test_writeback(folio)) {
>>                                 if (wbc->sync_mode == WB_SYNC_NONE) {
>>                                         folio_unlock(folio);
>>                                         continue;
>>                                 }
>>                                 folio_wait_writeback(folio);
>>                         }
>>                         if (!folio_clear_dirty_for_io(folio)) {
>>                                 folio_unlock(folio);
>>                                 continue;
>>                         }
>>                         /*
>>                          * Clear BH_Dirty / BH_Delay on folio buffers
>>                          * and release any delalloc reservations
>>                          * (extent status tree / s_dirtyclusters_counter).
>>                          */
>>                         mapping_set_error(mapping, err);
>>                         wbc->nr_to_write -= folio_nr_pages(folio);
>>                         folio_unlock(folio);
>>                 }
>>                 ...
>>         }
>>
>>       Here, would you prefer bounding the cleanup by wbc->nr_to_write
>>       under WB_SYNC_NONE, clearing the whole mapping in one go (like
>>       nilfs_clear_dirty_pages()), or something else? And should the
>>       legacy and iomap paths behave consistently?
>>
>> (As a side note, while investigating this I noticed that
>> ext4_page_mkwrite() is missing an ext4_emergency_state() check and can
>> still dirty folios through pre-existing writable MAP_SHARED mappings;
>> I will send a small standalone patch for that separately.)
>>
>> [1] https://lore.kernel.org/all/20250122114130.229709-1-libaokun@huaweicloud.com/
>>
>> Thanks,
>> Julian
>>
>>
> 

Thanks,
-- 
Julian Sun <sunjunchao@bytedance.com>
