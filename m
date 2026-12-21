Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873988;
	b=lfUu4CTUvQojRTfssjSionl0ledtmopBRdbsC2nXYdHTnIvgEmMQePXl0rjXR0Gk91JG
	 FClf2mz476iWh1WlBdtKw/qdh4NMoPRTRZDU5zpJjyDzxqjzybiMLDVaIHs1x6cUFLg74
	 HOMs+2atbmViziGByuaciU/bC4vV6YOFNu7gG4Jr1bJE1aLcGMlDcZVMff4QOqDUn6I1T
	 nt3jQ5s+kdLWKSF/tJWMP8+fuqhNPotgHOyqWL+groLTSHqYTly0kGf00aG5Vrs5LCZt/
	 g++sjBMhXAGRRhoCPga+pgJJTbcjZZ/7VYn2HLHxyUSF73f0VJQg85Xt6I5bWe5qxQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873988;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sXwExRgCOo+QYls6/3H/uV6lHonMA+DMLivkKc3jDaM=;
	b=z4WI3igcTie85WEmLtavm2U4SzFhsWyD6FBdF6sDmnt/CtFcCxQi6ZJOHcRANX6XzZeD
	 zHyVDo0iQ+s/jS3/gpCHw8XdVvxVOJj93flze/rwghozoeECUJVlchVb5yuARdXjTFXJ1
	 kN/vuXmAWWD8QHrX9Fsdhl5l69nQewKIG5/pZWUjSTOLrs7Q28lxbNcDA1zG6NuEfiXvS
	 MVCzohl+UOD1emUtjbdlxZgayXHmRRkjT/buRvPqULmsdwYN6yXhmvQI4VEvHZ8ZgnNWt
	 k2LBk+aJpV7jIObYwoH9jitJtQySQjCv1naJ+GchLhTl8h+qqFce2lQhEwW7v4vy59g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ucpq4SFd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CCCE606AF3A
	for <linux-ext4@vger.kernel.org>; Mon, 21 Dec 2026 17:26:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ucpq4SFd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C8B31F000DA;
	Mon, 21 Dec 2026 17:26:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873988;
	bh=sXwExRgCOo+QYls6/3H/uV6lHonMA+DMLivkKc3jDaM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ucpq4SFdmvSLvgA6sK9sTsBJwxqsi7j99v9j6m5DASdAPS2iBcZasFeZFbr1OROnz
	 yYV8YItf6uV77rkY7nNRESaOKHRPNm12V2NXpUCSjRnEf3StO+WkgRXwkjPgmaNUqS
	 OoYH3MPRkvC+livNkU5mByepCJkvPYcdkKmSIULbwAKo+amCMF0dM+DLQDjy758eex
	 Ki2Vfyfayhd9l/KZN0duG4xv1GyaOTsDpwnp7r+offW+9qbuQtsy+UjPPGIe0PTf/m
	 1z39gbxr93djHvGIJRlzqZ01gyviiglTVTj9Il0NIH/zLeI0fabMbGBtnQ5eeLr47a
	 FZnWdH1KHsnnQ==
Message-ID: <sashiko-outbox-282050@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] ext4: stop verify_reserved_gdb() one
 entry short of the block
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261221171316.1184659-45-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-45-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 17:26:27 +0000

> From: Kaixuan Li <kaixuanli0131@gmail.com>
>=20
> [ Upstream commit eb63eca72747d85cc0ac3e7d8044bba77080a3f1 ]
>=20
> verify_reserved_gdb() walks the backup group list, reading one __le32 from
> the reserved GDT block per iteration, and bounds the walk after the read:
>=20
> 	if (le32_to_cpu(*p++) !=3D
> 	    grp * EXT4_BLOCKS_PER_GROUP(sb) + blk){
> 		...
> 		return -EINVAL;
> 	}
> 	if (++gdbackups > EXT4_ADDR_PER_BLOCK(sb))
> 		return -EFBIG;
>=20
> [ ... ]
> Signed-off-by: Kaixuan Li <kaixuanli0131@gmail.com>
> Reviewed-by: Jan Kara <jack@suse.cz>
> Link: https://patch.msgid.link/20260919113940.1823559-1-kaixuanli0131@gma=
il.com
> Signed-off-by: Theodore Ts'o <tytso@mit.edu>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-45-sashal@kernel.org?part=3D1
