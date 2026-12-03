Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310468;
	b=Ji0svgzwWSt3zMVxgsUlsd1OTvVmjpzLtv6r6yIX5V6NScNbVxOiPLebkMo3FRL/2+rx
	 prZStuVVAVHNP//fiQOMJm+wUb1qq87TEro40n4Swy7pFWkDlkCoEi0dqpGcKzYM8Qsqh
	 9B5LgWaGkwcKQZzA6az8bL9Kvaj6enEUp7n32CuHX7PlOqr30rXh4ukaJrPmuCV9tG3Qz
	 ERLMqIPvwBe8zy9OGFtf9mTQtN3Ai6qjIkrs9Coa4L6uGKMGTX5cRiDYPcQFzmIbyDeEe
	 icQ2ciao9JkqawEMe655pakv0GLbQTz8RmlYUUFZI49350l90fKpULdjRy5frN0wNzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310468;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=LXii+4h6IupdbCEUUAuDiD3dRghJAP1VrFbXMSZDZg0=;
	b=USU9zA9aQnDOMKK56mkcH6D+1/px8Trx114YCdKCzT8HJibD8UqpMTUraYkIH5EOtwxw
	 LauUGWVWBXxLpEoscVmz6v4ZJFCtojn7O1zgHd4jL7IbMVzunHgBGqZEy/QRbB73hzlej
	 mmG9NR9nntbHpXcfKG5M9XlbIb8D3n9KcNLtWkdClcWmZEiVu+jg0yp/ygNDhaV+gljNe
	 z91F397+RLk8xJTAePharsyiNXCc+lt+75Ou904CcmBt3xhMOBy8LVcm/0TOM2RVCvY4O
	 Ofkfuog/Vcvf+P/dIbL94FxXgGsWLtIAuuZAV1xq+8CD3ggRPdv0wZm9/t/3NFNfahA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LSU5h2Wc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 746FF606A322
	for <linux-ext4@vger.kernel.org>; Thu,  3 Dec 2026 15:07:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LSU5h2Wc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FC301F000C1;
	Thu,  3 Dec 2026 15:07:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310467;
	bh=LXii+4h6IupdbCEUUAuDiD3dRghJAP1VrFbXMSZDZg0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LSU5h2WcKvRSyviIJ8Yp0uv0lndmWgRDGCZoMWD7nx8ua1/ZVMP/lj++8AavrVNsg
	 n72GNt3aHxZY+sDC8/Fyn0gXD4LDJdFROiMuyQS87Wifw8BdiQ4Jl+kh8w+gbl3izj
	 FhdDfUMAx9W7A21mOJm6woKEXpV3aNPFPWKzyuAaP8/WvwSj9KxQu7yPYDTubLfDai
	 vMw5JuIAWm88pmIwdnzJdUWrQCYaf+tKFDxW3D+P0S8mqA1Ah2+zY1DG0nwFQpU1Ud
	 jhuPRYii287VdC3gGBL615zIfWR42aB5PqwgvA+sGlZqASVpiJN76MPQvefAi090sY
	 WD7SOtuGLaPjw==
Message-ID: <sashiko-outbox-248071@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/2] ext4: punch hole beyond i_size
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ding Feng" <dingf3ng@gmail.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261203141536.52700-1-dingf3ng@gmail.com>
References: <20261203141536.52700-1-dingf3ng@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 15:07:47 +0000
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203141536.5270=
0-1-dingf3ng@gmail.com
