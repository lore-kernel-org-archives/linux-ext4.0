Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689162;
	b=ZnhHfA45qbNVp8yEsmkk7uBanNJEwJTfsXdVOQjKiEXmg/cz153xFtSkSyQo8qcXtUAc
	 qY9uhWAc7WIIaBfaTG/+u5FKNE/EcnAbFJieSbD2TmFOyE9zx6VB3KY/tXtZNQcqz6gdG
	 jMqygKLv5mMzBQ8ZmQQUvUWPl03mwrmRMXVhfTPuzIlWa42Y6sHW0uYcJTxsFndz/Bqzj
	 dhYXzBc93QILciald/TRNhOM/4t1SoevANmLOP34fSSOdeVXxEkW55jPMgvt1CVFKGzCu
	 U5BjixIp42jOdo3UODfmKicG8Nh9niPv4im2g1Q4/mNSEn26WJJKoa0dRoTANfoB8XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689162;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=0dum4/pT3OvXqJrVMFeourbJwyRinezFus3E3TCmJY4=;
	b=qXuxgQRXyX3O81uYCWPXDxvadxNdROhJ6RqRGj1itsVvRK4m97VNy+fQvoWmNCFAyN5U
	 f0CgGIawgcpGwsOgc/9a4drXyPQwlJ2LtBeKElmarEomDZ7zRdym1/lQxuPawmo20OOmp
	 9zf6j6ohO4rX1vvtL5HUA8BTtdQ6DfeF08D4FOB9XzIwwWs+mOctlQkCgmVIoB3t6CgeD
	 isMo0pUK/5272Zk+dkoblpb20CjZ5YQCCHwbCh/jNKXwAu/RWjgkQEvRFvVmtfCiqEJho
	 gd9//xIP3v+OIc7R9pRczKBs50O0GUwPIR6w8dMHZ7EAwwgVAvh1/UiYH1SVYVb9aFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y3bNV4T2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C498606A333
	for <linux-ext4@vger.kernel.org>; Tue,  8 Dec 2026 00:19:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y3bNV4T2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15F7C1F00936;
	Tue,  8 Dec 2026 00:19:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796689162;
	bh=0dum4/pT3OvXqJrVMFeourbJwyRinezFus3E3TCmJY4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y3bNV4T2znGoCd0+OP9V/MwItXdMCH1j5fBbJdVRbW4wQzFtq2IBUc/hO2gX6wrGd
	 ugIYKRJ9TA+vyoH4V7SjyCenzsgFWEtNfOuP1t3zVyJp3h2xMgug41yaFdSe9Cxttr
	 PpcfTHMzrH6VE4VJYORZuuJCjFc+Jak+KbZ/m84/DWA2zvB5NiEarWdCOW8FKv+jGU
	 drSSLbSH+VhDrKUGKltD3FKDE1eKVNWBrLoIHiqdtHkulwydDcQ0luSd6w7OSjs4Vg
	 OJ7LJIgRcknE4MDBcKTFyTxh1icGgXsdEyVSrFCZsJK/yfohZXdZtv1TuQJEgoFZbe
	 k1QCY+WORxQrg==
Message-ID: <sashiko-outbox-255458@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v21 00/23] fs-verity support for XFS with post EOF
 merkle tree
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Albershteyn" <aalbersh@kernel.org>, linux-ext4 <linux-ext4@vger.kernel.org>
Cc: tytso@mit.edu
In-Reply-To: <20261207171031.147822-1-aalbersh@kernel.org>
References: <20261207171031.147822-1-aalbersh@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 00:19:21 +0000
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 23-patch series:

- Patches 1, 2, 5-7, 14, 15, 17, and 20: no issues found.
- Patch 3 ("fs,fsverity: add I_VERITY_BUILDING inode state flag"): 1
  potential issue (1 Low)
- Patch 4 ("iomap: use fsverity_is_building() to check for fsver..."): 1
  potential issue (1 Low)
- Patch 8 ("xfs: introduce fsverity on-disk changes"): 1 potential issue
  (1 High)
- Patch 9 ("xfs: don't allow to enable DAX on fs-verity sealed i..."): 1
  potential issue (1 High)
- Patch 10 ("xfs: disable direct read path for fs-verity files"): 4
  potential issues (1 High, 1 Medium, 2 Low)
- Patch 11 ("xfs: don't report dio_mem_align and dio_offset_align..."):
  2 potential issues (1 High, 1 Medium)
- Patch 12 ("xfs: handle fsverity I/O in write/read path"): 5 potential
  issues (1 High, 2 Medium, 2 Low)
- Patch 13 ("xfs: use read ioend for fsverity data verification"): 5
  potential issues (3 High, 2 Medium)
- Patch 16 ("xfs: add fs-verity support"): 7 potential issues (1 High, 5
  Medium, 1 Low)
- Patch 18 ("xfs: initialize fs-verity on file open"): 3 potential
  issues (1 High, 2 Medium)
- Patch 19 ("xfs: add fs-verity ioctls"): 3 potential issues (2 High, 1
  Medium)
- Patch 21 ("xfs: check and repair the verity inode flag state"): 8
  potential issues (6 Medium, 2 Low)
- Patch 22 ("xfs: introduce health state for corrupted fsverity m..."):
  4 potential issues (3 Medium, 1 Low)
- Patch 23 ("xfs: enable ro-compat fs-verity flag"): 7 potential issues
  (2 High, 5 Medium)

Detailed reviews have been sent as separate replies to patches 3, 4,
8-13, 16, 18, 19, and 21-23.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207171031.1478=
22-1-aalbersh@kernel.org
