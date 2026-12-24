Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798133237;
	b=AxekPL4wOV8RHIybElhDSJvUK6nb9c8sxxYsuwEc7YM23LNmybbXdx9n6lu5/qTVe7ad
	 SSNF97WXtAXkt/GqjYhBnBkfW4KtIdDa7bHIMhwqo2hYaMv/cvyAzDGz7AhgmxYiQtWLE
	 ZL5EXLinYo53FiM453q9DtFflAVXiyPCNrdvdGKRyO8n+GxQttNKnujIlHYNUuFLO1BWp
	 gLVjRJqQLl+BI80kky2j8Xn8nN4djX17lf0+e6gadyvkyMk+z393T3c9v8ahpPQrMqoyf
	 drjFA7dCOQPVPOOKkT8Y+g2lUbI10aQRBT1/w93kfYly+R7XED3zs3NahAvpjZBWsUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798133237;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=myXBQmXLMUEWQEKZd35hlx6rvxs3WyuTaZvNbt9gdI0=;
	b=qptXiUaDpGiRjkB5IU4a1ARfvI5IvPeUgj2yE8/l7ygHM8PGe8r8AV04Kke2w0ghHk8l
	 oPrw+vDYFrzgELg9ITvpw9xivRg4jpuo5sGrk+Ge66FbLROI878LCMBeRwvDtESrXDNsH
	 2CFi4Y3ezjq6/8aOFFShklrw0YVNdw23gE6erK8OKV0EfO0KtlrVEkAwE45HHBikjncZl
	 1X1MYKv72WSCvBgyjOSupKn5pko6MTLRCEEXgV3OijXk5u7l6qsHvSWOs/Sh0HP5j65Gr
	 OrFAIxX+vbeWq7wOMgv1FNxKg06kWmBOJh1IJ2ugf7nN2N0JUIqavrCQakz4iv0DxMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jSzN75LZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E8A6606A31A
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 17:27:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jSzN75LZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 007771F000D9;
	Thu, 24 Dec 2026 17:27:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798133237;
	bh=myXBQmXLMUEWQEKZd35hlx6rvxs3WyuTaZvNbt9gdI0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jSzN75LZJ8bVqw95MyNEvjcQ/4vPO/sGaPVE273sBbAD5oHlS7eYNL3WbwB8qFEGb
	 TKmddjcxD1kxemXfHvePuo6G91VAl2bZ0Mroaul6nYIz7gjjfaDcMZdpPx4B94hDDv
	 I17Y32fbg5F28hGCJyEIhfH6bdbVSeXK0uv2yz/NMObTP29FYhdIieGMIhXf0YhCNI
	 TZSB9Qlwwob2eowDfpL7YvTW6IrkDaa5ZuifNBCXUfh6FeswWTVA1WopqBaDD6piN/
	 iDtCDx+ghpnMFrwWQawfio8bYoz6QQYLyqHGeKq9WUYGscCPBBJtCK3wFNGqEHo1M4
	 8V6Q4BUNton/g==
Message-ID: <sashiko-outbox-287566@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: reserve credits for large file feature updates
Reply-To: sashiko-reviews@lists.linux.dev
To: "Forest Huang" <foresthhys@163.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261224171438.2773401-1-foresthhys@163.com>
References: <20261224171438.2773401-1-foresthhys@163.com>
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
Date: Thu, 24 Dec 2026 17:27:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ext4: duplicated subject line and inaccurate two-callers claim
  in commit log
--

commit da0734073eb798b39e1c0aac9da2d48991ee92a0
Author: Forest Huang <foresthhys@163.com>

ext4: reserve credits for large file feature updates

This commit increases the journal credit reservation from 1 to 2 in
ext4_da_do_write_end() and ext4_update_disksize_before_punch() to cover
superblock updates when an inode exceeds 2 GiB.

> ext4: reserve credits for large file feature updates
>
> ext4: reserve credits for large file feature updates

[ ... ]

> Two callers reserve only one journal credit for
> ext4_mark_inode_dirty(). If neither buffer has already been modified
> in the transaction, journaling the inode consumes the only credit and
> journaling the superblock then fails with -ENOSPC.
> ext4_handle_dirty_metadata() treats this as a journal error, which can
> abort the journal and shut down the filesystem.

[Severity: Low]
Is the "Two callers" claim in the commit message accurate?  Other callers
in fs/ext4/ also reserve only one journal credit before calling
ext4_mark_inode_dirty(), including ext4_zero_range() in fs/ext4/extents.c
and ext4_change_inode_journal_flag() in fs/ext4/inode.c.

Also, the first line of the commit message body duplicates the subject
line.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224171438.2773=
401-1-foresthhys@163.com?part=3D1
