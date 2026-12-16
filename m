Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407940;
	b=rceNDLT6G0fv8z3T41I5Eq9Za8na+v9ZAi3Lm+wdVLd1chZpWBXeMDIFieXr5gOOqC7p
	 jxXc8ZeYYO92MQmNPKEbaWt0Sb3u1qYUYDYi9irw6vnja1kaGCxZxGOC2JC6bsVC3ERow
	 Iwg9/AiWjQANI46f48ZmuMypDXzSETz3hrY9+askE0wCFczCF81sOGkwDKk4tcQUOQ8PY
	 J7IcD9wWll9Mot7Vvwp/tWGRhz7qa7sTio4+Fy8dTc07K0VC90OYpbUx8reAJRqu6ONtQ
	 X+kgrCFNii6IS1578FtEMMSXSenKq8bGHakuDDOABqjHAMw8jIdGMO2F5kRPUKUg2ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407940;
	h=DMARC-Filter:DKIM-Signature:Subject:Date:Message-Id:Mime-Version:
	 References:Content-Transfer-Encoding:Content-Type:To:Content-Language:
	 X-Original-From:Cc:From:User-Agent:X-Lms-Return-Path:In-Reply-To;
	bh=GHXHFF//K93B4QfGwzQiQg2nOlrfK1ZTAVUuSB64c+g=;
	b=HhbBTq8nqnwFTZUtkHFKBLcARd3nfkpFt15ZtYpWIOn4v/8uK3cYg33oskpitYP5Whbv
	 MgO1FHcjyifJKiph30mRddI8UXF+Y9f1xV0mToB93+eIotlXej/vrM/vyS+T4WlfTrogr
	 WXHkTlOY1L5b3LtK/H6y3tTo/hTNwuGY4l2R7mxTr/FM8Lw8tnrJPwZW0yf4oTDkDU+ZH
	 7dCdvD1aviBYC/1o7N0LUpyVH/WksNCh2DYVv3F1cvQ1wGsw35GFHYOSGqaYCzrEgOJza
	 5z8MIi075ClcMVh4PLe2ZnjD5raEHSgYbNIU7ZYorWbDuX53nrp5S2t66pAgXI4lpew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=P6fVU3G2;
	arc=none smtp.remote-ip=209.127.230.112
