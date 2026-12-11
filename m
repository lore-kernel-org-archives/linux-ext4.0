Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976323;
	b=Awsj9DG+c5K0uCb3h03ItjFHnV2pLsVueteGNoz3u6KHJBArr5598PDMQPtIVFz0emCz
	 o1Vg5oWCaxp2LA/Zot7ZGTpConp0uVgSgYXXo67i1xFr6B03r5PrzI9JDAA9RHu9OedIN
	 rv3qj93JJ3GgzrEOGoKd/j1R78dGLBtFvfRYkzNt3ea2byJgXQ2kBcsJjccxTbR832SiU
	 pG6F1hMIYFs3D6n4tpPK2B4bmUO+B2Af4jqSTqLcHf33+T227mg4RdNbkjdmXw5WBpSyD
	 5nCGVUIKjjVoOD8kjqzTWDo4Er7ICg5/FF2EhiqpBh4MEk98Dhx98+N5EE05EikLYIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976323;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Cfv2kU5QoeAX7qCEUjR89rx4qKXNmgTVBO7v6sCBtHI=;
	b=Bkl0lWbrFSBRAX3YcsiPYQxUES4LpK+WMp+eWwmLHl6iu3OhFm+YtP5v8xv9DF3SRexC
	 92y1Q3CMoNBQAO2LqoH7ajqsqrdbjXQSSq7FvFHkxvxR5u8uqDQTDPIKLKDrd0XwO3/tF
	 /N4WwfKhZL4T+9CNwXwmWpNjAYiHlec85eNRNFzCm9+aNEwUprGWEuERX7kePQlQdFtNr
	 Nas4K6NRY1NNKlKkCG/StWC+Tqb7e2PbZ7pyJ4zJJh6inpWkEbSqHOd4fFgb3N2Uwl3eK
	 poqno+xoNmfPuTETNaYbKn2Yf7if9bMWz4QB4IJhqz/+H7DsCDB7Vjk0XOi+smbL7uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gs7NDZrB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08670606A31A
	for <linux-ext4@vger.kernel.org>; Fri, 11 Dec 2026 08:05:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gs7NDZrB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C1A11F0093B;
	Fri, 11 Dec 2026 08:05:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796976322;
	bh=Cfv2kU5QoeAX7qCEUjR89rx4qKXNmgTVBO7v6sCBtHI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gs7NDZrBLmJf0yo5/j5KwV0DFGvX1AmNnfj/Tgq6+Zs6r4IPdjWSh+AOgG/Pv+xAR
	 dRWN2xNWAWDW/xfErY6WRiKgM/YX3XPe4aeAx9MOzenR3z9c2l7b+I5+H4YsEkRmg0
	 w3/PtxBoSpgVti2G3Y1FFUnMfWRLmWqaCRmABhUZmPTGvJzjOsROWp2XcMOvVFGvR0
	 WwQJCQf2caueBEegwc98w7lstcZe8hc/OFkYlw46oFnNPX3cNEsJoUpSTcbJJg4O1g
	 bHt8/0CKaSfpOvmEtFTyuHPJPOPHKlmX4lLdv981B2xhDRw+qTPWBHQUnUP0sV+S+7
	 YdLXSddJOXUgQ==
Message-ID: <sashiko-outbox-262840@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] iomap: don't call sb_init_dio_done_wq from the
 simple dio read path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christoph Hellwig" <hch@lst.de>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261211075044.4000714-2-hch@lst.de>
References: <20261211075044.4000714-1-hch@lst.de>
 <20261211075044.4000714-2-hch@lst.de>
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
Date: Fri, 11 Dec 2026 08:05:22 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211075044.4000=
714-2-hch@lst.de
