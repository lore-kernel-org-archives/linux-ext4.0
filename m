Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797105740;
	b=WoUKNbAb+/EdxmyU2xOwYpCU5vDAA1buF+b4J1/v6HPOvYpi/1QXfVmeJGYvOv2y6vvk
	 aJMAXt7Awq2J+Srn+RUElps9roTNy5eEWIquLtfpO2TKo3jNlO5KWIdYnPviyeSoXdJRy
	 xFyEU78VwegKNEiPavczrmvdbTV0BxD6Mi7qtKR8UlTMm6gVdaxLPA0Ugp3M0sUpA5VPI
	 Ccx0cgq7K/N0mkfTD/EJze1QIEr2JU6RAou2QMw1vJkzkwzeTEDt0BNUXRTqSeXHm0Ulg
	 e0voP5ew6ngTm0D0bthI7R7+yUpPxvz6gUPDVDEQbVNGtl5naateOAlbCklJTx7z9pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797105740;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=j92x94tSb8n6e3cw3D3MaDiiWRxxHjs/xOD8C2h6pH4=;
	b=cceYnCt3NNK8DAloylLLWt4Huyqeda0ELSOCePnlqiCSV+aRiCuU6bkZCgMjiv/J0X2c
	 NBIDZu34goOn8A0np4PEYdc/hBeynSLQKkN3T3/npqqiPgzNJMm7rvThGEmoFqrVdCgKP
	 Nt+X765oxaA3Sz4zDT3CeVThgBb84fTeaoPqMk774PV5uOQkgOxSnSkjNhRoRhWAuSk0v
	 LlC4Ii6Ok17uDpLpWfAOKiBTKWdF263WXtMVUVhFkZA86q4nJpDqzVHDtOBZjIH4IZ4Y9
	 BKm2XC5iDLjBlWFObArp/6XAiFRRuYkWXYF0u1RYw2HJ1MNIkWFQIlog/a7oYT+zeqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e+MDO09D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E78B606A331;
	Sat, 12 Dec 2026 20:02:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e+MDO09D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B1801F01568;
	Sat, 12 Dec 2026 20:02:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797105740;
	bh=j92x94tSb8n6e3cw3D3MaDiiWRxxHjs/xOD8C2h6pH4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e+MDO09DHD5fUhbvXcJQT9xG36wdrE6P/wrYlKlr2kFpuOsPmrsh+YnnXoNgLL8a1
	 dYwf0pJSEU9+KsBKsIaRKKEfrkX0EvTb8pRY25T4NkVs8f6xJpDE/OmfmrYtoHIf3f
	 bto+MxeTMkdEQZQSYDIW8I0fbCWGtu95Rw/0a3wpjsnTQD+TBEdZFKDa2zWmztxkYo
	 gaY/YY8ayvRffNbiW9ibp1eYbCWWy9NemqFKJ1fQ3VS6hnG5lfdBnMDSyemcQYVoWW
	 xOxEI4GBfhYNYxj+a5p2AcX5Pef4+IblUUF7IfQ6PU5bxXXN4LDPQe51T1hQ7s+5ZF
	 pP3aT2pZF3WJQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Aditya Prakash Srivastava <aditya.ansh182@gmail.com>,
	Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	linux-ext4@vger.kernel.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.12.y] ext4: use fsdata to track inline data write state and fix race
Date: Sat, 12 Dec 2026 15:01:53 -0500
Message-ID: <2026-12-12-1-daily-reply-0009@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212-ext4inl-612-v1-1-c55d228e6886@certik.com>
References: <20261212-ext4inl-612-v1-1-c55d228e6886@certik.com>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> [PATCH 6.12.y] ext4: use fsdata to track inline data write state and fix race
>
> commit 7edbb323bab2b2a609016014caafdb651c898249 upstream.

Queued for 6.12, thanks.

-- 
Thanks,
Sasha
