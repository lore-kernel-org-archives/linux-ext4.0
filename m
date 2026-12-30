Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656563;
	b=uvUYcXHjlGgQSZ2H8Mfdvj2h6hpCWe8Od+wKJFZoIbwo1ajlKkBeFzCDHGFha27tmRXi
	 TGk0jhcMJ/9YbuPJxo92RFquzgdEivrf138JYTNineT9h7GssGULnj5HdT1l9X4BNuxJH
	 ja/2gRBlMeNIu9KzHApbvyYeJ0OAdusTkJr6prYYs9x9W9QQer3uZRtEG415G44U0vrEm
	 jJC+horvhnS4vzv4V3oRguQL9JS8d6baNVCBf/3/XPrBWaqMvd/BJk3/vOE/CvQJcZ25I
	 Sp+OZ7FX5aNAZ6oJXKOl9BWSp6AQCigDKIcS9glUUSqbleb9hBsSScdaZPgz5fy1LgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656563;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4HrDWiB7skJGDshWc7HVZx7lJdbsonGSxYfTfNt9PM0=;
	b=Y5KVKdpdibJhvTUp5MhjJ4qDWdCHXwmSrlawWbsRYMb5GyERTDQUNHkV2VQAQTaMtC7Y
	 dGvgKquB8XRH4nfsgqYE+xfN3UacVNGtfrdYbyMqA21M6VAtYa08UP0dI/+k3s3fgLI1e
	 +/uh32FDLnKvC//CboYtYWbWITDCcdBMI25+aF6JTGXUOKN4yMLaOcQ8McENyoQpnCj9u
	 SHobBGmte+n9YGD3oAVTYKYT6R3CqcaGKNKvc+73cd8vWnpsG2aGsbtGI/Gp/MUPapXvb
	 DUzXfCOt3kEz82c+k9AGBE6n1jN0wLXhnVKdjrEvyjcRRYLlYlXx+8V/qG7y3Xhad/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KE1jSPGL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B837606A31F;
	Wed, 30 Dec 2026 18:49:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KE1jSPGL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF6761F000DA;
	Wed, 30 Dec 2026 18:49:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656563;
	bh=4HrDWiB7skJGDshWc7HVZx7lJdbsonGSxYfTfNt9PM0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KE1jSPGL9Oeg4ggNTZoy0i9qykALo27qBoVpoy1t/38kG+uSEZAjPfGgjRub19JEc
	 wROpp5TJ4sDAoHnr6QzWByC1iRqnlZeRB/jyAm0tubuu3ww2ArNt7FpBzKKtjeszU6
	 /iEOwU1pWDlJgiknkaILU0TsT0+PxLZu0QAXW596/qLTk5IoDLVZyMOOAMDDE0r6zf
	 zEflEEk8ViCL9Pdibqe2X8d6g4IhDqLv4XmIat9TL892KT/vWc2dfp1kQ5yV5ClYj1
	 yDsD7J2McGwu0Nb7pchuzO72aapCxt2FZSjgWNJwCn0cHjCnofU9PPrulD4Cxr1YjM
	 7QffI+GhXcP4Q==
Date: Wed, 30 Dec 2026 10:49:21 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Shawn Shao <shawnq1@163.com>
Cc: linux-fsdevel@vger.kernel.org, linux-ext4@vger.kernel.org,
	fsverity@lists.linux.dev, jack@suse.cz, tytso@mit.edu,
	adilger.kernel@dilger.ca, libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com, ritesh.list@gmail.com, yi.zhang@huawei.com,
	viro@zeniv.linux.org.uk, brauner@kernel.org
Subject: Re: [PATCH v4 0/2] fs: verify holes in block-backed fs-verity reads
Message-ID: <20261230184921.GB2498@sol>
References: <20261225103854.2552691-1-shawnq1@163.com>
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
In-Reply-To: <20261225103854.2552691-1-shawnq1@163.com>

On Fri, Dec 25, 2026 at 10:38:54AM +0000, Shawn Shao wrote:
> Block-backed fs-verity reads must verify zero-filled holes against the
> Merkle tree. The generic block_read_full_folio() hole path and ext4's
> mapped-prefix path can otherwise return in-file holes without verification.
> 
> Patch 1 is unchanged from v3 and carries Eric Biggers' Reviewed-by. Patch 2
> clarifies the partial-folio cases and the EOF rule in its commit message.
> 
> Tested: x86_64 defconfig-derived full bzImage build with CONFIG_FS_VERITY=y.
> xfstests generic/574 passed all 1 tests on ext4 in QEMU. The earlier v3 QEMU
> run also covered clean and valid sparse controls plus tampered tail and
> interior holes with the same code diff.

Next time please send the patches in reply to the cover letter and not
in separate threads.  'git format-patch --cover-letter' and
'git send-email' do it right.

- Eric
