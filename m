Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798253476;
	b=1WotSFyOfpTs8TA67286MJdq7uIL+fRfBnHkGKDH7wElOPDgj73l/1yNNp8Xb4K+8Xm3
	 BWYGNIk3tRHu2/qyO3+30ckL+4GTHAy2eihxRvHOHmPoWHbX98hMfp6EaOvVpDJeRj7tn
	 RYHNT20veMvKnSDjReX8yj6/vy7zYajyLlYw3/EacuHSGmMkqqNsxdAoJB0iPx0o0KGQd
	 iD2UlCUxBMWznFnlActJZ+KgclOdr8QkViBizv3uZQqMOV/Zp5iCcDoSIZzAERJ8R9KLQ
	 erjigLpNaO37LtU22/ot1bUSlxyHX67o8ML9ZfUM6J+SGRbLg8oI1nWb7HMDOoaNBEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798253476;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=iIo3ld3ydyKM+yh0bsYZxeD56Xvq0cEio7udgc4pG7c=;
	b=hZ7ilP2qwlVVs7lXmovM289mUAP28B55HSy228TKAIx8q8RCJ2VkUmlUUE++emmLxB6C
	 gIXwMAZP21C8sCVZ3HNGw8wIt+3xOh8hmYbtENoq6MeXotmyoIF08JgLEXXQVahJ72eVe
	 jiFJJfNuNMF530sz02UvVuBFv2qIh9sRSyhiLCiTZIbZ4XLhbftQ4AUhQ4ftVUYA1Pnh8
	 H0KRjv9fyArAGAOfDPlqcMeD1JbVRnheT6thLWOHQ/J5cEsfHqfvjtycrD1vePCXNHIWo
	 K9XokzJ2qqBuo6p180vAC8Bv4B/ulJ3a6r9qPxsBgRlt5ou/6Cyf9L6BwQDmcVe0YfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.112
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E36A606A31A;
	Sat, 26 Dec 2026 02:51:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E36A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.198])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jx6XP1DZPz1yFp;
	Sat, 26 Dec 2026 10:50:13 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 011F140574;
	Sat, 26 Dec 2026 10:51:11 +0800 (CST)
Received: from [10.174.179.19] (unknown [10.174.179.19])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgDnzpWcKy9rnc8uCg--.61942S3;
	Sat, 26 Dec 2026 10:51:09 +0800 (CST)
Message-ID: <b8138e92-fe58-49fa-9fd7-db671e56cadb@huaweicloud.com>
Date: Sat, 26 Dec 2026 10:51:07 +0800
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
Subject: Re: [PATCH v3 00/14] ext4: fix endio zeroout corruption by tracking
 to-be-converted unwritten IOs
To: haru@ten.jp, Ojaswin Mujoo <ojaswin@linux.ibm.com>
Cc: Theodore Ts'o <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>,
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Zhang Yi <yi.zhang@huaweicloud.com>,
 "Jose Fernandez (Anthropic)" <jose.fernandez@linux.dev>,
 linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org,
 regressions@lists.linux.dev
References: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
 <20261225213152.13218-1-haru@ten.jp>
Content-Language: en-US
From: Zhang Yi <yi.zhang@huaweicloud.com>
In-Reply-To: <20261225213152.13218-1-haru@ten.jp>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:cCh0CgDnzpWcKy9rnc8uCg--.61942S3
X-Coremail-Antispam: 1UD129KBjvJXoWxKFy7tw4DXw47CrW5Ar1xuFg_yoW7ZrW3pF
	ZIk398Gr4Dtw1UAF97Aa10qr1Fkw4rJFW3AryrWrWUZF98Wwn2grZ2g3yY9FyjkFs3GayY
	vF4j9a4rJa4DCaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9j14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4U
	JVWxJr1l84ACjcxK6I8E87Iv67AKxVWxJr0_GcWl84ACjcxK6I8E87Iv6xkF7I0E14v26r
	xl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj
	6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr
	0_Gr1lF7xvr2IY64vIr41lF7I21c0EjII2zVCS5cI20VAGYxC7M4IIrI8v6xkF7I0E8cxa
	n2IY04v7MxkF7I0En4kS14v26r1q6r43MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4
	AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE
	17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMI
	IF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4l
	IxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvf
	C2KfnxnUUI43ZEXa7VUbGQ6JUUUUU==
X-CM-SenderInfo: d1lo6xhdqjqx5xdzvxpfor3voofrz/

Hi Haru,

Thanks for the report and analysis. Before Ojaswin replies, I'd like to
share my thoughts for your reference.

On 12/26/2026 5:31 AM, haru@ten.jp wrote:
> On Sun, Dec 20, 2026 at 01:50:12PM +0530, Ojaswin Mujoo wrote:
>>   Patch 1: disable zeroout, this can be backported by distros as a quick fix
> 
> Hi Ojaswin,
> 
> Thanks for working on this.  We build our own 7.3 packages and still hit
> the bug on 7.3.11.
> 
> First the backport.  7.3 is a longterm kernel now, projected EOL October
> 2028 [1].  On 18 November you were thinking of patch 1 plus Zhang Yi's
> POC fixes for 7.3.y.  Is that still the plan?  If so, could patch 1 get
> a stable tag in v4?
> 
> If it goes that way, please also include the free count change from
> his second POC [2].  


