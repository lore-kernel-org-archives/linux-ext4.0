Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929675;
	b=AnAKniqnVsjAtYfzKnpCLRoVhBF+mpTa/a1+9t3qKcj2SuPDEYefJcT/4/Rti8BKP5IN
	 KEI747pBq8YBnK3buadPvbJegrB+t0wKcaOssaplLPnWPs67sW+obbEkiC7G1efL80OBp
	 MewHFHB5GdZT/7x3N+CT/Hdf6z4bY98eALkuOT22dEOKOLHAx0WLwKkMJtdF+wfqhAuXD
	 A0E7nl3gZnDltsXJkYNJsRs9PVjfmAre/Fcv7zNbU2sErjpd5+Xe7bW8lBiErvvvbFsAu
	 /IBpcrZ4gGOoQNZVqo+XlOf1eIYFNWGPEdxeg8xR+yHXKq/I4H0Jxq7f1AAAf2pbsWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929675;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HuuZu+R2ThkRjAjZx4FhfFmOfsZGdAwx2dibBCebRMA=;
	b=jONFASVkDhhOafFcjE6540Xiwrwg6rq97zA/xIkpVT65kQxGTsM8F8eRObPUa84GqWei
	 Di9i87LnuetAibqu+JITwfz+NWHZqwKU5Q1tSmGQcL6Fho5b1leiHwdyiLeMxBljAODZ9
	 7bGpeEvyIoHFFn6rNRYq7D4Vuds8izfwlUSGq3MA2nROv7KPuHAmZnd/Fif4qTDUfUK++
	 D2uDAeQekksXhk5noBR7sTYBvT2nTVSqj1FFbLqB6sJ++yVf+yffLz44f9nHu4evKcli9
	 BCFk94PyYFTsH46WFrPqLb9jtJAZjxzxjYIktDvxIN/vuN93m5Bp76edHmKFBNSvTyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WkEQlyE7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E49B606A31A
	for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 08:54:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WkEQlyE7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10CB61F000D9;
	Tue, 22 Dec 2026 08:54:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797929675;
	bh=HuuZu+R2ThkRjAjZx4FhfFmOfsZGdAwx2dibBCebRMA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WkEQlyE793vdihoHbwpMcRkW1MzScHS1/J/RNSxv//par1/BcCzibLgApE3RdYJyo
	 EMP6mbaXIWSVY4O318RSCvazhAPPJ7oOqLowD8tr5UaskDjM671UfD5JPdpc3nffRi
	 dNGFxMFlg8fiQg2CVX3PCW/m9L0QabXpbjCc2lDnvaUdqV6dwo/D5oJpvXwo3xvB5k
	 5sR33cApuTzxPQVa9BHQMWQSF9JpYxxQACSNoPl1zbznQd3I2944Q/AAwDEjkbJ/Ls
	 yR4SlKTHOhVggX49hRLjZhzwJwk6//Yj6StnfWw7rToqXe1ImLH0e6dpZw7uudlpje
	 4wqlQBlS1Gl1A==
Message-ID: <sashiko-outbox-284031@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/8] ext4: fix data loss in inline data conversion of
 regular files
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?UGV0ciBWYW7Em2s=?= <petr.vanek@e2b.dev>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261222082857.734341-1-petr.vanek@e2b.dev>
References: <20261222082857.734341-1-petr.vanek@e2b.dev>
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
Date: Tue, 22 Dec 2026 08:54:34 +0000

Sashiko has finished reviewing this 8-patch series:

- Patches 1, 2, and 6-8: no issues found.
- Patch 3 ("ext4: restore inline data when converting it to an e..."): 2
  potential issues (1 High, 1 Medium)
- Patch 4 ("ext4: retry inline data conversion on -EAGAIN"): 2 potential
  issues (2 High)
- Patch 5 ("ext4: convert regular file inline data through the p..."): 4
  potential issues (1 High, 1 Medium, 2 Low)

Detailed reviews have been sent as separate replies to patches 3-5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222082857.7343=
41-1-petr.vanek@e2b.dev
