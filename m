Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503909;
	b=GFrEDGjsxxo88DzZDEdpe9ham4RQWb3WHlfNILXduhAOs7ONt9O8j1Ppsqs8Z5ihkVul
	 2Ur0MVRe6XNgEgiH0jzGj9+bk5LmeWe9KVjoicrzpZP1aNO4JF+aKTIe8NCmOpwRPm8ij
	 nT+avq15gQk+0pn6/DrQS1KR/IhUv/8cufkf2OGtreJQz2+x5/SU+V89ZE5b7YW7z0okg
	 CEuZLB0ywq97OuE6B5AdkhZnsNtXZPuQJeZqEUglNj0d8FVQSmNTNxUx3g5Qmh/BHgjRL
	 t6NQR2T5trG/dgTfHxJ4JV3qVbbEE/J/KuNEhvDv5DmknM8IExlhLMNehCUgyVDzaSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503909;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=H3RJgCDQZoA9aV039cxGlLAL2T0u3k47wQt1bEhWNCU=;
	b=vh6/8qPcb022y/Qah4auxQlKV7X7HfomgRJBH49EPYeJoPqv2do84lFng44bWxld+vuP
	 Sxx4xb0zmNw5uPiTIMt1LsYsxFYFq+nNF+MlFk0cOkdtASCcZFQmBD+mzXSJO2v3IOIdi
	 ayl3JJZzK6rHM+2VMUN4QYBkZlwCeC0l9jdDsYt6+g9y33dTLOpbtfaHUvfr8T06Egtjc
	 MHGI7G6ZgSDnX+Z7RxPtojYazevr5rLwgcN+wBvm57OylWv0F3k28agjJNwF5EeMTRbiz
	 HcuSAgT1I7admmwCzHOkfWDKJ4fNAc0IJpmTgxLjsuehIvhwNuujPQgSz93A3xg1CbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W1OaFIMX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 775FA606A31D;
	Thu, 17 Dec 2026 10:38:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W1OaFIMX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBFE51F01566;
	Thu, 17 Dec 2026 10:38:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797503909;
	bh=H3RJgCDQZoA9aV039cxGlLAL2T0u3k47wQt1bEhWNCU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W1OaFIMXt38t2NTh8hZ1ZqBolmLENwdN44fTfauM4QQ36aG5jX3gdT1LmtCehC5MP
	 yylf79/5131wY8/+6cSXoOsDMCVuzlL4C9ffcfM+F8nqXV31fSwqcL8Vd0OGnd/5te
	 o+C/0A59sYEeJt/GS66jLJU0enrd7A1wZha4lF4ahj92vrhiVqfiCX/x0lHv+iKKa9
	 OhueL9kbd73LWBwL4uWxVXGvy3NcE08jFLaqAnNm/evFTDUDLU4Mxpyoo2ZQ96yeex
	 VrA0U7I8EXA71CPSJ1Pp89pPlCOtPoD25DHLxVm0yj+4bASVNRMCiy27qGt3XflOvT
	 lwtHUy03BLeMA==
Message-ID: <sashiko-outbox-275065@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 00/12] fs: don't copy fiemap extents to userspace
 under filesystem locks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: linux-ext4@vger.kernel.org, ocfs2-devel@lists.linux.dev, tytso@mit.edu, "Mark
 Fasheh" <mark@fasheh.com>, "Joel Becker" <jlbec@evilplan.org>, "Joseph Qi" <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261217-work-fiemap-kbuf-v2-0-2ee947d01c84@kernel.org>
References: <20261217-work-fiemap-kbuf-v2-0-2ee947d01c84@kernel.org>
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
Date: Thu, 17 Dec 2026 10:38:28 +0000

Sashiko has finished reviewing this 12-patch series:

- Patches 1, 2, 4-7, and 9-12: no issues found.
- Patch 3 ("f2fs: fix fiemap starting inside a compressed cluster"): 3
  potential issues (2 Medium, 1 Low)
- Patch 8 ("fs: copy fiemap extents to userspace after ->fiemap(..."): 6
  potential issues (3 Medium, 3 Low)

Detailed reviews have been sent as separate replies to patches 3 and 8.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-work-fiema=
p-kbuf-v2-0-2ee947d01c84@kernel.org
