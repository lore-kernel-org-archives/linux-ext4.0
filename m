Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045963;
	b=SIptqfVezsSS4KKjHouwBPr+sYX5MhLW0BLGvVoSI2eDfIG15hwd60anFL57+02y1u1F
	 EoH2OwY3RrgzXvQFzO/Hi+XLtiIlqPXeR6YaKF9YzDSZ3cJ4p5cioz7es7twKxbTNdMM2
	 TQ33St4BXiQz7+50+STRj/D1+B0h7NUyzqFjTH7b1FYCNYFujlgv90owqnr0g4rdYeH6B
	 qBSYQInxxZ4Ut9z6pf2RSd7vxjQBaJ6wzOhDa7qjUMQo1yxbQ7BzIcL4BMyFtkBu11DIx
	 0uKt8/HWyTtwA2hEVn2s2oMhHejFNhQYjhC1d5dZ9G7AiQRNqJ6FgDbv9dwKVUj50KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045963;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=aOivmBn6o3Afk6GqAJLaKenbFLSrMJukLQSAWh6Ef1s=;
	b=KVnE9L7IgpMPbVutylTZb9dLeM/VckxoUVouwRNJaLkKDRytrjWOswIz2AHWpQY1iIj3
	 XXnGDNP045tlNzSAI12exIy/JwgvC7816MNniysrhmrHtUBKkqe1pf39hv9ohYyW1nVlY
	 hK1GdGMc0Ab6zENNUxBdCdqFEYJ+NqkMQoe2ed5xrSr6jnfV3tqLaKBgCbpX3RdPvqPk6
	 +zSAt6nDMjgZJaCWV8tisfG9S3J4v13Bc29W/K/rtWpcXtD9ix1V1TyURT+TKjrcgW7wK
	 iIcj0tOa/r0Zt765gc0/aoaxgj+kG07mc/pzw9OdfikAeFWMsAc4Fp23h1s/mfDXsWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VBuZp7vs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E576606A329
	for <linux-ext4@vger.kernel.org>; Mon, 30 Nov 2026 13:39:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VBuZp7vs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB6031F0089B;
	Mon, 30 Nov 2026 13:39:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796045962;
	bh=aOivmBn6o3Afk6GqAJLaKenbFLSrMJukLQSAWh6Ef1s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VBuZp7vsMJ8aPI+DFJVmLtonzUhLAuei1DtCYfVXGUP2IciYTAPxM5zsaU1EOsVCz
	 RjrMQi/jwb4Nl0uMbeq6u8aEv4/c2e73Oq6KL4Cixb1ZKx31aVAzLTm3I+GCbMmHf2
	 GfD+mcLAu9G56uI0y2roV8XWdqsrNEKO5n3BpNqfjREfDR9EQiICNoXnpwqvGxkvQX
	 PZ0EUP0RI6QsnON6JdmEp7Vk+fquRJAL3jztq3J8/f35hELM6UV65crJ4K/PsUy32o
	 tIXzY1plsjSY/XykR77sy1Hrgcy/u//Wxkdig/sXB4uJXp2EzoZj7toQAXW8wQUsZs
	 RxiRtW7VmjvJQ==
Message-ID: <sashiko-outbox-241279@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/4] ext4: don't fail FS_IOC_{SETFLAGS,FSSETXATTR} after
 applying them aka things that fell out of my uapi16 library work
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261130-work-ext4-setflags_migrate-v1-0-80f1875cfadc@kernel.org>
References: <20261130-work-ext4-setflags_migrate-v1-0-80f1875cfadc@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 13:39:22 +0000
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 4-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-work-ext4-=
setflags_migrate-v1-0-80f1875cfadc@kernel.org
