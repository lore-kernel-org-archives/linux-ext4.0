Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733524;
	b=iPZKwRng1pf1B4wGOM4ltSn4e3Yu8o+8gloYwZjLrwVBc/d4O7euUItQu1rNuu9kG1Dr
	 VbZuduyjbNpyQyayWV5aYdxrhRGtyq9RiTPGmbL8L9XNBjbJZv+IoCdnD5oNEJYQe1Ln1
	 xWymxZJXqA088hVu79P9psen0/OMTocwySMfUeeOulVhPOyVzv1UqsOUbzPEicTvygutm
	 6oPsAkmD9Igc58U01ugZGLkK7mHNP+Z794y/iYuzb24vwZ0l4pCpTqgflSr3GQNImJavt
	 Qv96fzeumMW5w1sALxdWPWt1jyR2eYg4S3ggnFO/w0Qsv8LbqCBkfqA+8fVzFvjLA/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733524;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:
	 In-Reply-To:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-Sendblock-Type:CMS-TYPE:cpgsPolicy:X-CFilter-Loop:X-CMS-RootMailID:
	 References;
	bh=jsKwp/oTyDRN4++Z9p/9XZNthDUB7NOs9Oj1E3Wp6LE=;
	b=DBbxfSSpLUdAMXDalB6EvpV7SN463te/+Fy3pvi6rePL6+nBrFOM3m8sMq4hoVsXkjwe
	 wT5UDXhB0l8lXu/wiZJg0AYWRFwjolU3mO/okRDlsJXYUpjJMh0ALqG8xNTNb2RzysSL5
	 RWcoRPzZ9zEgExaQS6rSOTdECpvcEPasKcK/etlH8eMqZnQdtqbDwWIyH3z3ZHxEvu/U8
	 UaclBB2gmfk9SDJtCVDKZQejlF/hst21KTbJpYCvzz5qUYEt7KZB3Aml0ATa7OMUy6C6o
	 HqwwSd77pitQiBiffGiGdX9ez51Fn1P/uyCLrKnoh8Y78ZLO+EGIyoT1OdGxyWufu9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=mD18RW0N;
	arc=none smtp.remote-ip=203.254.224.33
Received: from mailout3.samsung.com (mailout3.samsung.com [203.254.224.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96764606A689
	for <linux-ext4@vger.kernel.org>; Tue,  8 Dec 2026 12:38:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96764606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=mD18RW0N
Received: from epcas5p2.samsung.com (unknown [182.195.41.40])
	by mailout3.samsung.com (KnoxPortal) with ESMTP id 20261208123840epoutp0377990a4012a7eab0f442ac548e53e53c~vR54NnqVr0325303253epoutp03q
	for <linux-ext4@vger.kernel.org>; Tue,  8 Dec 2026 12:38:40 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout3.samsung.com 20261208123840epoutp0377990a4012a7eab0f442ac548e53e53c~vR54NnqVr0325303253epoutp03q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796733520;
	bh=jsKwp/oTyDRN4++Z9p/9XZNthDUB7NOs9Oj1E3Wp6LE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=mD18RW0NDknFjDytzQ2zBu3Ln9sXvixLgHQQ3jgFj0g7rIEPtBbJ8WWol9Xo2Ts+X
	 Ab2uPEEZ3KEuGOxUaA4KJkvjm1aFA1/UUDTNA9kpWgGRlcmh1vUfsc5+05lDztZ7wT
	 7oufmyiEfWAcjbuKuo1hte7z5Jsl2AMOCPDnflN4=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPS id
	20261208123839epcas5p43ae895815cc76923564257e642b0f824~vR53THdV_3017730177epcas5p4J;
	Tue,  8 Dec 2026 12:38:39 +0000 (GMT)
Received: from epcas5p4.samsung.com (unknown [182.195.38.94]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jkJRf5Kf3z3hhT4; Tue,  8 Dec
	2026 12:38:38 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPA id
	20261208112923epcas5p29cbeab6287d174a29f15b98a5125b1ec~vQ9ZKUuha0531905319epcas5p2J;
	Tue,  8 Dec 2026 11:29:23 +0000 (GMT)
Received: from green245.gost (unknown [107.99.41.245]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261208112922epsmtip1bfbc09fc6f8ab901e7f885d8192e9f3e~vQ9XyVrI62890028900epsmtip1h;
	Tue,  8 Dec 2026 11:29:22 +0000 (GMT)
Date: Tue, 8 Dec 2026 16:58:28 +0530
From: Nitesh Shetty <nj.shetty@samsung.com>
To: Mengmeng Zhao <mengmeng.zhao@linux.dev>
Cc: sashiko-bot@kernel.org, dri-devel@lists.freedesktop.org,
	linux-ext4@vger.kernel.org, media-ci@linuxtv.org, nvdimm@lists.linux.dev,
	sashiko-reviews@lists.linux.dev, tytso@mit.edu
Subject: Re: [RFC PATCH v4 09/13] iomap: don't fallback to buffered io for
 dma-buf iterator
Message-ID: <20261208112828.b4ntg6aih75avks6@green245.gost>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261207093012.186688-1-mengmeng.zhao@linux.dev>
X-CMS-MailID: 20261208112923epcas5p29cbeab6287d174a29f15b98a5125b1ec
X-Msg-Generator: CA
Content-Type: multipart/mixed;
	boundary="----XOHaVF2fY75ZEmZSxiDOhm95rMBiyj1s7ID1mFghMngnJcef=_3bc82_"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261208112923epcas5p29cbeab6287d174a29f15b98a5125b1ec
References: <sashiko-outbox-243800@kernel.org>
	<20261207093012.186688-1-mengmeng.zhao@linux.dev>
	<CGME20261208112923epcas5p29cbeab6287d174a29f15b98a5125b1ec@epcas5p2.samsung.com>

------XOHaVF2fY75ZEmZSxiDOhm95rMBiyj1s7ID1mFghMngnJcef=_3bc82_
Content-Type: text/plain; charset="utf-8"; format="flowed"
Content-Disposition: inline

On 07/12/26 05:30PM, Mengmeng Zhao wrote:
>From: Mengmeng Zhao <zhaomengmeng@kylinos.cn>
>
>-ENOTBLK tells the file system to retry the write as buffered I/O.
>A dma-buf iterator has no pages, so it can't fallback. Return the
>real error instead.
>
>-ENOTBLK from the file system's iomap_iter_next_fn callback becomes
>-EOPNOTSUPP if nothing was transferred, while a partial transfer still
>returns its progress.
>
>Only files with a dma-buf I/O tag reach these branches.
>XFS and ext4 add the tag in the last two patches.
>
>V2: remove mapping -EBUSY to -EAGAIN under dma-buf, which will trigger
>ASSERT failure and an infinite loop in xfs_file_dio_write_unaligned.
>(sashiko review)
>
>Signed-off-by: Mengmeng Zhao <zhaomengmeng@kylinos.cn>
>Reviewed-by: Li Wang <liwang@kylinos.cn>

Thanks, I will carry this in v4 of the series.
I will drop the Reviewed-by from Li, as I dont see review on the list.
Li Wang, feel free to send your Reviewed-by on the list. I will add it
the next version.
I also shortened the comments and documentation text a bit.

--
Nitesh

------XOHaVF2fY75ZEmZSxiDOhm95rMBiyj1s7ID1mFghMngnJcef=_3bc82_
Content-Type: text/plain; charset="utf-8"


------XOHaVF2fY75ZEmZSxiDOhm95rMBiyj1s7ID1mFghMngnJcef=_3bc82_--
