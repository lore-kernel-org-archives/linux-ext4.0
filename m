Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797688453;
	b=c2i2MbWywWOuLj56ZtItSHw7+XxWvqrYM4ZwqJt1k0v3YyR62k/tXrEjOYmqSohnFME6
	 RRrQWq7S6+CiSm3h/3opLZY2ZM+EMKo/Xbll2jfYSHmxa3JBWw/SKcJVN+f2WPbjrBIkF
	 MXntkcLBXGqd6q1vrCuAyokUoBtztU33R/R64dqYdb06VRG4H7inRdA/j4OEMnGP6Xpno
	 9FHJWpxyRYcqKwsOdj46DjUFHt0+/gbxCmnZXB3no7+nChO3oZYN8XEFo2bIX2OT6fPqz
	 W1uPKnQUUM/T2EsbdPmMDUhno6T1fka/hYXSShi6SG/uXccaRFL+ldgtA0aqt1btXOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797688453;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=JbdJjlw9KqZTQm0QhUO/OExMt6D14f2kvdqr8arX3og=;
	b=dTUUBVwUoJnvBGl1xEYoPTXN8G+qjBhNfB/Ob9pZIBGmWyqITyO0KQcTIcFrUoZh0uEV
	 s5sD4KpXRUAgG4j3acL7Br52UKksbk1q+jCbqf3G2xLOMS4iNDJWwp5GajaBROOE+r3Ji
	 jBm6vVGkd4q+6VWPLWnAfmrO0grDXH7k8uYh4tW0v7nrQhxT648igRvmlwPAkM9rOcTSm
	 k8pA1sG/VOxiPVfzSPFjDIQtJDYf9ZmcPUox4unP4x+yteLMiLBf1v63rtSUz8hsdSjDv
	 Af7EIH2Vzf/FSp1/zAXjtiEcduWx/DWazc62PyiaFo9pXoEYMpkH70JR3WbM9JD/6dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=yPadxo43;
	arc=none smtp.remote-ip=115.124.30.131
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CBEF606A32F
	for <linux-ext4@vger.kernel.org>; Sat, 19 Dec 2026 13:54:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CBEF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=yPadxo43
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797688442; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=JbdJjlw9KqZTQm0QhUO/OExMt6D14f2kvdqr8arX3og=;
	b=yPadxo43iPpF5d/UNvNlULxj9QI27qSUTcMFK8c+J+5RkLnIV9flSo0crUfTbCI92y+OZI9hmtu6ZgAUDXc0xfoI/uLQc6aNPTEdkEBbP/xBVKBYa0ukoKM8U4u5xlDik7jSXMTUm1hiSMBBOrDoVVaf1TkwPGy/udaeRc9vZ34=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R771e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XHgqZeZ_1797688441;
Received: from 30.180.33.101(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XHgqZeZ_1797688441 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sat, 19 Dec 2026 21:54:02 +0800
Message-ID: <9823abaf-273b-4901-bfd5-1b94d5e56c81@linux.alibaba.com>
Date: Sat, 19 Dec 2026 21:54:00 +0800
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
To: sashiko-reviews@lists.linux.dev, tytso@mit.edu, Jan Kara <jack@suse.cz>
Cc: linux-ext4@vger.kernel.org, ocfs2-devel@lists.linux.dev,
 Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>
References: <20261219072958.1277992-1-joseph.qi@linux.alibaba.com>
 <sashiko-outbox-279197@kernel.org>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <sashiko-outbox-279197@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/19/26 3:45 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] jbd2: jbd2_journal_destroy() overwrites writeback error ret with
>   -EIO
> --
> 
> commit 15638d3b672fe4f68eb3f2efc5f3dcfca8bfa034
> Author: Joseph Qi <joseph.qi@linux.alibaba.com>
> 
> jbd2: fix NULL superblock deref and lost error on journal load failure
> 
> This commit adds a NULL check for journal->j_sb_buffer in
> jbd2_journal_update_sb_errno() and propagates the fs-dev writeback error
> from jbd2_check_fs_dev_write_error() into jbd2_journal_destroy()'s return
> value.
> 
> Link: https://lore.kernel.org/ocfs2-devel/0FA09DCE-DC1E-4E56-A460-4E540C82A3AE@m.fudan.edu.cn/
> 
>> diff --git a/fs/jbd2/journal.c b/fs/jbd2/journal.c
>> index eb8e944f1f9e6..a8e4623aa00a2 100644
>> --- a/fs/jbd2/journal.c
>> +++ b/fs/jbd2/journal.c
> 
> [ ... ]
> 
>> @@ -2179,8 +2183,10 @@ int jbd2_journal_destroy(journal_t *journal)
>>  	 */
>>  	if (!is_journal_aborted(journal)) {
>>  		int ret = jbd2_check_fs_dev_write_error(journal);
>> -		if (ret)
>> +		if (ret) {
>>  			jbd2_journal_abort(journal, ret);
>> +			err = ret;
>> +		}
>>  	}
>>  
>>  	if (journal->j_sb_buffer) {
> 
> [Severity: Low]
> Does the if (journal->j_sb_buffer) block below overwrite err = ret with -EIO
> whenever j_sb_buffer is non-NULL?
> 
> Because jbd2_journal_abort() sets JBD2_ABORT, is_journal_aborted(journal) is
> true on the next check, so the else branch unconditionally sets err = -EIO.
> 
> On a normal unmount after a non-EIO writeback error such as -ENOSPC,
> jbd2_journal_destroy() loses that errno before returning it to callers like
> ext4_put_super(), which passes -err to ext4_abort().  Guarding the fallback
> with if (!err) err = -EIO preserves ret consistently.
> 

Not sure if this is necessary since I preserve the behavior before.
Please let me know if I should address it in v3.

Thanks,
Joseph
