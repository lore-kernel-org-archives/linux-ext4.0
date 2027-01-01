Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798829657;
	b=pIDoRIT313Xh3m+V5RooQSkTz9UTfLYByQ/a8TzzVa9fWSi05ONGwR+UU30atkozCFOx
	 GYzSNqIi8O4gTqQmxhTnWHjy8X0vs4LCxSecRonlk3qG4IdE/F+DOF+MCddbOn+mvfIFX
	 2CEJSygk+EKaqHdDTz/I1B3jZlRnG1p5tdLQWcacMzw95zFLxZYLGno4f+Pku9CmOGSvz
	 RBwgjVF3ymgETicOcIWDEOHZqrD1OMXOJYjR/q0ihytpzPB8Y4LE/mEnpffGWaRilXj9J
	 xoUWTBuxnPJQ6H1fJ+vDKgA14v5zT9U7lesnWraPBGMdFP53HY+woebmW8NBg+YRUsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798829657;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VZkcvNvX3ct+gfmhKVKajX3+7XfGERJDZBoh/e1lxms=;
	b=bY5MsaE8WI+/n6OHsnE+m6l8CykdO9Z+M71IN304TwhA4G7QYaUndXTyBY/YBXkExRqN
	 mn8HUN8movzn4c0nSy2zPCcnyTpB5Sajy/OZiSY7EJTHPDpTEvZkIIoVtwCAP2DDe1MQU
	 hW1sY+3aKpnQIycyIiOxgeY+zj77KNHYzmIz7uegpvoRqkyueLh/j/RHQ1Z4u7Zspf6VU
	 a5iNuixTZm7UWB6eS7zV/joS3h5Dlf5XysF6CC9j+EBMLOf8suvkVG+uwiC7MxM6OQhu/
	 ZUlDQYk6oA1fGOW7dSj/3jAqugE9rYCZZ97eaVYE6pMUNG/6i5QOlxyy9iju9la3o1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lIuYSZCK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B71F8606A31F
	for <linux-ext4@vger.kernel.org>; Fri,  1 Jan 2027 18:54:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lIuYSZCK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AF8C1F000C4;
	Fri,  1 Jan 2027 18:54:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798829657;
	bh=VZkcvNvX3ct+gfmhKVKajX3+7XfGERJDZBoh/e1lxms=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lIuYSZCK2GUsWwF2ckdS6MtMQknh6S9khOJXxmehR49NsH9cLAwAXPDFDzNeQ5hLq
	 ey2efEEuy/EYquAXUY6D2WM0oSd8qwQ9vBbQ312GzjbZKZuGLhev8eK5L6kVtucmzs
	 gSN/B8wvJS2GkEfe8WI+0AGt+Ym1yYPNELWQlz4s6EgpFYuVq8QMWr3CoMUjtPrD43
	 k/gDva99tdSOlj/moVJ44gD1fdjGV8dsCjAxBCNlQ82O8S4jpuxwB+ei8Bxb8PnkiL
	 JE8/9WzjkigUqZsqlxZ3CtFm6uNLqcD7dpjeboDnj66hPGBla5qEaeGUnwY3Qmd2va
	 7l9c5NyFZBBaA==
Message-ID: <sashiko-outbox-294935@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ext4: complete partial clusters when resizing
 bigalloc filesystems
Reply-To: sashiko-reviews@lists.linux.dev
To: "Forest Huang" <foresthhys@163.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20270101184250.2383959-1-foresthhys@163.com>
References: <20261229120948.3499384-1-foresthhys@163.com>
 <20270101184250.2383959-1-foresthhys@163.com>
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
Date: Fri, 01 Jan 2027 18:54:16 +0000

> ext4_resize_fs() rounds the requested filesystem size down to a
> cluster boundary when bigalloc is enabled, but an existing filesystem
> may end partway through its last cluster.  Growing such a filesystem
> past its current group can make the group-add path treat that partial
> cluster as newly added space, freeing a cluster that already contains
> live filesystem blocks.  The subsequent flex-group setup can also hit
> BUG_ON(last) because it assumes an aligned starting offset.
>=20
> Reuse the existing group-extension path to complete a partial last
> cluster.  Distinguish the new logical filesystem boundary from the
> blocks that become newly allocatable: advance the filesystem boundary
> over the partial cluster without adding that cluster to the block
> allocator, then release only complete clusters after the aligned
> boundary.  Filesystems whose size is already aligned are unaffected.
>=20
> Fixes: d77147ff443b ("ext4: add support for online resizing with bigalloc=
")
> Cc: stable@vger.kernel.org
> Signed-off-by: Forest Huang <foresthhys@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101184250.2383=
959-1-foresthhys@163.com?part=3D1
