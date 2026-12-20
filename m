Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797807759;
	b=Rer2pbRjcWHVbSGSSeD89F+Xp2UqZr6K5HHmW4c/k3AtsWk10P/ogJEGfB8+vQOEnTf2
	 TDAZKWZQYURUxan14/1PRavGhHqRrN4/q1DLubvzJEkHvSvDg/kmAM3uixhS5s9+wAshl
	 anx1TLCqehcySnVSZSSAme99QmB8ZaD+PUiDft679qZBy3BcHJ7BPbwifQWcckddILpY2
	 MRgSxq5zVcsdW2pr9hpcKBPCKxtCv930JX0iJQ4dfHma6g7ymx9YBKztOWmd4MBNbbXBU
	 o8F54HzSM9o6f9Q1OEgxUVscNtCo8uzYPB1RUEKfIngskKUjx3/JFUpObSSrcm+J8Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797807759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=5BpragMbQf3bCOVZTn404JXP32I58Aq5OCIz39uIl70=;
	b=KrOTyXYRhHT6r1KxvKkeXeVMYlVaJTyoDMGPvVAeHE1CbuYWAYddjNJrrUOfwcDDe+ZJ
	 zAJ7y9rGQGWgeSV2TPtz2vpJa0KU2Onaq3reFjPjyq7M8DuZvGUUdSF+BcGNU1pJfLjRS
	 0Ykngq3ucd6IevviQ3aefuy48CkXsEbad7I4EE5a6Zi/tm2NvfxK1G8eWrB10C0Xb5XQV
	 yr5vOOoOPeXEfVEyWOKBfHEdY9cAvIbMnNvu3nl2//+MuT7CS3LE8LKOJ89fgCYEo8F3u
	 X24UXn7yfaMCYqgzSmnHvklAdevSBiySM14p9j1LhSNpr4x9p4KiV3dF60S22WLz0JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QTXqGfJk;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1D2C606A31A
	for <linux-ext4@vger.kernel.org>; Sun, 20 Dec 2026 23:02:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1D2C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QTXqGfJk
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce1b8d16c31so1678106a12.1
        for <linux-ext4@vger.kernel.org>; Sun, 20 Dec 2026 15:02:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797807758; x=1798412558; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5BpragMbQf3bCOVZTn404JXP32I58Aq5OCIz39uIl70=;
        b=QTXqGfJklidsL6cyEOGLLL+oncp2P5dE6szl3dRm4X7mkgWJS6O97O7Pij0RztZgn4
         +GkYswFEWRRQU5nS80zpwyGoSiRIkIbSMZag6NAAB+DrqEd+cRCEVRfKyc6E+ETS/fKk
         MCsJjzRAal9PloWZPiSkR8glcj3m/s9/Sj/nAOcnq0wio7v88RsVW1Gh39D47OBtJ/nF
         UuyljPJOyJiZTWGdyLkXxxtcv0VZK9yMJsUyYR3KQw7xpPiHMM72UMfoGVmFwtbh4xlc
         wj9Rf556QyKUx+6c4L1eOZoDgaWg1bYagpc5C+SNusuQ2we64xa2Nx2R127tZQg+Nff7
         TSFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797807758; x=1798412558;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5BpragMbQf3bCOVZTn404JXP32I58Aq5OCIz39uIl70=;
        b=vN6clwS+weiEQs7+A6lxUJ390RxKUA+QxObeX1HOK2+LixWWawGDS07qsgt+ckjF4Z
         DPdKx9ljzYwHJ6+AtMcXtrrBwi10ofQVX+UKltR8TV9HSvxeTLaKAqylw1DMSlYPdbii
         tlZeWmMBUM59hpW/QuBr0FlBj+4srJv1sXxz/MsjpR5tcdYRtRAy9FZC4ShA/c8FolQJ
         vx85pVEn9ecDLJk7t/YeTsN2H0WhBBv24c92SH1ruFpffjhI+4tZywJ4nDnojvDmf1a+
         hTZTXnydPTksINSeCX8vMF5r0YmAQOWfLgFtwv8ihcT3bqj103W+5lAKSL7FVWGjJSTo
         mPdQ==
X-Gm-Message-State: AB4q+uFN6Zd02SsTEAinAMpeFid1oXDy+snJ982hAdozep7lyHCcFvNK
	nnTQdxFQNDShT1wr65aIM38kHN2mtbJKIV+b+yNTSVYDv4h3xjPV1n+RPUVys3SXpzdPq7BAC0k
	5EaaHT2A=
