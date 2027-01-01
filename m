Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798826978;
	b=FDO8V0sBfU9MVBUJ/LiQFeCpZftc1+9jmH//vcVKyLJOZoLQS/IItW7BTReZqKWJP024
	 zxQqHd67Y6CC9nHMfa9NKE+RhujxOE2HzJAN834mqrSDb0P6xnp30Ze6C1F5bQg+f54Zk
	 wEcG1BhXRMHjPGWuGsmu+2+oqCEzbkk7KzBLSZGPtcki0n5yi+xRadalh75EAwpzEC6XJ
	 +834bURYFhJVcQabP2hqk6nCKbRoqnWNcf8JdatLfJRlIrvMHTxTiU1H8vbmgI7nCnu5A
	 3z8XmxFMMlWVyrLVlO7YYHglgD6tmRWvlGEDHhYIVv0jNPrRyGnpSYp2NhFrZQsaA/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798826978;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lRjkFZTOkVo1iXiWDoO7bSKRe8byt/t+uQf3U2FREow=;
	b=R/Glb5Lx16jAdPmnHNSVEHQ7X1r/xvfR005YEIDQIxVaf/uzuHC3T3PhWRmzzP99P2KO
	 upH4HPzhozNCWqtqkk5GJhyF+iLo5oKSbhfmXTCs6rhQYt5m2pXa2TABv4QDviCVjiJUt
	 +UqfPlyg1j0+nbkOler/vQl5Cbv5gCccCUrB84LeVnbMRNVh5pZfMC0saKMLIklG9FImc
	 zIf1f5OJuvGqcf9kBMFjSJVkVj7PQ1xbQA/aveY+MFnucIM/cgCJKtk/hVdp4mDGsYvtc
	 AUmKNXtMVM8BO/mTkYOiiV9HFZ34r2s1ty+7Tiy1W9I8e+wbOWnRT362EjYGKecm1UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKMy9neM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74236606A31F
	for <linux-ext4@vger.kernel.org>; Fri,  1 Jan 2027 18:09:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKMy9neM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDB0F1F000C4;
	Fri,  1 Jan 2027 18:09:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798826978;
	bh=lRjkFZTOkVo1iXiWDoO7bSKRe8byt/t+uQf3U2FREow=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LKMy9neMtNk29oFGnPJorfrdHaH54H0soYphLSXKLIOPDAPSLAlRvKAFfSXPVvsV2
	 M5KElVZGKypoGI25keeHzZeelzFBgKOR93B2IVcuCeLfr1GthXWBR2jIMKGHl9Wyr6
	 Asid/ec61isbjE15bVIB+AhTiw9GJiXX879N5+l0EjxqLdFqQYbm6ilE5CvkXcEIbv
	 ZTBYDTr6CUQgjMbSuQzloCPt/TPu9WGbX0+fU3ApgXGrco/qlXYUmrb17pETQ+IQyg
	 0uqETVFIEp93IsKhgeCcwLBF1uSR7/BO/dZDZePL1uTs168J9CRHvROXsHsPYsx6QD
	 wtwLjtWIpqnog==
Message-ID: <sashiko-outbox-294897@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ext4: reserve credits for large file feature updates
Reply-To: sashiko-reviews@lists.linux.dev
To: "Forest Huang" <foresthhys@163.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20270101175533.2049923-1-foresthhys@163.com>
References: <20261224171438.2773401-1-foresthhys@163.com>
 <d8f0b4ba-d23b-4bae-880e-76e61e70c74e@linux.dev>
 <20270101175533.2049923-1-foresthhys@163.com>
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
Date: Fri, 01 Jan 2027 18:09:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ext4: commit message inaccurately states only two callers
  reserve one credit
--

commit 0353d460d456ed9123c25272e2f1f6b091cf2e36
Author: Forest Huang <foresthhys@163.com>

ext4: reserve credits for large file feature updates

This commit increases the journal credit reservation from 1 to 2 in
ext4_da_do_write_end() and ext4_update_disksize_before_punch() so
ext4_mark_inode_dirty() has enough credits to also dirty the superblock
when setting the large file feature.

> Two callers reserve only one journal credit for
> ext4_mark_inode_dirty().

[Severity: Low]
Is this statement accurate?  Other callers still reserve only one credit
before calling ext4_mark_inode_dirty(), such as ext4_zero_range() in
fs/ext4/extents.c (which also updates inode size) and
ext4_change_inode_journal_flag() in fs/ext4/inode.c.

This can mislead maintainers and stable backporters into thinking all
1-credit callers have been audited.  Should those remaining callers also
be updated, or the commit message reworded to describe just the two
paths being changed?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101175533.2049=
923-1-foresthhys@163.com?part=3D1
