Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976000;
	b=OcxFsjyifSbQqUH9KIVTYwhtXuX4poT8QB+sv/yT0dFLdS+fgevfHMOby7SsINZsA2AJ
	 t02kse7Q5QAMMy5aRto1chQawZ4/TobN8Md7jNh1DLfDPYwpSYAUhkZP+c7RTuSK/CiOr
	 bNbSCUiCnKHiQqpEU8NyOZA3B+VSiun7WYwhfQdDHMrL7ZlJuu1DpK0Z6Xw3qj6htEMIE
	 TjmXMtWBrZbrcBA0Efnn/meyUyBOYuuswViN4wPdQ8AfLg0gksyMDhWgrJcqYnhzfinsG
	 +EAGlwRqQyAeiDIkBwB/HHxwLxOjIAGa09zPP7y3WS87SrxYsejIJH+1pbSKe5c5Hgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Zz1mVC6iJTkUgCgNB8mWHrmKmY29auK34ZKMdsHDLN8=;
	b=nkU41WIJ4fHOVA+Uks0ZsZRNQv5zxoJEkyleHQoe2ow3YQxGhyQVqMLRkOkSM02C3XFQ
	 xpxS6Ay+/9VUuXyMyqg6inRcpkCsEAbPY+8lYTC2MqQJ4E8JdzQCHycFeFVa/fJ/Tj2aK
	 JYIYb3WNxC6HPCDvBggnF5ZmGdkFvrdJt1Q29+dVj/PCEvFmLs/Mm065NjyeETdn51Q0T
	 6yGndJt6pYcmF2gnxZ7VF+RFC3UCIGJnxYtr6p7Ll75dGBqMiiBF6Vem0f1FEq4hkUwb9
	 NetNIznBKmmR2KwWxKr/mgZPGuPNrf5UhRSeqV/EuqWnh9b4KOh6z/6mR6i2aGrFEWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=h5CDZSoy;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E78FC606A31A
	for <linux-ext4@vger.kernel.org>; Fri, 11 Dec 2026 07:59:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E78FC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=h5CDZSoy
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8d1aec63541so330405b3a.3
        for <linux-ext4@vger.kernel.org>; Thu, 10 Dec 2026 23:59:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796975999; x=1797580799; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Zz1mVC6iJTkUgCgNB8mWHrmKmY29auK34ZKMdsHDLN8=;
        b=h5CDZSoyCJ353GX00A7XI7TqikBi+zjpkDx/62qXQXaLFN2PuqpllEen7a/gCPbqOa
         KmV7+AnT99Zg5WPUSzD1HDZ/TMSvNc06AGswcS/H5GP93LZ8xT7AwZdUKpTdTK/gZK/5
         2BYY1NXPINo8FWI8nRQQ97uoFvvigETK/UYpXuH2xwBpDWpmzGO6eS0rjWons3XRxSHB
         7FovC6+8G5Y1GdLiFN65FB6+GcR5IlYoQe9YhTuQMW8neZuZwxMhQFBRN8LRl+fl+CER
         101onwKDmVQ3+/0clnFdHKd5EAfgmRpgZS+sYtsd9LCtg+Kw/HUyU9ILZr/ZS/ccbKmr
         MbeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975999; x=1797580799;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zz1mVC6iJTkUgCgNB8mWHrmKmY29auK34ZKMdsHDLN8=;
        b=gIWEh0Zt4jngcUXD2IrbHB21HHFTNyMrV0lQBDurgGeB28oNNhRs6dv8cDHfo9qusN
         iqEkjHmFqlht8eRPRgQO4VIb1s+d4J01wYfmtwQUWBMBWC86KzLjmxtbTx1Kzn8OJ9bp
         cOrFgsAXlp0K74TmmB2rcoNLeGao0bAUYCh9kHXo+szBfSFI7SSFEw+DquWIEkLZpv2e
         vAKLftoPyVl/VgJ9DBrYpKd8fSH4ryaumV+swNL7xM1z/9YaTvBIFc2rxbY0gc70z//7
         NDTnhjF2I1Jat3LebSLtFnEeZuQzKTgd8Jr6TP9J/Hpl5oRAyrlUdLyOabvmhzyH+H6f
         eNhA==
X-Gm-Message-State: AB4q+uGdwa2Yr/oQBhJ8eut1pD6KuztM19YTIjzlLgQcwnxcgNF9g4Vj
	bZuVGvl9epUlNJUkIf2AgrAZZvLV2raVTcfyspt+X24aMgB5pvVD2GyJAVX1ELjkbOYsAfP9weo
	Fhtn4
