Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798442126;
	b=0+AwKaNS7CI77l5Ywvz4AmfI0w6wwX8qjSPnsBs+MSsQsNQvNPtLQxIOQ1rBtWNVThHK
	 yqhDsjaSc0Fk89x0n8ySjFHF4V+f4PVPMQOxK2kKjizZTaSOgbZjnk37+X9hGF6uCoLMq
	 n/JYij3CNx8Y/Br35HWb+GUB/dgSnp2kVpHNb6zXZdPq/oHq3z+3DJZ+BVhqkDJDAFZBd
	 lBsOmCuUkRsbCSFqgAVFHs9UwZaefXNUNBvtGomXGfJXLrZ03JcJLxy7IGeX3GpZ8zQD0
	 PyX+QgyLPDHa52EU1Ne5Ate5IXGn5JncY3MQgCMFaHWEbS1xTlfYv8wGk4suL/1woKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442126;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6NtfuUct+AwaQi1Rl8pQDBdj/p2WEVQ2r10PuRyWYoY=;
	b=VPcPMMsnjB/+yxITKXZcirC5WqssXvvu9qd/F9ndUHLB/TJSsGsgI3bz3wDjTRLdWrf3
	 xsW4rppzwIeYmkXXfhqlDUvavHz6XWd8eRJhDabNPvNAsTA1c03V+zPiJI+ekGD+QMHpG
	 KTyS4SInwBIlC9slnmGulcweQESdtWFDgaDP9xyW7nCvVaFmIKng05PWYdcOgiiJV9eRT
	 JQCRyhGS6jRmcSIo9oUDxkKqB9oc7079AGrRLB6iVmloTWGLN17u0fWqtlB8rKXCqQZ1C
	 sBo/5Kno/e22c7ska3fLYjQW0sBrHl5+4/23YIVIOZsRPv7jVeMcqz5qhQSh1YcCg0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxycIAgL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFA52606A31F
	for <linux-ext4@vger.kernel.org>; Mon, 28 Dec 2026 07:15:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxycIAgL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C9AA1F000DA;
	Mon, 28 Dec 2026 07:15:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798442125;
	bh=6NtfuUct+AwaQi1Rl8pQDBdj/p2WEVQ2r10PuRyWYoY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AxycIAgLB04ubInv+1r0r01H0vPxNAl2bJTGScSj4Ui1n9UU0rd2rT/hCV3f1yu5r
	 wYVj+Xw4PoeqPIwFUCaZQbsTpszIbVA8tJccS7ZQq3zPBj/u0wmLIxOAnE2my/eHB8
	 LYbaEfo3Fk9rL8Dqy+/H7oHBfsQ38XcPOWV20DxQKYpFosRAjkZRyo5kpJyR0/f/Dh
	 TdUOX6h+e9hXfPNq9DjpvgAQ76H4Mg58q9q04XHj7P+Qrd88Bi2/gSmI7PPD7gdOWj
	 3+as6qAxNebE4agIrEun8SG44WJ4sRmbsWq3+XI51iFh9qHODOz1KQzH8fw45M9jOP
	 pqO04JEeIuiQA==
Message-ID: <sashiko-outbox-290102@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] ext4: avoid synchronous writeback wait in
 ext4_nonda_switch()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Diangang Li" <diangangli@gmail.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261228070509.2988045-1-diangangli@gmail.com>
References: <20261228070509.2988045-1-diangangli@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 07:15:25 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228070509.2988=
045-1-diangangli@gmail.com
