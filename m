Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796176610;
	b=QLp38ZcbsV1OP3Mya9RE02bzzqv7k9h1vwQ/a2twYfrDU8g0+6ohK8u14u9lgOREmyWu
	 +k7XmSmz3fAy0MjbVwzPkKESMKh4YMijSv66vQQYRupqDhrapZnXUTnlYuhyK1T7HqIcs
	 fDSmg3HugDcJEOq+/FAUGajubH9ZqMZPy07jPGLf5eKVsx+Mv9QLNpQ/F+0kW8bSapAiN
	 L/o4K6KVCFGEduOMAZs9al7NVbJtM8jPdJYF+wbURrXaqVT2kYibqACt+c6fGq2SYHyHH
	 wrZ9XZRwt0W99UQVk7BxPfwDRuo6eeqz5U0wAu6KG1FFUjIbi5RhBhXnSIa+UrzHCww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796176610;
	h=DMARC-Filter:DKIM-Signature:Content-Type:X-Lms-Return-Path:
	 User-Agent:References:X-Original-From:Content-Transfer-Encoding:From:
	 Subject:Message-Id:Mime-Version:In-Reply-To:To:Cc:Date;
	bh=WRVaMcIfq9f2F2vDIy3MYktk9+XLKSPzWgoYhiR8O7Q=;
	b=ghgr311CQIJCFprq7RbwbHxWYRwZUoJH0/wDJI0A6m1YwCuJ3TkQZHY0txYRmq6HNLkM
	 /URhngRiKTHKNF5xn+jRfWle6tf9xaM7LrdzoCq2LiL/6ApSkGMkC7D8y4yrex6YGjQa7
	 uV9o2HL5cfsYh338IFh2B2OJi/ujKcJBUrVY1V0DxBxL7IVo3Q2pY754Lg4T5kscKc1mz
	 dl2Y72rhMmPALqu4aVEVGoFZ+ihfNcMaZMUjsu/JraRXVldwCSIDe9tKvR0WN+H2OpEpL
	 eH2eUNfGIrUVPoayXUiHm59ufXBfSDOwZLAynxfkn37/+xc/L+Rlaw3LrCTyZWYlHlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=bLUPCJm+;
	arc=none smtp.remote-ip=209.127.230.115
Received: from va-1-115.ptr.blmpb.com (va-1-115.ptr.blmpb.com [209.127.230.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69F76606A31A
	for <linux-ext4@vger.kernel.org>; Wed,  2 Dec 2026 01:56:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69F76606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=bLUPCJm+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796176604; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=WRVaMcIfq9f2F2vDIy3MYktk9+XLKSPzWgoYhiR8O7Q=;
 b=bLUPCJm+8UEUiUs5DZcW48J6Ngm5EmTDgGNM3ncV7OJgmyta52lGcb1DIubfOuovDozwpo
 nER/UX6h+ex/+RPeg6cLz35yhAodge90+9dcRoEXeuirabJBHxgSHZjkTRqV+R1MLZ7XvM
 WFifC1zFGtYYO9QVaQW4dse7hrEy5BS/7Ebmouo2gWNheq1WWf5FNNUtrC2KU9EdUy0veW
 JiplqnGUg4v2hZagfWgUSXvzC18UdyUMd5Ot32mX0UwbKzW+9XXzvL/c6z/zSSdEDfzsK2
 1/n2BYVtzKXmmS+GknY/hiIru9CQ53Wm82FTtuZDChsBE0+5cDMU83LV4VenFw==
Content-Type: text/plain; charset=UTF-8
X-Lms-Return-Path: <lba+26b0f7ada+3586b4+vger.kernel.org+changfengnan@bytedance.com>
User-Agent: Mozilla Thunderbird
References: <20261201034922.203226-1-changfengnan@bytedance.com> <20261201-dagegen-dorthin-feinschliff-8edb53131611@brauner>
X-Original-From: Fengnan <changfengnan@bytedance.com>
Content-Transfer-Encoding: quoted-printable
From: "Fengnan" <changfengnan@bytedance.com>
Subject: Re: [PATCH] iomap: disable I/O polling when direct I/O must wait
Message-Id: <0afaa2fd-95d8-4b83-b863-bce2cc267ac4@bytedance.com>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
In-Reply-To: <20261201-dagegen-dorthin-feinschliff-8edb53131611@brauner>
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Christoph Hellwig" <hch@lst.de>, "Darrick J . Wong" <djwong@kernel.org>, 
	<linux-xfs@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>, 
	<linux-ext4@vger.kernel.org>, <tom.leiming@gmail.com>
Date: Wed, 2 Dec 2026 09:56:29 +0800

=E5=9C=A8 01/12/26 21:26, Christian Brauner =E5=86=99=E9=81=93:
> On Tue, Dec 01, 2026 at 03:49:22AM +0000, Fengnan Chang wrote:
>> +	if (wait_for_completion)
>> +		iocb->ki_flags &=3D ~IOCB_HIPRI;
>=20
> One question. wait_for_completion can also flip to true after we've
> already submitted, no?
>=20
> * partial -EFAULT with IOMAP_DIO_PARTIAL
> * -ENOTBLK fallback
>=20
> In both cases it's set after the iomap_iter() loop.
>=20
> By then the first bio might have gone out with REQ_POLLED. Can't that
> end up in the same stall? I might misunderstand.
>=20
Yes, you're right, thanks. Both the IOMAP_DIO_PARTIAL -EFAULT case and
the -ENOTBLK fallback set wait_for_completion after the iomap_iter()
loop, when the first bio may already have been submitted with
REQ_POLLED, so they can hit the same stall.

Clearing IOCB_HIPRI up front can't cover those. For v2 I plan to poll
from the wait loop instead, i.e. call iocb_bio_iopoll() while
iocb->private is set and fall back to blk_io_schedule() otherwise,
similar to what the loop did before sync polling was removed. That
covers the FORCE_WAIT case and both late paths. I'll send v2 after
testing it.
