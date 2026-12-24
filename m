Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798114639;
	b=Snsrlz5XEYJy/+ANg0kcr+NGKE99RCmWoVE/qcGbwpD9DAzUK8cQBZsyjtoYodKX3iLl
	 dP0pm1OQ3ByEzLy4jZrknYq6mUof9NbfxpyecIJCSFOinrWYUITNK7OoEiRuvZVYWxZxu
	 RaixZ039qrfbNY4Loow1Zec9+k1int+4uy1SVlH6xW83ri2XohA5vWGGG+H/BfCHXAOCs
	 0sJooCSaxQL4/M9UjKKktflSX1zlom2SpXGPOnRyBPyWLxKfzan8nhlEpf6Bh3TbaiTa3
	 50oOn6+aH0600/6P/+9flzt+QXzZwonk1KbrmlsLqdcm7XvBI1hsZtuLFTJYtIX/rKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114639;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=C8e1PWS20Q6552PNPW4Ytgbw5aNWi9+erBpqu1EcWPw=;
	b=p7mnwULNxvWgUTK8AH1PLzywEr+smRrmnVnCaK0ZQnCwwYOYdp8+OY0gbjJClhhi3HSJ
	 GNJQG/7A19MqUjGLJjwH9GtTFB6QiUQQ5MUI4gweU/IDjZr/g5/UGoghhvCxpcdt+F1bk
	 Qk0wZ0O7StIi8FdjxzV1GVARDkPB55XRhj/yCbT39ZoPa3UajSN2hCX0576vUaNEQvRDt
	 5wKQMizutoVVdYzcH7nM1mdjm7LMdHCeh4flbwtCRFm7/HGXKCoETEEojbprXhfIwnPjE
	 Jx//HrEhWBiFhpdowpvtF7uvyDbNLNX952rAb8ImsDAmBkdz9dfeHz93o4QP6iWhxng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EdHOiIry;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 627ED606A31A
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 12:17:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EdHOiIry
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D49441F000D9;
	Thu, 24 Dec 2026 12:17:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798114639;
	bh=C8e1PWS20Q6552PNPW4Ytgbw5aNWi9+erBpqu1EcWPw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EdHOiIryegaMcl/6gd2fM8lybgblAAkBYMK+m2vZL26WjrPbl1iTmpPKGCtym5WcA
	 l6QkPzrdXLZA8ZeNhfp9n9Vv5kAF7FjQqo1KDap9/jKeIM8gmHxccB9SQIneoSPl0U
	 t4rT9mZCppZ8wdD38ItQuRFuIyRdjF+XdtXiYnZIQqsTS+lJ7RU67XmfexdGS2L4yA
	 wI3mfrdpaiLJK58BHATX+qLpMPjU5JM348hJO5s0+zpKyXtriBvN7Ivf8fxAJm1b63
	 SLT/XAHZdyS6oZUibCYejm4HyW2hE9jqITXDtf+lFtUejlxC00N9j68/Gy2fGBqA1s
	 w2Z8ekYxfs7gw==
Message-ID: <sashiko-outbox-287300@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] ext4: fix the buddy cache of groups with a faulty
 block bitmap
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daejun Park" <daejun7.park@samsung.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261224-mb-faulty-bitmap-v1-0-ef15dd836a4d@samsung.com>
References: <20261224-mb-faulty-bitmap-v1-0-ef15dd836a4d@samsung.com>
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
Date: Thu, 24 Dec 2026 12:17:18 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 1: no issues found.
- Patch 2 ("ext4: keep valid groups usable next to a faulty bitm..."): 1
  potential issue (1 Medium)
- Patch 3 ("ext4: test the buddy cache of a group with a faulty..."): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 2 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-mb-faulty-=
bitmap-v1-0-ef15dd836a4d@samsung.com
