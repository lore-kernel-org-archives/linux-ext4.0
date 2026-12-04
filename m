Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364854;
	b=pvzPISy/q+9IKmrvmsG93N5W9e7RUheOP8KVQIVoh1K1e6b6BOju92GOOxGtLdM+Euox
	 tUKIYJkV94Us/0ZhHGCW3JHI6B6zeeDf3NO4m354cLH08fB9fqJrJmnRmh/002N3wKT5W
	 cTA8/A4VCijaVBqdXP+sAF00g3vD8qr/hQeOVczPRzJklmHwl/bsM3PDI4WqHGI0x7M44
	 e6WFfpnv3K0mFKtZ9Kr9nP1axd8XKDQ9Y+s15XnISs7PxpRIL2RJjAn9JIpFBLFdoNQXy
	 J2HWQvJ7q4zV1mbHDi0fGdVxsBxmn70bZ4DgLYn7tSJy9z91zFVMk8t9dzs6lOBskIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364854;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=T2/AWRZkfd9BxDAQzTELW0l9b2RtZQZifvtoxc2zuEg=;
	b=mVFXhbRc0RhWjkzxHLeGNiO0z0jIeJZs6Uoq4JvBszLS1hv6gPnc3pczuUwMHIWYqpU9
	 acs74XTA72VMq0GE9naYJTIERH3XHQv2Al22Xb98VrI/QTF5w+zlmxDxbEo0L2Oq0OEcj
	 H8WKm4qjo+uRGO+gfqbjyG+M6xR9VFKXHaQZkC8QirmKZ9NGFef7OaSgxemPwJQCqDJvo
	 2Ngz7SF+v8O6xOtdnrJS05Aj72fYe20WI2eMh2r8klyI6eiZ/Ivlclm3s5+mcsuJ6bcaL
	 7OrJo1/pyb5/FJj4wuBNyiHG5DM7+HCuNT8DLo703YU+s8aA+wVvemveroDBXfY1WxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dgTxompA;
	arc=none smtp.remote-ip=91.218.175.58
Received: from mta0.migadu.com (out-58.mta0.migadu.com [91.218.175.58])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C578E606A32C
	for <linux-ext4@vger.kernel.org>; Fri,  4 Dec 2026 06:14:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C578E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dgTxompA
X-Envelope-To: linux-ext4@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=G8aDE+RwJCmm6kGmtHENWakIwKJaDEyt8L48H1Bjd5U=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796364851; v=1; x=1796969651;
 b=dgTxompA28W1q5cRu8Yn8USAng3j9dj2edmub0yN24wyXRSuPE5yLXHyKDPJoXSHNt91U6lS
 hMdZYgcUXzAYaeC3rV+pZRj9x0kEKVtuArxGgMzRlPU6UwYNLxGIDfdm5iH36YuEJP7mbCl3zVI
 nsvBAdG/Rk+oNkZNCr/P2VgM=
X-Envelope-To: linux-ext4@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e3105e3498039673;
	Fri, 04 Dec 2026 06:14:11 +0000
X-Mizu-Trace-ID: e3105e3498039673
X-Migadu-Flow: FLOW_OUT
Date: Fri, 4 Dec 2026 14:14:02 +0800
From: Mengmeng Zhao <mengmeng.zhao@linux.dev>
To: sashiko-bot@kernel.org
Cc: Nitesh Shetty <nj.shetty@samsung.com>, dri-devel@lists.freedesktop.org,
	nvdimm@lists.linux.dev, linux-ext4@vger.kernel.org, tytso@mit.edu,
	media-ci@linuxtv.org
Subject: Re: [RFC PATCH v3 09/13] iomap: don't ask for a buffered fallback
 for dma-buf iterators
Message-ID: <20261204061402.wtqovkkwozxn2ww6@zmm>
References: <20261201155938.3028275-1-nj.shetty@samsung.com>
 <CGME20261201160304epcas5p2520289c43ce1b624d18948f74f14a601@epcas5p2.samsung.com>
 <20261201155938.3028275-10-nj.shetty@samsung.com>
 <sashiko-outbox-243800@kernel.org>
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
In-Reply-To: <sashiko-outbox-243800@kernel.org>

