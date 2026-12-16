Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418331;
	b=MCm9ynvuHZAfdzuie8NYNjBUDnM8dY6CGBKJMPyhxBwaIR14jmW9CqLX3mqbhljcRHNH
	 XhHXPRPB7kSND/deokxxMGFEyhORkFIEGliu+UkiOyeLLriuaSXysUujVU3Rq8BB8P4Er
	 Dr++/9oZzPqZqAdHNa+rLs96JXurR7jDm2uyYoKRiSK4PbblbfITv3CLNgQWIE5fBIs0e
	 SciNFEzKsuq2ubYkMAo08OQr0K+g1zXEOmtP0VcO3Xa/6oWD7LRrEuKrBD/RtbO/fxswq
	 parVqfh/TjWdXxSL5HC9GUIcYTx5Uiy9GWJJFgHpZzFfl1MVtc7wlCFYSWjMhySsiqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KaBB7NvXEKymF1DgIh1yFlnhBLyaYRTMk3wGAguueUs=;
	b=Rw/oCsbcoolUygp37PSosu5c6flqBYC9SMOUjTVzbFyGCr0Gfdb+gVc4EnChCN5yV8Ej
	 QFZm2DXz2pKJ73OfXsqq01EsqbzBoFm69bTD+kCZfmdsJ/4SVrckVnhumf/rAu/mcpYoy
	 TCEyyUPMHDqIcS1Z2XRNMHIeIM40hkWNXEcx1BIwoZmvrjrJaEVeK3dfKbrAEGNo7URnB
	 pNZpuDK3vOhrA681TMFiQ/6mEorjqrEZmrLBbdc58iqswzCitQR6WMMFhviEhIB5zaYDD
	 JFVoBd/KLzFGx2BQvoyuv3THL3UDt9/O4y86kc4j+EOt1/gZwRvN2yx338ZF7GWOhEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FicCp0Zo;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12914606A329
	for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 10:52:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12914606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FicCp0Zo
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so939227a91.1
        for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 02:52:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797418329; x=1798023129; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KaBB7NvXEKymF1DgIh1yFlnhBLyaYRTMk3wGAguueUs=;
        b=FicCp0ZovM/WlsB8j/FHxCJuoL885/SQC5A/V45Lg6gkPGEogWLW9rwcuiI1flc2Rb
         iiWxB8VQvTJ9OhKyE/qMClfNRrtriZqkSSVMDzt59RPm7+aQ5gIft7H6zQdpEjY8Zlo1
         AbxUdUPfWBdzoMI3tj/c9EOhM+m634n8G0pDnh8gDP8n6rQUygQkXfsNBqzWgjuHoag6
         HdslAkBKgCl5Xd292RkOXtvH4E4meGNIzBmdCLAnK2xl7RljhpucLABAsmsu3qu9yZO3
         xFQoI0XRd1ohwSL5ssDrAWdPrsvrAUOSB/LvEbVoBqiW2lAumkNX3KV+cC8/eplFYCnd
         gwxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418329; x=1798023129;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KaBB7NvXEKymF1DgIh1yFlnhBLyaYRTMk3wGAguueUs=;
        b=xT3xvw0QhxrmrEeslBMLelESEmpGqeTyxs8WMDl61TPJK1M6kB50CSyvbl1etxUduX
         CbwzE9PdxevHWypq+gNtJ2WmsShNfKAq4n6SWix58g4bPDUDHSJtbWLBG0TnihqWZLbV
         BEdwfaKJDjZSAlp69sH6b1VWiE+nQbP7ZXJIgvl+NBE3dK9Q0NB8hm4ARtRsuxFHyO0B
         gLImdH2QuQUrHPIP3+Os4qIclm3VypR32h+RfH3H4At74NKZwkWdy9hAdSXmYVNLDyYI
         ziu62ENvr/JcRhtigSIZdKoXlsGxQTm2dWO1f95zMZBsqofMFMvkZRQaDFnBX85Ik0V0
         tg6A==
X-Forwarded-Encrypted: i=1; AL+hErFUSzrbS8h+EbhzSFFGhmmbkcWnQYqNlqRSixeFavi+bVou/ZaX0nDxVq79mKTxPtyJxdzWCAYQXuBm@vger.kernel.org
X-Gm-Message-State: AB4q+uFAcEwWJotLOClehDYw3yvjCi1dZ1ZmHUvGmp/eiEQXJMNMrfR9
	ZqHBXdq0oyPMz+mSsOYA7YGftF5PxyZ4duDRFTAaVjgSmzO1NdN5PpeNmykXFehzoLw=
