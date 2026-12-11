Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969627;
	b=DIlDesy4jh7/3V5nzQ6J4yj3eg6ylmtI7k0WsYs+Gcs1RCC8AH1HRUJi9+YJrm1VYrau
	 lJYf2eXvFNlMa9xKiIkEUew9fVsA23w7yqYQt+wloiucdIB6ELMIVuwJdlNxyCRkjyEH7
	 BO1mNAiJa5PBJyM1erIH8nPUvejwzJrHLuciYWvqGS8G6xfI8dV2tfSIp9mZxxmrwy/2g
	 MSSfyIbQ1ZSuY8Z6zk9hkINTMRLzrUjSRZfJ+WWwmAwnT3M2hpEuDlwMzEEN6/qmmbjXk
	 WJbQANZqgt1h6oY0t6q5CJDF8u6ZS1IHYRQNI3ea5t8aMIz4CNUNDApe0mQhk/Q4Nag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969627;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=OdS56LkwX8UHkyaj3sTSZkELiFodyIZ9lM1yIEQrx9O84xpRMUicaZxpg13YzDfc6YB5
	 H2GwU+AXdd49vck7bf8VqKI+oBnTVWoNSv5FgxuIeP5Dq9wHlISHKGcVNZANU2+DM3B3Y
	 CWPL4F0BYFxMxHwoZqNnU1b5TN5ru8bBBe0bSKJ/QqaMsCBC3miWTJHRqndDRdHEpAcfr
	 0n2UWrq4rGStP01OvRVwIq+qGhWOFjsb9LmLFFQ+ZPcvqLgH9a+HviaijHkpbHqHgB1Kw
	 iZhRWxvCZqQwMoh0zcrVoV7gRO+d0JN9y2CZUggQur7gJRhKG7pg2N2VnDUF9RO20tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qgF5unnD;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54F3B606A6A3;
	Fri, 11 Dec 2026 06:13:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54F3B606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qgF5unnD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=; b=qgF5unnDb89snlqFkaXnGGJ0UO
	mHcCRV2LbL62xleFQH6JkqOQ66vMPih5vg1tyKZ3VyILdd5f8jxP+ajCKfRd1NH/e3XDJjCLZoZdh
	v87W+C4A9Dk31yH+s8l2yoWO3l04bYHTRznrccH7z0kdY7QAQOyg321XaAxf4IikhVsp3sSTJkf1t
	gJzpLx0BWLmw+yf46GOUNl1zotopj1rfnjIvAhNaws68ss1vogMGRKpcS0Ehl6SrEc//kIf7B/NIj
	af9UwXyrJ89t7G+Nhs+urZcpiy4LuQLYCwkK5OJ8iuz/LpWU3J7L0+34eYyEdkPMw3DCpj7oIXg+J
	kDGniJPg==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtt3-0000000HOny-3Bqw;
	Fri, 11 Dec 2026 06:13:45 +0000
Date: Thu, 10 Dec 2026 22:13:45 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Ding Feng <dingf3ng@gmail.com>
Cc: zlang@kernel.org, fstests@vger.kernel.org, linux-ext4@vger.kernel.org
Subject: Re: [PATCH v2] generic: punch a hole past EOF over preallocated
 blocks
Message-ID: <axuUmRX4wMVbJOAK@infradead.org>
References: <20261203115229.50163-1-dingf3ng@gmail.com>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203115229.50163-1-dingf3ng@gmail.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

