Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797717861;
	b=b2VVrXYOd3s2fZ5GbN3KKR/bXqQoJtVhRlLBJFk+2aaEahUIPJDF0ViPU4y8ZdL9oM7T
	 2J2fHch0Se05/vZQcxMYaHt08GcpcSwxQ1GjQqM33S1ogQcfwCW1V+aK45TJ+giiZhJec
	 3WiV3WsJZT/QDLgeUL1tJNTTZjsJfYMbbfKL31Qs1pd+cXC3a8eN2mkUFe8auipVIYH3S
	 ZbC8+mVk0qiTnRRQK9cJVmvl3Oi1PU/aJAQZkZOt0LW+2bcVgcygqFcg9g5/SlmNz2krk
	 IzlJlAoXnaoAEft/6WNEWYWo63UDUlmM/hjynKtsrSint5A0m0gw/MFC/nkfnQNS/YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797717861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=2e2NypI429tkJD7PmWm1CZJuS7rW4OySV3bIOw2a5ks=;
	b=xJApY9STMfGRtHLdI7Fb36VsDp7yHSFWswpT+HVnvm1I9ZB3kQ5OZIvxBYv/hBQ6AGJa
	 Nd7csIb8TAWXnHdDhjj/XLheO1mR9HBXXBvY91T8joykpLqMvAGifljnL9xIhkP2YgXhz
	 dkM7x9pXJsT7Y4j8jDAN6z5vMHVjsESe/K9g0/ref4peSW50na8zMHEMOV52XZMrYCzFL
	 SO8J52INC3l80Hcs1Jl9/BBEe17eTaHPfllhu3T7SHpizhZL1GI5pvSL9K3Phxfw5FVEV
	 6Ol+HLC/jmxRSG1az5/Ip6dJNByscGNiKareYevDh4/KJiwSzW2qHHzxDnBN2twDSUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=ekSOmB+G;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 319A7606A332
	for <linux-ext4@vger.kernel.org>; Sat, 19 Dec 2026 22:04:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 319A7606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=ekSOmB+G
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so17204045e9.1
        for <linux-ext4@vger.kernel.org>; Sat, 19 Dec 2026 14:04:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1797717859; x=1798322659; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2e2NypI429tkJD7PmWm1CZJuS7rW4OySV3bIOw2a5ks=;
        b=ekSOmB+GRl/X7ssMOFUN+QmsrOKtVnI87GDjJMTk170nEg1JF9VzXOqGhLF5sIKR1L
         pCl0tzM5iTALaFnE3SmQSyPnTP/2F1MBJ+sOP4laoe0VUZ+ziKqR9OrpKIsiBC7/7PVN
         NjwJYAGgo2m9QNM5c4REpmRYL5STQwpopw/tamZ2a6BlGKFvIt7FEosp4ZciClOXmdsa
         gSYgnvnI34DKzz09Z6zoJJtjkLpxWmzdKT6joHznOcvG01XirBV+3rOxnM7nay4F2hPK
         I2tN8ZbS1nIXfgW8tXsQmrerCMoBkfGqEuhJtl5XkamrdmmnKrE/CdnD7ccd7yYaJrS5
         SpuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797717859; x=1798322659;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2e2NypI429tkJD7PmWm1CZJuS7rW4OySV3bIOw2a5ks=;
        b=yGEBWHtozGhg1lvn/hAmClnc0+0FbJzq5sxC5NKHm0IcnQgPqRcyDDrRlnTfB1KpDo
         saHLIj/zIwOjYWsQMd/mXx526t+sNYeigYVTpa6BfhhdDRqlgdhYJckZr6ftKDq0DOlV
         5N1gk9uma5JAoHmZAwl0Ro3PJlOdCWPv22Qvg+yCjKbwWG5Mk5pf+/S0Wet/OK3Z2wzB
         swLXhFsnUuJPIWfcxI/qtAO8ihd+5I05B4eO9y2JN3eSHhwsjWTZPB0P2WvAy6A8q9KA
         44HNvyRx1y98mvi/91+IXwOss/mFH7tImj5ToBYuRsHVO3Tgo/XmFpSXDeNlh3jQ8Hdw
         lvuA==
X-Forwarded-Encrypted: i=1; AL+hErEetPa2i7U/jYnH2/kXM+bN01OLwjoyhqCbLmZUzsEsVU+JCJGJ5HcM65WDwelp9SWww9mf40+DSJYC@vger.kernel.org
X-Gm-Message-State: AB4q+uF2dofEa7/gb54vsmnh1SKMUw3xony8kLgk75CHWQNPVjZOn7aJ
	VNNS+Dmy0pFd4wTThXjI0+Ee9YFRW8xcuyN5c7l5aB2RTlF2p1B2V8mmU5kMAxR1/uw=
