Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254363;
	b=C9TE6dzBec4wG3Bv/+fIxBi+tJDY4JbeaUVN/QdpixDtSvtKeWSh+++ffiWWJS/xXERt
	 5xeVLYQoEXtD3CtJpuFS6C9gmLmVT5lxOPL/4WaMvrBY+m2BHQwMiOyaa6E66XKW7KlQa
	 EhEDcsltPjBgpClt92tj0iD3c5QIAhmThRYYnUMqfv7ZPaTuR5cU/bH3mJSLHrq3YSfNV
	 xVvvxXo0DQ4P4qVkrqkK595JnxtC48+a1xjDTZDbQKHpDxXAq5d733qrzj45osWfShAtO
	 lhGT/vVpv1717G/W0xbR7SGYeJ2Hk/AESMXxoJtZFuS2htigxhNXrSbPjycZbcdRueQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=CE0u8AwO5Sq0yEZCdyO5+toNFbRTFeuWckP7FYQ0G7w=;
	b=stX+R8g4D9+q9f78DiFn+LaSgqbkVGtUzw7KhUyNLIfF+fhFcwrvhi3dzneVCJ3eLXAt
	 S6du4Iq0dMEwuEcUFfo45EBgYkfu+vKQZEAIvVA7+1nleR7TLF1nqXeKLKNEr4IU//Vy7
	 wPmfCsYaHWn1OCGhY77hp7fyYlkOspXVQKbiASstuXPF5u0X9a6eU2NguSV0dR8d4oHu8
	 T3pcw+WIN9A6jIp9DkdxaohftmgNviIYHGiPH3jZcckJ/69NI8rBAT/+76KzPIAozhGjg
	 XV0wHHkY/1JMGsUpEQoZ8R5KvdKCWfbQwfSEbMjYUXWR8DmCnizCiNnfOegfP9gzBQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=ITYm56Dx;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7AE9606A31D
	for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 13:19:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7AE9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=ITYm56Dx
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so41245e9.0
        for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 05:19:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1797254361; x=1797859161; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CE0u8AwO5Sq0yEZCdyO5+toNFbRTFeuWckP7FYQ0G7w=;
        b=ITYm56DxzRQd08C0CfGxuT4svkD82u4c0oCvIVd1grXpWX5PTLY2AD/InilksvObyF
         84Pp1mZ4z/B4vDHBNlA0WXYh2C+J4h0hZTToyHMpFRimsYif3jAGuFvSGsya/ixvcmSZ
         zryKudSnOF4agaOGvq3PwbeQND7l4Cp09mq160UYoXbavk/eIFL6J6yNXEFLPC1QBiMU
         sKHKtJquWULk7gPW7Pgq76Sr0do/xX05SGE5xFYASUg9u31H4ZjiL1YIvA55TeluMibj
         xjaPhUXzuxmfTnfNw2JMALj+s+TltqUrbWZcC5YnmDSDv4lCa4NrUFph4bMoKsz/HBkZ
         C/Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797254361; x=1797859161;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CE0u8AwO5Sq0yEZCdyO5+toNFbRTFeuWckP7FYQ0G7w=;
        b=cCmY1iFZyYu77YTc56paeOFdhoT0uBsUIOF308CftW+dhTWxhlrapzsNmQhoMrQLHz
         Qv7yRoPGLRElISjacmn8y0XjhwnO+qWIYjxCUl+nNpAvy3FhMgCj8yCc19Gz0Qp/RXJ4
         uKQEAWPWBL9palvlHe4twActH7Ry/HsYtOc5wJyfcbprESFFx3xMqAvptfao5gcN/lp6
         ae03M76I0SNBWSvaPqDriUntREiJZ/xiDEiK18hTsWrecNfYv/Eum5vP/Q9UrmVfD4wH
         zadc9alGchCL4OFpFikZNeFhARpHPmcZVxLZnF7iybfYFFdWUNvJLHIlNTtg1A9cIhGP
         Glkw==
