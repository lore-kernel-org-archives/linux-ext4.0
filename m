Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116643;
	b=4xysNwzkHV1w45iOz7JubnLh7j7UeR3lkB43RU05dbeWroDiP36kB4zi/ZqwpIos/5zV
	 /J7OJBDPgltxqh4gzSXA2QEEnunFvqzHrN781z1bETnTZ7LIdYoHql81sdZzLdxvJqkEQ
	 bozROtadptmVtzR8LywBdno5t6kQ+qNCpEG3SuBxlgIhT/Vtle9Xe9XbVjvr0r0qUw1Xt
	 qOdyL6JgKas9DYw3uXXR+mRi4Wgr0nr65fyBOrQc+EHKmkP22MwK2Bwx/dG+rLWi6LAN6
	 gLlV4gv+8qtz6cZotNFMS9T8DciNz2qNVwF/OcsWUFA1cEhyAg/r/Odf+nxrsIwalKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116643;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Op1aoVSNVZ8VADX4zST/nxlA2Etk6oJSBExDVoU0XCg=;
	b=nnDFms9TDzmEGz5NH0OAxXt4bx68xU8nYgqMwtgHQg3o+Th0LcBhGaXRM+bsNUPyqin/
	 jeclbGPHEWktBxST9QmrSRwo8k2Xb/BwjIYCqHEApi/CX/HJL+6VaA8NMKPZKTcjkrF/Z
	 hpFYF7nziO5oacnHB2zJidJanVWUs08MJujEzPPMoWogyNgWyZkmxrDJAdfXJ5tUWgJuP
	 k4E7ZJ9kYj2NnEeLg35RUhVguaWIKnyZAIR1o0NTibJi1tCNZkqUWRZ8n2ZXwJwSP9cQR
	 9x0kig1Fu79eH79xnOYWlSlk347dzOGW+WsI1rJUAxaGcd+QhCcjYTFt9skG7RTlcgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MGsVRwc0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBCD2606A320
	for <linux-ext4@vger.kernel.org>; Tue,  1 Dec 2026 09:17:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MGsVRwc0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DF671F000C1;
	Tue,  1 Dec 2026 09:17:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796116643;
	bh=Op1aoVSNVZ8VADX4zST/nxlA2Etk6oJSBExDVoU0XCg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MGsVRwc0W4IAhveOVgpcH1Pex53XBhY8jEcaCoqPwuoqDswlrLsXxybmenYy5L3A7
	 9AD0dWfGnSQjDoM51CvaR/36h1SZgoLaIW54En3pfSNE8hFSCkDOGMqc9B9sANpkoD
	 a1uGOrC+x9q3w4qPbb0th8vVQ1jU8t8CFnsSyAjQ83hW7treE6A9I3tQtrAzWO8inw
	 XOHHfOlp9rgL/uFJXVWeZEQcuqYIkPvVWAng3TBmrHul0uh+jFl9HLtAdqT80bRvBP
	 W/U+i3SBqgdMCxJPylc/ecCErcj7X6C5tdjQzrLTj7fcGQLHsNypKL1Kr+0uA8tfmx
	 gMxgOFYjhxKQA==
Message-ID: <sashiko-outbox-242947@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: kunit: reduce stack usage
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnd Bergmann" <arnd@kernel.org>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261201091507.876226-1-arnd@kernel.org>
References: <20261201091507.876226-1-arnd@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 09:17:22 +0000
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list

> From: Arnd Bergmann <arnd@arndb.de>
>=20
> The new kunit tests trip my build bot testing with a slighly reduced
> stack frame warning size, as there are some very large structures
> on the stack:
>=20
> arm-soc/fs/ext4/namei-test.c: In function 'test_namei_inline_dir_lifecycl=
e':
> arm-soc/fs/ext4/namei-test.c:1870:1: error: the frame size of 1616 bytes =
is larger than 1536 bytes [-Werror=3Dframe-larger-than=3D]
>  1870 | }
>       | ^
> fs/ext4/namei-test.c: In function 'test_namei_dx_index_level_growth_and_f=
allback':
> fs/ext4/namei-test.c:1807:1: error: the frame size of 1616 bytes is large=
r than 1536 bytes [-Werror=3Dframe-larger-than=3D]
>=20
> Change the largest ones to be dynamically allocated, as they
> are in a lot of the other functions.
>=20
> Fixes: b82144c319f9 ("ext4: add KUnit tests for fs/ext4/namei.c")
> Signed-off-by: Arnd Bergmann <arnd@arndb.de>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201091507.8762=
26-1-arnd@kernel.org?part=3D1
