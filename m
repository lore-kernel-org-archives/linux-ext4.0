Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818295;
	b=f0OHj2nnjdo0pubXHmy7b13HQrxdowrb0hkC81ph/NLVWjys83LJE3KuKAM+TIYimh0p
	 ddRZBo0KXMQ8yFi9PobihGUCD3WOhPCoo8KQsHcYuYchOehjBmR0qnnmUbxF7pO/RT2Ju
	 ej2hGnyoR26IX/26CfLeim3D2YtAd7ZV3IAkrpPCZ+xVDOyg1OZaBG2EuuBFCY/bOxr4k
	 9S0H5visM3rUFHxr+9/Dr++sGismL/4P87SKWnOxaruy0p2M7toRe/axmTnw4yONlov2u
	 eKlkwpEJomPb3RZrLeWeLHz24as4rat4eEHdYzhQBx2NhqpewgFj3+LIKT9QZr5s3kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818295;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VtPs/II3BXJsKqbOeV+7THMitwje9xAMVNA9HZsK2TM=;
	b=gqhTIBO6XgdpqUq5865GWORxApxui3FX1XHa18I3TWtaM6TqlSZp/Ot0ExXzNRhV97nZ
	 siBcUX4RAA/j88tIf0EguR8CKADvXC5KsE4K60JW6ISHGuv9Un8TKwFls9xa2gsvF1FPl
	 akWaLJWyzsHnxd08j5Dm864p2TMFqpGyzrn9ySIjNyvS96rZZ8mmWlCF1KKFcr+92b1ts
	 xNwqev4maWtVY3c6gt66ec+lbTHzkDH2bBGeH2w2EcsBHMyp+BS0roJkiQ+4VlLyQvVwr
	 Vap2IvmuMg/qxyUN4f8etNkt3jbRl87Zlhq3Cc3FvlhJ0XLY9IAwgTbiPaRY5CSlFPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c0kqvjhv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7EE0606A31F
	for <linux-ext4@vger.kernel.org>; Fri,  1 Jan 2027 15:44:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c0kqvjhv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 470B91F000C4;
	Fri,  1 Jan 2027 15:44:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798818295;
	bh=VtPs/II3BXJsKqbOeV+7THMitwje9xAMVNA9HZsK2TM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c0kqvjhvH1elEKwFhFxG8UiCOaT23x53cSzvUr2d/R3FylGz/EIhQZ3ZXXKp66Z3+
	 +W9NnV1REGp5Z4EMRYeBAnNqoKFusx2dcJUQ4UxCkfuJLgUXQ4e9Bvu9GPIAA4YGPq
	 jPRwwP6cD7Sm7s5KqSyqCer4tr4mNakV/O9wdPkICH1qwxDoGs+tp4/JxpNMcKLVPc
	 D2x5yKDIe3Bth0CK57ZgvtC0YW7eNC16TtaROSExRgnNOXGCVG/OHAi9N+r33gNViZ
	 gYD+1f4BAbPuHma0kjX/OUtnmN3vAfy2Sw3hJU2a4BJOy3YaY6EHbkTpOvExuBW+Py
	 t6G7xqL4YIVEQ==
Message-ID: <sashiko-outbox-294830@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/9] ext4: fix data loss in inline data conversion of
 regular files
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?UGV0ciBWYW7Em2s=?= <petr.vanek@e2b.dev>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20270101151032.1913906-1-petr.vanek@e2b.dev>
References: <20270101151032.1913906-1-petr.vanek@e2b.dev>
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
Date: Fri, 01 Jan 2027 15:44:54 +0000

Sashiko has finished reviewing this 9-patch series:

- Patches 1, 2, and 7-9: no issues found.
- Patch 3 ("ext4: wait for a running conversion in ext4_convert_..."): 1
  potential issue (1 Medium)
- Patch 4 ("ext4: restore inline data when converting it to an e..."): 1
  potential issue (1 Medium)
- Patch 5 ("ext4: retry inline data conversion on -EAGAIN"): 1 potential
  issue (1 High)
- Patch 6 ("ext4: convert regular file inline data through the p..."): 5
  potential issues (1 High, 3 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 3-6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101151032.1913=
906-1-petr.vanek@e2b.dev
