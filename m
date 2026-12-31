Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683433;
	b=NqywF0OHTj+RW/vaGHMlH+xq2PpFvJeoLhLrC/9xnxe5JVG6ZrCi0JdDulPVuyxVqRvC
	 jbgKbJQiQx2LYlYmu4InZqsDpgx4vdHVfXE+zdDw08RBqgVNPrR6FUuHwBiBjn8rnqPqE
	 ZgKjrBSnmf66b1QoRyu1llzOjgQIM03x0GxTPw+kfchyB/K+ZBx7wQTWlPNTOUxAxiNkH
	 xzS1o6r5fklFHR6olI9MJFEdwpDGzheXJuUdcxiOjN45PwmAioxxJhSQZ64aQt4KFfHVh
	 V2bFLmkOLa9CiDfE2QMwg9QVL2yFy6SDNfM81P1yILfxv2F4YNu5jNhEZdnf9e4+HPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683433;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pnu01CgVUPg4hxGzGsqyPHRoKtkcofHOCQ1V80cZUxE=;
	b=N4yRWEHpiyEzhNUmB2liENojh9LhWf+ZwAk3NDLOs5UWrHTujYW4PJvQq4xf64r2SiNn
	 4sWMtZLkdmsNBam1F1WtVsmgKMJSvmzwQhunSpGlpNmlR2U32/JMNQYprWqnXYVOHPFGz
	 PjjZCkCC9oMrnN7S5ljUuraOVLieXDOf2TaEr0qgADQwNdmk3Dp3rVXkMXagU3viQaIZf
	 ZlB3p4wQrKC3SOe2Bc7FpxKLvvu04coNJxXJFMzMxiF3mjHY95H65D+Nmru0BJJV33pGS
	 OVlGnooVMwPE1/N9nSE5jio7f2B33fP0sAofVjMtMRO7fR8ovLsjKlnywrAUu97Bn+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lwftFifJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F3F9606A685
	for <linux-ext4@vger.kernel.org>; Thu, 31 Dec 2026 02:17:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lwftFifJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F02A31F000DB;
	Thu, 31 Dec 2026 02:17:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798683433;
	bh=pnu01CgVUPg4hxGzGsqyPHRoKtkcofHOCQ1V80cZUxE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lwftFifJsKv463zF3YQEGPxh7tNnSnjzWMc/Sz+zBxnfsn/bOxUb6CpUqkfe6SgNE
	 3vKOablyArGIRojeI+6o4imFKuwl8wvYYN95ftsePSL3+bft+PfasHpdV9v0gFhVe4
	 fXPJ9dab6MGrmtHsloE+yO/pn43Ul/B/im4uJT6ZdFG/0f/fSkbBRvjFJy6bl2WW6x
	 d8jHA91w9ezslcWLKhKzYPZ8hLB8NjP1GGrcTQ/ExLOEZuI7XYGcvyclpazNmPmd4p
	 rIf1gwcXMzdznf5AKcaHZWy8t1xx8ECEyB4j8JZwisLgYVFW/yfCBwUGOEdHK+Cd3r
	 rEFjAR6mh8O7g==
Message-ID: <sashiko-outbox-293490@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/2] fscrypt: propagate errors in permitted context
 check
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chao Yu" <chao@kernel.org>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261231020902.1116488-4-chao@kernel.org>
References: <20261231020902.1116488-4-chao@kernel.org>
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
Date: Thu, 31 Dec 2026 02:17:12 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231020902.1116=
488-4-chao@kernel.org
