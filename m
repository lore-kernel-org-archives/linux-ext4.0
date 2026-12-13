Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177035;
	b=1NV8y7rvywVxm33obC0TCTgftpoa3k2UztslehZJnsQ+7YtM+us5F6RBMjrMXESBDqwY
	 4XuMGFj0cZfRCE+C2A1ZeMxdAokookZUxnk9jmt1X2/vg4GO7v2XrZcCQMOGTMM4WrMAp
	 jKHVoQUhizqd/X62yGEtxI4VZymGIDWInAbrH7urj/ZFf6ws+HBrHJ8fMIBQKmC+q6sYC
	 SaeDem4mD+et7Uph1G5Tu9QrBbaue8tRldrli3REYz+2Ed367FQSXANtIPYMyZx7GH2lI
	 62yv5OPi0uGY/N5vE1QAYTKa0mNUjIuKD2Z+PDw7cbwuXHKVMWot4ec+45fKRmvkUeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177035;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pvDNSkz79CzFH3f+Pl7Ljk4R4nFlHttM0YOCnGR29/E=;
	b=GsnQihiDmzQAbLQtVddouhm0APtAaCEBkfgraZPRacelkPk5uNAquf04BEE62D8JF1Bu
	 YosoeM9UNb8mYzZCs/K6rRSpTwRBKfaS56825QOpybIqwuH/A7fyE4W5oacXdD3KCOjQl
	 55MNTxYhKnZz1Ie265xnF9hvRM/+1omB8J4hSvIGQZDs+sHXTs9+wexUug/mkrGT/02ZC
	 MCqGcJOCUpqEF7wsj9akBqsRlW4/0fBpcl6EEg0ZMGdpDWTQ32kJ8t6C+87hO2GaYY1C/
	 3ueag7Kn4SKg2EEvcrh+qREhCs3PIYtP/8jcIvieC/cREYZIM8jzjyjEneb/Matj2Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DnuoTp7N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95946606A31D
	for <linux-ext4@vger.kernel.org>; Sun, 13 Dec 2026 15:50:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DnuoTp7N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08A131F01562;
	Sun, 13 Dec 2026 15:50:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797177035;
	bh=pvDNSkz79CzFH3f+Pl7Ljk4R4nFlHttM0YOCnGR29/E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DnuoTp7N+kYEJL5tJQ0x6wBoWPXW41PlDXzlFfv/n183bq/YkHYnn3K/vwuW0erFo
	 CTiCPAXIfC5rmYVTTazICpI0kWS2/n7znIb8Qs2J8/bcLioK4FjPEkJMBTHJd2ykys
	 oiOVqECeMx1vYHDCml9122rruaPeqSDgPhEFK2bp/qabrTurN72Y5kydI10ABPzMeL
	 qACdIJpxv2uwJpQUZACRYhVlEjCrmeXoxwXQdcpl9Ere3tWmCuaLEuyEfkuYshX75Z
	 XvPk4pZy4aMj98/RzTJ/QFhkafobIiNgBJ399iX83t5MJJ4pPnIxaOifRe/pz2yJod
	 Ocs3Rcm5YqyuA==
Message-ID: <sashiko-outbox-266911@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/2] ext4: punch hole beyond i_size
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ding Feng" <dingf3ng@gmail.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261213152842.56121-1-dingf3ng@gmail.com>
References: <20261213152842.56121-1-dingf3ng@gmail.com>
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
Date: Sun, 13 Dec 2026 15:50:34 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213152842.5612=
1-1-dingf3ng@gmail.com
