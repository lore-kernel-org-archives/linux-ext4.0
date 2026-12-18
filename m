Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591856;
	b=Xk8NtlyNa5PgkUmKdZBuOFftSHgv7YlZ/cEn/dGnDjV5IpBR2YGBgmBIQ/NP9JhLKTtN
	 abYzJWjeOVALuW4X5tc/9aIQM2DBfM71iROIIie4kmBTR8kSlg81F3KKPDBtsVs1xIA/E
	 6k4GP6cbdcq65UXhTTcNtHTXYMoPXOkHEGFf0DjG1M2trqpLyxDcFPwhEMadkG2bFYFHf
	 r81WwtJkYEbtz3inoh4HDF0j2lFYVTCwC4+wlKnNRG6DppJ4RN7CyIlPF3OjtNcrc8m2J
	 PAyDpaBf0TIrynpfg2QXP2+c05Gymtr65Vz6SsKTRknXcJtpiYA1FTTLu9ft6TL7azg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591856;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uGT4f3ABWciwhR60WXf74ZiG7lTriObGkYesBOgB5cY=;
	b=T3BWgjFtZC4FjzT1GoVd/6+I+BOS5LXadv9vpzJzvz19p3sn7gIF+gxZYiMNsBJA1jnq
	 FQ8Iej2N9y3CppDravTk7v1C8NiXEEmxCk/2+WpOJfO+bj0CII0rssHDlouqq7FPtetK4
	 wa1YD5sJGKW91BtBdNLtBSWj0XDfj4MNfmVfomyoeFg/9fWe3MWp4jrq9kG/uacKz1zX5
	 UD61J6UOlD4S7it3qfm2bxnkBcKv4pA3I8VZJxijRZv4Pbm/FJmATKTwWa1RcS/9n99oo
	 ExiPnV3eBsZJlTvawCcxaAi7cVjF3AT9fn6lZQaoxph5ce6X8OFNCwD+buD6lFe8tmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GroERjYz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D71606A32D;
	Fri, 18 Dec 2026 11:04:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GroERjYz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32E1B1F000DC;
	Fri, 18 Dec 2026 11:04:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797591856;
	bh=uGT4f3ABWciwhR60WXf74ZiG7lTriObGkYesBOgB5cY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GroERjYzO3rDd15BxMMc6t6aiaW3s3OeGxRaj7aQrUCZs83CsqrGg3zP51THH/S6d
	 3xTv7MOWK/MCW0YV0fxK/CNeE5FF8MTkBxl94C216fMnbc7AxUSrwyZnq4K/oEru9n
	 UizjMrOE76fbfia0UgnY2056Awhrs6imIk4xLQU77S076S7nGVUEgxtPYM2PAJDHOR
	 U5otB2C/k5lNDNQl0/ttIhcHkXLVQvV/IVWBjFmB7S0OIpwqmYGmIQg92R038pex73
	 yzXGYSBionOGKLizVQjU6sJsuAPMHwvUmHWE3ralSUxACuI3r0UCQTdqt80YtKEo09
	 F4jXR/6Ew6lEA==
Message-ID: <sashiko-outbox-277408@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 00/11] fs: report the direct I/O alignment of simple
 block based file systems
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chung-Wei Lan" <zwwe1f@gmail.com>
Cc: exfat@lists.linux.dev, linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261218101202.241119-1-zwwe1f@gmail.com>
References: <20261218101202.241119-1-zwwe1f@gmail.com>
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
Date: Fri, 18 Dec 2026 11:04:15 +0000

Sashiko has finished reviewing this 11-patch series:

- Patches 1 and 3-8: no issues found.
- Patch 2 ("affs: report the direct I/O alignment"): 2 potential issues
  (2 Medium)
- Patch 9 ("nilfs2: report the direct I/O alignment"): 1 potential issue
  (1 Medium)
- Patch 10 ("ntfs3: report the direct I/O alignment"): 3 potential
  issues (2 Medium, 1 Low)
- Patch 11 ("udf: report the direct I/O alignment"): 1 potential issue
  (1 Medium)

Detailed reviews have been sent as separate replies to patches 2 and
9-11.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218101202.2411=
19-1-zwwe1f@gmail.com