Received: from va-1-112.ptr.blmpb.com (va-1-112.ptr.blmpb.com [209.127.230.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9E45606A31D
	for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 07:58:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9E45606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=P6fVU3G2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797407934; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=GHXHFF//K93B4QfGwzQiQg2nOlrfK1ZTAVUuSB64c+g=;
 b=P6fVU3G2Q0YjSla1WJ8UuN98591SijrRuTwoFNbyWanL4on2vntIwmm9F1HDyDxBhmtTLr
 idKzqrigJq+gMJf1sV4tcRzLT+c2BCHjxI9G94o60R6rS2rqfxJNnS9kiDJrOYqR1ZQA2K
 JPBVaKiyum7NZqlyIHvQJJLKl5mbKDhXjfmpwvH794UxN6+TYVqEyJ6CGM3hmuhZJET5VT
 quCV/lk1lVhc1vftAxvJnMvQTbzP1U5hiV9KIa57saSu+w4UjJXaK/EbWQ35WFxa1xIL3R
 JDGPtdy8YtpNzwMaJOh+viFGvetkEMkUI4zzdykc2XokBopWt8KfimgXS6WEMA==
Subject: Re: [PATCH 0/2] ext4: avoid synchronous writeback wait in ext4_nonda_switch()
Date: Wed, 16 Dec 2026 15:58:39 +0800
Message-Id: <3326e364-547d-4992-bd2d-8c6341995420@bytedance.com>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207141250.120253-1-diangangli@gmail.com> <7vhdc53wisqb4bqivjkrns4vklbzgy2xcdisemcx3xcf7ax6kq@hq7vscgczdnz>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=UTF-8
To: "Jan Kara" <jack@suse.cz>, "Diangang Li" <diangangli@gmail.com>
Content-Language: en-US
X-Original-From: Diangang Li <lidiangang@bytedance.com>
Cc: <viro@zeniv.linux.org.uk>, <brauner@kernel.org>, <tytso@mit.edu>, 
	<linux-fsdevel@vger.kernel.org>, <linux-ext4@vger.kernel.org>
From: "Diangang Li" <lidiangang@bytedance.com>
User-Agent: Mozilla Thunderbird
X-Lms-Return-Path: <lba+26b2244bc+c6a3c9+vger.kernel.org+lidiangang@bytedance.com>
In-Reply-To: <7vhdc53wisqb4bqivjkrns4vklbzgy2xcdisemcx3xcf7ax6kq@hq7vscgczdnz>

On 2026/12/15 23:39, Jan Kara wrote:
> On Mon 07-12-26 22:12:48, Diangang Li wrote:
>> From: Diangang Li <lidiangang@bytedance.com>
>>
>> On nearly full ext4 filesystems, ext4_nonda_switch() calls
>> try_to_writeback_inodes_sb(), which waits synchronously on a
>> tagged_writepages=1 (LONG_MAX chunk) writeback work item while callers
>> hold inode->i_rwsem or mmap_lock.  With a large dirty file on a nearly
>> full disk, writers can stall for minutes and block unlink() trying to
>> free space.
>>
>> This series exports wakeup_flusher_threads_bdi() and switches
>> ext4_nonda_switch() to use it for async writeback instead.
> 
> No, this is going to result in hitting ENOSPC too early in quite some
> cases. In particular there's no guarantee any writeback will happen with
> wakeup_flusher_threads_bdi() - that depends solely on dirty limits etc.,
> not on amount of free space vs dirty data on the fs.

Hi Jan,

Thanks for your review.

wakeup_flusher_threads_bdi() actually goes through wb_start_writeback()
and sets WB_start_all rather than starting background writeback. In
wb_check_start_all(), the work item has for_background = 0 and
for_kupdate = 0, so wb_writeback() does not check wb_over_bg_thresh()
and flushes dirty pages regardless of dirty limits.

Commit c8afb44682fc ("ext4: flush delalloc blocks when space is low")
also originally intended an async kick when writeback_inodes_sb() was
still async, before commit 3c4d716538f3 ("writeback: queue work on
stack in writeback_inodes_sb") made it wait on stack. And since commit
71d4f7d03214 ("ext4: remove metadata reservation checks"), delalloc
reserves data clusters 1:1 while metadata uses s_resv_clusters, so
flushing delalloc moves clusters from dirty to allocated without
freeing extra data space.

Without synchronous throttling, the main difference I see is that a
fast writer outrunning the flusher hits 2 * free_clusters < 3 *
dirty_clusters earlier (e.g. at 2/3 full) and falls back to
non-delalloc sooner, where fragmented writes lose delalloc coalescing
and allocate extra extent blocks from non-reserved space. Is that the
early -ENOSPC case you had in mind, or is there another scenario?

> 
> But I agree that try_to_writeback_inodes_sb() could be stalling one process
> for too long, in particular if there's some cgroup IO throttling involved.
> Maybe we could just do a variant of try_to_writeback_inodes_sb() that
> submits only some amount (say 64M) of data so that the submission time is
> reasonably limited. Would that fix your issue?
> 

On nearly full ext4 disks in production (2 TiB-RAM hosts where 24-174
GiB dirty on a full disk is still below dirty_background_ratio, and
near-full writeback drops to ~30-50 MB/s), we hit two stalls:

1) A writer holding inode->i_rwsem stalls for 5-54 minutes in
wb_wait_for_completion(), blocking unlink() trying to free space.

2) An unrelated small writer (e.g. an agent writing a few hundred
bytes) gets tied via bdi_split_work_to_wbs() to another cgroup's idle
dirty wb and sleeps in D state for >300s.

A 64M variant of try_to_writeback_inodes_sb() would bound a single folio 
wait to ~2s and help with small writes, but two issues remain in our
production case:

1) On the default buffer_head path, generic_perform_write() calls
ext4_da_write_begin() -> ext4_nonda_switch() for every folio while
holding inode->i_rwsem. Below dirty_background_ratio, 
WB_writeback_running clears right after each 64M (~2s) chunk, so a large 
write spanning many folios still waits ~2s per folio back-to-back under 
inode->i_rwsem and blocks unlink() for tens of seconds to minutes.

2) With rq_qos cgroup throttling (blk-iocost / blk-iolatency), if a
heavily throttled wb is the only dirty wb on the bdi,
bdi_split_work_to_wbs() still assigns the full 64M to it and stalls an
unrelated writer under i_rwsem/mmap_lock while the flusher sleeps in
rq_qos_throttle().

wakeup_flusher_threads_bdi() avoids both stalls completely while still 
starting writeback via WB_start_all regardless of dirty limits. Given 
that WB_start_all does not depend on dirty limits, does keeping 
wakeup_flusher_threads_bdi() make sense to you?

Best Regards,
Diangang

> 								Honza
> 
>> Tested with CONFIG_EXT4_FS=m build, ext4 KUnit (562/562 passed,
>> including ext4_nonda_switch_test), xfstests ENOSPC/delalloc cases
>> (generic/015, 083, 102, 127, 224, 231, 273, 274, 275, 324 and ext4/033
>> on 4k ext4; ENOSPC/delalloc subset on bigalloc), and a 20 GiB 40 MB/s
>> QEMU reproducer:
>>
>>    unpatched: writer hung >92s at 50% full (6737 MiB dirty) in
>>               ext4_nonda_switch() -> wb_wait_for_completion();
>>               small write in another cgroup and unlink() both timed out
>>               (>45s).
>>    patched:   writer filled to 99.92% (18666 MiB dirty) and hit ENOSPC
>>               in 12.1s; small write in another cgroup returned ENOSPC in
>>               0.1 ms; unlink() finished in 25.4s; no hung tasks.
>>
>> Diangang Li (2):
>>    writeback: export wakeup_flusher_threads_bdi()
>>    ext4: use wakeup_flusher_threads_bdi() in ext4_nonda_switch()
>>
>>   fs/ext4/inode.c   | 2 +-
>>   fs/fs-writeback.c | 1 +
>>   2 files changed, 2 insertions(+), 1 deletion(-)
>>
>> -- 
>> 2.39.5
>>
>>
