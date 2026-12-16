Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435041;
	b=r98Z0IRDqhPz+N/5lH9g8H5UZjONHM9zbxDx0Q8CBJA9uiZXJ95AMir0EWupsFajDnvH
	 +pZFeQo9sH6TIq2ePyTCHzPRBswM00eg1s94/54nVt1t53GAjVc1T8wymsbKTPwH/gZi+
	 ySnU8RhM9IPy4RUyNm/LWMWMRMnSRfgvu5+VR599pzGDi6mlX+z4EwJ3dGIFXx/EIaKi0
	 0YH7ZmX8ZQITMP3+Rdege+GknLte0Y7rLHSBnlw5ttfNwbaCofNWK6wDL/p3+SbPsuZgO
	 mLp7Ox7LzPr4jSdxohVmYCrlLaMyXZ3hq1+TPOfI9chZ8AwyR+Tn0Pc4DUM3z8a9vYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435041;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YygR4281qdFz49UzgxLEVXSNT3z/izzlgIH56gOxtsQ=;
	b=1rOfXV8Jfb2oo9/7M5DCsZBzxZVRxnM+pbAYyN/LCBWy8sJ3GXVLyJfBcO1KDITAcgRA
	 ISg0fh8DZT+DrKEN0Wbz3PnMiC5mHBinaVyQhz9IuNpDFItcyrsdO3Za1per87PlnQPaY
	 yoT777pEpmE1dK2LtAhS6ssl/7OduC5+4+1JRs3ruQP4tsJLnOUY5HFaKlm0jevpX8vRI
	 BF7zSSZ4Iytc9FwdmtqRvHgEfIG0TSI8T6TAt5OmUEA97hFaLIbWbeL+zKlDL9aNcHBcz
	 6TdUEEZU8F/BPYRMWirq7N5vs3MfYALou70K1eTA6akXSJq3DzsaI3LkQSRnXYYPYFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xv0tJjwz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D1AF606A321
	for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 15:30:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xv0tJjwz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D8DC1F0156A;
	Wed, 16 Dec 2026 15:30:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435041;
	bh=YygR4281qdFz49UzgxLEVXSNT3z/izzlgIH56gOxtsQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Xv0tJjwztWVH+Be877MKWtKz5r4QO0/aO7y6lO4dW8BA4aNBrpcFirflgB+XOMYQL
	 h9rWlgGC4cUvAbPnt/yooHDn+ArHzh9dKVhKI3h63lguaR7sxwnHkNDW1bTbzyNBAf
	 iC00DaLRP42+NMICcZ0mOMjePhbgxmSakqPbznaMoHQPM81KfzvgHDCdpz1b1zcOxp
	 O5HSv/JQTDXMOSzM0Q+P526sB5ugUe9N/oBHflU3CGIc56VdBKcrq4/Pb3WvXZ+5AW
	 ZiYA4/o6f090UiiJQSA5SyOrOvJalDwMjepGeEh6QsUHcjzU2rULCA0yqLWDXNWimt
	 3Vy4Pqdd9uaZw==
Message-ID: <sashiko-outbox-273331@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 00/10] filelock: share nfsd's delegation recall
 filter
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hungyu Lin" <dennylin0707@gmail.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261216150730.96063-1-dennylin0707@gmail.com>
References: <20261216150730.96063-1-dennylin0707@gmail.com>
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
Date: Wed, 16 Dec 2026 15:30:40 +0000

Sashiko has finished reviewing this 10-patch series:

- Patches 2, 4, 5, and 9: no issues found.
- Patch 1 ("filelock: move nfsd's delegation bloom filters into..."): 3
  potential issues (2 Medium, 1 Low)
- Patch 3 ("filelock: block new delegations after a recalled one..."): 5
  potential issues (5 Medium)
- Patch 6 ("filelock: add inode_set_generation() helper"): 2 potential
  issues (1 High, 1 Medium)
- Patch 7 ("ext2: use inode_set_generation() for EXT2_IOC_SETVER..."): 3
  potential issues (2 Medium, 1 Low)
- Patch 8 ("ext4: use inode_set_generation() for EXT4_IOC_SETVER..."): 2
  potential issues (2 Medium)
- Patch 10 ("filelock: keep the delegation bloom filters per supe..."):
  2 potential issues (1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 1, 3,
6-8, and 10.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216150730.9606=
3-1-dennylin0707@gmail.com
