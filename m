Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376905;
	b=f4ZGtYeqj1mNnlIQLmEkhhhjzwgoh+4/7uVGRQHoMfSCM5syJ1+sggH6b8XO8nV4/1Te
	 OFP669rstJnV3ugxP3XkguHuNt1EhWASxw8qyD/5aiUNZjmgF2JuWESV4wPba6fHSDS2j
	 PK2v3mg2+WmXldFZl+Zksg5WmziLa9nsCT07FO3pfz5wwiCAyqzTNHL61EXpGvRKrJGJq
	 jSk0z0ZeLAqRD+sW2o/8NjI8MnSuS5G3jZCmRPHPQ50lZhQzv9KJg3BOdtOde2xO29o/m
	 epHW+6HQZA2VtSiBMjQ1Vq+Lis2RJpskbyWX6xRIMOH/fG0zHcJJyZCBGJrq7ba3iTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376905;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=+jK67p1IVhmIlMbbIM5s15+nAZvK6gu3pL2ibzMcu3w=;
	b=sTDZPq+Lls1a2WApDfqj9bAAQT0oGU537wIzFCzVkMS8d0yAyIdg3b5ervgq51iIzE1b
	 5V5m+jz6sHEPVTPLd3qC4BOghXxuZkiTg7SrHz1y5AddHnAZIxvDTstm9QhN7vjjCaRgM
	 TGv57ngM+KSBUx2l5Eydv6B4HKHg7X9hKNvSjVTQ60FY0q3qr851fAyIIzQBAuwGfZTqv
	 nu8ydfyt5LC7u4soHNDCVpFjVBpdRbXTrNOmMzyzW7fBxqXdIz1P4nQV0qblH8zwFwBsJ
	 IV41913aD+XspbfdgcO2lhDLOxFuwSqyFVuyJFEKqB3p10LzCSAWTizvFvxbOfHX1xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n2l1tl6i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0741606A330
	for <linux-ext4@vger.kernel.org>; Fri,  4 Dec 2026 09:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n2l1tl6i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 850B71F000C2;
	Fri,  4 Dec 2026 09:35:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796376905;
	bh=+jK67p1IVhmIlMbbIM5s15+nAZvK6gu3pL2ibzMcu3w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n2l1tl6iU52I0/lBo/Doir6jBSB776Dwj490lOEFfyzTiZYt233ydfz/XnkgMODpB
	 RC1F6Tj+BUZjvSE7UwD2eoQHNyQfdzZAH3LMpyOYESklQ+j05XUcOqwbP1dIqm7NIv
	 v+91IhDVMNeCGTpt0uSOkiaxCzsomDf4/uf3ERf+Cj7iHL3LZOydnw9XLF0ibUTAF3
	 M7jW4/KQHzLoAaqH560vN0NcGNrn/oC9Cxe66rZOOOmpsz98M0huN3rHRWEFTEQydK
	 /wmZDfTjr1PDxWEl7H+vJVIJHrWjQEKwIC17RdGxysGdGpbwGwkKt5jH2Q5gEhQ4Vf
	 2CIIsM5e/vXDg==
Message-ID: <sashiko-outbox-249521@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] iomap: don't call sb_init_dio_done_wq from the
 simple dio read path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christoph Hellwig" <hch@lst.de>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261204091101.2533591-2-hch@lst.de>
References: <20261204091101.2533591-1-hch@lst.de>
 <20261204091101.2533591-2-hch@lst.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 09:35:05 +0000
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("iomap: don't use struct iomap_iter for simple dio reads"): 3
  potential issues (2 Medium, 1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204091101.2533=
591-2-hch@lst.de
