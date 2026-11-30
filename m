Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032185;
	b=Z8s1Gv3FLR2RImG6rT1OfhdxIqrd+brWa99zfSQ22WpGbhi6n5ZvctV6f2JsPKW6GOKf
	 SSwSEeRhDeUgyXU6TVOIelZI0rWUNDhn0MguCOpu0j4eVJ/C8PsOZKMwk/nxqOXFj79QJ
	 8VSGoHqqC4qhaB3pb8z6oeC6Skd7HuRaJTmxCBVQjmIxZco4HqIYZ0KPdWSfzR/bweKBX
	 wWk/CMlLC8nNbLOJWve+YXK007X/ExJS/lb+bgJBqVATbe8GdQtPtSTbX7ouAKS73pe/j
	 NE1OJysTNgWXbvjyLrQx1KE4aZvR6JT0PFIREL1oI9yKLRMSSBa32Nnow823HdkzwzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=gUZKm0UUYT68rh5NzSe6hvpKZ6rwg3KOgfN57Mpqpvc=;
	b=fJy9p8/2OzZVMBT6qn5sk8ueeoua1tWrDRlhSpfEKBVWq4+pZgbZBm2MNmsJWODXrCd9
	 SKW1s5K8uX0xAAQ4q+F7fSSpG5PoHI7pWhwE+hqc+BI2anCHKEwxkpcPcDgi2fGOptH8w
	 HJI6lXltP+FXOikrBlHsICerHt4C0nKDuBiq4UhFARig9/9BoxrzET3hHJiCsyPU2TPPW
	 7oSbGn31xJpv0RgTrWKz3IGDIZVmE+tlh0XBLt5FQG40Hck2DAq0Y3F8JQqslvgQafUV2
	 p+DAeKo+c7ryno9LKUr2XsQc3P4qzkzye4aA3t22TO6fIbDsodRo6da4ERVsB5nWhOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=GAoByAnv;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0753B606A332
	for <linux-ext4@vger.kernel.org>; Mon, 30 Nov 2026 09:49:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0753B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=GAoByAnv
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4ac95761c85so78947795e9.2
        for <linux-ext4@vger.kernel.org>; Mon, 30 Nov 2026 01:49:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1796032183; x=1796636983; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gUZKm0UUYT68rh5NzSe6hvpKZ6rwg3KOgfN57Mpqpvc=;
        b=GAoByAnv4u28/XbH4AazMojptyBNdBrpJAm+wrrHY78Ywc/U2nrphf6+PXOYafunGn
         7OH5TxmU7QAqwdBBoNfN/t2GQX6kghgPl998N1el+DiDp1buhWaEwmCEp/jqxwo5VBY2
         9EqKcykF+kiBADbbTYl49OIRx4oEBGBsW1Q4gK6KxFe2e8MHKpJY9ZsCKY8hVsOoMXSN
         K4jU4YcQDwOuyIQccb30SDGCbdoybwsKjyLLltCH8jhdvV78uiRmA1KKIVvbQNXhtAkj
         cl3rU02P0PJo2umqFCbAuqUQZmhe7dgm48n3+4SlRm3L6CBXShjsQQUDVXzGhn2QWGDN
         DjOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032183; x=1796636983;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gUZKm0UUYT68rh5NzSe6hvpKZ6rwg3KOgfN57Mpqpvc=;
        b=UEUeNcDa25rU/gioAIzyxaDam/B9TRawktPUtgG8QxomnUbJ+w5x2mSHydu2vUzGOv
         lca8O/cWA6HpngQ40kRFOqdjA3BXPTJpT9+Qc+dzZx7tv9kulR7VFofhgtThAxt0r1Pe
         alWWU+LcG59/IGYpXt5OhuDVcJ/YF99JI7zund1YRnYOLn/Dy3xw9ih/vjeg+Yet57Zq
         TdwgOxiQxkT1Z1s0gz21ZImkTycKsXdtjWUdBjp3xk/SLWzk0x0z/cAD9aCwuaUgDwc1
         TkXU5cHr8aXtyfEBUGkRtjyx4iS0/Sjj7Xn5PjRg//1farLMOEr0PRxDWUUyBtx8sozn
         aP/A==
