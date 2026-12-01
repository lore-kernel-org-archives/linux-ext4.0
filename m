Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796110971;
	b=y5wnXiYJdHk/zpBF4vCXgGFmPd/gv2GrKZp3rKupLtzOl3jS+NodQ7CDka2kLgZx5dRo
	 nQrbLa6NT76/8Nhp0fhR62BTYhEUb443AO+0Hs2fHNXGryHOwLAMhTYujxkKLIFWH62nF
	 yWH8vaOeJ+r/XoqSOPuZZ1sD77b7WP/VGwULiZ9wLIYem3UVqveTli+6A9JNnmcf349Dz
	 Ks59hTNk6M3DiHfue5cIgT+Z8V9/iSp9nROMpXNB3l0s4tX5fepMQWaILklODcHHjEhMa
	 ZNIlKLmaH+kSQsWBDcvq3lHuCh+WWY61fKd+Mvc24quouzqbW9aDUjBou+Zv/ozf9rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796110971;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=2iVdO/xrCMYfR5jZ4v7F66u4gcgXvNBVdcH2q5w15xg=;
	b=svg2Jvh8OVj9eLolmh+1zWaUXu3VnxreEz37grPcakxzdi7qub96LYJiQEWTLtW+90Q3
	 vI7RRNZ0yhSiUW3Dy9bhu9MagUJo7cDgn1m+PHeCDp3as82A7sS24Ob/jkNfS7In73IoZ
	 NQFpZmQla2V6nSHQcOhs5m632xU9o5qetInHJ4q+SuNt5bsUb1PAVPnlmiUdVTmlk8Tpv
	 4eO0wYQdVNTP+XIpYDN+9OM1Jz72eOka3mCfApnKLj1p1ICzIsOcvmsonANIg1TzP67l4
	 L8p1G8+9o9w/2e6Z50xxnfOtDPVe6aLDqQVAsxrHIqUc7cB101/xsdg+u//0PaQPPVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lj3X+Wg5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 513FE606A31A
	for <linux-ext4@vger.kernel.org>; Tue,  1 Dec 2026 07:42:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lj3X+Wg5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3B811F000C1;
	Tue,  1 Dec 2026 07:42:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796110970;
	bh=2iVdO/xrCMYfR5jZ4v7F66u4gcgXvNBVdcH2q5w15xg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lj3X+Wg5RaU9rqcCSEXsWHb8BqnLYNscDFOiXeotxpzo+i/HqfdpLPxtRKe+5W+kA
	 qYMVZp/sFppF7Jnpl7WqNiPmvpBvAnlqJMoqe9q7VyUXhJV2yhdyVfKMGH76sE0hXJ
	 X267rnVNAATvC6LUBHUmBIxj7/DLjbwL2Xtx66cRQAFsxkxXyDlEb7NF3wPro7xwiQ
	 lGkFVMLoEk0fe6Jlsnv/Cr+IvF9S1/jd2TojS5IxbGPNccycEAc21hx4TajagG0Cyb
	 WqGoQf0p0MKErQjqawStVGDIQGaN1hKGU9zPOjCg91baJuFMIOn7xDABvHeVzytEQ3
	 bRtDP3c/o73Tw==
Message-ID: <sashiko-outbox-242794@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] jbd2: skip updating journal superblock on -ESHUTDOWN
 abort
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jia Zhu" <zhujia.zj@bytedance.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261201073538.33788-1-zhujia.zj@bytedance.com>
References: <20261201073538.33788-1-zhujia.zj@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 07:42:50 +0000
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list

> Removing a block device with a mounted ext4 filesystem can trigger a
> hung task (or hang indefinitely) in ext4_shutdown():
>=20
>   EXT4-fs (nvme3n1p1): shut down requested (2)
>   Aborting journal on device nvme3n1p1-8.
>   INFO: task kworker/u456:2:885880 blocked for more than 122 seconds.
>   Workqueue: kacpi_hotplug acpi_hotplug_work_fn
>   Call Trace:
>    __wait_on_buffer
>    jbd2_write_superblock
>    jbd2_journal_update_sb_errno
>    jbd2_journal_abort
>    ext4_force_shutdown
>    ext4_shutdown
>    fs_bdev_mark_dead
> [ ... ]
> error aborts unchanged.
>=20
> Fixes: fb7c02445c49 ("ext4: pass -ESHUTDOWN code to jbd2 layer")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201073538.3378=
8-1-zhujia.zj@bytedance.com?part=3D1
