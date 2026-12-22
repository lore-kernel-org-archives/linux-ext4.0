Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962171;
	b=S48fhyC1XP1WyXKwuBFDZZJ+U9kke+MfPwL/RY88x4dnufc9Vweo8c9PtJsvpvHT/Dwm
	 EAwo9XLyanvfKUVBPwlPfHZHiKVhrh5DcSsSYyiRGxRuRmcP6Vzvt74DSs6aL0tMeLlxZ
	 vg7AnCzy+rRF/Tdn8GRytEAayPToVZmwcgPI8018SfqQQ5FDLhjebsNrPcZXEnKjnyzbr
	 g9mA9Ly2xSJg7cpsBGWxRYkjzWywALvPVcniZnX9Omfc2NI3A+jMp2w5ZMmlEEyTAq1rB
	 zrVykQhvL79kuH65eKz5v2yp4OFB/c2TjZhgGtA1OMDZZfhWBGv62HEAykXfAMxq7Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962171;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=oWv7g9b91fYbttch0l3eS63RgTfHHqUl4AE1G05daKE=;
	b=dS1tcaq05Q5162T8+v4pIHBj+X8VSOX48HY7jXQAHtK4kMXtNbEkXbESAfymb0PefYbO
	 MXQzwvqe2gWnQ9RNquzy/+CVJLR26IMb9aElY3aM8PcsL31JkIhJ8DBnqSO4hrJxW4nLK
	 KdS/AySTDaubEe/E85mJPNsgkoRp7ElrjABpdnaACst4A5a3tnjxvwcqh6guIlv4p+gX/
	 JNAxcBDt82yUg+VRSTq3kpfJ+s8O8LrpiPFoV+ZlKUdnNRrtYhwqLzqhIhVB2ImOiK64m
	 BpOg75C06WzK+MSXWCmo/pyu6VorEDcnAqNNLY0ZA9vDxlZX7bhzI9sOf4Xr3pVhYvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LsVD/OqJ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0293606A31A;
	Tue, 22 Dec 2026 17:56:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LsVD/OqJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 499A41F000D9;
	Tue, 22 Dec 2026 17:56:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962170;
	bh=oWv7g9b91fYbttch0l3eS63RgTfHHqUl4AE1G05daKE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LsVD/OqJj5fk8lWQoHSIhilbxevGADL9Oknz5BnBgaFM+KXyCaR8U9lw0Agno565u
	 Lu6H35PCwZ9WoknWI84mrhkFmHCRBikyWP6003H1O1eLGyhT7MPE7C3KJpn6TQxCM6
	 gLYyqkUPUyIJyOOg54AtflC6S9ZboFpke4UzTGmReMzv6Ltnni6DfxmiKqFggHtE0D
	 v2DrXfhqpMSUIATky6qe9srUtlMUOIPfnQ05IakyaMAMVtfZIweD+NkqiPTcoddwNF
	 PXvEvCsMbMEHFGr7u9IwzKa+5ZQtZAY1Zs0AZSFycbR7Gd2ObxqdUHqP6C9dyki3m1
	 qv7sgna2Sqhbw==
Date: Tue, 22 Dec 2026 17:56:08 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: shaos <shawnq1@163.com>
Cc: fstests@vger.kernel.org, linux-ext4@vger.kernel.org,
	fsverity@lists.linux.dev
Subject: Re: [PATCH] generic/574: test mixed sparse-hole fs-verity reads
Message-ID: <20261222175608.GB817903@google.com>
References: <20261222111536.216666-1-shawnq1@163.com>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222111536.216666-1-shawnq1@163.com>

On Tue, Dec 22, 2026 at 11:15:36AM +0000, shaos wrote:
> +if [[ $FSTYP == ext4 ]] &&
> +	(( $(_get_block_size "$SCRATCH_MNT") < $(_get_page_size) )); then
> +	mixed_sparse_hole_test "$(_get_block_size "$SCRATCH_MNT")"
> +fi

I think we should run this regardless of the filesystem type and page
size.  It's still a valid test either way.

- Eric
