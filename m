Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438605;
	b=rpl+licjsTShuio9TcRaGPgdK+yFEwGJTGfb1wgQyYan8iZZsftg1KQysPsz7OGQ/5cg
	 MMOV3DE1ydptlz81PMNEx3CyMjnWUjrylIy+T8RGwceNIAN0evz8VaUyPhff/4Z4bk7ux
	 pFxOavSuxPAJCwARHNqKWhS1li2jKRBXyce656RYZRkKUuF0yYnqhaHavWul91jodHcD3
	 a04seB2fQcbRd48Wg9Gb1+OdGj6UZ8qlFHlRjEJwF+ki3xYugo057Engerhsfp9PFTb5d
	 BGUPliGhngA7YHQ2N97dbfKqX+5anGi8mIt2YKcq956cx/Y0cnqObRGTSba7FCGOcDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438605;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mmv+Scdm4liYZ4DSVyE4hBh9Z3kPf+x/Xb575gn/qpQ=;
	b=L5UX7EKfzL6OsMs0sXvF4k2EaLz6PgtDiFzqqM/1nUWX7ujpaJB2+3iYDqp/JJHsCaJ+
	 rHp+Ls3IlCkicr6wh8gG/QnC/tD/ihjR4QYog8F4DSZP6fqmVlTDuerwGKUxCvLF5vnTK
	 jbJiL/OXPeBeUsZhfsitHud+Cys6POJaqM5o72/SmstzQKFMRl+fgJJuB20W9O3xlhX/4
	 4yBWdVn6A/vYTp5KRHhASTj4PYIr997an51xUfZ+uZpzE2ibwi7UqpE6zYZ6hyJyyJ4sh
	 ewbIogjgE8EDTpaPjyvVp6aK59aNfjnv6xZSR2ADGi6c4Glvabqil0OZtqXObFu+qWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gvaOPiib;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9317606A327
	for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 16:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gvaOPiib
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 332201F01562;
	Wed, 16 Dec 2026 16:30:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438605;
	bh=mmv+Scdm4liYZ4DSVyE4hBh9Z3kPf+x/Xb575gn/qpQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gvaOPiib0vVbEILDrEyPBBWca5YdbrzeVGBCZuVQ16Z1GawP5cDhUvUU+k65s4THN
	 ZuwDySLdApyJ4frJ+6QTzRT4Z4Iz8C8mU04RZABol8Ny71vVLTX6DtJtl7ooTYRfSf
	 gQb7Kt2Niz00BiJWBdIOQ92Il+hx0jxHhKfaGK1N2TV+Qru836Y4rz/K9jeY/6wck8
	 jRLdT1KBXcxmRqboA4/Aa6gGXjY8lUj06/OLuoUwvnCh1jEz13EV9MNbcikWX3vpHu
	 ffgsTg6rAEPS3gx1S9QIEVMj+x0NvEN5otWh4kYHRarjiaAKqFS0X5UR2OesMtNUa3
	 4pG+U5ePcOmDg==
Message-ID: <sashiko-outbox-273477@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: Never record an error time of zero
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mark Brown" <broonie@kernel.org>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261216-ext4-kunit-no-rtc-v1-1-a18bd26a055c@kernel.org>
References: <20261216-ext4-kunit-no-rtc-v1-1-a18bd26a055c@kernel.org>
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
Date: Wed, 16 Dec 2026 16:30:04 +0000

> save_error_info() uses a s_first_error_time of zero to mean that no
> first error has been recorded yet, and ext4_update_super() does the same
> with the on-disk s_first_error_time.  Both are set using
> ktime_get_real_seconds(), which still reads zero during the first second
> after boot on a system which has no RTC to set the clock from.  An error
> recorded then leaves the first error looking unset, so the next error
> overwrites it, and print_daily_error_info() will not report an error
> whose on-disk time is zero.
>=20
> This is visible with the ext4_super_test KUnit suite on arm64, where the
> configuration used by kunit.py has no driver for the emulated RTC and
> the tests can run well within the first second:
>=20
>     # test_error_recording_and_update_super: EXPECTATION FAILED at fs/ext=
4/super-test.c:1280
>     Expected sbi->s_first_error_code =3D=3D 117, but
>         sbi->s_first_error_code =3D=3D 5 (0x5)
>=20
> Record a time of at least one second for any error so that a recorded
> error can always be told apart from no error.
>=20
> Fixes: c92dc856848f ("ext4: defer saving error info from atomic context")
> Signed-off-by: Mark Brown <broonie@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-ext4-kunit=
-no-rtc-v1-1-a18bd26a055c@kernel.org?part=3D1
