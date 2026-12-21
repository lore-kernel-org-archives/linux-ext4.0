Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822654;
	b=Isf9TGNIDmwmEgjDGFgSifhel23WtWWKPWvmIis34SBL0AFO46Rb3VrVmJjQydhQlkeO
	 +mHaW6kVNyiDl+RoLdXT/aTC1Iv66lpgbJO5WPpnZ5NtvCvLftDsUgwfRh2+ssiYieGl7
	 oadpMN4n6W3tEERyhK90Pv2xH/5fIliadbceBTA14jIGjErNcOsQU/MIxtqwT3xVKL4UZ
	 Qqg+qfVHag0Kt9iM/zCRgNePbovvCq1dWLnNqiOjv6Gr+TAzyOPoetHbjp4gKaEP1g96a
	 eOw/DVdmV65Fvn78o3o0ve9OzdaT8sb0rARFn9q/IYVcYPoW/DEpg94kPuLcTCBtJeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822654;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=F5vH6Swd+NLpit2hXgOSUjFIzG8g2rHwPw0Ud1aBUAs=;
	b=tEmxApaVzLS3xgJgKcORUP+iNbisggkDrWwyRdyWYhg/P0SLFmEkyp/n3eDz4MDaUbe/
	 KJ/N0sBFZSkVfRnNqzRAiG0HjhUHHWb3YR6u+u94qOkC/vc7WEJa7VR/DRwYPp3Tm7NUx
	 iRv2nhE+W0p7OynqM1smO6vyX5E8rjQ/fc0jB9moOCKEXT2cmCTC8YxJtkRvS3BAxmrHn
	 JZw7PxzP8FhJs9vWAnDwSUZ45It/7rdBd2pEhm577vqhW5eROt9ajVaY6rdXEYezj3YB8
	 luPjtOv4U/a4qc4/lzhIM2Oaw8he49p4YgNsPzTUra+DiDDaLDjb4m0WGM2Ov5Kbb/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bUykAjma;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFED2606A31A
	for <linux-ext4@vger.kernel.org>; Mon, 21 Dec 2026 03:10:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bUykAjma
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33F4F1F000D9;
	Mon, 21 Dec 2026 03:10:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797822654;
	bh=F5vH6Swd+NLpit2hXgOSUjFIzG8g2rHwPw0Ud1aBUAs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bUykAjmabn5mTWKf6XupSec5WgpKf2bL6numOq4CR8BZmrnKsf4C7ofCh0RuijU3S
	 YFXFXzdof/2KgTUGy53lJWMDKgF1mthP9Z2lPTnCAFk8cMfWruIdGxX02DbIorB1Tt
	 CxI8aMLOpgSA1Wm0q00YBP3HuMEkyzKMyll9Zro9FM02YLN01Y4RRE0IryEipoP03Q
	 QX7rbw+Vq5s2JuB0g6GpYytsVorC1ZL8U271jAyDfEX2b4eUbX2fq+JCP2Q5VTlrs0
	 0jt99u6ZRyuLjAA6zehk4cfxA4Qf5kKYpgF67BMVVCCx+K6Zs7ezxU9ojCGBCiXven
	 Cp/fuubDhmmKA==
Message-ID: <sashiko-outbox-280889@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] jbd2: reduce contention on the transaction counters
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pan Deng" <pan.deng@intel.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261221030232.2031714-1-pan.deng@intel.com>
References: <20261221030232.2031714-1-pan.deng@intel.com>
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
Date: Mon, 21 Dec 2026 03:10:53 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221030232.2031=
714-1-pan.deng@intel.com
