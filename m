Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255566;
	b=2c2z0ilYZxucHezr58wa1dd3NdhjTYy+ZFp9ft7Kj80joF58FIBbywv/pWFNWlkZssI2
	 ekeJnnx7rLgUJ52GQZlYsZq4wJoJxWH9NuIV5Y6qjPM6mxNi9UCw0RBUKidfrI/0dfRVD
	 bjY2K0gpbh1mJa87GFPu66TurK6XIoSA99gIITF0Lel29wvuG6t45Dfgm8xcDTH84R1ge
	 nZerbyN8FZxrHJzwtPS02XU4wqVoYlNuW0B1VwsV8jqF2sfoq4oARkF7ACAkm3K+JPIyV
	 HIvlJ5ZczBk6G/KjvJv4tp588jY5+BTGEzqlZ3UyML/YnhcJDZ4qdsMlzBncHuhCRgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255566;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=D/iyL6Wkm5Len/ODtXa1r118z3PLAYOPJjNs8jMVfNA=;
	b=DhJb/vhP76w+Go8jk9QwoASJncluykf/9TtVoJXqbcRok3LSUn8NmQ0ZWkx+s6I+gDNn
	 CpVrwsZZjGf7/u9JZLo3aXv0PNkoznZitAlHlhWJtz4Ufj+zpv64mNHHdd5Dq/AwLKLPd
	 367aV89mzKULavnS3VOSGi6LnPwRrQR2qdEzU/whW5CIgGccETlDBvPcyAkqarMthkkjB
	 qGUD2/NPQ3daZ307kqiZm0LwuKV9NM27Gmcbgql+rhLURO4gU4hgpdZxavJRys+R8CDzw
	 fhEpxvzREaU74kV5YDwAMGdY+YMAupOxbu1LKB4zo/KFACH6kFcblk1haKvhi+Twp9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQ8QAHMy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A58DA606A31D
	for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 13:39:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQ8QAHMy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 195A91F00936;
	Mon, 14 Dec 2026 13:39:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797255566;
	bh=D/iyL6Wkm5Len/ODtXa1r118z3PLAYOPJjNs8jMVfNA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TQ8QAHMyR39pecuyrHqf8S3WklQXKPt0Rhoz/5A5oEABlUQA8JuILhVJ/vRHdVxvq
	 f02JFCIS5TQQMEuoZDWwpLWMwz5kWWW/+m0wivOlcLzpHf+QcB25F9LxOmb8fy7cvX
	 nq1aBqAbREwqENA+zqhsIYkh1lSo/7jHVYyx5j9M+4txiafq+O9dWUs0IK1MKALRbX
	 LAyTQ1ooL2/lHhpnbJyrBECMhwaQ4fgCHeMhVgZhUQD1ER1+sBGBV8mif9KpD44VVz
	 JVYo5/Zlu5mya4uoewV9Wk+IMjaBF77daC206UihlD8ITwut3833ITB+qKcvhpiMB7
	 7kAhsaEAniHeg==
Message-ID: <sashiko-outbox-268621@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] jbd2: use proc_remove() in jbd2_stats_proc_exit()
Reply-To: sashiko-reviews@lists.linux.dev
To: YuKun.Song <rkun422@gmail.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261214133317.43869-1-rkun422@gmail.com>
References: <20261214133317.43869-1-rkun422@gmail.com>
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
Date: Mon, 14 Dec 2026 13:39:24 +0000

> jbd2_stats_proc_init() does not check whether proc_create_data() for
> the "info" file succeeds. If that allocation fails,
> jbd2_stats_proc_exit() later calls remove_proc_entry("info", ...) for an
> entry that does not exist, which triggers the WARNING in
> remove_proc_entry():
>=20
>   WARNING: fs/proc/generic.c:742 at remove_proc_entry+0x313/0x520
>   Call Trace:
>    jbd2_journal_destroy+0x4ef/0x930
>    ...
>=20
> This can be reproduced by mounting an ext4 filesystem with fail-nth
> fault injection.
>=20
> Use proc_remove() on the journal directory instead. It removes the
> directory together with whatever entries were created under it.
>=20
> Fixes: 8e85fb3f305b ("jbd2: jbd2 stats through procfs")
> Reported-by: syzbot+c9c72dac0af06fc4c94e@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Dc9c72dac0af06fc4c94e
> Signed-off-by: YuKun.Song <rkun422@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214133317.4386=
9-1-rkun422@gmail.com?part=3D1
