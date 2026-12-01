Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133258;
	b=d/Nvf/iuSj7rrxu86ZkMOHYEdasLIHCyLkEzxwoYmdThsX7Wco3h3IWIagvjZ/qig+xc
	 KBTG0sO/uH5I+TZzBNtpzg09JCgMYQ7nYrjvmL+5Jxligcf8HIkGDUxVfd4n10lJc7pFV
	 3DIqLf0pGK/G6XC/HALV1jJeNNUe8Hf7b3SLr393hpAGQHmOqlRh/Jhdn2CTgQGUl7Gc+
	 z81X83tFLzQWz6luK/4jjhESmqF/zBSWN5DQmtU4I6bvAcV4kNDwk2j8CTBxNSSl78OYM
	 CO/rXI1fqL0m67eX8zbi46ZHTjgph6xuru3jOPUtwLhD4JJ8DHwlmXg+DHFtpE81mPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133258;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=SrSSUfZARsmuzjG3w7PH91T/BfrLDTbFpzVuBB3uNdg=;
	b=gj1CtBqCTvpbabAV1hWa6AU6p3AssnFR1wG8+lgBUn/UkfeGrMdpu3Z0M85Aiyzrmz/p
	 gmZb00Hvu19+6pZr+IDOjiEpYYpa2auiEdoqFcuJPTKw3tCrDrF0mkLOXZV1sgDixBSjk
	 6LuS7HvkGMexZXj9PN0elrX2HozKjTmIwe1CzqPqRisWAhi4dTp3feZKqtFpagobgijuo
	 Cgliv2meo4iRB+UE6YM7MxMHr0LIZvoHa12xKCGyu8BTjjtH/0LJmP+JFcdrR+X/MgWZY
	 +oPIncg3BC3Ld7aR+H9emTrESzkg2g87THMr9FVgpbwNrWJumxZpNgv+8vJQ4Dt69Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AIBRuk9M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5B75606A339;
	Tue,  1 Dec 2026 13:54:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AIBRuk9M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49A891F000C1;
	Tue,  1 Dec 2026 13:54:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796133258;
	bh=SrSSUfZARsmuzjG3w7PH91T/BfrLDTbFpzVuBB3uNdg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AIBRuk9M4jFM/jxIDqCAaiwhvzml5LjVIAddLLwSj3MOMO/BbCQHIFD46NjzBzVHy
	 NkDnZSTRl4APc1THyMiyhUaIguMfhZaf6AJ1IqrAlXMlKkr5Ghahp/PIj7W3Wx2ATF
	 FbzZ3uabpwByM11POHoQYaFmwc4xmMt6X/MoiJs568Hr7A7EwAWI57q0ANts6WrTyg
	 JbE/oB4e7WPyAUokMeoLriXl7U73CqMFeT3UxMgELTv4SN20TytuNQtcDJ/z2/ZkrA
	 2CJY6qJM16vq17PPM27ln6coRnrCrb/E+DqJ4ccZoI8R3f2QScreINCSzUyzllQ3kD
	 pE+LlNfegbs3g==
Message-ID: <sashiko-outbox-243429@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] fs: return ERR_PTR() from iget_locked() and friends
Reply-To: sashiko-reviews@lists.linux.dev
To: "Konstantin Adzer" <info@massivetech.ru>
Cc: v9fs@lists.linux.dev, linux-ext4@vger.kernel.org, tytso@mit.edu, "Mark
 Fasheh" <mark@fasheh.com>, "Joel Becker" <jlbec@evilplan.org>, "Joseph Qi" <joseph.qi@linux.alibaba.com>
In-Reply-To: <cover.1796132090.git.info@massivetech.ru>
References: <cover.1796132090.git.info@massivetech.ru>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 13:54:17 +0000
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("fs: return ERR_PTR() from iget_locked() and friends"): 2
  related pre-existing bugs noted

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796132090.gi=
t.info@massivetech.ru
