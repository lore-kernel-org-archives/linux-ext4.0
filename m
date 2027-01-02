Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798907438;
	b=SBAxjX1Y8uXocOc+xzaN9245kcmRxfkyKpc4ajihZLCPuHW78UvztVLaBUWjgM8+G/6h
	 HTmtdZ8UiVUx05eZWbFMZ3dtzRrYzEzIhyLLPAmYIegQ/5gDl6k540GWMOCkZoWTyNMnu
	 f/54tHPcpm29ewmiKwHEorR0gnP8avVpxE03L3PqM+B1qlmpnEGlPfiw7HMde3zgcw6w1
	 5VKllmDbafDOz/qtZ6kjdiB/Pyi1XJkA8oQ8IREfp3s+mxPKJoQMV4M0ReJ+lALFXces3
	 qWavER/Af7/OSC4xPWQ9Ke2gyQ+ly4UgpqaU+tuuBfKfzUCvZ4XZafPpbBRuSxPfrYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798907438;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=G2GOX11lEJQ795WrApeHg3z7e5585bGrc1CfH2Kw7C8=;
	b=nq12O7h7HNJbeoxPmWctxTsmLb4yN3M0phlS3YDVNxwqhY47xCidBv12VCq/1VPuGlUk
	 0RF1qm9jmZre91Qum2r67XauwUlD8jE5sD8ViDkkSMeBp7w60nG0LNvaIBmSRgNmMVZd6
	 Srf1KxC6/NS10IjJQfEVQ4C6QQGQDyNe3rUHXofAGmRtwJT73j6dA72TNZsq7TV/Ft0Ec
	 8n97WCCKXtnXJJWqMZ8VUXE0IiEVdrjT/++sfYmiMEPll1OfQE38d7AfD4BLjOnjxzUyN
	 qguoEjG1/XH8VfHAJdSWMKskWNlNNGZLrYymN7Dfy6BvN31VPXPDEdllQgXt2tFvXdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TWAelejI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90F75606A31F
	for <linux-ext4@vger.kernel.org>; Sat,  2 Jan 2027 16:30:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TWAelejI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51F991F000D0;
	Sat,  2 Jan 2027 16:30:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798907438;
	bh=G2GOX11lEJQ795WrApeHg3z7e5585bGrc1CfH2Kw7C8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TWAelejIFts90iwhCuGBd9kybGSEKX3jIpWGNZwlemTq602LwmPkq+bNmksWfaNhg
	 RKJt/0tRwNDL/+4g0/Oy5fKoZG56epfxXbdzEgmdsFEiyWqvSyweS4xd8bgltf1HRW
	 ab3VSirl0Ncl4uYY9Yld7Ju9AMGiQbzEeLmvX3mdaz8PRi22eL9QPw030005eAEJbO
	 EJSDI4CvFvHTtCY/sZuMO9UKkP9PdBZbw3Eu4PVFc/BqttRfWWhUo0i4bGLo+0CVMS
	 sZFn4jgDxXjl21i3wVBfpLpy/pkfDF9UInHdvsRDKolEXcBPAc+xY7EY89hXXieQQq
	 vtiiqYBXItV2Q==
Message-ID: <sashiko-outbox-295640@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/2] fs: verify holes in block-backed fs-verity reads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261231052805.d7c04929a7ec42ef@163.com>
References: <20261225103854.2552691-1-shawnq1@163.com>
 <20261230184921.GB2498@sol> <20261230185426.GC2498@sol>
 <20261230190137.GD2498@sol> <20261231052805.d7c04929a7ec42ef@163.com>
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
Date: Sat, 02 Jan 2027 16:30:37 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231052805.d7c0=
4929a7ec42ef@163.com
