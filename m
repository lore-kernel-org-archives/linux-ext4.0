Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798281092;
	b=Fmn9KQozpaPWGy2sGkABiH7tgItlPkRGyXIZFuj2X6hYMDO51q6rxXUb7xq8LfBYDCMU
	 Aku7Ltehz8wregpaN96la+ZH03fFYwigFeurQnj8tT0Juji/ks1apKFaiRxA9khL2RriZ
	 4t2tj352zQAnr1dNGW7zPZ9ePWoi8d6nrk06O6GEIr0OzOqpJr0gZi8xlUKQAxtq9aMII
	 bxfpVV3U6f6WWT2xUvAZo2e6wSFOBFcedg/hrEyBdBSGcUF9544/EDeJm3TZ2JdH16mb/
	 3PgbomqPAKgszK508tamBC15k+Ea7c4I/7BfPo1h9Oy4bMskM5A7C9S9K3ORri3sgvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798281092;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pJTkUMEbcx9cAn2TJNgcyF6O1rNsAGPGsCBSgTHJyhI=;
	b=AHc0ODDxkXAuuHC5Vzu085uy60yKtERoiPRahnedEyMKK60nfh2fhPhfTsHk0puFAS3n
	 aBRaCZ5BSFKQZRIFiehOIMBcqC67wwUI+dksc+5HRa1hz2YHtxgixGFN+LBSFjZ8DrAiJ
	 a7o3Dg2ESEVGn9E0kcts64EgTggY/QLfrsBbd0thKhWHECLb26YsBJZzoLwxnArmjbYUT
	 dBy06hl+Io1aGuBUwynFAAFOPu5hSUrakiZAwjqACmyd3xItX5W5FZbVF6OZ2yVBHctcf
	 jQgozhOPfh6ZQatgXMmkBkVKdRNisBggOeuuJBVLs8s8lyb6R6gYRT+/PcRlrkT6biw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RIZ/CrHU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07A08606A31A
	for <linux-ext4@vger.kernel.org>; Sat, 26 Dec 2026 10:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RIZ/CrHU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A6A31F000D9;
	Sat, 26 Dec 2026 10:31:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798281091;
	bh=pJTkUMEbcx9cAn2TJNgcyF6O1rNsAGPGsCBSgTHJyhI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RIZ/CrHU5Go29skrXdTSdkhWKyEcsuXeHljMpR+h00b5A1kMgLgJou6hTsRiGNdQx
	 ZjEo0GjssdQFm0ajCwPV0pJxaFgaVkbpfKFgbmx2Axb/KQPjrJKizOeC9V5msB/3wT
	 mJUHDkGEpPsDkB7lnD9cY4SwyaiKZ2BGAlF2fSZ3utVnorTLWLNgSXw0C72jZoq4lz
	 /L7mVxnbcRk6hTzKgUIskPzBrOny3lZsjqqJXzOwC1v4Kl/MccMNQTXAcZs1tDgVIY
	 tWWx80w5DqZ/vRlagYQOyNHDOqUx0/Ueg/T4PhTPfp5/VHFZQU+gbRDqE+XVOg+0PO
	 0kgvXPnHMTpgw==
Message-ID: <sashiko-outbox-288815@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ext4: reject verity for bs > ps cases
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qu Wenruo" <wqu@suse.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <bfd4b94996c010404f910a4e26a737f0c5a78874.1798280020.git.wqu@suse.com>
References: <bfd4b94996c010404f910a4e26a737f0c5a78874.1798280020.git.wqu@suse.com>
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
Date: Sat, 26 Dec 2026 10:31:31 +0000

> [BUG]
> With 16K block size and 4K page size, test case generic/572 crashes
> reliably:
>=20
>  EXT4-fs (dm-3): mounted filesystem af55a886-dab3-43e7-a35b-c4d63e50bb98 =
r/w with ordered data mode. Quota mode: none.
>  page: refcount:5 mapcount:0 mapping:0000000083f66a1a index:0x20 pfn:0x13=
c250
>  head: order:2 mapcount:0 entire_mapcount:0 nr_pages_mapped:0 pincount:0
>  aops:ext4_da_aops [ext4] ino:1ff82 dentry name(?):"file.fsv"
>  flags: 0x17ffffc800086c(referenced|uptodate|lru|owner_2|head|node=3D0|zo=
ne=3D2|lastcpupid=3D0x1fffff)
>  page dumped because: VM_BUG_ON_PAGE(1 && PageCompound(page))
>  ------------[ cut here ]------------
>  kernel BUG at ./include/linux/page-flags.h:554!
>  Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS unknown 02/02/2=
022
>  Workqueue: fsverity_read_queue verity_work [ext4]
>  RIP: 0010:fsverity_verify_pending_blocks+0x899/0x920
> [ ... ]
> - Setting the verity feature through EXT4_IOC_SET_TUNE_SB_PARAM
>   Otherwise the filesystem can no longer be mounted.
>=20
> Fixes: cab8cbcb923a ("ext4: enable block size larger than page size")
> Signed-off-by: Qu Wenruo <wqu@suse.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/bfd4b94996c010404f9=
10a4e26a737f0c5a78874.1798280020.git.wqu@suse.com?part=3D1
