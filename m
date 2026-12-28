Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798427722;
	b=LcvD8ZAyvw0s+TP+CU0Zwifq86QUUPM5U5ZmRBD1PCZVo4RKVQJ5gWV4pftRYcl7Rg4w
	 sHgwTDuiGFp2bdG3pe+7AmRZYsuX6E5UdRu0A9vk9M4x8DMOWI3D/Vc7xn2CWpGmABC9I
	 6wexd9uhvmw18Z/HAxifoT7S/Lq5mjwu335B1XMSjlqlPhmMx7hlQ8xki9f3jyetiMD7e
	 2swfZOq+rapiLq4IZdofMIYaQm19pu23H/tSGTliQZGm21pXzJQEr91txiqoGt0FKCky5
	 bETcQQ6ggbTceN/26rfEgN1/W1Fpxbce2IIfyskiVIycl7rLBvZcipQnCllZStjuwGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798427722;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YqxKIm7szLTwl+fRtFsuku/DuXhjY8B+NT0Jdmw01fM=;
	b=HwzhQB1LKlOORj6uKm3/LbwwzPkdZCoIOWlkAJY0zgiM1RvHwH9qaxZu1Kw9mZqhVy9M
	 kBgz2puaUlhZ79dYFz3L2h3pOFZH+pzkd19ptBneuuSfyYzBdjEGzUUv95oITjyD8c5UU
	 +RxdkxA5Y2uedY2XDcV8D/j4hhpKGk+eViEAUpDgiz21Q2n1euY1krEkoyULR+gUGwP+k
	 ckoDXlDFCY6BHZdMjPQKy1Vh/ena1CiqflQUwBCwHSIJ8DbRR9tF3WCaIX0cxJCWa9EpZ
	 bC0tJRrLvQ93u4y9XpqJo54iYidqzd3CsUrgJu2SGLwMuAZrIlYxyRpVWYchogT1a0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=majt5fpd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97C61606A682
	for <linux-ext4@vger.kernel.org>; Mon, 28 Dec 2026 03:15:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=majt5fpd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EE551F000D9;
	Mon, 28 Dec 2026 03:15:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798427722;
	bh=YqxKIm7szLTwl+fRtFsuku/DuXhjY8B+NT0Jdmw01fM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=majt5fpdRCIwM4/c7HljetvmgCNotJelmynnWkx8c5hYFnSe2TKEAU9HSLtUCrNF+
	 0z+TV7H0Z1ZoOdvz7/iDzUEQi5JMtiE6rL90gvGupLYLxX551R1WbF0O2/YoAfU9Ho
	 ZyVV2ESlLsvFG4uE7zoZhAR2uYxB7RmBOp3bOWewbCypR+9OssZgusva0JFcGkOchX
	 ksL9KfNoWoIQNzNpP6pborrhqyqho2dH6H6v5l4lcf6qzUWGonumbTqMNGuOc58rOF
	 RJ/80iIaD2dBhTYhsKPECs75g5JFIdNoWORj56r+YDrbUu2er63g9S+zKQuxFVsj1x
	 y1WgyX0wbCVEg==
Message-ID: <sashiko-outbox-289949@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] btrfs: add experimental csum_unit incompat feature
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qu Wenruo" <wqu@suse.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <6bf67b246282b5b99321651bff3a3b68034fe5ae.1798425538.git.wqu@suse.com>
References: <cover.1798425537.git.wqu@suse.com>
 <6bf67b246282b5b99321651bff3a3b68034fe5ae.1798425538.git.wqu@suse.com>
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
Date: Mon, 28 Dec 2026 03:15:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] btrfs: commit message misnames BTRFS_FS_INFO_FLAG_CSUM_UNIT and
  its semantics
--

commit 6cb05889edf4a48f728c51d279fe12d47d942fed
Author: Qu Wenruo <wqu@suse.com>

btrfs: add experimental csum_unit incompat feature

This commit adds the experimental BTRFS_FEATURE_INCOMPAT_CSUM_UNIT incompat
feature, superblock field, sysfs entries, and ioctl support to allow data
checksums at a smaller granularity than sectorsize.

> - BTRFS_IOC_FS_INFO ioctl support
>   A new flag BTRFS_FS_INFO_FLAG_CSUM_INFO to query if the fs has csum
>   unit feature set, and report the value.

[Severity: Low]
Should this say BTRFS_FS_INFO_FLAG_CSUM_UNIT instead of
BTRFS_FS_INFO_FLAG_CSUM_INFO, and describe it as reporting csum_unit rather
than querying whether the feature is set?

BTRFS_FS_INFO_FLAG_CSUM_INFO is an existing flag for csum_type and
csum_size; the new flag is BTRFS_FS_INFO_FLAG_CSUM_UNIT.  Also,
btrfs_ioctl_fs_info() unconditionally sets fi_args->csum_unit (defaulting to
sectorsize) and echoes BTRFS_FS_INFO_FLAG_CSUM_UNIT whenever requested.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798425537.gi=
t.wqu@suse.com?part=3D2