X-Gm-Gg: AZFdTZf1ZCCDN8sie7m7gLjOucayT12QaZGLB3J6nBSJHYFlFfr+XrikL5Q6r9eXWfn
	qGSMfcrwYMD39cqWKJByYeAvjhCHiCB5TrxE5poR6wiN1+btkk1uYNlf1Pv5eeqckCwZhgC1nTt
	EU1BQdRL1Hb2cp6FpN4nSg4K+bncMu+8yx8oAai6cdIc1BlFDpSWUOM/fTzT3xFVlCbkoIwpQSg
	3rOhyvxTyf4NN0zo6+V3L4h/wUsQX24pXQ4tYV3QwfNIIBct3ULpMjfyW27WXFWJSRxLNyPRsW8
	vg+IKMesT96arrq0BqREk8yKnlkfD6hGTNKdbRjWWM0PVhR0mYbGJd2w4tRvlqkMarnopVyVBkr
	DIclFR+d1CF6JKyF2eoyza8TkIrCVBfG5NmWNVHv6ara+RZmTEfwwZCvteWNj/IhMKg2LkafWi3
	pXH7W6qrwTWD0WD6XMiWinZ5zqXmSnMNWvqaND+inw6uqQVDGvQCrh38yOstLS9CLtz6UkFUEZD
	4yHQSrLIIk7k+jh8FyVXv3A3zhlecU311lyq8PyMBipEh/CAsQDLzDCMlzYq8I/RQ8Gc8gqIhfo
	vyW/bqfQRpIGE9vGgQPlx3eiAxEVBMqm47bavUXhxrvltB2eFkquz+ePRoYhg6vxClAXgKJJxQ=
	=
X-Received: by 2002:a17:90b:1c05:b0:3b3:ff70:4d0d with SMTP id 98e67ed59e1d1-3b8ba7e60a8mr1631570a91.14.1796975999096;
        Thu, 10 Dec 2026 23:59:59 -0800 (PST)
Received: from [100.81.10.186] ([61.213.176.59])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b92b9a82sm1648034a91.1.2026.12.10.23.59.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 23:59:58 -0800 (PST)
Message-ID: <53366250-8d69-4c90-a706-644d515e1048@bytedance.com>
Date: Fri, 11 Dec 2026 15:59:55 +0800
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
 <5eb52846-5a3a-495e-9080-299db585e74b@bytedance.com>
 <0f0b2e1c-0549-4e90-beb4-117e47c8932b@huaweicloud.com>
From: Julian Sun <sunjunchao@bytedance.com>
In-Reply-To: <0f0b2e1c-0549-4e90-beb4-117e47c8932b@huaweicloud.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/11/26 3:22 PM, Zhang Yi wrote:
> On 12/11/2026 11:40 AM, Julian Sun wrote:
>> On 12/11/26 11:28 AM, Zhang Yi wrote:
>>> On 12/10/2026 8:15 PM, Julian Sun wrote:
>>>> Hi all,
>>>>
>>>> We recently ran into an issue in production where ext4 still allowed new
>>>> dirty pages to be created after turning read-only on error, which has
>>>> already been fixed upstream by Baokun Li's series [1].
>>>>
>>>> That led me to wonder about a related question: what should happen to
>>>> *pre-existing* dirty folios that are already in the page cache when ext4
>>>> enters an emergency state (EXT4_FLAGS_SHUTDOWN or EXT4_FLAGS_EMERGENCY_RO)?
>>>>
>>>
>>> Hi Julian,
>>>
>>> IIRC, this topic was discussed before, ext4 does this intentionally,
>>> because we wants users to be able to recover as much data as possible
>>> when the filesystem goes into emergency state. That is, users can read
>>> and back up data from the dirty pagecache, reducing the possibility of
>>> data loss. Then there was a hope to have an independent switch to let
>>> users choose to give up this part of the data, but it seems this has
>>> never been implemented. Maybe Ted and Jan can provide more details and
>>> thoughts. :)
>>
>> Hi Yi,
>>
>> Thanks for the explanation. That makes sense: if we cleared PG_dirty
>> and only kept PG_uptodate (as XFS/iomap currently does), kswapd could
>> reclaim those clean folios under mild memory pressure and subsequent
>> reads would silently fall back to stale on-disk data (or zeroes for
>> punched delalloc). Keeping them pinned under EXT4_FLAGS_EMERGENCY_RO
>> unless explicitly opted out is reasonable.
>>
>> However, what about EXT4_FLAGS_SHUTDOWN? Once the filesystem enters
>> shutdown (e.g. via EXT4_IOC_SHUTDOWN or surprise device removal),
>> ext4_file_open(), ext4_file_read_iter(), ext4_file_splice_read(), and
>> ext4_file_mmap_prepare() all return -EIO directly, so users can no
>> longer read and back up those dirty folios anyway.
>>
>> In that case, would it make sense to distinguish the two states
>> (similar to how F2FS drops dirty pages on shutdown but keeps them under
>> errors=remount-ro): clear dirty folios on EXT4_FLAGS_SHUTDOWN, while
>> keeping them pinned on EXT4_FLAGS_EMERGENCY_RO (unless an explicit
>> switch is added)?
> 
> Yes, that makes sense to me. It seems that keeping dirty folios really
> doesn't help in the shutdown case. But shutdown is currently used mostly
> in testing, and it seems rarely used in production. Do we really care
> about the leftover pagecache in the shutdown case?

Hi Yi,

One production case I had in mind is surprise disk removal or device
failure (e.g. NVMe/SCSI/RBD/DM): since commit f5db130d4443 ("ext4: wire
up sops->shutdown"), blk_mark_disk_dead() -> fs_bdev_mark_dead() also
triggers ext4_shutdown().

Because evict_inodes() there skips still-open files, if a process keeps
fds open on the dead volume, those dirty pages stay pinned and can
cause memory pressure or OOM for other workloads on the same host.

> 
> Regards,
> Yi.
> 
>>
>> Looking forward to Ted's and Jan's thoughts as well.
>>
>>>
>>> Regards,
>>> Yi.
>>>
>>>
>>
>> Thanks,
> 

Thanks,
-- 
Julian Sun <sunjunchao@bytedance.com>