This POC is still pretty rough and can't be merged directly. I'll need
to split it into patches, clean it up, and run full testing. Also, since
it has context dependencies with Ojaswin's series, I'll send the formal
patches once Ojaswin's patch set is mostly ready.


> It's not in v3, and patch 1 alone wasn't enough for
> us.  We do get ENOSPC instead of a silent loss, but we also get it
> when blocks that were just freed would have been enough.  And if the
> file is opened again after the error was reported once, fsync() returns
> 0.  dpkg does it that way: sync_file_range(), result ignored, then
> open() and fsync().  When we wrote files like that on 7.3.10, some were
> lost and only sync_file_range() ever returned an error.  With the count
> change on top, and Jose's exception for EXT4_MB_USE_RESERVED, every
> write went through.
> 
> Now the other two data-loss paths.  Line numbers are fs/ext4/ in v7.4,
> and they match a79543c10b20.
> 
> 1) EDQUOT ends up in the same fallback (extents.c:3512), regardless of
> free space.  A sync direct write converts its extent in the writer's
> context, so a hard quota limit applies (workers and root are exempt).
> If the split needs a tree block and the file owner is at the limit,
> dquot_alloc_block() refuses it (mballoc.c:6284), and the rest of the
> extent gets zeroed and marked written.  A concurrent direct write still
> returns success, but the data read back is zeros.
> 
> From reading v3, the refused write now fails if there is another
> conversion pending in the extent, and its range stays marked (patch 8:
> "we just don't clear it at all on dio errors").  After that, any later
> write to the rest of the extent that needs a block fails too, even with
> nothing in flight.  You called these leftover marks a known trade-off on
> 21 December.  That's fair if it takes an I/O error to get them, but at a
> quota limit they are not rare.
> 


Yeah, this is definitely a regression. Previously ext4_split_extent()
would still do as much zeroout as it could even on EDQUOT, but now that
extent splitting happens at I/O completion, we lose that fallback, so
EDQUOT cases will see more I/O failures than before after this series.

My idea is to use dquot_alloc_block_nofail() for extent splitting and
allow a small overrun of the quota hard limit. I noticed that the
delalloc path uses EXT4_MB_DELALLOC_RESERVED and only reserves quota for
the data part, so inserting extents in delalloc was already allowed to
slightly exceed the hard limit. So I think we can do something similar
for the unwritten extent splitting case we're hitting now. Thoughts ?


> 2) Once a conversion has failed and fsync() has reported so, rewriting
> the same cached page doesn't help.  The buffer_head path, still the
> default, cleared the unwritten bit before the I/O (inode.c:2460) and
> nothing sets it again.  The buffer is still mapped, so the new write
> doesn't ask for a mapping (inode.c:1386), writeback thinks the block
> doesn't need one (inode.c:2315), and it is never converted.  fsync()
> returns 0, and after the page leaves the cache the data reads as zeros.
> Today a failed split already reaches this state if the extent ends past
> i_size, since it isn't zeroed then (extents.c:3885).  With patch 1 it
> always does.
> 


IIUC, this is a separate pre-existing issue, and it can also occur with
ordinary I/O writeback failures. The reason we call
clear_buffer_unwritten() on the bh before submitting the I/O instead of
after the extent conversion is a performance and clarity trade-off.
ext4_bio_write_folio() doesn't submit unwritten bhs, and having the
endio worker loop over every bh in a folio to find the ones that need
the unwritten bit cleared wouldn't be very efficient.

I think we can look at this separately later. For now, we're already
planning to revert the traditional buffer_head writeback path to
splitting extents at I/O submission. With the existing ENOSPC retry
logic and the EDQUOT optimization above, that should take care of the
wider impact from ea96cb5c4ae3 ("ext4: don't split extent before
submitting I/O").

Thanks,
Yi.


> Would you prefer these fixed in v4, or in separate patches?
> 
> We saw both in QEMU (x86-64, no KVM, 4 KiB blocks) with our 7.3.10
> packages; fs/ext4, fs/iomap and fs/quota match upstream.  For 1) we
> silently lost 38 of 156 blocks in one run and 98 in the next,
> with 98% of the filesystem free.  For 2) it was the page in all 12 files
> we tried.  We only read mainline and v3, we didn't run them.
> 
> I don't have a reproducer or a patch to send. We experimented with
> always splitting before the I/O, for direct writes too, and that fixed both,
> but then writeback can fail with EDQUOT.
> 
> I used Claude for the analysis and the testing.
> 
> Thanks,
> Haru
> 
> [1] https://www.kernel.org/category/releases.html
> [2] https://lore.kernel.org/r/9be1cb3e-4417-4609-bc0d-67dcfa24aa10@huaweicloud.com
> 