X-Gm-Gg: AZFdTZfKCnYnk+J4yDzL6eO7bbDnPN/PWeqc4megDRps8tN5yDq0A+hX54dPloLY/0g
	OylaMSkgwyP7sT+5D2XLUyx2Hyxt0sqGEaQoa+WBNz/ZMfLwLi9mdXG9MUIHKEaBMv36+QgKcGo
	Eyc24316fQ5X/Eyoa3+ec05jVzv5FURFHkpd412a4imv8WtzBDx2jy4b8PR2SFxD74S1YHdaBL1
	v1fSyDltBRdB26LtW1Mxd44RkkF0wfQ1m4/e2xMsF+1V/gpZZE2ioJQMuH1D00B6i3xYXM8Buqw
	J2q9Spu7YCq5wI3dDNb37O4gfJrd1O0qfCl/QU4oJ0FTzH/+5P37850R751T+0DPqMMND4rSW6E
	ZTh5C6fDKaJsUQVn3/jwhWeR9WJEKEhQ5pugxLODtDuuGeHfRN/Kx1nx/IhoQPMnjpHVywCKaD+
	8L/HWaiDVEIecj3jRqJHFctSkdurf3rAMoXPYIA79Spvl03zLBpAjSvfo+dcUCkHm4Yy8yFSzvd
	jPsY9hlrkGRRSZPS5jhpW417e9zysRvp26W65SUMaiwPOtxCb5yDFbpoWGdqWptzOhbQ72tmmJ+
	orLeLsm05X/a78QdnhULZ1Up187hg7tb+SKrFtzAYwi3
X-Received: by 2002:a05:600c:a09:b0:4bd:84ee:f6d4 with SMTP id 5b1f17b1804b1-4bdb258ba00mr46053665e9.16.1797717859526;
        Sat, 19 Dec 2026 14:04:19 -0800 (PST)
Received: from fedora ([2a02:8308:397:e200:f9e9:8bad:f8cc:87a3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm93790855e9.13.2026.12.19.14.04.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:04:19 -0800 (PST)
Date: Sat, 19 Dec 2026 23:04:15 +0100
From: Petr =?utf-8?B?VmFuxJtr?= <petr.vanek@e2b.dev>
To: Jan Kara <jack@suse.cz>
Cc: Theodore Ts'o <tytso@mit.edu>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Zhang Yi <yi.zhang@huawei.com>, Deepanshu Kartikey <kartikey406@gmail.com>, 
	Arbab Haider <arbabhaider649@gmail.com>, Qing Zhang <diasyzhangqing@gmail.com>, 
	linux-ext4@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 5/8] ext4: convert regular file inline data through
 the page cache
Message-ID: <20261219215414-ayb9Bl8tLbWe6ObR-petr.vanek@e2b.dev>
References: <20261214130526.1892040-1-petr.vanek@e2b.dev>
 <20261214130526.1892040-6-petr.vanek@e2b.dev>
 <bdzj7l7jboug5vu2ggm2xlyeiezdrcnhay52u7pi5uxbdltuzy@vo6d7jij2x33>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <bdzj7l7jboug5vu2ggm2xlyeiezdrcnhay52u7pi5uxbdltuzy@vo6d7jij2x33>

On Thu, Dec 17, 2026 at 04:11:15PM +0100, Jan Kara wrote:
> On Mon 14-12-26 14:05:23, Petr Vaněk wrote:
> > +	ret = ext4_block_write_begin(handle, folio, from, to, ext4_get_block);
> 
> You cannot really do this. Sashiko outlined details of the race but
> generally the problem is that this can race with direct IO read which would
> expose uninitialized block contents. And also there's no good reason *not*
> to allocate unwritten extent - it will get converted to written on
> writeback completion.

ok, thanks, I'll drop this part in v3. I missed the direct IO race.

> Otherwise the patch looks mostly ok to me (a lot of Sashiko comments on
> this patch look bogus because a file i_size == 0 should have
> !ext4_has_inline_data(inode) and thus we bail early).

A new file has no inline data until its first write, but truncating an
inline file to 0 keeps it, so those cases are reachable. With v2,
fallocate(FALLOC_FL_KEEP_SIZE) on such a file exposes stale data:

  mkfs.ext4 -O inline_data /dev/vda 64M
  mount /dev/vda /mnt
  xfs_io -f -c "pwrite -q -S 0x53 0 56m" -c fsync /mnt/old
  rm /mnt/old; sync
  xfs_io -f -c "pwrite -S 0x61 0 42" -c "truncate 0" /mnt/f
  xfs_io -c "falloc -k 0 4096" -c fsync /mnt/f
  xfs_io -c "truncate 4096" /mnt/f
  echo 3 > /proc/sys/vm/drop_caches
  xfs_io -c "pread -v 0 16" /mnt/f    # 'S' bytes instead of zeros

I'll address it in v3.

Thanks,
Petr
