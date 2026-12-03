Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267810;
	b=izVUcXkfQdwA49+qjVuohu6Fu2cKc++1iVd+3eslsmLXurHE2w24twLCDHw+X/rPdFTA
	 fyKx0+DkPeKQRQPNCXRKHgyQDbEL/27a2dnYRJ+JT85Yq2rwJMILb0TUh+aI0eMJCeKXp
	 l1ciPtizvUcsm0gFf15+1Ngvm2P58TL0lBCGZXzkL7ROdsHnV3MxLo/cE6X5lybitKuYb
	 aU6AA06t0GIZaRADQIPjHJQ3/cFX3l1b+tR6ZM2hVcidxzXK4EtxwSjwvwIv6wx3x46u2
	 WzZn7r93+o8p03iEmWcilk6cDsumtMOhY86chRM/jLQiq3q6R+HV4Ze0Dmp3ZQK1guA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267810;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=/x1qz8UL/TRjYUx25ZrwuIFI5UN7pG8JqGKWBSjYxZk=;
	b=Bb0/9klgZsc/BrrHwbWiJFNaLX0N95clpiwrC6Hx7gIOP92YjXMDznL6X3FRcLdT7ffW
	 hlD166ZYlWhbpX39z6h6UIufPMX1tgZZ7wTcVjo2DognGKwSy8bJ+ptavP5AyQIXQ2HCM
	 /R1fcO70UQOpy93c5k9iqmIBO6Pn9xNqsyecOPk5T/ix2gANum1kUAnTNMUtgSSWRKJSj
	 O8oHYYCd6n2p89CDb3o/RQ08/jUClhIyTab2IjHy1AZStIMir7KD53jdC6wrovEBQkoFs
	 SBb95EHv5zvDkXsqGpBY6zmKidiYXLN12uB1PTKcxI3eu8RF8yNLx1+NkVppvpFFm0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e6ruFsAl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A41606A687
	for <linux-ext4@vger.kernel.org>; Thu,  3 Dec 2026 03:16:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e6ruFsAl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A48DA1F00896;
	Thu,  3 Dec 2026 03:16:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796267809;
	bh=/x1qz8UL/TRjYUx25ZrwuIFI5UN7pG8JqGKWBSjYxZk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e6ruFsAlBnNbmsAyxc7ThUwle9DZpn0gKARO1vfGLehz12nhMDu52Nfpc8HCbhZX0
	 cNt34j0hX5bmTcCftAn8jsWpoLaRDgGSFrPjBAPVWRravKyWKcqGw2FQi2oirr7Eq4
	 CTB5u++wUvNLzzmM2u9VZr3r0ZlOp35lAYGNWYYW6VCqic+/MoceInD3aZ22yYbH9k
	 0MCqk/3la1uH2PKYamGxDaSd8/tyQOTRNgP7IkXMj1NatJDYOjWESUI1gIr/djacNW
	 M52uYOugH2D0lI8amFRQZZpO+f7+ppr90vI9P6/n0RU9/62jOYW1qG8XXq/zjmzIcF
	 9eLwWLkvs1UTw==
Message-ID: <sashiko-outbox-247070@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 00/22] fs: Prepare for boot-time page size
 selection on arm64
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Curtin" <ericcurtin17@gmail.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261202031533.1665444-1-ericcurtin17@gmail.com>
References: <20261202031533.1665444-1-ericcurtin17@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 03:16:49 +0000
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 22-patch series:

- Patches 6, 10, 12, and 14: no issues found.
- Patch 1 ("smb: client: Use PAGE_SIZE_MIN in the lock element b..."): 1
  potential issue (1 High)
- Patch 2 ("fs/resctrl: Define the kernfs_ops as page-size varia..."): 1
  potential issue (1 High)
- Patch 3 ("ocfs2: Use PAGE_SIZE_MIN/MAX for the page-count limits"): 1
  potential issue (1 High)
- Patch 4 ("ntfs3: Use MAX_BUF_PER_PAGE_SIZE_MAX for struct ntfs..."): 2
  potential issues (1 High, 1 Medium)
- Patch 5 ("ntfs: Use PAGE_SIZE_MIN in NTFS_WOF_MAX_PAGES"): 1 potential
  issue (1 High)
- Patch 7 ("jfs: Use PAGE_SIZE_MAX to size the metapage anchor a..."): 1
  potential issue (1 High)
- Patch 8 ("isofs: Use PAGE_SIZE_MAX for zisofs_sink_page"): 1 potential
  issue (1 High)
- Patch 9 ("ext4: Use PAGE_SIZE_MAX for the inline KUnit test da..."): 1
  potential issue (1 Medium)
- Patch 11 ("erofs: Make the decompressor bounce buffers flexible..."):
  1 potential issue (1 High)
- Patch 13 ("dlm: Use PAGE_SIZE_MIN in the lowcomms buffer size b..."):
  1 potential issue (1 High)
- Patch 15 ("ceph: Use PAGE_SHIFT_MIN in the ceph_fscrypt_blocks(..."):
  1 potential issue (1 High)
- Patch 16 ("btrfs: Use PAGE_SIZE_MAX in a static_assert and min_..."):
  1 potential issue (1 High)
- Patch 17 ("afs: Use PAGE_SIZE_MAX to size struct afs_xdr_dir_page"): 2
  potential issues (1 High, 1 Low)
- Patch 18 ("fuse: Check CUSE and ioctl buffer sizes against PAGE..."):
  1 potential issue (1 High)
- Patch 19 ("btrfs: Use PAGE_SIZE_MAX and PAGE_SIZE_MIN for compi..."):
  1 potential issue (1 High)
- Patch 20 ("NFSv4: Use PAGE_SIZE_MIN to size ACL and xattr page..."): 1
  potential issue (1 High)
- Patch 21 ("coredump: Use PAGE_SIZE_MIN for the zero-fill buffer"): 1
  potential issue (1 High)
- Patch 22 ("fat: Use MAX_BUF_PER_PAGE_SIZE_MAX to size buffer_he..."):
  2 potential issues (1 High, 1 Medium)

Detailed reviews have been sent as separate replies to patches 1-5, 7-9,
11, 13, and 15-22.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202031533.1665=
444-1-ericcurtin17@gmail.com
