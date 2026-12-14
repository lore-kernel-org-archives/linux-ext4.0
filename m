Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254516;
	b=UJsHyyHfemfYIkdnnl0eiYeaeHQzP6VXVqRW0hvdU+mKLl7KDj8DVTu8NyYA9v79UBmR
	 epLZCkFm29erDGmStM0UYrBGB8qHJmb8gELBe7Bj2fMYN63jhpHq4euJXtYGYg1dC7iol
	 8YAie4xZwnC74odrjw1AsVAqrMgZQz6N/7IPYMGuoHsnxlJi/P8kj8FXd3qUWNTg1KNZU
	 5MptawD7nVU8Cvnjq5RPtoz5zNQ1JKVg7SFaqOhQt83FWYuQz8u673NS9g1jMyZL0Y9O/
	 N/HV0Lee0fqLqXu3qrZI3yALf8/9ORjXv+S0kTMolzbmaF6zOREIKhq0o1VoK5fMlPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=oHJjxmcDNRP7eQ70husVR6wRXuUq6PiwJtPhR/gYpfU=;
	b=bVVPi+ToqgbQcyX/mv6UWzCR0/RxfhkzLxXzgrd8xsZA9m/KVxeoZvbJKfwsfB1cexTf
	 ZDqwRwW4DxoQq0YYFnTS/RQqoyBdA16ST5WwQYVWHUKfZP4vQv1a7t1Hkz0cKYv37LW8h
	 fNNHUy06J7AcvWINsVw9Ecxafy1ThEKpjnFJ5xKxxXTlLM41P8Uwr5W9JYM86JxC7mFks
	 ONNE+uwdQDiKlkkWhjcWlVyHZ1XYxu2qxsbN8kv3IgiBudxAr1MDx4mf/bViZow6LTYgx
	 7sBWIwWNVc1+H37nsFnWIWt+4CVL1TFGIdFUMBk9FfTEe1IfZmp0ZZx1NNhMCXDDRMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b="jrTl/ds0";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1401F606A327
	for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 13:21:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1401F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=jrTl/ds0
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so26593365e9.0
        for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 05:21:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1797254514; x=1797859314; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oHJjxmcDNRP7eQ70husVR6wRXuUq6PiwJtPhR/gYpfU=;
        b=jrTl/ds0UnijxcrXbzDFHfnZppYOwZ4wZG4osjlTt0UpouTVU/l+JsQQInsRydEloE
         GX6Xi2/SC212B6LJ47j895A9+0MrsNwx6qhkNImVaxZE9nl4iOnXSIWZNZjIb93Frp+X
         g3BdQi+uIga3UNpqXR6j6XR8ECM60edbNc5CCxAm52/oSUbLe5MoGmMEfByxfnMEeKkj
         9SKw+1shHz9WFAy1t9qhja9mLRO+fXJXU8Erk1jjDwqb+pLhJffcWPjJ0KGfo1CXaR9y
         AtJUCsr+6L0m9rt1ePd5Nax9KCZ9Sb9fClBxtyxmR5M4ryNrCKQEYg8RWxe2OpHuXrwW
         2BHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797254514; x=1797859314;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oHJjxmcDNRP7eQ70husVR6wRXuUq6PiwJtPhR/gYpfU=;
        b=WQNqXg40NarkbCWtAW3z6HdxveL865C3+wxhrdQsGdgIZDca0kUOi+WEsLR+aln3t+
         9T4ry/yK5yD4n+wKWDFyRo7An1bEX47NoJVYvKrKQYerzRtm+Wt1SuWSOsFOpS0aNQFu
         stlgvCdkMJZ6B3ceIzlf+52UqPvN9U8plPklAj8ZBGWAwNuGNh4Vzg/ZzcV1IaTrzGrF
         s2Uqtmk9o9UV5vtiJibQyfuTIs3DpzeIP8HosqUoXyC1XghR7FlWmK4axJls0HtRTbFK
         8kTxrjHRn7eCzqL8f0G83ySyRdbl/J/Bxkh7ksyn8s6oAjF4EzJ7L030eUtY8CxSmb/L
         n7rA==
X-Forwarded-Encrypted: i=1; AL+hErGyGmWt73luFYILbcqzLlO1w1e75h8hvCRELrSLGSVEaImzEFmzPVX3ZFd/Wt7ckxxKJDMOZLthRO9X@vger.kernel.org
X-Gm-Message-State: APuU4Z9OyrQBh6GQ2jpnmYHO0ZVjCGnyNaxvVeT3x/Iq3t8HUKMZs+Ay
	KyA2ndwx+QVhkGVY6t8qaxUDubLDxmh+hBIlN887FpwEhrEDHdZXRgQusKoUtu92C+4=
X-Gm-Gg: AZFdTZefJFAzHIWctkTQz+O/jjibAUjJVEyubaqC9ftkgaYFQ0KAogPj/1zO4nriCMo
	1EIrSOtl3fkZs/xNqEQQfGgk/hDkOopGRr8VxMFDfGRr+YrhxAWYXiAgO2qP+bNVnb7QpPmobS7
	kQmwXzVcNDObAMsIz4ILhwYv7mzQh6gqyRDjdRjiOGR7gBGYSA4gcL9w0r2k9xIIMwjoS7god3I
	rb5TMvho+yytTcsXmRb7i9nnelI+LHfA8D2hQLozSqXr0q804YjV8iJNyKJx4Mj3oedveyICoPc
	I9NCjHh1qdbsLO/Wt9MSIdMZOwmztEU1PwvD5T1EErnnmNEDEkIJ/IdoyFnEj047mEC4Eb1qMtI
	hV3B6e0hCyZTZIh7Itqv1FNVsWUsltq/BGdncNzx7nvzgL5TLfgXe5r3ZWfsxgA4794d+cKXhTK
	Y6FE67wmpxuGfOnPpMtmfoppaLqfOGiXmxKtCakjH6av8eBDlkVJTuQSR90gotRdPytEXc4YVVe
	H6aYzgoCFNKsECqquGI8hPqrKlb1edPRPiRiCjlijBTjP7T2GdAvGsEALLJi4EPCHZInQntTzXG
	QcUAlHISQVJ4IpgJ2ofyorbI
X-Received: by 2002:a05:600c:4513:b0:4a1:da58:1ee with SMTP id 5b1f17b1804b1-4bc368c02acmr120186235e9.31.1797254514449;
        Mon, 14 Dec 2026 05:21:54 -0800 (PST)
Received: from fedora ([2001:1ae9:6617:a200:4752:c78a:bea5:1bc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd858058cesm48179315e9.12.2026.12.14.05.21.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:21:54 -0800 (PST)
Date: Mon, 14 Dec 2026 14:21:51 +0100
From: Petr =?utf-8?B?VmFuxJtr?= <petr.vanek@e2b.dev>
To: Theodore Ts'o <tytso@mit.edu>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Zhang Yi <yi.zhang@huawei.com>
Cc: Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org, 
	linux-ext4@vger.kernel.org
Subject: Re: [PATCH] ext4: retry inline data conversion on -EAGAIN
Message-ID: <20261214132110-ax_tRiL2rtNNvpti-petr.vanek@e2b.dev>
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

This is now patch 4/8 of the v2 series, with the same diff, after a
patch that restores the inline data when mapping block 0 fails, which
addresses Sashiko's finding:
https://lore.kernel.org/linux-ext4/20261214130526.1892040-1-petr.vanek@e2b.dev/

Please take it from there.

Petr
