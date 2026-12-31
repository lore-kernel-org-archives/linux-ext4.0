Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798684114;
	b=dNwl05REwbAIDlAABOgPEcTQ688V4EoAwDj8ZyC3tEScrWmZGZykgsbnmzU220sUgDa6
	 GRsp+1LrfWWPrEAnmXNMr4XCq72ZzAQhys9pM7C6sJngaZUfp/Xpi5WpQlww6GoFnIPiA
	 ztj19RuR4GDz6iFVy8I4OF63cFmwA/yTanVahfmPRBQWox3QR/HEgArPkpZCTB8RqGZ8m
	 W2V4p9HYvauc16D5GVpgAZYQMyrMI1qebfvRslkJqidVccu+C7ndoFwZj7u8UOarvmOHo
	 kSYQv8Kump/lRDOK5cQjeameQCqIw0v2ud84cVLx455x6t2TDG10ZnigKk93DH6xzjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798684114;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=yYcoV3dAqjlvSjFy0ocMAnnCN5xurEkoZh9DoOQ/gG4=;
	b=hK+cC11od0b6w/VTzXLK9IHcE8KxBMS+6Pwm9YQSj1gHW/MtkXZvt6Sr2ynBppLSYgVd
	 i5itDEvBNgPEUB1cf2jHVOd2Ae8ixWfPIfHgwrBMp11URur2+MGVTFvegNxe0RvZEKzFR
	 DZujIcH5IbTwxfAqMC0ZucPM7HUfDmLk3Z5OgF2sbLuPxo1EJXjdgqfqaDHQ/wJT7SwVm
	 28OweGb4BfJg0ToBVHQRst+GUewJn1Zd8UKnbxATJ10eGbTfzYy2L14Jq1eoaegt4Ejam
	 /TrA6T8VHygrGojt+pbYhwcJBAEhAEA7sjsnIst7b9db7kWf25dlnzkNCeSjw3iSCjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=pN+Xk+yW;
	arc=none smtp.remote-ip=115.124.30.131
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC644606A31F
	for <linux-ext4@vger.kernel.org>; Thu, 31 Dec 2026 02:28:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC644606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=pN+Xk+yW
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798684108; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=yYcoV3dAqjlvSjFy0ocMAnnCN5xurEkoZh9DoOQ/gG4=;
	b=pN+Xk+yWMjJvxq2X5kwC82tupEtIoqsXRKm/M0rJAfBjVyFzhQE6Vb57QJA8DEVp217IHSkgFIKmh8+hy5oYZH6hXSvvjxXeD18MbP24mTWKBYVkZJX12shQex5/kqseqrwZ3fqtiNZZXSN0PPJGFa59zzvSvvoat2knbDhn6fU=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R151e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038246;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=9;SR=0;TI=SMTPD_---0XJ6jw86_1798684107;
Received: from 30.180.33.101(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XJ6jw86_1798684107 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 31 Dec 2026 10:28:28 +0800
Message-ID: <cf33ae12-162b-4ed4-a38d-c71ea7ea2924@linux.alibaba.com>
Date: Thu, 31 Dec 2026 10:28:26 +0800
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
Subject: Re: [PATCH] jbd2: use BH_Verified instead of NULL j_sb_buffer for
 superblock validity
To: sashiko-reviews@lists.linux.dev, Jan Kara <jack@suse.cz>
Cc: linux-ext4@vger.kernel.org, ocfs2-devel@lists.linux.dev, tytso@mit.edu,
 Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Andrew Morton <akpm@linux-foundation.org>, Heming Zhao <heming.zhao@suse.com>
References: <20261231013641.1686263-1-joseph.qi@linux.alibaba.com>
 <sashiko-outbox-293475@kernel.org>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <sashiko-outbox-293475@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/31/26 9:46 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] jbd2: BH_Verified on superblock aliases ext4 metadata causing
