Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654774;
	b=5RDGuYyZp6JH/WDsphdNrCxcl5QsLcxfUm8qZyKgzBHXkOVrul1Oj/UeQ4/MJJi0gR34
	 VsSDppVdmv4SzcJqxvaqzajbIkFfHIownfvUmigvVeXU3V6uCx3Nr9smjUF51Qr5BhP+Y
	 9MezrgnKAqpareGYVpwJJTknCjJQouDoFy4hQkAEdYmZEZ6o9v2+wxahamSAShxvOuVAY
	 k1U/7TX7tv/aR3Oc1bMsU3g8UGpvELnaUivhZLIcKXWgry0r7ci0ImGu7iLx2KtC3KFbX
	 zHxEXx1gY6+eBEEOBjhUOXQnM2OdueTuGi+RR/iFajuKUFoXebfnnxWTRlJ/8fmZGdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654774;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=wJe1xvhNWbHENJYpjfq73Z9RBSv9lRTpW6PlkLQ+JKU=;
	b=jcinR2YF4XJJlTqPwlsimHCocnREgx6MVEl5cagjAa2IpL7p19Us6O30F2y5ZYAxWL8l
	 oSDG8zU4Z8en+iIMV6wjL6M6Bk7TaG+Nlva1qzgGiC5jkkPyG6YJgqqlDd9rnycx/Rey1
	 LxJGHS9Fe4dLr3+8Jsv6b8w7O2H25RhNNGXQwnhzsNDVH2vMBddQIFzBkWdBddKBqmuVg
	 LJm1eehrwwf9QmqOIkr2dac8yV/xW+2m4Td8ZiX4HFBAf5UDlRfeGMcCJcdbpdl9ZokEp
	 jw7SCMRmDh3bVCrH+cHDH9lnLj/7UvAG3OxtX0IlR3ss2y6TLT9Pgn6oBBT0p8T+NwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T5ordmDr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F392606A32D
	for <linux-ext4@vger.kernel.org>; Mon,  7 Dec 2026 14:46:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T5ordmDr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCB6C1F00A14;
	Mon,  7 Dec 2026 14:46:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654774;
	bh=wJe1xvhNWbHENJYpjfq73Z9RBSv9lRTpW6PlkLQ+JKU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T5ordmDreDUDcCmkfo+0PP2LV//KQiOMaG6DVRZsOgxybJEGQlcO8R8swW+8pMb6n
	 cGW1rUr4zoQCMCljnjvWeJbVpl+UXYatW1W6KzkDX5v8W/QO12tw6/OuI5QsbTqCm4
	 j5xzj0AmAmBRLx51aLD1pH85R/2XArFz131nODKk/d9Z6cPGsz3ef2OA5Raw3kxwOb
	 zbd/9xYegvM+5i20A+parQ7IfifWd3bTVxnHIR28yb2cvDWm8DQLL78DtADX9Czr8g
	 uxVSW/SYdT9P4FNJW5znlOrmEZibPJDzra7w6fyPFrg42fHOGQ1TeyjQYqvLA0TcsS
	 rrmhZ0MROZwGg==
Message-ID: <sashiko-outbox-254279@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] ext4: avoid synchronous writeback wait in
 ext4_nonda_switch()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Diangang Li" <diangangli@gmail.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261207141250.120253-1-diangangli@gmail.com>
References: <20261207141250.120253-1-diangangli@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 14:46:13 +0000
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("ext4: use wakeup_flusher_threads_bdi() in ext4_nonda..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207141250.1202=
53-1-diangangli@gmail.com
