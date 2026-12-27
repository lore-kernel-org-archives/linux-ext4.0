Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798365946;
	b=l68Ad0VAelV0WIThfSKNo3qvq87y8zk7NomqqzgW4QRtYCpbGyKarFIp4cDv5+qajN7y
	 fgz/t3ogst9Fqva1datVPnXJe7T7mWm3I9/o3iTjmtfCn4FFXHCMQQgAtsF1qla8F5QIz
	 63RHRQTt2alGHMcBXZAP0Zbms1D7pfXWOYmRRY15XH/scyX64jg8Jw+dJb9JpGco+/98X
	 rTxpAFCbAaizB7oFoPbd7KWoZg3O1yVO3IftazSuJtC3r3oK/91NDpoPDyN1lvsGFCsX2
	 aithz7S59QVG+ylSVojyApa0/csM/a/ggQtUSa+pg+l88llzwQDd56jMMxFPkXhc5Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798365946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9t307GcvR9L7MRdq2ceMm7Lobo6RSVw0JE9IzDnY59Y=;
	b=tKfIvI/nKWSN6GwLuyW7oMyU5j3EhGhiRkWlmpHcLiZdW1SGOlMkyPfGwbiX05P0b7Ij
	 PlZm7yY0u8sQxESx56BQGARCWgSZiqpXFYQlGV3mrpkA6p0ve300b4D9I0OQyoPHk20Mv
	 GFyzLDNkmUPVb4QvNlM35VdecdR4i9/nbmx9d9VYCrg1crGmVJe4eW0BAqTwr4GufDNlG
	 hZtkCmQYqk05ksWJtZ2MUq1WDcZwFIYHqgZ8QO3o2bNedMbObnqYEDlh1/FdwCg10a7Zz
	 otfGp2pasHP+D/+pAAPt6d1i9rgYIF49PfdFnMiSsC4Blm6NkMzJM6ux2bKbbww3RDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LMCzosPh;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E63C4606A31A
	for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 10:05:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E63C4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LMCzosPh
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8d1aec63541so1697310b3a.3
        for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 02:05:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1798365945; x=1798970745; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9t307GcvR9L7MRdq2ceMm7Lobo6RSVw0JE9IzDnY59Y=;
        b=LMCzosPhUsAGh+iInu6Kxp+rlpUaXECtIQtdILEjSR4mzeM4YhQd+m72CTFTCB2D+q
         f1pjag8acxIdJtoMqgfZrCdh6K/Nycj+T7qcEb5qSN9PHTXWS9qMIDXnCmxn+HRQh2CY
         /de6ZtBLDg/hqF2Rnk6MvQv1B1v4SHgg2MnksY7rl1TK5nhE47z0FJxtspTerJ7HNfiu
         LkfddLQMHD7+NpQS5TvYhz0J8vBe5Cgsd9QtfrIM2xIBTStLllOtRqpXyHxwliUAjdfj
         9zCWXiDJkEeacDsR5Xh6Z4m6F7v6Sugba5SAndIP97yDe5Ew39rLGZDt/0C9WEqOu9s8
         jytQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798365945; x=1798970745;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9t307GcvR9L7MRdq2ceMm7Lobo6RSVw0JE9IzDnY59Y=;
        b=Z/x+pTlzVfQfqBeBOn5I3YBa5nkmKD4DPDOQgDmBMeG+AnXzLmW3s7OD9KVz3uN67K
         M5k2CxcA0myuLP+PigEe4eDkGta8Man+geQGb5t84taTjk8s+HDUBQrD1g6lwKNk2uYy
         2+oqmB0VJ8cIl2COjpB93esCv/rhDsVbWY1PqDg9MhSmi4/6krKDw/zuNhQ8VD8qCmCO
         3iUT9iQ0hOPs1ucp3wwu7p2afcqZabyb5Whmj/e+qG0KlJ0CfurffHBWN1HT20KtJ8c5
         VdU1tY4VlIA3rXwAinIUfuw+QPGBIg2Hs7NXD4U/aUL/e1KAv/wpnMx8KZGGu52dt9jW
         Brhg==
