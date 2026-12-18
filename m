Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592259;
	b=f2Aam8dmYTAkqBUJ2ScEp/OGn6SNNi77fcCzpgMF8ICb2/+dfrDjnWCF5066848Za3QM
	 t16m+S7e1pSWIJsMKGrnza13d29v+Bwb09D4mEFBf+rSeelzQHdwWhZG3MprAD0/PhA6z
	 9qJEnYZ1aVdz0Nr4lCU6Ja+9FGpUFareMN9uBXxenKewhG7ScsxFYGCITEfE6ZLbeW6CM
	 xOFZVoixo0L5nfXaaicMvHXHB74IQjLvPRON7UxAr7D1HRUwGK3KSRYqjZRuwLYsHX9M+
	 1OUfKZ76cko4wOf/soN+vDfP8H6V+99M9lUj8jJyD8vPVa3jGOsE0Y6HwQUE+WukJJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592259;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=48M3LmndkoiCgm4v3BGdMeSi3fPNHCykiuNjOyfpd78=;
	b=FPqzyN6+uMCF00JfVi2Vz3MGLrNbN5Yi4W5Y6WQPPopT+FkyBiR5gaQxHwhHU4Q7wM1t
	 JXo13IuDBtyA63tYB7PBp/HQwI0WlGt2SCysy9NyruxeaeEOEMviNzVyLfPIdPNOVhbvY
	 cfViX6GL438+tDH5VjP/IYVsLRwKKX3t3NjyF/Fv0O1ZwHaBJuRpZoy2UEgJ15BpBl0bJ
	 ddVrl4VNTnQIEaI0y300RnruonF4cooI27vmooHo8gonhMZB9qzajicRwZyH7SGWJk1mJ
	 JFrOwkXIyCuFeGLfOz1pq3i9JdtkDSuUK905ChNM5g7lSaAPx3JQaRzsNi2ndubis6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lf5EMWQF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6CA8606A332
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 11:10:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lf5EMWQF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 763501F000DA;
	Fri, 18 Dec 2026 11:10:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797592259;
	bh=48M3LmndkoiCgm4v3BGdMeSi3fPNHCykiuNjOyfpd78=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lf5EMWQF6TJ1AsvjU1T/DmBuAtx7BhhtlZ5+Ds/XS1qE3StGkRDG1RJgEh4MeuhT2
	 T1TyajynvY4XVWxWg8VZI7HZVVkVDjYoOYHtvYiYdAvbI1+X3b53YEtgXHuFz9Hmau
	 0Pg2N2FmrSPem/utuhN/amtBzTLAC5VJSW9I1SEDnfXmU0P4OYmF2ITOny//X6m4Gg
	 UDhhBQB6hd7K2T6GOO8FuWjTKHYXqk5emcxn0nUBJlI1q6Xj0cajn1WeyoEchaih7H
	 eahmEsbGy6cqWt0DqziAzI7tiG+gC8tIgEC/KOp08xW3AvcO9KNRb0Lmr5ZOW4/aK1
	 nM4OxoYmanIfQ==
Message-ID: <sashiko-outbox-277417@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 00/10] filelock: share nfsd's delegation recall
 filter
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hungyu Lin" <dennylin0707@gmail.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261218104355.47010-1-dennylin0707@gmail.com>
References: <20261218104355.47010-1-dennylin0707@gmail.com>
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
Date: Fri, 18 Dec 2026 11:10:59 +0000

Sashiko has finished reviewing this 10-patch series:

- Patches 2, 4, 5, and 9: no issues found.
- Patch 1 ("filelock: move nfsd's delegation bloom filters into..."): 2
  potential issues (2 Low)
- Patch 3 ("filelock: block new delegations after a recalled one..."): 4
  potential issues (4 Medium)
- Patch 6 ("filelock: add inode_set_generation() helper"): 2 potential
  issues (1 High, 1 Medium)
- Patch 7 ("ext2: use inode_set_generation() for EXT2_IOC_SETVER..."): 3
  potential issues (2 Medium, 1 Low)
- Patch 8 ("ext4: use inode_set_generation() for EXT4_IOC_SETVER..."): 3
  potential issues (3 Medium)
- Patch 10 ("filelock: keep the delegation bloom filters per supe..."):
  1 potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1, 3,
6-8, and 10.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218104355.4701=
0-1-dennylin0707@gmail.com