X-Gm-Gg: AZFdTZdB3sJvoC48ybsUMlX1N0ZGn8tZGlhZA7c2a0hLXrABQ6R3NgFiSEMHSPudIp0
	5S+UzNRxUpvhcgnDo18SA9froaXlIOyAnbFE/++ziBTRa0jIh1FAQu+Cc6QysYjl2jj/FiQZY1j
	vHONjmnWv8mbACVyBzns/f5aN4S0eeUifNNMso9CQA+9I8cFFJorhD+jrsYuJ2yzVk3s2LrLq6h
	YziHhaqj2cVC3btG5BkI/n5LFvQSXv6/dJgAld1hbsv1EAEtCE64jkhoJ4LKFshY5pv8ouHro/5
	LbHrlRqM1mZcla9U7goqgCjKS5KTe/Hw4lsT0yvwl7kf3xS41ztTaS6ImDDdZAeQTEX7RdYiGQa
	bvoRMG707U6z60EFXJeDM77Uy2IuezH1q8K3E68JJ7bCXQh+dZfhXO6IN4I5jE/u7npli48806e
	CfeLJ8P/cY4wsu1Tvh8NGtaPuSFzYnDgkgGiTdyasdZ4D3wq7ncpqXYmypbA8vcIcWu3lwSU65L
	14HcZiLjbgRrjYW7HkSB3Du8FWz1aZe0ruck/9npCLAcsYh6pwsPwSGuFceYfHjeJgChD25dwhC
	5Y7zxRLj4uncqGalyeBKgcAX3pdKiuQ606GNle3Tf7ZtR9RA6Tw30M6EaJH+Hdk2AkBSJYIPjiv
	IbFUDnSAKbkTiYLdY
X-Received: by 2002:a17:90b:4488:b0:3b9:b20b:a668 with SMTP id 98e67ed59e1d1-3b9b41f7ef7mr3801056a91.57.1797807757863;
        Sun, 20 Dec 2026 15:02:37 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d361551sm4179970a12.30.2026.12.20.15.02.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:02:37 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: Theodore Ts'o <tytso@mit.edu>
Cc: linux-ext4@vger.kernel.org,
	Andreas Dilger <adilger@dilger.ca>
Subject: [RFC PATCH 0/2] ext4: declare the journal credits of a handle
Date: Sun, 20 Dec 2026 16:01:58 -0700
Message-ID: <20261220230228.1072098-1-adilger@dilger.ca>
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

The credits of an ext4 handle are a sum of fixed per-operation
macros.  Each of them counts the superblock, the inode, the quota
entries, bitmaps and group descriptors again, although jbd2 charges
a buffer only the first time it is dirtied in a transaction.  The
more changes a handle combines, the further the reservation is from
what the handle can use: a rename reserves 69 credits and dirties 3
or 4 blocks, a chown reserves 250 and dirties 2 or 3.  Large credit
reservations make handles wait and force early journal commits.

This series adds a small context, struct ext4_tcred, that a caller
fills before it starts a handle by declaring each change the handle
will make (inode update, inode allocation, block mapping, xattr set,
directory entry add or remove, orphan list, quota entry).  The
context remembers what was already counted, so a block shared between
several changes is reserved only once.  The per-change estimates are
existing ones, split into blocks only that change modifies and shared
ones, so no handle should reserve fewer credits than it dirties.

Patch 1 adds the context in a new file.  Patch 2 converts namespace
handles (create, mknod, mkdir, symlink, link, unlink, rmdir, rename)
and chown quota transfer.  Credit requests on v7.4-rc7 (jbd2_handle_stats,
4KiB blocks, 1TiB filesystem with quota and project features enabled)
and the typical number of blocks actually dirtied by each operation:

  handle                 before   after   dirtied
  ------                 ------   -----   -------
  create                     63      41         8
  mkdir                      63      52         9
  link                       41      26         3
  unlink, last link          28       6         4
  rename                     69      27         3
  chown uid                 250      77         2
  chown uid and gid         250     151         3

I would like to hear whether this interface is acceptable before
converting the rest of ext4:

- RENAME_EXCHANGE, tmpfile, truncate, setxattr and the write and
  fallocate paths still use the macros.  The write path is where
  most of the remaining gain would be.
- Releasing a quota entry is not reserved, quota_release_workfn()
  does it since commit dabc8b207566 ("quota: fix dqput() to follow
  the guarantees dquot_srcu should provide").
- A quota entry the inode already holds is counted as a one-block
  update. If another thread changes the owner before the handle runs,
  it holds the entry of the new id, which that thread allocated.
- The remaining margins are small for some handles (unlink reserves
  6 credits and dirties 4).  They are the sum of what the code can
  dirty, but a second look is welcome.

Tested with the ext4 KUnit tests, the measurements above, and the
fstests quick group on ext4 with default options (692 tests, 274 not
run).  generic/223 and generic/563 fail with and without the series;
there are no new failures.

Andreas Dilger (2):
  ext4: add a journal credit declaration context
  ext4: declare the credits of namespace and chown handles

 fs/ext4/Makefile       |   3 +-
 fs/ext4/ext4.h         |  11 +-
 fs/ext4/ext4_jbd2.h    | 109 +++++++
 fs/ext4/ext4_tcred.c   | 669 +++++++++++++++++++++++++++++++++++++++++
 fs/ext4/ialloc.c       |  59 +++-
 fs/ext4/inode.c        |  32 +-
 fs/ext4/migrate-test.c |   3 +-
 fs/ext4/namei.c        | 144 ++++++---
 fs/ext4/xattr-test.c   |   3 +-
 9 files changed, 971 insertions(+), 62 deletions(-)
 create mode 100644 fs/ext4/ext4_tcred.c


base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c
-- 
2.43.0