X-Gm-Message-State: AB4q+uFxtIjyEPM+OYiF8Vaw6WqRfnMUtjW/LR3f60/+4L2xfj2KFEUe
	DGua0VmoyBQ2jrpcyqSZry+zKoWF5U67OEl2lBM28o0upO/CYepDypfL/di9EqyvetHJC+RIZYe
	Er3WcUsQ=
X-Gm-Gg: AZFdTZdrEWsz8+3RNmdir6zhQ29KNvRCzMqC3W4wW5IWiBrpMrEOcygE2IbRzz8tOSA
	nGznnCJitTR+WRAJX34+0zPYlA6TYmJFVFnErMyvTW9PCEErSFGfBIK1GdxgvLY1mSK6LItB8K8
	jWagrhkSXqH69uta81mVisGj2O434cdVNRdArxIAy1LhZVzI0zDkASR48Eb9tT/ZRfJjkDMlv/P
	O+WXmKMO6hsTzBBM7obeOxhyRQFfOgeAWhPpceSn+14cJniGv2eN8bZS56O0UVhUY+R2T42XXaH
	iPe7Jz6JkSFw+XPXcXf5EB35EyKVkmn9hxqEa9OTn1obtC32EIrgKCMefjLngLdY8/6Lz1fEc4t
	raj9E8NqVV6SvaIkHUCNCNHVPEqOfGwWvBivzCWhGOpG+gyCdGyPCY5FPGGGZrkHgWTWLPgTTLf
	bRzusXMa7siExXkbfb13OhhbXsSA6c5pXj679pGx4jPN1HmBNmkceAePnUQIgB57UBGAaYmT5DL
	jZ4j61OGB56lCyVp1GRjCB0DAGTy2vvKcm5SFvIwxQWF7v4etOPzagcLjouOC9510ZUO0J2B4eF
	lPyB4XnLrKBEQKYe4RHIgPpdcWgBC69BTN7uIjZvknakXY5ArFKCVsho3mwIcQvlJct9yxpHXev
	nhxo2Tgz3ZX5O5hU=
X-Received: by 2002:a05:6a00:3cc4:b0:8e1:1559:8fb8 with SMTP id d2e1a72fcca58-8f274da67dbmr14011005b3a.18.1798365945080;
        Sun, 27 Dec 2026 02:05:45 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbafsm17802871b3a.53.2026.12.27.02.05.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:05:44 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	jack@suse.cz,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com
Subject: [RFC PATCH v2 00/12] ext4: declare the journal credits of a handle
Date: Sun, 27 Dec 2026 03:03:10 -0700
Message-ID: <20261227100543.692846-1-adilger@dilger.ca>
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
or 4 blocks in most cases, a chown reserves 250 and dirties 2 or 3.
Large reservations make handles wait and force early journal commits.

This series adds a small context, struct ext4_tcred, that a caller
fills before it starts a handle by declaring each change the handle
will make (inode update, inode allocation, block mapping, xattr set,
directory entry add or remove, orphan list, quota entry).  The
context remembers what was already counted, so a block shared between
several changes is reserved only once.  The per-change estimates are
existing ones, split into blocks only that change modifies and shared
ones, so no handle should reserve fewer credits than it dirties.

Patch 1 adds the context with its core declarations, and patch 2
their KUnit tests.  Patches 3-11 each convert a group of handles and
add the declarations those handles are the first to use: quota and
chown (tests in patch 4), block mapping (write, direct I/O,
writeback, fallocate), truncate and the final iput, xattr changes
(tests in patch 8), inode creation, link/unlink/rmdir, and rename.
Patch 12 removes the old helpers that no handle uses any more.

Credit requests on v7.4-rc7 (jbd2_handle_stats, 4KiB blocks, 1TiB
filesystem with quota and project features enabled) and the number of
blocks each operation dirtied, measured from the start of a new
transaction:

  handle                 before   after   dirtied
  ------                 ------   -----   -------
  create                     63      43         8
  mkdir                      63      46         9
  link                       41      27         3
  unlink, last link          28       6         4
  final iput, no blocks      60      12         5
  rename                     69      28         3
  RENAME_EXCHANGE            81       6         3
    across directories       81       8         6
  tmpfile                    34      19         7
  chown uid                 250      77         2
  chown uid and gid         250     151         3
  writeback                  45      41         5
  fallocate, 1MiB            45      41         2