>   OOB read
> - [Low] jbd2: unconditional -EIO overwrite of writeback err in
>   jbd2_journal_destroy()
> - [Low] jbd2: inaccurate commit message rationale for superblock writer
>   guards
> --
> 
> commit 3d13539b196a515bcf4160a96c4c7e056068ce07
> Author: Joseph Qi <joseph.qi@linux.alibaba.com>
> 
> jbd2: use BH_Verified instead of NULL j_sb_buffer for superblock validity
> 
> This commit replaces the NULL j_sb_buffer sentinel with the BH_Verified
> buffer bit to track whether the journal superblock passed validation,
> guarding superblock writes and teardown with buffer_verified().
> 
>> The other two writers only run on a loaded journal, and
>> jbd2_journal_destroy() already checks the bit before calling
>> jbd2_mark_journal_empty(), so they need no extra guard.
> 
> [Severity: Low]
> Is this rationale accurate for jbd2_mark_journal_empty() and
> jbd2_journal_update_sb_log_tail()?
> 
> jbd2_journal_wipe() calls jbd2_mark_journal_empty() while asserting
> !(journal->j_flags & JBD2_LOADED), and journal_reset() calls
> jbd2_journal_update_sb_log_tail() during jbd2_journal_load() before
> JBD2_LOADED is set.  They remain safe because jbd2_journal_wipe() runs
> before journal_reset() can fail and journal_reset() returns -EINVAL
> before updating the log tail, not because they only run on a loaded
> journal.
> 
>> diff --git a/fs/jbd2/journal.c b/fs/jbd2/journal.c
>> index 1351d6d012cc5..7833c62aadfad 100644
>> --- a/fs/jbd2/journal.c
>> +++ b/fs/jbd2/journal.c
> 
> [ ... ]
> 
>> @@ -1492,6 +1491,7 @@ static int journal_load_superblock(journal_t *journal)
>>  		journal_fail_superblock(journal);
>>  		return err;
>>  	}
>> +	set_buffer_verified(bh);
>>  
>>  	journal->j_tail_sequence = be32_to_cpu(sb->s_sequence);
>>  	journal->j_tail = be32_to_cpu(sb->s_start);
> 
> [Severity: High]
> Can setting BH_Verified on the journal superblock buffer bypass ext4
> metadata verification and cause an out-of-bounds read?
> 
> For an internal ext4 journal, jbd2_journal_init_inode() shares
> sb->s_bdev's buffer cache with ext4, where BH_Verified is already used as
> an untyped flag indicating a block passed ext4 metadata checks (in
> __read_extent_tree_block(), ext4_validate_block_bitmap(),
> __ext4_read_dirblock(), and ext4_xattr_check_block()).
> 
> On a corrupted image whose journal inode extent tree has a second index
> entry pointing to the journal superblock physical block,
> ext4_setup_system_zone() -> ext4_protect_reserved_inode() maps that block
> via __read_extent_tree_block(), sees buffer_verified(bh) set, and skips
> __ext4_ext_check().  ext4_ext_binsearch() then interprets bytes 2..3 of
> JBD2_MAGIC_NUMBER (0xc03b3998) as eh_entries = 0x9839 (38,969) and reads
> ~228 KB past the 4 KB buffer.
> 
> Conversely, ext4 paths calling clear_buffer_verified() on an aliased
> buffer will cause subsequent jbd2_write_superblock() calls to fail with
> -EIO.  Tracking superblock validity in a journal->j_flags bit instead of
> BH_Verified would avoid cross-layer aliasing.
> 

This looks real, and seems we can't reuse BH_Verified here.
Or we can introduce a new jbd2 flag, e.g. JBD2_SB_VERIFIED(0x040) to do
this job.
Hi Jan, what's your opinion?

Thanks,
Joseph

> [ ... ]
> 
>> @@ -2186,7 +2193,8 @@ int jbd2_journal_destroy(journal_t *journal)
>>  	}
>>  
>>  	if (journal->j_sb_buffer) {
>> -		if (!is_journal_aborted(journal)) {
>> +		if (!is_journal_aborted(journal) &&
>> +		    buffer_verified(journal->j_sb_buffer)) {
>>  			mutex_lock_io(&journal->j_checkpoint_mutex);
>>  
>>  			write_lock(&journal->j_state_lock);
> 
> [Severity: Low]
> Does keeping journal->j_sb_buffer non-NULL make the else branch
> unconditionally overwrite err with -EIO?
> 
> Since journal_fail_superblock() no longer clears journal->j_sb_buffer,
> journal->j_sb_buffer is always non-NULL here.  When
> jbd2_check_fs_dev_write_error() returns a non-zero error right above this
> block, it calls jbd2_journal_abort() and sets err = ret, so the else
> branch always runs and overwrites err (such as -ENOSPC or -EROFS) with
> -EIO, making err = ret dead code.
> 
> Also, after a journal_reset() failure with no writeback error,
> jbd2_journal_destroy() now returns -EIO instead of 0, which is not
> mentioned in the commit message.  Guarding the assignment with
> "if (!err) err = -EIO;" would preserve the original writeback or
> checkpoint error.
> 

