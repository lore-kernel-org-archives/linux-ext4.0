Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882133;
	b=kqDWOeJtB/YF2BLQ5CTRG7r7V2aCr4xm7wU/bp/1NMU4c4uUxfCzfpRjVWY9VUHJFCtT
	 0dXn0+A/zYLk7KcoxSSTzDkXP80wXesXOrXq1QykukNlx2MQKUeRfZtDv6ugKoHS/id38
	 rGhFx4PKIB1LwM3e4aGNx2NrkeEzCJkSXyeRGeWnAokZy9jcBg3jh6qoYTm+PIQ5mWPvl
	 1gg+oPZW7Mt3QJoD5j1VoPU/GYNJl7RvuNU+GkNd66zF6sbpi8hwkyqgZja0SqPI8fPhC
	 lv8yJkveyqxyvMMUMnTDrRJZxG7KhUHdO2JdPtiA/+RRgwQtgqZEOKtIgqE62KfyY+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882133;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SrDttOfSPQgvq9eGQNlZUS8RU1OFUjH303stVG3QvP8=;
	b=5c4jFcJvm1WFFCsoEa2F2VDewYCjzlQP7OlfK0UbefGrbLxbURnk4Z/MHJZMMeDFYVnH
	 IviCouLEgHPLstV6KjqlSTEfNIXnSYAXzf/RN9tJnCaEUomyvuuIfsjXPWP/a/SJxj9cV
	 s9RqAb5lK0B5TLPC0c5Lwsxi7uiLlmKyV3eB/FgFwXJfrzzZFYXssgUvXTMKrUJRXnIW7
	 F5FHZS2irtFG4n+0v3sWn5KcAni0gDhd5mHTC7uykizRoC93DC9liXcYY7jPWWhkwrZt3
	 MMmkzsMih+fF75Ii9UrJvnZ7Wksq2qb0pQIenkTX7657q7/Ywyu+mdoY7IrziAUH6Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zi676lBq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CF5E606A31A
	for <linux-ext4@vger.kernel.org>; Mon, 21 Dec 2026 19:42:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zi676lBq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54A2A1F000DA;
	Mon, 21 Dec 2026 19:42:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797882132;
	bh=SrDttOfSPQgvq9eGQNlZUS8RU1OFUjH303stVG3QvP8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Zi676lBqvDiXsFKl1cLeZVxwrC0ev9Mvi/NUoEvrMveK8Nz0tbDKVFLY1GaSUDZIx
	 wFfn36WXGX433QWk9Un6iXU8foMjXXpZ9wslt+hMGYn9wMU6BdJLeEJu1hzvUbYGSh
	 yl92UgJw/Y5vRyTifA85VxAweDSuEV6EaxNfPm1tuTC07HWEA3ePsCRzNWW5cTsye0
	 bLW2Jk/lWPcihz44to/PmXTPkUAdiiayIn5eO0HAlCXam+IJw9bICAej68t4CxK63l
	 kBPuToWf61sLh3lPXb55tHlHjgb6VLBX1MItHjVGzaXu9fULEVyN09PEXhvDmIcu2T
	 WtihNntZuIFZw==
Message-ID: <sashiko-outbox-282981@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] ext4, doc: remove unnecessary bracket
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261221171316.1184659-1040-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-1040-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 19:42:11 +0000

> From: Manuel Ebner <manuelebnerli@mailbox.org>
>=20
> [ Upstream commit addc6c34e5aec1ee279d820b3468718adda38040 ]
>=20
> Fix sentence structure to improve readability
>=20
> Signed-off-by: Manuel Ebner <manuelebnerli@mailbox.org>
> Reviewed-by: Jan Kara <jack@suse.cz>
> CC: Randy Dunlap <rdunlap@infradead.org>
> Acked-by: Randy Dunlap <rdunlap@infradead.org>
> Link: https://patch.msgid.link/20260916104251.296148-3-manuelebnerli@mail=
box.org
> Signed-off-by: Theodore Ts'o <tytso@mit.edu>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-1040-sashal@kernel.org?part=3D1
