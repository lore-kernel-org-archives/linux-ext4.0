Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797911505;
	b=C1cyuNMVk0gzjmViXMgh4IehMqTAqOMELrgPvY/gnPFeTeODka+arvQQ+0QAbBd1aisX
	 zXMTAmKc+5YA1Q8kyyxA1h/uILNq+JfijEPaUcNAKqOMHCfjotYnkoDAc37tIUha1XLLQ
	 68kfZoIHHfl917RJLZ80OGgcoC1+UAWN0HuSwgISBfnPlk/9rmT9FEwSeVw0nUI+I6p54
	 hRPQRBNGopdjlus6rXiQL7FvCJmOVkbNtFVU2EGckHMzbMR2olVrVbqW5fW53nV0j5Uqa
	 NEojm/vZPvZcE09xyBB1B++sOsyb/FvBDv/ZLjLX/Sb/Iu2yTe3pjPmQrZkcXYATP3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911505;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nwRhJjhFtKFjFWpaX8oIwHbMjREG44JjS1ZvpTabxWM=;
	b=MXCUw+iZxm/sd24BWpjgeDFWHH/WVHN2OdTtZp4ES8HWEPFwM4jNsj0pdlGwMp5xhNmP
	 U3j6GXw1bJ/ZmlX2qPc/MDMymjALCh3RnhrczLEAUOSz/x2eNQPBOq0YDAmzYvPdAt8mP
	 fn4sHBiI7/Pf5CgoX4/1qsQc7JD4AzjB6NHCrwHD3Ak87jGRaRdgms5wFmI8VkIHsR+0Q
	 XYdiYhKltJgNWsT94N5H6jxfGZyfmGo+4jc3k/47mwbdz0n3zyxYDiwz742duU0NHa7V9
	 0jX5MPZTLAhn9YyiSgBFQFzu6kunOVuaIXk+MHFYmXaaNX02NfCmWGSKqiEWu2BVqsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oOhDnfFZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DAE9606A31A
	for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 03:51:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oOhDnfFZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B83851F000D9;
	Tue, 22 Dec 2026 03:51:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797911504;
	bh=nwRhJjhFtKFjFWpaX8oIwHbMjREG44JjS1ZvpTabxWM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oOhDnfFZxUyWlc6pnlSitPL9gcP0h7K4mr2FwEfdktQeWD5B+ddeefXK77rBb6Iz2
	 ZCcISkWCBYDYi2Yl5sYTXGZAUEJffq9t7sGgl9GbpjKMeklDAJ4AetgkDbNMBZVhXB
	 Etu1FEp3KDIedcQj6IYDyHCoaMoxSQfAtK4S4VyXQ6nlrvUxUbHS7Bn/Na+dSFLuf8
	 cPlBLlUk7DEAfOFaNY8QAqQdTl+eLmv4KNH16F3P8PlCnhOkolBhImGUCucYMhu9+g
	 wzjUMnTJJDM3oS9Q2iLkKmlgsZ2hGk83+Qb7a1ulqxDtmc6mk46QxmWlbrZIIYuq0Y
	 4Lw5ISq1JClNQ==
Message-ID: <sashiko-outbox-283726@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] ext4, jbd2: fix O_SYNC fallocate commit and error
 handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xing Ma" <maxing.lan@bytedance.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261222112403.1344614-1-maxing.lan@bytedance.com>
References: <20261222112403.1344614-1-maxing.lan@bytedance.com>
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
Date: Tue, 22 Dec 2026 03:51:44 +0000

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222112403.1344=
614-1-maxing.lan@bytedance.com
