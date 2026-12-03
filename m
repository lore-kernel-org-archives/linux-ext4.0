Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796339731;
	b=bjym9YE+nw6ULbj0FjjNKGykZptAbM2pbTnOYToVMyYO4FAAAqZ6jlsa45ggdZxmYLVm
	 pHKXUKNai6FOAOkIEi8sCCjkdg3fv8evJUARxhV3z7hsFP2v2g/Qp2fV/OAOYlJoK59SX
	 FuZUn7qWvggH3CwohR5XzuOAr1R5LA96EG3O8ibJzSaEbuMxCw8y3Voz5X9Tu1b/cYJet
	 Au+MJfzo63lVBkfDSZ+vgkr/Ba6/WSU+A5v66Mw4FoyeEJdlLnkqBHuNxlSYdx/k0aM5C
	 km2XaaaqvV/FTIJuX4SVv9MRpgYOJvhy5mawoXfMjMVTBwuvIfM7OCKf9RT+rMWPFNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796339731;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ORCdpNTKnc0d5NkijLO/+HP1pN7KR2j3Ty9IYKxMa38=;
	b=RsSH30+H5ryJ3Nauj0zv6838pXMQ83PG9YMOM7XxaX50qgDdRevrEv5yFqCqvuot1SlL
	 8mFtpXPIuNYaCvN20pa/yG/FqAIG/Z4bSVk3+DnGeRhtvF7Ed6zZBD7MbxqZzpOSZNy0k
	 vKun0UAgro3UJbyfFwtgK1Fr05EsH1j3I8cIZ62xclHzyizU/rNHKsjOrucdEdAer4U7B
	 b62/Yl9SdJU3t/+TH1C5/+Fwe1ISLI/ls7A2VANLni9DPXGpajBGoQQ5fljfagxBP3S8N
	 mXgbeitIUl2JgaxpTMq4XoFRinfykZv7BCe4oLYnLrmK3paEldYaWeOiXakKQTU3nqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cvXTkcDH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79131606A334
	for <linux-ext4@vger.kernel.org>; Thu,  3 Dec 2026 23:15:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cvXTkcDH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35D071F00934;
	Thu,  3 Dec 2026 23:15:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796339731;
	bh=ORCdpNTKnc0d5NkijLO/+HP1pN7KR2j3Ty9IYKxMa38=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cvXTkcDHeOUHuzYerN2VsnBc2DQ5IMhWnkyd3IhttqRCRd/Yg3yEu6oIh/9YvSXyK
	 qBSoHDFqYp88oefksYCjahB13ToFl9P8dMpCV6IgiGHfYxNmgzsQFq4R9WGH3r9iv5
	 s91NYsn4UEhYUQOOYtCmvO8y86TqHBV7kY/Vufft567sEyZXv3JWSwrG9iZUV+ZHyT
	 ub4FxEHOOjqtSWzr6UWVF7FIi39AUWkQ8/31v3cQkHJAmE8d7DUcPi9KG5IIYoiIKe
	 L46cNKDHjEoorstunoUQqo3EduUHOVWPBfzRJQnESqOKRhoPG1U0xPglL8yC9Xn1eK
	 n4ejN/sLfu78g==
Message-ID: <sashiko-outbox-248784@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 00/13] Data in direntry (dirdata) feature, with
 KUnit tests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Artem Blagodarenko" <artem.blagodarenko@gmail.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261203184938.422849-1-ablagodarenko@thelustrecollective.com>
References: <20261203184938.422849-1-ablagodarenko@thelustrecollective.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 23:15:30 +0000
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 13-patch series:

- Patches 2 and 4: no issues found.
- Patch 1 ("ext4: validate count against limit in ext4_dx_csum_v..."): 1
  potential issue (1 Low)
- Patch 3 ("ext4: replace ext4_dir_entry with ext4_dir_entry_2"): 2
  potential issues (1 Medium, 1 Low)
- Patch 5 ("ext4: add dirdata format definitions and access helpers"): 2
  potential issues (2 Low)
- Patch 6 ("ext4: refactor dx_root to support variable dirent sizes"): 5
  potential issues (3 Medium, 2 Low)
- Patch 7 ("ext4: size the htree root from where its dx_entry ar..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 8 ("ext4: rename ext4_dir_rec_len() and clarify dirdata..."): 5
  potential issues (3 Medium, 2 Low)
- Patch 9 ("ext4: dirdata feature"): 8 potential issues (5 Medium, 3
  Low)
- Patch 10 ("ext4: add dirdata LUFID support for directory entry..."): 8
  potential issues (4 Medium, 4 Low)
- Patch 11 ("ext4: add dirdata set/get helpers"): 4 potential issues (1
  Medium, 3 Low)
- Patch 12 ("ext4: Add EXT4_IOC_SET_LUFID ioctl for setting LUFID..."):
  11 potential issues (2 Critical, 1 High, 4 Medium, 4 Low)
- Patch 13 ("ext4: add KUnit tests for dirdata"): 7 potential issues (1
  Critical, 2 Medium, 4 Low)

Detailed reviews have been sent as separate replies to patches 1, 3, and
5-13.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203184938.4228=
49-1-ablagodarenko@thelustrecollective.com
