Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797703830;
	b=T/AhThcqnouvtZs22+Ngs92JgdBQ8+I05PHWgXeP9gACUIDzyPEvjMwXLO4teNQQgpGl
	 0FDGvKhYQTKUyBF2kCf6ZgxqDZXwrxlEuEC9R2xZXdTfC4w28gwT7XrUfiR2tXJ6Diyp5
	 Qf1oyfOaasPK3zi7yPeAfOFK8s5JZCOzzB8ovvbr5cspVTeOr4flliJKYlw7y/d4Zr8RZ
	 xC0ekogXVcPIYJijrKlkmHmk3ENNKqjVYekA8eNT+ZkMyeAijCieFEkVp9M6hiRUiZMIA
	 4O3+IEIHViViI+AxpoBLWijwldA54REaJI+Tite/jKmjitPRCraqMUD0I8Uv4QHw5Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797703830;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NJdg8+5vg8EF6rXrXRGoGkzLRnUvlVCEQsErGV88V7g=;
	b=yPkTyp+mywSdIyJs7RI9B/MpGdrr4cjeWv6HACnLqL4PZakhSqJNDTFgdxcBxX28IKmw
	 +TbaQ6+cmNtHltcXVWXUVxuSaJJKxzcJhiPF2QQrrLfXqg6T7e++4gm1gmgEtIgOj03Kj
	 aQdwLZiJs6q7Blf4/dNBe2YzYd+jq+iqFOIzC2H2G0IQA619xS5wB6yCcDWz5pVikC/Q4
	 UparmLhrrWgvzVEH5+TZ/RA4FXCVnUOx4D9xWQV2ftEowBZWO2hX51JFTkF6x7ctu/7kq
	 1W49HrxIbXGEPYXFPqfV42k7FEwLabepgFYvtgN3tZUSPjjZI4FLh4JRc2vYSHb0RRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="L3Xt/fqc";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81179606A333
	for <linux-ext4@vger.kernel.org>; Sat, 19 Dec 2026 18:10:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L3Xt/fqc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 437D91F000DA;
	Sat, 19 Dec 2026 18:10:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797703830;
	bh=NJdg8+5vg8EF6rXrXRGoGkzLRnUvlVCEQsErGV88V7g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L3Xt/fqcWTt/shNS8D7/R1sYWNhb0wgONSeYhcByT1MZ+vLp2u7B30/YmoxyxKhzo
	 G/fz2sGvJTSjTdlB9ZnOFOEmgZNiAE9opr5LDeIxU0m6GJuwB1TdIiOyENpgeH6OHK
	 ck/iqHLfpZ744djnpEzIIU0N1GEHeDxoz2qmHrf4i++oZmOeqVGw64w6JLHV6EGt1n
	 iRHS/A2NygQuBWZgDFhldaBtJryvgXSG2HLJKTKWNMq58rcoYh48P2WECWyibOIBRz
	 p8WoEUO+i51fM4a1G5bC7v3reMKX4mK8iafAzFIS0e0E/0Hu02f2JGtf9lq8q4U0kw
	 RhqYLBUnfesFA==
Message-ID: <sashiko-outbox-279758@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/6] fs: fix 32-bit truncation of directory page offsets
 and count
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nikolai Dokutovich" <ndokutovich@gmail.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261218180946.77-1-ndokutovich@gmail.com>
References: <20261218180946.77-1-ndokutovich@gmail.com>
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
Date: Sat, 19 Dec 2026 18:10:29 +0000

Sashiko has finished reviewing this 6-patch series:

- Patches 1, 2, and 4: no issues found.
- Patch 3 ("ext2: fix 32-bit directory page offset arithmetic"): 1
  potential issue (1 High)
- Patch 5 ("qnx6: fix 32-bit directory page offset arithmetic"): 1
  potential issue (1 Medium)
- Patch 6 ("fs: fix 32-bit truncation of directory page count"): 3
  potential issues (3 Medium)

Detailed reviews have been sent as separate replies to patches 3, 5, and
6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218180946.77-1=
-ndokutovich@gmail.com
