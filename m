Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976975;
	b=uwXdvu+EjRsskTb7cwFxcpKmxzE7rMcC1ymeSxC6sICb5nCZxd0MiNWjylmdGzaG/EOn
	 QDhLshseQ0XhMIpOS+BAhLDTfaQ7SVzuBkiEBhaDnMjdMI9lgwM1OyjJJ3LuPn6O5oMyz
	 9n7HPaUOzt0+OrJ4SvDYWgbuhZVOzeiKg3QZCcaS3mwTOEWWBDzxL5BwaiNSO3kzwX5AV
	 oy0Nk8XRRcDwldkBzydAgLXFVb/xuwIySp99fXuseZTgQEVs77WaiVvio8nPtx2GAcOCI
	 ikqvHFgCbN67b+H/37hJtnif0ZZs3KzGxK4Fzq+W+nI9cVoepIZOzkH0czqopYqp2yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976975;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=cx5gXRdAp4xMWjy223ZnYt7j03cAHgOmjM3SiVm4OTQ=;
	b=HAW4sMzdve4OqeOiuZLCix+JBNPOXHOOBg4A0KVJlKUDBPo8muS8VhtPxMvQRKRVpBQ2
	 3TS7EQIEP920WMtomRAPEAAvSnxhcBqNdpEHwdmhqbpCRmNdIWiw7tIEo1Vq5GOuwqnVT
	 TvOMMkV4NpjjJnqlhnQwzwYpyVo9O+fwhjXZ+eWObGkBM3BorvNoU8/l6pDxt7WxDHKBg
	 6CtEnseG/soJCHx0vqZ6AGQMd+/v9Sahjm5XlP0br6GQfT49iJykZ333QU8bQLLBMNofs
	 m89Paf0YiDA3rYnDg1k7PfX2wL95dlp0KHyL9wzHxzBNxd8LwL75MLyyiOkpGmff8Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.112
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 877ED606A31D;
	Fri, 11 Dec 2026 08:16:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 877ED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.177])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jm2Sl2Mwcz1yKN;
	Fri, 11 Dec 2026 16:15:35 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 769E740A37;
	Fri, 11 Dec 2026 16:16:07 +0800 (CST)
Received: from [10.174.179.19] (unknown [10.174.179.19])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgBnUZhFsRtr5aaQAg--.42791S3;
	Fri, 11 Dec 2026 16:16:07 +0800 (CST)
Message-ID: <92ad5fba-7bb2-4af0-ba1e-7bb3eff34b10@huaweicloud.com>
Date: Fri, 11 Dec 2026 16:16:05 +0800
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
 <0f0b2e1c-0549-4e90-beb4-117e47c8932b@huaweicloud.com>
 <53366250-8d69-4c90-a706-644d515e1048@bytedance.com>
Content-Language: en-US
From: Zhang Yi <yi.zhang@huaweicloud.com>
In-Reply-To: <53366250-8d69-4c90-a706-644d515e1048@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:cCh0CgBnUZhFsRtr5aaQAg--.42791S3
X-Coremail-Antispam: 1UD129KBjvJXoWxuryDZr1kWryftw1kWry3Jwb_yoW5ur1DpF
	Wkua4Dtr4kt3Z2grnFy3s2qF17tr1fAa1UXr15W3y7u3s09ryrAFyftr18WFyvkws3Cw4j
	q348t347Xr98CFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUylb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7Cj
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

On 12/11/2026 3:59 PM, Julian Sun wrote:
> On 12/11/26 3:22 PM, Zhang Yi wrote:
>> On 12/11/2026 11:40 AM, Julian Sun wrote:
>>> On 12/11/26 11:28 AM, Zhang Yi wrote:
>>>> On 12/10/2026 8:15 PM, Julian Sun wrote:
>>>>> Hi all,
>>>>>
>>>>> We recently ran into an issue in production where ext4 still allowed new
>>>>> dirty pages to be created after turning read-only on error, which has
>>>>> already been fixed upstream by Baokun Li's series [1].
>>>>>
>>>>> That led me to wonder about a related question: what should happen to
>>>>> *pre-existing* dirty folios that are already in the page cache when ext4
>>>>> enters an emergency state (EXT4_FLAGS_SHUTDOWN or EXT4_FLAGS_EMERGENCY_RO)?
>>>>>
>>>>
>>>> Hi Julian,
>>>>
>>>> IIRC, this topic was discussed before, ext4 does this intentionally,
>>>> because we wants users to be able to recover as much data as possible
>>>> when the filesystem goes into emergency state. That is, users can read
>>>> and back up data from the dirty pagecache, reducing the possibility of
>>>> data loss. Then there was a hope to have an independent switch to let
>>>> users choose to give up this part of the data, but it seems this has
>>>> never been implemented. Maybe Ted and Jan can provide more details and
>>>> thoughts. :)
>>>
>>> Hi Yi,
>>>
>>> Thanks for the explanation. That makes sense: if we cleared PG_dirty
>>> and only kept PG_uptodate (as XFS/iomap currently does), kswapd could
>>> reclaim those clean folios under mild memory pressure and subsequent
>>> reads would silently fall back to stale on-disk data (or zeroes for
>>> punched delalloc). Keeping them pinned under EXT4_FLAGS_EMERGENCY_RO
>>> unless explicitly opted out is reasonable.
>>>
>>> However, what about EXT4_FLAGS_SHUTDOWN? Once the filesystem enters
>>> shutdown (e.g. via EXT4_IOC_SHUTDOWN or surprise device removal),
>>> ext4_file_open(), ext4_file_read_iter(), ext4_file_splice_read(), and
>>> ext4_file_mmap_prepare() all return -EIO directly, so users can no
>>> longer read and back up those dirty folios anyway.
>>>
>>> In that case, would it make sense to distinguish the two states
>>> (similar to how F2FS drops dirty pages on shutdown but keeps them under
>>> errors=remount-ro): clear dirty folios on EXT4_FLAGS_SHUTDOWN, while
>>> keeping them pinned on EXT4_FLAGS_EMERGENCY_RO (unless an explicit
>>> switch is added)?
>>
>> Yes, that makes sense to me. It seems that keeping dirty folios really
>> doesn't help in the shutdown case. But shutdown is currently used mostly
>> in testing, and it seems rarely used in production. Do we really care
>> about the leftover pagecache in the shutdown case?
> 
> Hi Yi,
> 
> One production case I had in mind is surprise disk removal or device
> failure (e.g. NVMe/SCSI/RBD/DM): since commit f5db130d4443 ("ext4: wire
> up sops->shutdown"), blk_mark_disk_dead() -> fs_bdev_mark_dead() also
> triggers ext4_shutdown().
> 
> Because evict_inodes() there skips still-open files, if a process keeps
> fds open on the dead volume, those dirty pages stay pinned and can
> cause memory pressure or OOM for other workloads on the same host.
> 
Yeah, makes sense. I agree that cleanup seems necessary in this scenario.
Let's leave it to Ted and Jan to decide.

Regards,
Yi.

