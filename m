Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874737;
	b=VhBLDqNs8IEz+t/qQGoCjF85J3MV75DVd39W6zLHSg8bh9Gjcpjh3xtROm/R1cWfzskn
	 60l5J9X8kj7gQLwnzd5R0QzWRk5CJQuAbJrZzMharuxLMkuVG7cgpMK3LAOhzWykh3dU6
	 QLsH4JpP92ZyGMvdfIyZImkFRoAoKkF81Xi98ugRJiXKhi9sEP8gmvTP9pEG/0cmIs12T
	 lqxC/KDhSFXV2lB4Pkib9/BB9nsE9IiAToOGPPuFjpM40Hqa0gWnNuVCwY7K2OadFKw2u
	 vmY0ggajixNRvJkrTotiRVE1oUL5jL3su/lGUQQ0/hNed/kjgezGPPX+FnP/CnrvxwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874737;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Subject:To:
	 References:CC:From:Message-ID:Date:User-Agent:MIME-Version:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=EziHOOWWuP4UQB9Mw/ghzF9AniMjNEYhaGLrAJFhTiM=;
	b=YWuuJLFLr3SY0WFpQ2wzcuy3Je4E7jT5HhkVR64Jn5sQ7xD0Qn2ZwZCblKiPsAQXvjJV
	 SvAxAJtJFK94dPOoBzFEQMLl0nRqPVMLeKtEGcDjIB3sSKkqZ3sNPdihGUr/Sq0ruVsn9
	 05EEiMr3l9Wto4/8NCHP6LC63Aa4C42K5Xm+8ZtLXRDpJfYFJZeRxLLNt6iyc3j0tR9hR
	 e+wxYLP1t8X2rm73r5fUIMdKuNKYnJBF8y2JefIroIs7vUW/n4zKTkUpoVUDFcjKhve5I
	 KTxu4gHGSibKouJiXuhuWN9UyfAoXtdSDlNKC09T9hEXqbPidZ1g/I2fA6JuQDw7Gmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=ZCTUgNOF;
	arc=none smtp.remote-ip=113.46.200.216
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDC93606A31A
	for <linux-ext4@vger.kernel.org>; Thu, 10 Dec 2026 03:52:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDC93606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=ZCTUgNOF
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=EziHOOWWuP4UQB9Mw/ghzF9AniMjNEYhaGLrAJFhTiM=;
	b=ZCTUgNOFnlM2+njzSZ+poMrqIJJPzvJkFw4O8WOSr0TaByXWsXdNRHmbDpnHb0Zx2Tbq86DCy
	ofsojGF7RZqwNtlNxuAfK3UXLZzScXptDxy5StK/bQd8uRO2boUOX2R+R8kecIaCbQXcWONjozC
	vNAcqWi5p/34G2i4re+avbo=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jlJds2PZfz1T4G8;
	Thu, 10 Dec 2026 11:50:57 +0800 (CST)
Received: from kwepemk300010.china.huawei.com (unknown [7.202.195.128])
	by mail.maildlp.com (Postfix) with ESMTPS id 3F3DC20333;
	Thu, 10 Dec 2026 11:52:08 +0800 (CST)
Received: from [10.174.178.185] (10.174.178.185) by
 kwepemk300010.china.huawei.com (7.202.195.128) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 11:52:07 +0800
Subject: Re: [PATCH v3 2/2] ext4: protect ext4_acquire_dquot against freezing
To: Jan Kara <jack@suse.cz>
References: <20261126123611.2517017-1-yebin@huaweicloud.com>
 <20261126123611.2517017-3-yebin@huaweicloud.com>
 <sashiko-outbox-235531@kernel.org>
CC: <linux-ext4@vger.kernel.org>, <tytso@mit.edu>
From: "yebin (H)" <yebin10@huawei.com>
Message-ID: <6B1A21E7.8030701@huawei.com>
Date: Thu, 10 Dec 2026 11:52:07 +0800
User-Agent: Mozilla/5.0 (Windows NT 10.0; WOW64; rv:38.0) Gecko/20100101
 Thunderbird/38.1.0
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <sashiko-outbox-235531@kernel.org>
Content-Type: text/plain; charset="utf-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 kwepemk300010.china.huawei.com (7.202.195.128)