X-Forwarded-Encrypted: i=1; AL+hErFyCaqQop0O0uinP1k5RN38gY7hsnoM3vwpk9Ov5SzjOnMZ2rHBehpwBfFFd58FZBBvfjpEz6WAOM5W@vger.kernel.org
X-Gm-Message-State: APuU4Z9SGu9m7O6SuSjYsnUdjeahmiJ9rG37Gl6duXo+8ZcyY5FCJzDP
	2+RY4DNGYmPaqj+JzAduPU8HkKW5MaNTzgW68izykLGDZy296bONubdzAWdP6okqLgSZMcqlqRf
	bPHAS7+A=
X-Gm-Gg: AZFdTZemAcGWSLzTFgQTu3JgVQoRPIRV9eDGR2r4INkB4nRYDNVfZZqtNdIb+LeONpA
	Xi2XS9zQd0sRIDvTdS+tdhrvYwMwmOYiUpFpLmOFeiehSuPDMh4EkYJa6X2Xla7KFFrdK5Oaj86
	WF0khG0EnZlrowRdJknW+078uhvnDMk9pfLMLRLff1o5fcztew7wYBC4lvWv8nhx/D4l/wSPvVH
	dnKA3I5QsZGedwJgAm/z14lFDIVTsV+J69RZSLIKl57n+ML671Bml+MHRL+PE20HZ8fMs118PiJ
	ln+EEAQeXpmSgWnMlNzbArII60/1C/CZH24jzTr2GfxlN/k1rIm/a6/HemaSNz8MZ22elEYMEsX
	HqEs0j8chlKMHxYPbLzfY9T4KjiFOoGD7VN5HkciknkAkl+NDeaTlYj5GMmrOVlN7Nd8W+PElnM
	dUzmCPC9jvWD31ave8Y71UimrssIzbuCSdQ+VbD2+Cj8XF/B9WHXd/l30e9g3t5UkbxHY21FMxL
	8J+5mNINWPZSiP9PDeD6W/EFdBw4MWGfNGWa2BdOWYc43kqWou2y+id4zMvkVWQ7rxKvVVfp/HP
	4nyyMd9FKjrukxAOK9BRcBZCcZMnXMFCJ8selUvq4l9cJR8=
X-Received: by 2002:a05:600c:3e1a:b0:4bb:6814:7391 with SMTP id 5b1f17b1804b1-4bb8881921cmr649627135e9.25.1796032183102;
        Mon, 30 Nov 2026 01:49:43 -0800 (PST)
Received: from fedora ([2001:1ae9:6617:a200:4752:c78a:bea5:1bc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb85399d52sm864184305e9.6.2026.11.30.01.49.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:49:42 -0800 (PST)
Date: Mon, 30 Nov 2026 10:49:40 +0100
From: Petr =?utf-8?B?VmFuxJtr?= <petr.vanek@e2b.dev>
To: Theodore Ts'o <tytso@mit.edu>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Zhang Yi <yi.zhang@huawei.com>
Cc: Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org, 
	linux-ext4@vger.kernel.org
Subject: Re: [PATCH] ext4: retry inline data conversion on -EAGAIN
Message-ID: <202611309478-aw1GHNeQ47dlEybq-petr.vanek@e2b.dev>
References: <20261130094048.1869586-1-petr.vanek@e2b.dev>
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
In-Reply-To: <20261130094048.1869586-1-petr.vanek@e2b.dev>

On Mon, Nov 30, 2026 at 10:40:48AM +0100, Petr Vaněk wrote:
> Commit e2c4c49dee64 ("ext4: restart handle if credits are insufficient
> during allocating blocks") made ext4_block_write_begin() return -EAGAIN
> when it cannot extend the handle, and taught its callers in inode.c to
> retry.  ext4_convert_inline_data_to_extent() was missed and passes the
> error to write(2).  It always needs the extension, because its handle is
> sized before the inode has an extent tree, so with nodelalloc a write
> that converts inline data fails with EAGAIN when a commit starts.
> 
> Retry on -EAGAIN like the other callers.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Link: https://lore.kernel.org/linux-ext4/sashiko-outbox-236164@kernel.org/
> Fixes: e2c4c49dee64 ("ext4: restart handle if credits are insufficient during allocating blocks")
> Cc: stable@vger.kernel.org

I forgot to append my

Signed-off-by: Petr Vaněk <petr.vanek@e2b.dev>
