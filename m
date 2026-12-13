Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.167.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797175530;
	b=OflsGjb6NE9ykJPG0zZrMu8Fc2D+w/DCxrBNhwIyiLVOHzasPJKqptPWr78T+n/cnk6r
	 jO/EMkaOTKACTxg0zJC8ifthmFemnkc2RlGKSad7IDQQWMShRDuEYFPr+gg3NYhW1dwT2
	 huT3RAJGvVXt5YxFkD92yCTYZpYLpU3WOdCOCIZcCVKXNAs4OcO8pshnqzCwIPYQuyM14
	 T+YL6KXZ71+vqNsgqpztXSzCNRss4MxLJsScaIH+uu/fkwDLeajLFG73oxkTSxGKdw9sU
	 gsuJ7AN7TzfRZL5gcG99rQWhKjV6ZbRxAVFvXlsh/jg4ypAueHfNTf0JJ/lGSOBLscA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=OzxIcHvhJJF4UGpj3UJ2ZnPuKJNwU/PR41FuNXweyZM=;
	b=is9jePb5E0WTMSxDrZJRBKowh/QbQZrrJdu6TarPlmlochaRAISl605lO5RrGaO77Us+
	 aTVv2WcFZf25Dhs4uud/HQe+GzVGmF8JykXMkIczswXPjcQuLvMC6PqSd7IQuPUXzTQ/F
	 rZMmHvZ3OnMDoMecqeHVLcoZIFE93o2aHOdzwOLYlFX23UL9SHEJ3a5rBayugMom0cuO/
	 QY4S1pSYzjBzCsaODUdCEF8/ZhHmirOkgIYBKm1wAheBGetCLorNf3mMKmDN+UCgtMn8F
	 humM6isJLl3LpcS5h2n3WX3PvtW9fy4P5QvY00ce51vT3aX9ZAhXCwU34kig+uW/ISw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=northecho.dev;
	spf=none smtp.mailfrom=northecho.dev;
	dkim=pass header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=oXiJybqn;
	arc=fail smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7340606A32D
	for <linux-ext4@vger.kernel.org>; Sun, 13 Dec 2026 15:25:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7340606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=northecho.dev
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=northecho.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=oXiJybqn
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-53b7a2ec68bso180948b6e.3
        for <linux-ext4@vger.kernel.org>; Sun, 13 Dec 2026 07:25:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797175528; cv=none;
        d=google.com; s=arc-20260327;
        b=CONt3rwrxD5Zi622cylQW0QE2b3QgKY4Pc+9D8EqInCsAgkSPDBZoXCcPTAlEgFkGw
         c5zLm8jDJKHzh0YUOono55QauSDqJ4wWaU1XfHiAtgDS/Mt08UXb3DQu4ocxYqpQnAdU
         /475N66W8pKcp6QBTsDaiiNJnmLB26XesGQUnQeFkR3ngPdVmq1NVw3OgT/OC+8SClw1
         oMuX9CohDBXILdjpHBOqi5LavEf9Y68DX+ggNqh9MRWOWPrbYbe+EwOsNAxYLL3fjG3l
         NlO5u/pjh0U1ggd7vYYPCYqxbflt11ae+CS0kGM6khZ+elCZA+kUfmaVcOt1vZ1J4j5S
         ctqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=OzxIcHvhJJF4UGpj3UJ2ZnPuKJNwU/PR41FuNXweyZM=;
        fh=FsBtEUQ63cpPw25VNC1YtuV5W5K575zkmh+VZq3Oqsk=;
        b=nTEgIu/dN9X8YmLvIs7jXbXk82fMwdO+Lw5D7tjndidfUvpxfEb/bTmzR5GcaKu5UT
         1tiHlw2fHUi3tNdwjaZd2cf6WUrDz25ohSrRuyY2p42bQLDMCWg94A2S2J3MTsVZBhmJ
         5mOTHOS3tHL4w2Qe7XJW8ZNlTUS0f5yLDi6nUTOcUPDmAGPFycn1ntv4a3AOcESwFWzc
         9M65WMgybTobupigUSG9QuK/eX/YVXvq8faBltyJjFZ/fFf5qNe+ZAN9S4EXoGQI7jY+
         gDBdO56SJc3VsUr1KKdnL1OeDz14ZeEQ9yOMP9CPI6mEXyaX4yqZMO6gI5TmKv4Hj37y
         uYtQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=northecho-dev.20260707.gappssmtp.com; s=20260707; t=1797175528; x=1797780328; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OzxIcHvhJJF4UGpj3UJ2ZnPuKJNwU/PR41FuNXweyZM=;
        b=oXiJybqn/eZ7DynEzuUDVobdQpXEI5/RjxyRdvw5VnBStOIpmBFs24kYF2mwUXKf52
         o8b/g0nZs9Ls9fDby8dtjfVJ0i9JtKjxFZxB+ie/U1OJ/1wlPSbh8GsowF7kcMi73Cfo
         uqzEj0JXc1xTynor9M5E/JdH0VcHCoLau8vTsWJembHM+28W+oE5gNQa34VCFn0Zkua1
         e7CLWvYDbO5t+TvPtr+VlURdMRlqp5PNhDgaf6fYMIM0IVzS3o9LeXE7xqmJzE1W97vR
         BQcqxRs2US90PnChVB9RCQk6fStQDqo4HzD/e+/7Ze0T/ESBtOxzQiXL5RWapHrv9Nd2
         8l0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797175528; x=1797780328;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OzxIcHvhJJF4UGpj3UJ2ZnPuKJNwU/PR41FuNXweyZM=;
        b=KkiGr3WVPsOUUJzTGCsaIbqYSaQo8u+VmOE0fzXZRlDaQ9qz6msn0/gNOBn4SOTNom
         ZRckLkGMWb47TB4xpCXjIUIT336abgt8NrHqjLhp8F8RfV51izw4OvLdWS5LhH7rNWxz
         PMBCDu17IFVnQaFKmnF2yKJedfgd46yIwjgK9KhhQs+i7VyHaZ1SlzFDylD5m7yh6a04
         dXWs7ZjwjVLJLBjglk6H0mx2zzffluunJtaB/MVacj7u/ahGG3XcD4YiNdwKrQtAaiX/
         Zc9cruPE2eF3PRDLhIhY00pqOErofviUR0JNj7pyymY6Zumq4M8PwFBZ56X8lLYF684F
         BLOg==
