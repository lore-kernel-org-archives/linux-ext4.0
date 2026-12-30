Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620756;
	b=fv9oLMilMLbET9j+WBjWMfJ8bTa5yU7L2h+/ZPv5inE2onkObwXt5eTIsETbU0PEkVWM
	 nnuQOzSBE8LV7D/gibfl1LOEOTXPUSyPpYCtU/n0ilD8Vl+DZMgOSzrlew6DXrutdHqRB
	 LwEs846K8t90yAEJUTtUxXQX1kRtuNJ2p7RCRhNtuKccqLwIEjU+KDW+Ifgz/fXEnyx84
	 +rtn058c44LE7APGTjEW+XpMDGvutFL3Z/wpjRUsQZ7Ut0wB8QeMvJ2xUI0m5Npjy/9q1
	 Puji8gFzO9QCPeZ1BIzzureLmHVvD0XNMo03ueSk7mTLDxOeVqMXl2aFg3LxES8eOlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620756;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OojzBkkk0OoePIlqbwOPINswoDtU4Bqxttequk73Jrc=;
	b=ICm4FwOewsMZMPGg8B3WFviKBOD8gR1iMkoWLsutw7Eb7QE+72rAhKnovgju3+pBgrmJ
	 oC+aVqPj9PDpJ7XmlguIrjHnrphP+l31MxFE38LKJuxq3DVFWPh5awBrk24Y2mDyOW0M2
	 L950wOMCaN1yEPSrTOVzEnHPJ3qQ6Babf4i3m5edEJtcCCxMpLFmWa+gbytjmY6LUk5Ld
	 jKP1JZ3+o4jWGl0uTjT5Ao09LfW57OwgvcRe4Ct3UjYrt60EdAxxShdw1LM+eoLkQuxrN
	 cYTta4YzjET8nHOdx55AQyjPbhceehkEru2hdSjBnjHgR1O0ztrGCMp6/d+YVEXrDUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QMB/A1aa";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7274E606A684
	for <linux-ext4@vger.kernel.org>; Wed, 30 Dec 2026 08:52:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QMB/A1aa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEFCA1F000D9;
	Wed, 30 Dec 2026 08:52:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798620755;
	bh=OojzBkkk0OoePIlqbwOPINswoDtU4Bqxttequk73Jrc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QMB/A1aaq7dCYgmqq7tDI5VbaglHgSZtWF7rS1f5APKtpQCyrI00uGL3JRcPBG91Y
	 bmyzjqXeosokVj7FIR6rPx4nJ+L0+NChEtpVG5Rd9Gy+NDGP/nTBI4YEJJhGuTvWW8
	 93ZilWe59MHpKmJwUvZo1KXCCeF6g6MttP/hg7A4MO6YioudU5gY20fEX2ndh6S0ob
	 MnGYhTMtqqYISTMj9EsSOCx5hZLLxGuRk5k9dvRg/2Hw6jT2kk5O1MmkyOudzP/qKf
	 x8msVS8BZvPDxQ64y9P4zQO5X+1uA9748ff90spjIpuLra6vycGPcOfl5jCnJuu85N
	 xlygY6apOMJLg==
Message-ID: <sashiko-outbox-292524@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] ceph: return -EPERM on inconsistent encryption
 context in ceph_atomic_open()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chao Yu" <chao@kernel.org>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261230084051.3372853-3-chao@kernel.org>
References: <20261230084051.3372853-3-chao@kernel.org>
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
Date: Wed, 30 Dec 2026 08:52:35 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230084051.3372=
853-3-chao@kernel.org
