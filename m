Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797937746;
	b=3KravV9xU2fAXIqe+5JSECNuAmX4qve+g7Qse6kk1DprA1cKbo/dEdzXTzgrwRVzp1It
	 2Yis9RmpJlZY4X2eRa9G5bHMICz87AP0EZlvNTJo4ET9YmPiVt1fGDioc2att1BCJvBdf
	 TTGHL2YNgp7VM8jUyd4UmLRfL9AiLFs27T/cin+ALoa5vTutWS5OZ3vZvlMaQrmA3gSER
	 MYv9u6Lwy7+MJtQsQA482NDy76coX73GQZWxImJ0HsutPRxfIMYaykEU+A2FTbPz5ijjG
	 6tKvLq8lSxoB0k+mX+wd7RCVLfaUDSQrgKFECz9n9rjaOF/vgP0Iu9D16Yp1LwEkHzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937746;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=x3DzaSckw0oubzVqvCXHlB/wIADd2NLaCm1DZiP2WM0=;
	b=r4moSRRp0BXwKlfo9QEC3DgEJ2OxZCMX2nU6aKvAjFB610wBYnImMTtdSoa6iiVrx87h
	 StTikxNC9AM/PH2J83buEfhHTqz4BoTI/MrWJh+8NZBsR4gzLGFdJzEUNuljNT+ZJxDwT
	 mPsr8xuYzU+YdaBEWXAyepwl0cJhQZwGk6xrgVkJDRTUHB3eoe7HTXRtHJtp5I6KP5FnJ
	 B4Usmyy2UNqb1rqmLJeMAzzfN0EiYT5YvjgqgTgG/qJdg4B6xhLUgU5upyP23KT9evjYM
	 s3oeQvmR5g/U59pHeOWUqdp8DGbkEzcFBlx2GJgXaTFTn6t6opw4SRmEPxNw24cD98w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=qCiw2HxI;
	arc=none smtp.remote-ip=115.124.30.124
Received: from out30-124.freemail.mail.aliyun.com (out30-124.freemail.mail.aliyun.com [115.124.30.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5115606A338;
	Tue, 22 Dec 2026 11:09:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5115606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=qCiw2HxI
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797937736; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=x3DzaSckw0oubzVqvCXHlB/wIADd2NLaCm1DZiP2WM0=;
	b=qCiw2HxINa5ANxv6NbprPTNudawLbRBH6XayPmcHuhrSNex03bN4kwx7QN/5EZYR/nCYVvjUrcO2Ysc7ZFLhDb2HxvKMDncIvuNw5CeNNTXxRVXZaS3j0XDOuKMaErl59MPcyIQpFR0MHZHybr1MjytVAoTLwPx7xNubKP+OD2A=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R121e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065140142;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=11;SR=0;TI=SMTPD_---0XI4rWBV_1797937734;
Received: from 30.221.151.54(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XI4rWBV_1797937734 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 19:08:55 +0800
Message-ID: <7474c47e-1eb9-4d02-a7eb-d128e97eb349@linux.alibaba.com>
Date: Tue, 22 Dec 2026 19:08:54 +0800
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
Subject: Re: [PATCH v2] jbd2: fix NULL superblock deref and lost error on
 journal load failure
To: Jan Kara <jack@suse.cz>
Cc: Theodore Ts'o <tytso@mit.edu>, Andrew Morton <akpm@linux-foundation.org>,
 Heming Zhao <heming.zhao@suse.com>, Mark Fasheh <mark@fasheh.com>,
 Joel Becker <jlbec@evilplan.org>, linux-ext4@vger.kernel.org,
 ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
 Kun Hu <huk23@m.fudan.edu.cn>, stable@vger.kernel.org
References: <20261219072958.1277992-1-joseph.qi@linux.alibaba.com>
 <ur7g5iyb7t4xncncyid4j75mikxfg5n5grb6datds5rg2fjqbd@esgioknac2bb>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <ur7g5iyb7t4xncncyid4j75mikxfg5n5grb6datds5rg2fjqbd@esgioknac2bb>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/21/26 10:26 PM, Jan Kara wrote:
> On Sat 19-12-26 15:29:58, Joseph Qi wrote:
>> journal_fail_superblock() clears journal->j_sb_buffer when the journal
>> superblock cannot be validated or reset, so that jbd2_journal_destroy()
>> will not write back a bogus superblock.  Two problems remain on that
>> path.
>>
>> First, jbd2_journal_destroy() calls jbd2_journal_abort() when
>> jbd2_check_fs_dev_write_error() reports a writeback error, before it
>> checks j_sb_buffer.  jbd2_journal_abort() -> jbd2_journal_update_sb_errno()
>> dereferences j_sb_buffer unconditionally, so a NULL j_sb_buffer crashes:
>>
>>   BUG: KASAN: null-ptr-deref in jbd2_journal_update_sb_errno
>>   Write of size 8 at addr 0000000000000000
>>   jbd2_journal_update_sb_errno (fs/jbd2/journal.c:2056)
>>   jbd2_journal_abort (fs/jbd2/journal.c:2628)
>>   jbd2_journal_destroy (fs/jbd2/journal.c:2179)
>>   ocfs2_journal_shutdown (fs/ocfs2/journal.c:1126)
>>   ocfs2_mount_volume (fs/ocfs2/super.c:1817)
>>
>> This is reachable when mounting a corrupted ocfs2 image:
>> ocfs2_journal_init() marks the journal loaded, then jbd2_journal_load()
>> -> journal_reset() fails with "Journal too short" and NULLs j_sb_buffer;
>> the mount error path destroys the journal and aborts it on a recorded
>> fs-dev writeback error.  Gating that abort on the fs-dev errseq, rather
>> than the checkpoint IO error flag, is what lets it fire on mount failure.
>>
>> Second, that writeback error is passed to jbd2_journal_abort() but not
>> to the return value, and the only other place setting err (-EIO) is
>> inside the if (journal->j_sb_buffer) block.  With j_sb_buffer NULL,
>> jbd2_journal_destroy() returns 0 even though it aborted the journal.
>> ocfs2_journal_shutdown() then treats the destroy as successful and calls
>> ocfs2_journal_toggle_dirty(osb, 0, 0), clearing the dirty flag so the
>> next mount skips recovery that should have run.
>>
>> Return early from jbd2_journal_update_sb_errno() when j_sb_buffer is
>> NULL (there is no superblock buffer to update; this also covers the
>> ext4 caller), and propagate the writeback error to
>> jbd2_journal_destroy()'s return value so the caller does not mark the
>> journal clean after a failed writeback.
>>
>> Reported-by: Kun Hu <huk23@m.fudan.edu.cn>
>> Link: https://lore.kernel.org/ocfs2-devel/0FA09DCE-DC1E-4E56-A460-4E540C82A3AE@m.fudan.edu.cn/
>> Fixes: 62ec1707cb07 ("jbd2: replace journal state flag by checking errseq")
>> Cc: <stable@vger.kernel.org>
>> Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
> 
> Yeah, even better. Still feel free to add:
> 
> Reviewed-by: Jan Kara <jack@suse.cz>
> 
> but my comment regarding BH_Verified still holds :)
> 
Thanks for your proposal.

Yes, it is better for mainline, and jbd2_journal_update_sb_errno,
jbd2_journal_update_sb_log_tail and jbd2_mark_journal_empty are all
protected in a centralized guard.

I'll draft a patch based on your proposal once this is picked.

Thanks,
Joseph