X-Forwarded-Encrypted: i=1; AL+hErHVGpgAWhOO9ehwW1IJ4d892lM6d5iJsQACb8fB4uaNZujciuAHeQ4Bpyz8jCxI3sNWyU5bocTQUI3+@vger.kernel.org
X-Gm-Message-State: APuU4Z/8TxGQAXAcIIDLZ0HtX7O9H42v4OfIUTDxBsPia5c4MtaulFJ/
	WoIKUqxw2JQ4Oa/SHNQ/GLKJrw7O3qzPz5hrR6oZP5t+2rh2FpCOqINuCSsiNtCOh1CK5z4lMBB
	6ratchh5DlW0bKTsQloqPpXyDmy2oIzgKOnigHSPkuhg=
X-Gm-Gg: AZFdTZcgBOLX1OTO2hLqkSv85WuPkE6AyAGmcaUB6lG6rfz0nrBuf3eIazmW0W79sHK
	OYVChZBqbbQnQl6QSJ3vq7A9SON6UB4VN6eMxfG9g5WVeyFBFkKfnlPEEyTN19tjkdUqpn3JMPk
	ww0r7GvQKpHKMnZkPwchacYP8mzFdp+LVUtwWye1BM1IJEaMaAtIVKr0bfEw71GbEuigldGARnC
	3BkrtEjf71tNHJWlgezPMYtjyyjuDAjF2/rmkNu3amAG7lWYGDF/DkAm7nF7PByO2CoPxkzcSxS
	8EJTXMjzhQYLks00V9VvnyjjRHJ49tiQwgN1vsam6hS8Zut0O5LPpt8aSyDI0jzbhgMgDTwlqnC
	puLXlkjYyakWMkpvl+6OM+GTyO3LIHYqYcHS4zE/eNcXx0gQplEvtEqIy
X-Received: by 2002:a05:6808:1a08:b0:574:6f37:6720 with SMTP id
 5614622812f47-57fe171554amr10698202b6e.2.1797175528572; Sun, 13 Dec 2026
 07:25:28 -0800 (PST)
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212-b4-ext4-eintr-v4-0-08bf52277046@northecho.dev>
 <20261212-b4-ext4-eintr-v4-3-08bf52277046@northecho.dev> <sashiko-outbox-266837@kernel.org>
In-Reply-To: <sashiko-outbox-266837@kernel.org>
From: Christopher Lusk <clusk@northecho.dev>
Date: Sun, 13 Dec 2026 10:25:17 -0500
X-Gm-Features: Aa3M54o8J2O8GprsNv5T81UR7N-KstPI2ReGpYCM969Uxjv9udVlBvNwpo52zBo
Message-ID: <CALgo1C8bp-fQrjqdJ-WUecztyA7T86N_+cuWwji1AdmzBeT3gw@mail.gmail.com>
Subject: Re: [PATCH RFC v4 3/3] iomap: don't stop zeroing for a fatal signal
To: sashiko-reviews@lists.linux.dev
Cc: Christian Brauner <brauner@kernel.org>, "Theodore Ts'o" <tytso@mit.edu>, 
	Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>, 
	Christoph Hellwig <hch@infradead.org>, Michal Hocko <mhocko@suse.com>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, 
	Jan Kara <jack@suse.cz>, Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, Zhang Yi <yi.zhang@huawei.com>, 
	Carlos Maiolino <cem@kernel.org>, Andreas Gruenbacher <agruenba@redhat.com>, 
	Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, 
	Zhan Xusheng <zhanxusheng1024@gmail.com>, linux-ext4@vger.kernel.org, 
	linux-xfs@vger.kernel.org, linux-mm@kvack.org, gfs2@lists.linux.dev, 
	ntfs@lists.linux.dev, exfat@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	ntfs3@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 13, 2026, sashiko-bot wrote:
> [Severity: High]
> Does skipping fatal_signal_pending() here regress unaligned hole punches
> in ntfs_fallocate() into an unkillable, arbitrarily large zeroing loop?

Yes. I missed this caller. On a sparse ntfs3 file with 640 MiB
allocated past the initialized size, a killed unaligned punch exits
3-4 ms after the kill without the series and 152-160 ms after it with
v4, having zeroed the whole range.

v5 will convert this call to iomap_zero_range_killable() in patch 2;
with that change the punch exits 4-6 ms after the kill.

> [Severity: Medium]
> Can this also make XFS realtime hole-punch zeroing unkillable across
> nearly 2 GiB of pagecache on bigrtalloc files?

It can, for up to two realtime extents. But xfs_free_file_space()
zeroes after it has unmapped the full extents, so stopping there
leaves the punch half done, like the other punch paths this series
leaves alone.

Carlos, Christoph: do you want that zeroing to stay killable?

> [Severity: Low]
> Should the Fixes tag cite d1908f52557b

I'd keep 68738d77ce86. Nothing I know of hits this before ext4 started
zeroing through iomap, and d1908f52557b would send the fix back to
v4.10.