Hi Jan
After thinking about the ustat system call deadlock issue, it seems there isn't
a good solution other than handling it at the VFS layer. However, this would
affect other file systems. As you mentioned earlier, providing a dqget_readonly()
interface, which is called for the query paths Q_GETQUOTA/Q_GETNEXTQUOTA/Q_XGETQUOTA/
Q_XGETNEXTQUOTA and the ext4_statfs_project()/f2fs_statfs_project() paths. I
wonder if there are any better solutions or suggestions?

Thanks.
Ye Bin

On 2026/11/26 20:50, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] ext4: s_umount vs SB_FREEZE_FS deadlock in ext4_acquire_dquot()
>    via vfs_ustat()
> --
>
> commit 5d68ea2752fdd861a0ff07e25a26ec6f31917f7a
> Author: Ye Bin <yebin10@huawei.com>
>
> ext4: protect ext4_acquire_dquot against freezing
>
> This commit takes sb_start_intwrite() in ext4_acquire_dquot() when no
> transaction is running so that quota acquisition during file open does not
> start a transaction on a frozen filesystem.
>
>> diff --git a/fs/ext4/super.c b/fs/ext4/super.c
>> index 880f664d6c04b..af965cab32e7f 100644
>> --- a/fs/ext4/super.c
>> +++ b/fs/ext4/super.c
>> @@ -7168,11 +7168,25 @@ static int ext4_acquire_dquot(struct dquot *dquot)
>>   {
>>   	int ret, err;
>>   	handle_t *handle;
>> +	bool freeze_protected = false;
>> +
>> +	/*
>> +	 * Trying to sb_start_intwrite() in a running transaction
>> +	 * can result in a deadlock. Further, running transactions
>> +	 * are already protected from freezing.
>> +	 */
>> +	if (!ext4_journal_current_handle()) {
>> +		sb_start_intwrite(dquot->dq_sb);
>> +		freeze_protected = true;
>> +	}
>
> [Severity: High]
> Can this cause an ABBA deadlock between sb->s_umount and SB_FREEZE_FS when
> ustat(2) runs on a frozen filesystem?
>
> Commit "quota: Forbid Q_XGETQUOTA and Q_XGETNEXTQUOTA for frozen filesystem"
> blocks quotactl from reaching ext4_acquire_dquot() on a frozen superblock,
> but vfs_ustat() also acquires s_umount for reading via user_get_super()
> without checking whether the filesystem is frozen:
>
> fs/statfs.c:vfs_ustat() {
> 	struct super_block *s = user_get_super(dev, false);
> 	int err;
> 	if (!s)
> 		return -EINVAL;
>
> 	err = statfs_by_dentry(s->s_root, sbuf);
> 	drop_super(s);
> 	return err;
> }
>
> When project quota limits are enabled and the root directory inode has
> EXT4_INODE_PROJINHERIT set, ext4_statfs() calls ext4_statfs_project() ->
> dqget().  Because the root inode is a directory, its project dquot is not
> kept attached in i_dquot[PRJQUOTA], so if no other inode holds an active
> reference to that project dquot when the filesystem is frozen, dqget()
> invokes ext4_acquire_dquot() with no running transaction:
>
> CPU0                              CPU1
> ----                              ----
>                                    freeze_super()
>                                      /* freezes at SB_FREEZE_COMPLETE */
> vfs_ustat()
>    user_get_super()
>      down_read(&sb->s_umount)
>    ...
>    ext4_acquire_dquot()
>      sb_start_intwrite(sb)
>                                    thaw_super()
>                                      super_lock_excl(sb)
>                                        down_write(&sb->s_umount)
>
>   *** DEADLOCK ***
>
> CPU0: vfs_ustat() -> statfs_by_dentry() -> ext4_statfs() ->
>        ext4_statfs_project() -> dqget() -> ext4_acquire_dquot()
> CPU1: thaw_super() -> super_lock_excl()
>
> CPU0 blocks in sb_start_intwrite() waiting for SB_FREEZE_FS while holding
> s_umount for reading, and thaw_super() cannot unlock SB_FREEZE_FS until it
> acquires s_umount exclusively, leaving the filesystem permanently frozen.
>
