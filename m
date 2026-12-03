Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288477;
	b=V1bVYr3cgzx675Qchd28dW0RwDzvMfp27Ki0yPFYDmkRd0oUPIMDBDMKi8DmHC2Fptre
	 2oS26nePs3WPkApstGE2JrK1QGDvy/P1fWSVhYSgSO9tjBi5Q196NHbr0+CQMc3Y1AROn
	 LMzc1nHsJ/S57VGsdiNWMZ/a/toFXt+em5ymI58tlE1bD+iD7eJRNsHE6+DF4GhL9J/q/
	 3CsdlzRAJV2zUpL22jJx0ZSe0MNGQ8wULw5UYSfmt8CNEgmiHb9f71Z3YURxf0a9e4Ay4
	 fC3lPTVEoEpkes3s1nhZYcmL6GcOPBV955y71KoO0gwzNmjcf/NRvVtJsMeSpTgm5ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288477;
	h=DMARC-Filter:DKIM-Signature:References:Content-Type:Date:Message-Id:
	 Subject:From:Mime-Version:X-Lms-Return-Path:Content-Transfer-Encoding:
	 To:Cc:In-Reply-To;
	bh=jHNaRfx2KqPjprSixL7usIB24AAk68IXbBmBak9Bar0=;
	b=U4kanhuNA0YuB44a5RRSATlKVEHsa0sJORfxfQBw2Ctj5cMxxA8YWJlecDsZdxpX//Vv
	 PzweZJTYIQhX5vUHlWryS8mUWU7Y/QbB3tA5mjKJqz6///QNFIc77xblvXsylVfDHeaCN
	 6gBVhtUG8BlCLnatnadFj8Q6y/BIa2xPdRG3oX2+QeOqqe+tMmawMr186SkTpBGu6en/Q
	 nSb5SjbTr7P/ro+K6CI88gbjj+pKUg0d277cjxBq9o7bl0Tk/T9JayqpLGtxDCKnYVZjh
	 VQiwPhCy2jzUatbWplPcF1SyfqZnF0KuReG/3f4HcH0yrFsnpr60LlIt0Cx+K6Yn3Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=PDWVUvyH;
	arc=none smtp.remote-ip=209.127.230.115
Received: from va-1-115.ptr.blmpb.com (va-1-115.ptr.blmpb.com [209.127.230.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 219C2606A322
	for <linux-ext4@vger.kernel.org>; Thu,  3 Dec 2026 09:01:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 219C2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=PDWVUvyH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796288472; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=jHNaRfx2KqPjprSixL7usIB24AAk68IXbBmBak9Bar0=;
 b=PDWVUvyHWy3OhU2pj0YUwmemeo+vPDaHev4QIHxlm2NzcmduER1SsA4kTH28xmHx6MXx/N
 EUI138MbXjKCA/hNMgdTAx4a/6RgjJxJZg1/JmR57kqiHKE1rGZ4L5dWVPgoGnBNtlFbMA
 HmbXQLQ3jL/TkEGyso0do6svIfv755Ui2Xu589zuZmrHOm5jjOOwSzAYf+88wKEhNuaj01
 DmkZ1H7o1QZDsuK+dRa4gHTxNsAN1Z6a/HqvZL/iovS/CkRLQNpr8eJmNhknAEThdBeEs4
 l1JapgxilQOuHRc5Eced60BInYaNdvQ/7+OzsavD7lh/0nof0tGVd31rI/wI3Q==
References: <20261202121922.1633960-1-changfengnan@bytedance.com>
	<20261202165105.GA7048@lst.de>
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 17:01:04 +0800
Message-Id: <d9210bcdf73fbe1ac8b6ec132865609a3ed68688.3db8bddc.2255.44f8.b2a6.62152dc8c860@bytedance.com>
Subject: Re: [PATCH v2] iomap: only poll direct I/O that is a single bio
From: "changfengnan" <changfengnan@bytedance.com>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+16b112fd4+162b58+vger.kernel.org+changfengnan@bytedance.com>
Content-Transfer-Encoding: quoted-printable
To: "Christoph Hellwig" <hch@lst.de>
Cc: "Christian Brauner" <brauner@kernel.org>, 
	"Christoph Hellwig" <hch@lst.de>, "Darrick J . Wong" <djwong@kernel.org>, 
	"Ming Lei" <ming.lei@redhat.com>, "Jens Axboe" <axboe@kernel.dk>, 
	"John Garry" <john.garry@linux.dev>, <linux-xfs@vger.kernel.org>, 
	<linux-fsdevel@vger.kernel.org>, <linux-ext4@vger.kernel.org>
In-Reply-To: <20261202165105.GA7048@lst.de>


> From: "Christoph Hellwig"<hch@lst.de>
> Date:=C2=A0 Thu, Dec 3, 2026, 00:51
> Subject:=C2=A0 Re: [PATCH v2] iomap: only poll direct I/O that is a singl=
e bio
> To: "Fengnan Chang"<changfengnan@bytedance.com>
> Cc: "Christian Brauner"<brauner@kernel.org>, "Christoph Hellwig"<hch@lst.=
de>, "Darrick J . Wong"<djwong@kernel.org>, "Ming Lei"<ming.lei@redhat.com>=
, "Jens Axboe"<axboe@kernel.dk>, "John Garry"<john.garry@linux.dev>, <linux=
-xfs@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>, <linux-ext4@vger.ke=
rnel.org>
> On Wed, Dec 02, 2026 at 12:19:22PM +0000, Fengnan Chang wrote:
> > @@ -729,6 +733,7 @@ __iomap_dio_rw(struct kiocb *iocb, struct iov_iter =
*iter,
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dio->error =3D 0;
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dio->flags =3D dio_flags & (IOMAP_DIO=
_FSBLOCK_ALIGNED | IOMAP_DIO_BOUNCE);
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dio->done_before =3D done_before;
> > + =C2=A0 =C2=A0 =C2=A0 =C2=A0dio->wait_for_completion =3D wait_for_comp=
letion;
>=C2=A0
> This double assignment to dio->wait_for_completion is a bit confusing.
> What about killing the local wait_for_completion variable in
> __iomap_dio_rw to clean this up a bit? =C2=A0We can also do this as an
> incremental patch.

I will do this as an incremental patch. a little busy now.
Thanks.

>=C2=A0
> Otherwise looks good:
>=C2=A0
> Reviewed-by: Christoph Hellwig <hch@lst.de>
>=C2=A0
