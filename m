Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795956770;
	b=ZJw1yC2T15kKz5Q03XbvRv2Cn8djjOBOfX3cNhEC4TnaePJWoI0QGRjlrbeQXohgDpG4
	 aCpb1Rp0SMKL+T4oUpC1RGjdnNYd5O1wz8NxkgwLwEIABaCjmC3CMkha8HpThexwOTlls
	 KIIWfWWxADQkKPd/xHhr1JWE1rL0D/rQ0aET4KZMtg/1qZTFqo01LjFZzrnnCyRP3fOK0
	 8TEL5n5gSh4EIWvwvNzfUNkaW0Ewe7/ayHibEo+LUx9YKgsvh9l21T9mN2AftJ/qcO6jh
	 tbOhMzr/YpeT7ruaphKdGrjPnSO0IZU04lon8SVWbQtEvYG9qvwmFoxVWee2QYJVPrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795956770;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=Ox4aQ7Btap42TAuuLAk53ChRnniVZuF+I/2NXX6vmdk=;
	b=ip2axgwk9jNx8VSnIldh+8Cogb8JHrfo5o4kgX5b7MS+/RwasRoLuABj+ofP/8ejHnBt
	 EslnHXI0Op/afcB5PkSc3AGf/UZQrrun2fZX4SfezEH1fLOLQ47r7IQnVNdQNk/1Xm27z
	 iKRcFu6GBX6emk3aXDhixqbBSQUadTNidlR98HuHZbVcJteD9O3cefuFM0RN2gwiIgvqS
	 HUeRnRAlz3+3877uPEIe2rvuFqT4KASfylBgyOTCz+uuemo2XvSA1dLvgJ0C9LVCIJdKX
	 CzLBXeBpcg/NS7ZaU4EJKj/n9MVLjTq9n6vaObGD0aCIeYm5a6WMdoMU5z8dP29sUjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AGwDfSOf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9694F606A31C;
	Sun, 29 Nov 2026 12:52:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AGwDfSOf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 462241F000C1;
	Sun, 29 Nov 2026 12:52:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795956770;
	bh=Ox4aQ7Btap42TAuuLAk53ChRnniVZuF+I/2NXX6vmdk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AGwDfSOfkbsfPUgkYC4XimpOuEOv36Fi8Q41g6AtUuUF6IGfsXSVnpU4/GR5tac2P
	 nhEWv7w79UY0ylF8GikaJWxsde7VRW2uAlEMsqyLld/zrNPjClJRYlJbpDPqrOHMKD
	 LnsG8r0V8LrwostOjn0CHArDsq/+pI5IkcdEpCUtJ86jXGJLiYnNbJx9UJxLJuKD0M
	 2JA4QOTH8HobC5zHvjGiOiU/QVEkashyTKIuXr1V1DoWE/HIiLX4QJbVrZx+8nl95G
	 +Y4r5Un7lZ9IEUeBzIx27RDYFyhLq91AIOfFZ25JcC8j6ai8Nw1V566Z8YA/J1oP2x
	 TOLOvD7vxCyEQ==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id AAEE23499AB9; Sun, 29 Nov 2026 12:52:46 +0000 (GMT)
Date: Sun, 29 Nov 2026 12:52:46 +0000
From: Mark Brown <broonie@kernel.org>
To: David Gow <david@davidgow.net>
Cc: Simon Trimmer <simont@opensource.cirrus.com>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Richard Fitzgerald <rf@opensource.cirrus.com>,
	Brendan Higgins <brendan.higgins@linux.dev>,
	Rae Moar <raemoar63@gmail.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	David Rhodes <david.rhodes@cirrus.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	patches@opensource.cirrus.com, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org, kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org, linux-ext4@vger.kernel.org,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH v2 3/9] ext4: Give the extents KUnit cases distinct names
Message-ID: <ce6d2ef2-ee82-4807-85d0-ab1938a41f1a@sirena.org.uk>
References: <20261105-kunit-param-names-v2-0-765b3d5275d2@kernel.org>
 <20261105-kunit-param-names-v2-3-765b3d5275d2@kernel.org>
 <179577021428.2515039.4493251096187566741.b4-review@b4>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="i7ml92cV2VEh003t"
Content-Disposition: inline
In-Reply-To: <179577021428.2515039.4493251096187566741.b4-review@b4>
X-Cookie: A watched clock never boils.


--i7ml92cV2VEh003t
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 05:03:34PM +0800, David Gow wrote:

> > The ext4_extents_test suite runs test_split_convert() against three
> > different parameter arrays by listing it three times with
> > KUNIT_CASE_PARAM_WITH_INIT(), which names each case after the function.
> > All three cases are therefore called test_split_convert, so they cannot
> > be told apart in the results.

> > Use KUNIT_CASE_PARAM_WITH_INIT_UNIQUE() for these entries so that each
> > case is also named for the param_init() function which registers its
> > parameter array, for example
> > test_split_convert-test_convert_initialized_param_init.
> >=20

> Note: This is probably going to have a conflict with all of the changes to
> the ext4 tests which have just landed. It still applies cleanly to the
> kselftest/kunit brach for the moment, though.

I suspect that the best way forward is just to drop this patch from the
series, then redo it on top of the ext4 changes after the merge window
(assuming the rest goes in, hopefully it will).  Nothing else here
directly depends on this.

--i7ml92cV2VEh003t
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCawwgGgAKCRAv73Ows9A4
iaR2AQDi0pcLfsEY7ilO99wUEiPB4u2dfmBnZT4d8N2exdgb4QD/a0CdbcA64ae0
c4ZK2c0vUWq72dPztbK2JT+2/mNUPQY=
=RGyL
-----END PGP SIGNATURE-----

--i7ml92cV2VEh003t--
