Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796081305;
	b=vWI9UKJLR5f9X7F5+aNeih07IgJycbKtdH2Mb+IkvpOYmo0NPsjEPRuef/ZNxdnXEAtQ
	 hRg5l7o/SsxZKz8Dq8EWBxIup6925z2XIE1dGUDgkQX8HIfBJ0EE/7k4TJlr0OxArfXtD
	 Zx/imG/jc00/iMKDsMYgTWgaSmgH52WsIhCNdipLZ7CRDVwLXqbqEII3tNGWUuF9wbma+
	 XzQmRXhCOxg0d3nB893t3ktJ6hbEC35zS6+2h8MKuDNVI8K9iqlZ3mIuvY8P0VQJ2f/43
	 7WWIRtB6bRJRDj87WcoGdVEYJgOYF90Uf7IvpZ3YXwEmAptiJ3yFUdD/Po3TjjWqe9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796081305;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=mXBGAepe3byog1d6hHHun65V5p/h17LC1NgQcopQLac=;
	b=OkcDvF/i1mCF7sngBxx96LSz5zgIHLyedmHC9XwU8ivukOmOHV0LXDLvZDqSPhRYawHs
	 QOLuzYywfxHSLlKLBdnM58nbwkQzOBuqm5AHjWoZyMwHF+dXE8pqmosiWhhjb2Pd4X/zH
	 z5X51UTA+PTLlBNm57xusKzbDs1lm1utFMyV34mdpGE9UEI5B5Nc4Df2jvxDrxEFLAGb5
	 vVhLtnwzG4IEld5nFXaoQbYt0DBqPrwD9rff3NDxTSyqmkhs/xcNemWDV85LfOiOIKFol
	 9JBksiHobdZX7Z1H+docX84ZIietc5iKz6YVU2KCWdFyLU1yrC+hjyqVvIEu6EyKwSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UQpuj7W3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B35606A31A
	for <linux-ext4@vger.kernel.org>; Mon, 30 Nov 2026 23:28:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UQpuj7W3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 919171F00897;
	Mon, 30 Nov 2026 23:28:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796081304;
	bh=mXBGAepe3byog1d6hHHun65V5p/h17LC1NgQcopQLac=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UQpuj7W31EfMmiCKdRRqcem2OJ+8+dmBa/iB5kv1NXIGRySL3qlg4NliJKp6zLbrH
	 vGu7BVzG4iPf+7yvYHeIfxD+QgGGG8ed3Nad/AAdPhYu43sRhHAFAH3r/EAwuSxkE8
	 UtaFeKKhsOt5ISuILSetzeve8JwRAkBkpfUgI/K/NSfJ9zR/L9FQfwLvL3Ou0QAZEN
	 /HjzUINwYTZZwk4q9JA2h/p9/pWtlXjpHYxO/TfTuCYPfaIVKcw4f3H9bT4LcZuqiq
	 TxyQSKvXlfKJaUvAN6/rDFpNG6rImQ7QEEfwNst+ilkCGcQ9BZjYlW8xQP0zrlOtG+
	 3xGDrIbVNvZ0w==
Message-ID: <sashiko-outbox-242241@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/2] ext4: fix fast commit orphan inode replay and
 truncate range tracking
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xing Ma" <maxing.lan@bytedance.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261201070558.4017023-1-maxing.lan@bytedance.com>
References: <20261201070558.4017023-1-maxing.lan@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 23:28:24 +0000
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
- Patch 2 ("ext4: track truncated block range in ext4_truncate()..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201070558.4017=
023-1-maxing.lan@bytedance.com
