Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145652;
	b=n/YezfSCeKzq1KeUo/kacc5xSDXg6sSY4BlgXuY4Q3iH9aOhK++nJyevavIiOjc18CmC
	 NYBCXFJnJf3sdMhEijNS66LCuHEPcJrKoZJK5+FXMXzw6qd6xBIwDA2hBeRXBccipHfX3
	 l6mKGwviPhAxFT4r7EkbTlzwrH5jZ1Wj1xPgppe4Nyz3rnndlFf96+1cYd9DGUylubzlp
	 xe7b/WFoIkvOOekTXG25bt0/dJyRZzvBxG7MmTdGy1sEG3agp2tFUAIY7kdaNWzc+Vyk0
	 qR93pFkxXfmgIC/t9mYOpuxYHxTSi30PqdoaZXGi3PmZrZhUr37sAsQuvmLIO9SJAOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145652;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=yl56X+D+EZKTlS6jLzOsf+jOSiXXY1YYK4rydoRY/TA=;
	b=oZkoWeFqaQRavHyOBmpK53Lw6lvArVM1XZIOf/l8nWE6Y18BEBfwApFO8D/A1bLSjyTp
	 1AF9dczPNwWj375NXS7IhIOTC8eYvrTI9BiZDzc/5I5VWdStw2YHy/vgzzFnQZqdXeiSC
	 2e3gItYChcHeZRuJfwonxa68kYjtYxntfJCzDgbnBZza/GmAzDDYqDxVEaIK0Z5kdGje7
	 hzjqSmPuq5g+SdHJ+8UTFyj2e7LfSynZ2YjgYgLd0w7FuXmQqw1pHgRCt4OJBTe4MaLdr
	 59sM7CSH+v8ABFOoYOXCk7EtfjGaTvdDnXtoWCALsaDDgmBXz9M4gG9k8k1ZgOz8EHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H42VwrcZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1584A606A327
	for <linux-ext4@vger.kernel.org>; Tue,  1 Dec 2026 17:20:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H42VwrcZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A84C1F0089A;
	Tue,  1 Dec 2026 17:20:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796145651;
	bh=yl56X+D+EZKTlS6jLzOsf+jOSiXXY1YYK4rydoRY/TA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H42VwrcZbJIaxQzQ/jS9LkBXuDcFo9fzLCK3q6WBDKo7vTFljMArEMHtpxdCPRNvw
	 p/jobwxACdV1VqunJEI+k4uoptkzZR+IzcapwxUGS36kJMeIGxVJqOaUJcAQaZY+SC
	 zZkMAL8L/qz5olbEf/FVAgZQgBRmxjpUIQi28MU5eym8g/v69ybbul9sTDckAshGqW
	 RLmQWpkA3kpXojThUHTQvlp4gV02zLOwVKUXYud982bzWZNtv089tI6w19m//Fxyb/
	 kcT2+YQaA3Ae2EzsSQNotJbbmFcjEs7SSHZB85HG2r37dDRwgTvjv/mOIK9EKlyLRo
	 x6+dAwlcyn61Q==
Message-ID: <sashiko-outbox-243810@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v3 00/13] fs: dma-buf direct I/O for XFS and ext4
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nitesh Shetty" <nj.shetty@samsung.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261201155938.3028275-1-nj.shetty@samsung.com>
References: <CGME20261201160117epcas5p2ec8720e93d2041c09b70d41eed40efd1@epcas5p2.samsung.com>
 <20261201155938.3028275-1-nj.shetty@samsung.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 17:20:50 +0000
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 13-patch series:

- Patches 1-4, 6-8, 10, 11, and 13: no issues found.
- Patch 5 ("io_uring/dma-buf: switch to tag file filtering"): 1
  potential issue (1 High)
- Patch 9 ("iomap: don't ask for a buffered fallback for dma-buf..."): 1
  potential issue (1 High)
- Patch 12 ("xfs: support dma-buf registered buffers for direct I/O"): 1
  potential issue (1 High)

Detailed reviews have been sent as separate replies to patches 5, 9, and
12.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201155938.3028=
275-1-nj.shetty@samsung.com