On Tue, Dec 01, 2026 at 05:16:50PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] iomap: blocking -EAGAIN on -EBUSY in __iomap_dio_rw() breaks
>   XFS and IOPOLL
> --
> 
> commit e6c38297f83152550306506a0aa0d60de11399b1
> Author: Mengmeng Zhao <zhaomengmeng@kylinos.cn>
> 
> iomap: don't ask for a buffered fallback for dma-buf iterators
> 
> This commit updates __iomap_dio_rw() so that dma-buf iterators do not
> return -ENOTBLK to request a buffered I/O fallback, instead mapping page
> invalidation -EBUSY failures to -EAGAIN and zero-progress -ENOTBLK
> callbacks to -EOPNOTSUPP.
> 
> > diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
> > index 1cd907204501f..be7f3ef57d8a4 100644
> > --- a/fs/iomap/direct-io.c
> > +++ b/fs/iomap/direct-io.c
> [ ... ]
> > @@ -832,6 +834,13 @@ __iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
> >  					 * the caller tries again.
> >  					 */
> >  					ret = -EAGAIN;
> > +				} else if (iov_iter_is_dmabuf_map(iter)) {
> > +					/*
> > +					 * a busy folio is transient, let the
> > +					 * caller retry the direct write
> > +					 */
> > +					if (ret == -EBUSY)
> > +						ret = -EAGAIN;
> >  				} else {
> >  					/* fall back to buffered write */
> >  					ret = -ENOTBLK;
> 
> [Severity: High]
> Can mapping -EBUSY to -EAGAIN when IOCB_NOWAIT is clear trigger an
> ASSERT failure and an infinite loop in xfs_file_dio_write_unaligned()?
> 
> When IOCB_NOWAIT is not set, kiocb_invalidate_pages() blocks on
> writeback and returns -EBUSY from invalidate_inode_pages2_range() if a
> folio in the target range remains pinned or dirty.  For a sector-aligned
> but block-unaligned blocking direct write in XFS, the exclusive retry
> pass clears IOMAP_DIO_OVERWRITE_ONLY and assumes -EAGAIN can only come
> from the initial overwrite-only attempt:
> 
> fs/xfs/xfs_file.c:xfs_file_dio_write_unaligned() {
>     ...
> retry_exclusive:
> 		iolock = XFS_IOLOCK_EXCL;
> 		flags = IOMAP_DIO_FORCE_WAIT;
>     ...
> 	ret = iomap_dio_rw(iocb, from, &xfs_direct_write_iomap_ops,
> 			   &xfs_dio_write_ops, flags, NULL, 0);
> 
> 	/*
> 	 * Retry unaligned I/O with exclusive blocking semantics if the
> 	 *DIO layer rejected it for mapping or locking reasons. If we are
> 	 * doing nonblocking user I/O, propagate the error.
> 	 */
> 	if (ret == -EAGAIN && !(iocb->ki_flags & IOCB_NOWAIT)) {
> 		ASSERT(flags & IOMAP_DIO_OVERWRITE_ONLY);
> 		xfs_iunlock(ip, iolock);
> 		goto retry_exclusive;
> 	}
>     ...
> }
> 
> Returning -EAGAIN on the retry_exclusive pass trips this ASSERT and
> loops back to retry_exclusive indefinitely while the folio stays busy.

Correct, maybe just return original error when the iter is dmabuf 
without the EAGAIN convertion. Will send a new patch soon. 

> On an io_uring ring configured with IORING_SETUP_IOPOLL, returning
> -EAGAIN to a blocking io-wq worker similarly causes io_write() and
> io_wq_submit_work() to spin retrying io_issue_sqe().  Leaving ret as
> -EBUSY returns the invalidation failure directly to the caller.
> 
IOPOLL can't be used with dma-buf, there is check in __io_register_dmabuf
and return -EOPNOTSUPP.
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261201155938.3028275-1-nj.shetty@samsung.com?part=9