X-Gm-Gg: AZFdTZeSW1bdUGp+pMBpIgYMC24JBJDr4STWcmMmBMJG0ycv78m7Q1qKRUUjqVjKy+b
	1UOEibjTGA1ai1CEHV30I/d131eGAEhvYzB2UMWbBt4BXAKYNT8QVp1HJh/J181XCFzZ9xT/K/W
	ojBivkRv+pdHp4TyOmP7wSKNTwu4r2l+XsV8jmcRDfs/pwtz4cxGNUV80pqIDOIwG0anOfETIIW
	i71OOKZhbGCaWH+PYLH80g2E5pN4grcyG8mw5ctTQ6QKW6H4kcYfo8XLC5qK9MYQOoXddqWTT9Z
	hPFWzs2n6m1oyDw8NirnV7XzOY5Qu7gaK8txaIYceUzynT2io6WKBTSDLaOxv0IyLD80q+0bgG7
	A4mNQXUpzlgM/RCa5Ns5KuSkW0mQ17+dXiJ1exiEBx5lTtf9o4OTS3CC0m8ANpHzUWMrMXEAsTs
	ANv4te46WJe+igyId3Kq1WG5HIaKa8Mg8E9TAnKGrvzqTTEj1RRYKm4+wW7ffFSQJKOlvxlppOl
	DV0nT/59gmaQxf5/5UQoUrJYW3ph9nwLFTg0WKIRzUUn6Nl8OIYQUF7UPhOGXfILSq2fHGyDq3i
	cviXfNjoYnoLRgeryHvEZSIs6RBlAUUIT+tD+u6jAceE+C7ViM1Fyrd3jXpfRwE2HW7KLo1eYdH
	odKSwERQ9NiuU7i4=
X-Received: by 2002:a17:90b:4acf:b0:3b4:c9f8:abce with SMTP id 98e67ed59e1d1-3b946189117mr2135167a91.35.1797418329294;
        Wed, 16 Dec 2026 02:52:09 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78f6sm9568079a91.6.2026.12.16.02.52.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:52:08 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>
Cc: Jan Kara <jack@suse.cz>,
	David Howells <dhowells@redhat.com>,
	Theodore Ts'o <tytso@mit.edu>,
	Carlos Maiolino <cem@kernel.org>,
	Dave Chinner <david@fromorbit.com>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/5] statx: add STATX_PROJID to return project ID
Date: Wed, 16 Dec 2026 03:47:32 -0700
Message-ID: <20261216105146.1375614-1-adilger@dilger.ca>
X-Mailer: git-send-email 2.43.0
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

ext4, f2fs and xfs keep a project ID in every inode, but the only ways
to read it are FS_IOC_FSGETXATTR on an open file or file_getattr().
Tools that scan a tree to report usage by project, or that back up and
restore project IDs, already call statx() on every file and need one
more syscall per file just for the project ID.

This series adds STATX_PROJID and stx_projid (in the unused __spare2)
and STATX_ATTR_PROJINHERIT with the same value as FS_PROJINHERIT_FL,
and wires them up in ext4, xfs and f2fs.  Overlayfs passes the value
through from the real inode with no change.

Points that reviewers may want to look at:

- The project ID is reported in the initial user namespace, as
  FS_IOC_FSGETXATTR and file_getattr() do, not mapped through the
  caller's projid_map.  Per previous comments from Dave, project IDs
  can only be changed from the initial ns, and fileattr_set_prepare()
  requires the old value be returned unchanged from other namespaces,
  so the value from statx() must match the one from those interfaces.
  Mapping it with from_kprojid_munged() would instead report 65534 for
  every file in a container with no projid_map, which is most of them.

- ext4 and f2fs return STATX_PROJID only when the filesystem has the
  project feature.  Without it the project ID is always 0 and cannot
  be changed.  XFS always has a project ID.

- The filesystems fill in stx_projid only when it is requested, like
  stx_btime.

Tested on x86_64 in a QEMU guest with a new fstests test (posted
separately to fstests@), generic/812, which passes on ext4, xfs and
f2fs with this series.  It fails on all three when stx_projid is not
copied out, and is skipped on kernels without this series.
generic/423 also passes on all three.  test-statx was checked by hand,
including from an unprivileged user namespace and through overlayfs.

The series is based on vfs-7.5.misc, which adds
STATX_ATTR_MULTIGRAIN_TIMESTAMP, and merges cleanly with vfs.all.
On mainline (v7.4-rc7) patch 1 has a one-line context conflict in
include/uapi/linux/stat.h with that change; the bit values do not
overlap.

A statx(2) man page update will follow once the patches are accepted.


Andreas Dilger (5):
  statx: add STATX_PROJID to return the project ID
  ext4: report the project ID and PROJINHERIT in statx()
  xfs: report the project ID and PROJINHERIT in statx()
  f2fs: report the project ID and PROJINHERIT in statx()
  samples/vfs: show the project ID in test-statx

 fs/ext4/inode.c           | 11 ++++++++++-
 fs/f2fs/file.c            | 11 ++++++++++-
 fs/stat.c                 |  2 ++
 fs/xfs/xfs_iops.c         | 10 +++++++++-
 include/linux/stat.h      |  5 ++++-
 include/trace/misc/fs.h   |  3 ++-
 include/uapi/linux/stat.h |  6 +++++-
 samples/vfs/test-statx.c  |  6 ++++--
 8 files changed, 46 insertions(+), 8 deletions(-)


base-commit: 2415fbf8ddc2f8585c3b1bf34768d7090366e5ef
-- 
2.43.0