X-Forwarded-Encrypted: i=1; AL+hErHTXBbTAyVE5uqVLHGXvcKLH5kU8qUbRuWCsQoKZvS9P3Z6KP2kU5D0YCrRAqKqO/QM4dmDe+8I8pVR@vger.kernel.org
X-Gm-Message-State: APuU4Z+SxZ+l6bQfsAsUPdJSxa1WyIXqIRmqwwbAhmIGhGQ6cyhBb7qr
	YYpvLu0hEPPscJEZwZOLyaeaUEDS5XBm/yuU5jz+U/zQ3gXo4wkSp0zmZKdTQq/Lrv4Hizqw2vQ
	nUGX0sD4=
X-Gm-Gg: AZFdTZfFTWcUUQ3c8WsSGhq1vKCQLuC/yaJfCgOeFeAet1EeHaJtPNQv2dqM2YI09F2
	1DQNuPJzmERxHgPJvNSFaGhygOlOwIFpvYk0vu3QoFsljkKoRWJOaQWanWPdWG1eJ3JiJvk4NW6
	O1vNbH0kcV4Xfbc0HiBMKpSd/WT3tQTAT79uWrjLTiKn9DxJHJ5nln+CpikJr9peEKaE3Y096EL
	hWbpIbA+KD9eq1g9w80D5L/2XhA9rKMoQFlV5DbgvSGMwyjF2tJseuaDNLbS5Zjt2gLjCJXiJsU
	vPGu8XPt7LNYYQXMrTL8zDSzImtSve9N5XOESzFt3pRNMtC8PmoKCFO08kJquX7an1FPYVqeGSi
	p1EFunSu/5f24wEvUtuOOqBbDd/E/w5GvO104qaBoZJ7b0UwQUn3Ztm+crZvsWVwd0aEL5v0GeN
	dg7vJ2UV1UFOgSKizu5429vxB+sUQJsIUtIz4WBSvOsASRrFiIRkvB67DLupdODsEStiN2dS+zN
	U5wcdHgvgH81TNutfx0SThcRWAwrixq9EoFurp/6vb4L+HiBMCmTG+JBQx0wWc3QWs9TUmDCghq
	0AJht9dNI3z3Wl7U6rxZXxul
X-Received: by 2002:a05:600c:8115:b0:4bc:237b:f2aa with SMTP id 5b1f17b1804b1-4bc31c2b06dmr143062175e9.11.1797254361065;
        Mon, 14 Dec 2026 05:19:21 -0800 (PST)
Received: from fedora ([2001:1ae9:6617:a200:4752:c78a:bea5:1bc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd83bdd7e7sm68243925e9.7.2026.12.14.05.19.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:19:20 -0800 (PST)
Date: Mon, 14 Dec 2026 14:19:18 +0100
From: Petr =?utf-8?B?VmFuxJtr?= <petr.vanek@e2b.dev>
To: Theodore Ts'o <tytso@mit.edu>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Zhang Yi <yi.zhang@huawei.com>
Cc: Deepanshu Kartikey <kartikey406@gmail.com>, linux-ext4@vger.kernel.org
Subject: Re: [PATCH 0/3] ext4: fix data loss in inline data conversion of
 regular files
Message-ID: <20261214131659-ax_sSwWKe8OeLTad-petr.vanek@e2b.dev>
References: <20261126201258.1553196-1-petr.vanek@e2b.dev>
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
In-Reply-To: <20261126201258.1553196-1-petr.vanek@e2b.dev>

On Thu, Nov 26, 2026 at 09:12:52PM +0100, Petr Vaněk wrote:
> Since commit ed9356a30e59 ("ext4: convert inline data to extents when
> truncate exceeds inline size"), growing an inline file beyond its
> inline capacity converts its data to a block.  The conversion copies
> the data into the block device's buffer and journals
> it as metadata, while subsequent file writes reach the same block through
> the page cache.  A journal checkpoint can then overwrite those writes
> with the stale copy, causing data loss.  Patch 2 describes the failure
> and includes a reproducer.

v2 uses ext4_convert_inline_data_to_extent() as Jan suggested:
https://lore.kernel.org/linux-ext4/20261214130526.1892040-1-petr.vanek@e2b.dev/
