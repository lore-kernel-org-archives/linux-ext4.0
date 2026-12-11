Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992952;
	b=klCkv8QBWO5fiVgfksT2UGkCbkZ52Vi3zEnE8DpILmkYQRrq0kxtJgZixNZvaWD6cBfu
	 B5z/ipyVs6d5eAtAl7FhflQiFz74QVaiP+GRI4uVF4OvVeTjrn+ze1iRMZp/Vx8RPORQ7
	 awxjcEaIS0bN83GddR2B1VOc1pVV6IwkouoeOy21wbqRMqhBn6ee4vz3PhfdvhBBum196
	 6oOCXNK3FZ1Mn4oVgpLFEmujZUHIs6GVOcooZfLlydGHoXm5zQOf7lpPFKYV9Y9sLKw6c
	 z9E4NMY0IF2PGNQ3uWBM1O7EIihMKKUHzardSlcAD0mW8YfbvwIkX2ZgT5ke8nBo5LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992952;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=V0lo0z3SZvmXe74xA89U3qmaglI5+Mvir4bTFOykaCY=;
	b=IfJoiBJG1XAzOL5SB4U5z2sFcB1vs384blqwO4ryrCnx0zZYvVPLQ5E+aV1rjSuvgku2
	 JzHhDpgnUQ+WYP9qrO3xi0GWF4mnlKPN26yZsG+K3F9R6ovqhyATpSCaP05B0BIbtu9ED
	 5unT0tuPt9a2A6xf/pRDP5W8ct4lt2cbaq+EYPh3FxLYn6WhYuFkTn8wJ4289Jh79KtJi
	 jdRA2JKK8j61BycVyPytsVeKRCL1kPAM671oCfjJagFngeMFc1bqO4n5hHvjLtvU/hHHY
	 OEX3S05YEjy51Z7wEUMi1KUSB22OgPsy/TLbV0iwpHqdyHR1l4K+gW2nlshJoW0qO6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E83stdp4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5997606A31A;
	Fri, 11 Dec 2026 12:42:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E83stdp4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 067771F00A06;
	Fri, 11 Dec 2026 12:42:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796992952;
	bh=V0lo0z3SZvmXe74xA89U3qmaglI5+Mvir4bTFOykaCY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=E83stdp4sF86uWlCqDmVoCZKy4XmHMVv5muE5A1XC0VN2o9ySUxkk3JEuK6axZrmx
	 uq+3rv4YWCZBKKmDsl+bAFJSRZXrMcW1+CLhd9CoPQfdby9Fjsf4NLwDyw5Uqj7Zib
	 yMee3Y5fxnzMniuTI5vmzd+4Kk/CEQYncAVdHAZ96jcu17BsVpMgeEBLgqkHtXPl5R
	 94oedjQbnsYd7lKIEhfigQP+SmJCnedHCiCJgpLDkb9LA2dCVLA1nVdcLjhdVd4kAv
	 wadmcF0Nkrwpk1VPny33mrPxxUZAMMMyhiJeUrO8HbjkevMu4UG222UQTe/6+joVnJ
	 foiXuHcU4Srsw==
Date: Fri, 11 Dec 2026 20:42:20 +0800
From: Zorro Lang <zlang@kernel.org>
To: Christoph Hellwig <hch@infradead.org>
Cc: fstests@vger.kernel.org, Theodore Ts'o <tytso@mit.edu>, 
	linux-ext4@vger.kernel.org
Subject: Re: [RFC PATCH 0/4] check: add --loop* family options for repeating
 tests
Message-ID: <axvtJ3SKxtFw24xo@zlang-mailbox>
Mail-Followup-To: Christoph Hellwig <hch@infradead.org>, 
	fstests@vger.kernel.org, Theodore Ts'o <tytso@mit.edu>, linux-ext4@vger.kernel.org
References: <20261110170920.3302511-1-zlang@kernel.org>
 <axb8X6xo7IPmBN2y@zlang-mailbox>
 <axuUAJCU3w3puMox@infradead.org>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axuUAJCU3w3puMox@infradead.org>

On Thu, Dec 10, 2026 at 10:11:12PM -0800, Christoph Hellwig wrote:
> On Tue, Dec 08, 2026 at 02:48:26AM +0800, Zorro Lang wrote:
> > Friendly ping here! Any thoughts or review comments?
> 
> Looks fine to me:
> 
> Reviewed-by: Christoph Hellwig <hch@lst.de>

Thanks for the review! While I'd love to hear if Ted (who originally requested
this) has any further feedback, but this patchset has been out as an RFC for
quite a while now. Since there haven't been any other comments and I now have
your Reviewed-by, I'll rebase the series onto the latest for-next and resend it
(dropping the RFC tag and adding your RVB) to get it ready for merging.

Thanks,
Zorro

> 
> 
