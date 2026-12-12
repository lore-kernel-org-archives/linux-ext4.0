Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034993;
	b=E8pgNm6BQ5uzNisw2c4bZeDQT+X2oz42i6paRavTxprreko3SxDN7gyTrOSrjQHrOb4g
	 6lHKS+gydtuConeOODMa2RrpLhLfHnxgUFHS0oOzWYC/gTSBiaW+cfyuQysyV6x3spinC
	 3aw2gVHt5jL3oiXslhZONtTlCn7tpHjHccdAf+VvpT3Pqt7skfI2Po2VgMD4j1Iw9hJlY
	 To95vEbJog/8Xr1YnavGkEixDtRV43Xhau057nxCNvuTReK1WAXMqhmQhvm2Jck1HL958
	 ILzqZVXaX9ivpoKSxsoQ36v7CW0lsT/Ch10e08Y/sBHLK/fVFf38lVQ6pf1zQV1Hrhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034993;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/FDHnJdeqqFCVLfsu7L1g1YfB/hadpHTEsurpmLong4=;
	b=Zd1kEnLGXq9Cv8sUgaAiqx2PlRIfU5sENtGAtbHAxwwqkrR0R6sKgkhCXxIyjr96f2eT
	 2s9SEVlnGU+JlxFVd9OdulOIbHTRe5mSaOWBEL6evppnEAm3ZDMjFxhsWolLnpU+MZ+Hp
	 yCry0WV7NOZYKp0KvlS31nv4OFBT/FTNykb8SuM5dU732W3znsiEgLyd+P4UEUBUEybtz
	 HMd9es0sCry7u1u8W5L9zUJxGy7bvboQcz8cqodyGCb6z6DHtmN3gndUQkJlO9DEZ0FtF
	 NmY26NrXUYzpSIjoqBhxKAQoQ8OddXjV1TpYiNRBuNuXGY7Yos8A8NkqKH8y2vJh19w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EjgQ3q2+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FA09606A31A
	for <linux-ext4@vger.kernel.org>; Sat, 12 Dec 2026 00:23:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EjgQ3q2+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A59B71F01562;
	Sat, 12 Dec 2026 00:23:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797034992;
	bh=/FDHnJdeqqFCVLfsu7L1g1YfB/hadpHTEsurpmLong4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EjgQ3q2+VohdJ/QT+wu4AEDwm/nRJ8ZYjkrxXYSW4/hSfPgNhTEMf8n9sLJmZcPCa
	 WYMiKKrTME3MKLSo1GjJmbAAWgRkV8j/VOs6INmGy3Ito8YYhhi2igLTz9h4Z1tyC1
	 UbbXGa9RM9TK+H3lyybepO51aTyaYhXgcHE9OvCjFCJRetB5AQZZor/VVuF4+5OU4F
	 5UvBZ8Q6mGYd+3qZMYUdFsIMrHE7TLQxJBOLHkskMAN7z4xmlKKpElUfH0PQKsSLYv
	 YxWcdT8Oi5WULiTU0vMiqWA6GfxLYAf68NYb9uvsFHff70DXbVT6nF1azy9hkq2U7h
	 7nIX3MFoAqpDA==
Message-ID: <sashiko-outbox-264802@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v22 00/26] fs-verity support for XFS with post EOF
 merkle tree
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Albershteyn" <aalbersh@kernel.org>, linux-ext4 <linux-ext4@vger.kernel.org>
Cc: tytso@mit.edu
In-Reply-To: <20261211233232.76047-1-aalbersh@kernel.org>
References: <20261211233232.76047-1-aalbersh@kernel.org>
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
Date: Sat, 12 Dec 2026 00:23:11 +0000

Sashiko has finished reviewing this 26-patch series:

- Patches 1-3, 5-11, 13-16, 18, 19, 21, and 23: no issues found.
- Patch 4 ("fs,fsverity: add I_VERITY_BUILDING inode state flag"): 2
  potential issues (1 Medium, 1 Low)
- Patch 12 ("xfs: introduce fsverity on-disk changes"): 1 potential
  issue (1 Low)
- Patch 17 ("xfs: use read ioend for fsverity data verification"): 4
  potential issues (2 Medium, 2 Low)
- Patch 20 ("xfs: add fs-verity support"): 1 potential issue (1 Medium)
- Patch 22 ("xfs: add fs-verity ioctls"): 2 potential issues (2 Medium)
- Patch 24 ("xfs: check and repair the verity inode flag state"): 5
  potential issues (4 Medium, 1 Low)
- Patch 25 ("xfs: introduce health state for corrupted fsverity m..."):
  6 potential issues (5 Medium, 1 Low)
- Patch 26 ("xfs: enable ro-compat fs-verity flag"): 1 potential issue
  (1 Medium)

Detailed reviews have been sent as separate replies to patches 4, 12,
17, 20, 22, and 24-26.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211233232.7604=
7-1-aalbersh@kernel.org