No handle dirtied more blocks than it requested, with or without the
series.

Changes since v1, mostly from the Sashiko review:
- The series is split by group of handles, with KUnit tests for the
  declarations, and the remaining handles are converted (patches 5-7,
  RENAME_EXCHANGE and tmpfile).
- The old credit helpers are removed (patch 12).
- Credits already counted for bitmaps and group descriptors are kept
  if the filesystem grows (online resize), the total saturates at
  INT_MAX instead of wrapping, and the object table allocation uses
  memalloc_nofs_save() and is not retried after a failure.
- The rewrite of a quota entry is counted for each inode, so that a
  chown of one of two inodes with the same id is covered; only the
  allocation of an entry is counted once per id.
- The project quota entry of a new EA inode is that of
  ext4_new_inode() (root directory with PROJINHERIT, else the default
  project) and may be allocated in the handle; the references taken
  on the EA inodes of a cloned xattr block are counted; an old EA
  inode only costs its inode and orphan record, as its blocks are
  freed by the work of ext4_put_ea_inode().
- The block tree estimate is that of ext4_meta_trans_blocks() for
  contiguous blocks (ext4_tcred_extents()), with no tree block for the
  first blocks of a new inode and one level of growth for directories.
- A new inode also reserves the orphan record its error paths add,
  and a whiteout retried after ENOSPC is declared once.
- ext4_xattr_set_handle() checks the credits of an xattr change with
  the same declaration and tries to extend the handle before failing
  with ENOSPC, instead of comparing with the undeduplicated
  __ext4_xattr_set_credits().
- ext4_tcred_dir_add() declares the directory owner's quota.

Open questions:
- The data paths still allow for EXT4_MAX_EXTENT_DEPTH, as writeback
  can change the extent tree after the credits are declared.  That is
  most of what they still reserve.
- The remaining margins are small for some handles (unlink reserves
  6 credits and dirties 4).  They are the sum of what the code can
  dirty, but a second look is welcome.

Tested with the ext4 KUnit tests at each patch, the measurements
above, and the fstests quick group on ext4 with default options,
nojournal, 1k blocks, bigalloc, quota+project and
test_dummy_encryption, on x86_64 and on arm64 with 16KiB pages (there
also with 16KiB blocks).  The series adds no failures in any of these
configurations.

v1: https://lore.kernel.org/r/20261220230454.1130621-1-adilger@dilger.ca

Andreas Dilger (12):
  ext4: add a journal credit declaration context
  ext4: add KUnit tests for the journal credit declaration
  ext4: declare quota changes and the credits of chown
  ext4: add KUnit tests for the quota credit declarations
  ext4: declare the credits of block mapping handles
  ext4: declare the credits of truncate and the final iput
  ext4: declare the credits of xattr changes
  ext4: add KUnit tests for the xattr credit declarations
  ext4: declare the credits of inode creation
  ext4: declare the credits of link, unlink and rmdir
  ext4: declare the credits of rename
  ext4: remove the undeclared credit helpers

 fs/ext4/Makefile          |   5 +-
 fs/ext4/ext4.h            |  15 +-
 fs/ext4/ext4_jbd2.h       | 125 ++++++
 fs/ext4/ext4_tcred-test.c | 713 +++++++++++++++++++++++++++++++
 fs/ext4/ext4_tcred.c      | 874 ++++++++++++++++++++++++++++++++++++++
 fs/ext4/file.c            |   3 +-
 fs/ext4/ialloc-test.c     |  89 +---
 fs/ext4/ialloc.c          | 106 ++---
 fs/ext4/inode.c           | 159 ++++---
 fs/ext4/migrate-test.c    |   3 +-
 fs/ext4/namei.c           | 170 +++++---
 fs/ext4/xattr-test.c      |  38 +-
 fs/ext4/xattr.c           | 157 +++----
 fs/ext4/xattr.h           |   5 +-
 14 files changed, 2087 insertions(+), 375 deletions(-)
 create mode 100644 fs/ext4/ext4_tcred-test.c
 create mode 100644 fs/ext4/ext4_tcred.c


base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c
-- 
2.43.0

