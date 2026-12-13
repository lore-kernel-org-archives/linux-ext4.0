Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797141017;
	b=BeD0dwxiFZDEFtxYLo/ubR3rEEGHfEDhd7rr+Ma86y6Ljc97kmNEUaqCU8fE06XDV5ZE
	 X0xs6V8nlwmEIgay31s80cwZVGHphY4q5B0WCKuzhfdsDwPFVl/FZGXZk8NPt+zdfs/II
	 nplbX6WUUxuVA44AvoVSHKS4lXZH9PvNMPmaAfDWwuUSnZ12kG8OoJ/6NeVA6kVLT+nsV
	 KqJLXDS+IvivUnCPJeAbhYmABWji5phqgIMccqLTIME7C7I7/7g5h7yd2lkwxw/4gV17D
	 K20ONziq9/yDx6HLDQOBzPcSNStbI/H3PS72o8uRkI2BrcplyJSgsyZhClW2fNofu6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797141017;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tXkdVjYF1af+nMSI1nDSbr08WaHRFCvAM4r2/LSRDgE=;
	b=HaKbGNrG0xZ/YAhzH22WDm5SBLukP1bep29Iro4kFwsj6QrAhOGGu0NTH8VXBIgZiBFi
	 4sSBsSRfTQHHEHG34FCLPNnb0eI01PHorkk0bGiitF14jZmIn8MmPRC8Xu6Hp4RXqrMjj
	 TetQPmS3MTI3Kvs7vvd208wdowRAww1Oe3ycnyUp6SyVK76xIN3gyFLGOezf/eG2s+jem
	 NzeT+zEZG57zpnVmzFQwWM1OQlY0lbskjEX38OqGtQS0OgqN8UxI43JZ/w/mL0SaQgzCz
	 4owH1VuAzvwsNDryQecKoflrSzodrfe46ucEnIOZolL2vebTt/cHDTjvnOQ+QP2VX/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UFFgr+w1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE0D2606A329
	for <linux-ext4@vger.kernel.org>; Sun, 13 Dec 2026 05:50:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UFFgr+w1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 878B51F01562;
	Sun, 13 Dec 2026 05:50:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797141017;
	bh=tXkdVjYF1af+nMSI1nDSbr08WaHRFCvAM4r2/LSRDgE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=UFFgr+w1Z6/epTb9063qVSdaI3unpsJdgbbCFhlJfqxMU0WRR3KjJ760/xI3nfQV2
	 x16eRLT5fh8JfjpY3iHjvRxENkYwH/aJiVOOKlWvTF+wks4qNOCYOTY0a9NMU0DDjS
	 oCNOgJk9HnyJxdHMfsTPJoHgmUNaOXjW/MBk6zgD5l8Pnr+9XOi2AAiQRHvYTMwf5m
	 d68Q41ZHiqAWH/m1Q/EZdf7XXG+Gd0Bb44WDwcOT7VXkhVXCt5m9DRXOUnKmNZWhr5
	 OUquy/mEteCoZC87o84SQJl7nXIKkSN368Y7jCCsVywaeycUytcuTaem56JlKI85Q1
	 Zxr+JCuQJ0bgQ==
Message-ID: <sashiko-outbox-266329@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 00/15] Add jbd2 KUnit tests
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhlb2RvcmUgVHMnbw==?= <tytso@mit.edu>, "Ext4 Developers List" <linux-ext4@vger.kernel.org>
In-Reply-To: <20261213052604.3026989-1-tytso@mit.edu>
References: <20261213052604.3026989-1-tytso@mit.edu>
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
Date: Sun, 13 Dec 2026 05:50:17 +0000

Sashiko has finished reviewing this 15-patch series:

- Patches 3, 4, and 6: no issues found.
- Patch 1 ("jbd2: fix async commit checksum verification for csu..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 2 ("jbd2: reset log head when enabling fast commit after..."): 1
  potential issue (1 High)
- Patch 5 ("jbd2: add KUnit test infrastructure and smoke tests"): 3
  potential issues (1 Medium, 2 Low)
- Patch 7 ("jbd2: add KUnit tests for fs/jbd2/journal.c core and..."): 4
  potential issues (1 Medium, 3 Low)
- Patch 8 ("jbd2: add KUnit tests for fs/jbd2/revoke.c"): 2 potential
  issues (1 Medium, 1 Low)
- Patch 9 ("jbd2: add KUnit tests for fs/jbd2/checkpoint.c"): 3
  potential issues (1 Medium, 2 Low) and 1 related pre-existing bug
- Patch 10 ("jbd2: add comprehensive KUnit tests for fs/jbd2/reco..."):
  2 potential issues (1 Medium, 1 Low)
- Patch 11 ("jbd2: add KUnit tests for fs/jbd2/transaction.c"): 5
  potential issues (2 Medium, 3 Low)
- Patch 12 ("jbd2: add KUnit tests for fs/jbd2/commit.c"): 5 potential
  issues (2 Medium, 3 Low)
- Patch 13 ("jbd2: add remaining single-thread KUnit tests for fs..."):
  4 potential issues (4 Low)
- Patch 14 ("jbd2: add concurrency and anonymous-superblock KUnit..."):
  6 potential issues (2 Medium, 4 Low)
- Patch 15 ("ext4: add standalone kunit-gcov Makefile target"): 2
  potential issues (2 Medium)

Detailed reviews have been sent as separate replies to patches 1, 2, 5,
and 7-15.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213052604.3026=
989-1-tytso@mit.edu
