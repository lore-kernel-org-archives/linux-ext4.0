Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588743;
	b=W6fGCrsuZolZ7u6vp/cTPCe4MnL4uowv/r5LGTMT1ZJxer3Jikm8gndw4SmZtXyE9BjH
	 DncMJY/sUeZPtXtF8IBDVKOsYnpG62P6B7ZojfnDEp3gRca8FZVxJJLksiIs9lFkiDslC
	 KUKnPEyIi9u40oBiTDGQUAH+lwkyJ4u1lq1EmAEvcigaIZ5i2ABfO+xJsk50nhvXPGq+l
	 wU7mY1Pw+W0uiJKAXv2+YRsf04nA/jq1CCPVB7JDD/A6/FSUxv1KkTm+4ET3ZLTVTROcR
	 EChumdjYlrn/+Lf+0k8tmVcVjkVpbdBzb5iRj51mBI89hjBuiZ5PpWkZXTg6JPI6STg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b7xRH+VHrV50vNT/jm15qYeUh0mr+qb8pTQir1XUn0E=;
	b=m3AYrkSb7HjY0zkIX50mmwE7voGxQeaD01j3tRwGUAxxjFyULG3ub6SDh/NtEuP626p0
	 KzrxE12lcGuW0kdqN9BxuUC6Xk71+zwzo9+gNwXokVxPhIBaWuIxw2U9w54vvOi+kE54j
	 in+R8dHRXb4CTA9MGsHJJErv5LTJjN5z4j4nhCIEItIvH9PeF3ptWhJeHCu1Rk41Ffm0p
	 vRpFP3Zt35l3BO0ZY2XROUBYyWKYz5Ri2s4SvMrngunMiglZ0H8ioFAotpifS7OrKlJEr
	 xUODZHl3r421GyX6V+nJniv/TilvCAqwZ97hQ0obrZpHA5V4VuAi+KthBIh9F4do+6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+5RuLNn;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1853E606A32F
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 10:12:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1853E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+5RuLNn
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8f2288ffb7cso26498b3a.0
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 02:12:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588742; x=1798193542; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=b7xRH+VHrV50vNT/jm15qYeUh0mr+qb8pTQir1XUn0E=;
        b=q+5RuLNnw1IlxAuR+ZGWMJmlVv1x703gZ6HQgvS2oKs5TmSqZhRNqSzvxGW0M8iD+Y
         JcT/CRhVFoE0LYH0L+m6lBYIHqHVYmsJzgVLehIRBfs9H4QtzhAEjyVOvyixRHd5rTkS
         EY4xoSjBBmwAujy3NVhJ7mgXxkyd2yMt7iNVcImy5zudDUZ6F99iERQ3um5x21n5i9j2
         2mFxMP1IUIy3HQvRL8wlZ3X4gvzt7B7PjN3RT8moHl01AzIC9RRZ+LdLCaMmNvUxgNyG
         jZj6UrmFSM3OlEDSJEkrml0Sd8BaDPIPaxXGaXd33YZ0UB+MR54H+CWOdzTeVmpSJDXG
         cNhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588742; x=1798193542;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b7xRH+VHrV50vNT/jm15qYeUh0mr+qb8pTQir1XUn0E=;
        b=rv1UCieSMh0Nsz06HSWquupRD28nlIhysZ85k/ztG9KcbzHz8XRvcC4qTRT32g1Jk/
         dTj2EfDMbOLH2Dat9RCn6uubB0qS3ASznX3u/rplDY2+A7e2btksA0hcPwxPILKFVD0p
         aoDEAtDNpMeTcL6CKiePx1GKXaJNvzxDDmtjxW2lj1g383NdXggPk+vYj6Umx51eGAxQ
         fLzKvr/7KIR17AMU3467bC6rFY5t+4YbCgq0/hO/wvF95933b5AbjMPee1pefU/AunJX
         i/LSoQ2Ms3b6X4wB1h6qPLEkMsnKdYcu6Q78TpWJH9yRCumARpREy/YYAFRcTT2ABanI
         L/lQ==
X-Forwarded-Encrypted: i=1; AL+hErFM9kbYwbinazeqvcs47i8QMkEDErHozDNueXVD9t2+MWE3PrH37Kpd1QVCKebiX9xtos5tpI8xk0h0@vger.kernel.org
X-Gm-Message-State: AB4q+uGJIbwbQd71ds9edYhq1DZ72pn15pyWEvfyzOZOFbGRVfHzihl2
	F8vNL46YKL2Z5mo/j+VYArB5pFNC8IEDGTrwvzH2Whdbr7DY7RLbxwhB
X-Gm-Gg: AZFdTZdqDU4yprSmmhuIEHXanOeD8NDzM1RuEP5UcD0I2OqSuuAM00puLcyd+XSP6Y1
	Ns0By7xE6XOiXa/7dK78FoaFBksuyyQIuxnr6/g8Z+LcP24Q/b9IhaTAFabyxtbh7h7S6KIe6ja
	0iJdfKyCB7wCosf74GJceGRWcLb5u0jBNP1MqFXiymAVtjIyZGaR79D3/Tt576MaxwxY5BoxhwO
	PTj+GgrC1tY8qlMymdTFrUSObAsPu1pTqtLyxonmmOUM9UpFIUxbHTv6z6Iv/4oS51yb5CS1g3e
	bIk2Maof/YzhVh86cZUAKxGuKYE2pUQkA9nVs5fXuyzNmf62bBAKZe8rv8JlJF34hYPzyRqG/F4
	orVYOmn6RM5bf7l32i3mvlHBQtsAYnNvCc13gH5lQdKhmcpa2BNSEBR+iklZV3+mAgREljqZWuN
	SjLfrGhEyYIWkmLMECdJ4BliGFL5VQ3wW2AMrkntLck2sb5iW9WHitthxZObsESJQeJvG6+FzfY
	RQfrWc4C8C7KVNoOFgAz1P3efskPGPlPelJ7Yue5wbTfkPRfU/QAOl21qMrqROZMxqQcO9mxKtd
	bY/qFm+0QlGOQ2lA2JYdtVYhD+IR5WbKoqY2PlwB2U+uk/kXoj8cHGjpO/DefJcyzff3NVcE0jh
	UIi9BYDimhEtUGNeK7whta9RdZqJje5JIyZR6
X-Received: by 2002:a17:90b:4a50:b0:3b3:cb03:8740 with SMTP id 98e67ed59e1d1-3b96ffe48e7mr5927731a91.5.1797588742298;
        Fri, 18 Dec 2026 02:12:22 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.12.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:12:21 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>
Cc: Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	David Sterba <dsterba@suse.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	Dave Kleikamp <shaggy@kernel.org>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	linux-fsdevel@vger.kernel.org,
	exfat@lists.linux.dev,
	linux-ext4@vger.kernel.org,
	jfs-discussion@lists.sourceforge.net,
	linux-nilfs@vger.kernel.org,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 00/11] fs: report the direct I/O alignment of simple block based file systems
Date: Fri, 18 Dec 2026 18:11:51 +0800
Message-ID: <20261218101202.241119-1-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Only a few file systems report STATX_DIOALIGN. Kernel users that do
direct I/O to a file need it: loop and zloop fall back to the limits of
sb->s_bdev when a file system doesn't report it, and the NVMe target
needs it to use direct I/O only for commands that meet it [1].
Christoph asked for a generic STATX_DIOALIGN, wired up to the simple
block based file systems, instead of another copy of that fallback [2].

Patch 1 adds generic_fill_statx_dioalign(). It reports the limits of
sb->s_bdev: the logical block size for file offsets, and for memory the
DMA alignment of the device, as iomap_dio_rw() checks. Files with
->direct_IO go through __blockdev_direct_IO(), which checks memory
against the logical block size, so they get that for memory too.

Patches 2-11 use it in ten block based file systems that do direct I/O
and don't report STATX_DIOALIGN yet: affs, exfat, ext2, fat, hfs,
hfsplus, jfs, nilfs2 and udf. ntfs3 reports its own alignment instead,
which can be larger than the logical block size. affs, hfs, jfs, nilfs2
and udf get a ->getattr for regular files.

loop and zloop keep their fallback for now: btrfs, gfs2, ocfs2 and
zonefs have rules of their own and don't report STATX_DIOALIGN either.

Tested on arm64 in a virtme-ng guest with KASAN and lockdep, on Linus'
master 93204efc930b with and without the series. Each file system on
two memory backed null_blk devices with a dma_alignment of 1, one with
512-byte and one with 4096-byte logical blocks; hfs doesn't mount on
the second. On a 1 MiB file: statx, then an O_DIRECT write and read of
8 KiB, each compared with a buffered read, with

  A: buffer and file offset aligned to what the series reports
  B: buffer aligned to half of dio_mem_align
  C: file offset aligned to half of dio_offset_align

Without the series no file reports STATX_DIOALIGN. With it, all 17
report what they should:

  exfat, ext2, nilfs2: 2 for memory, the logical block size for offsets
  fat, hfs, hfsplus, jfs, ntfs3, udf: the logical block size for both

Directories don't report it. A works, apart from one read below. B and
C fail with EINVAL, except where the file system turns direct I/O into
buffered I/O: all of B and C on ntfs3, their writes on ext2, and every
write on nilfs2. With the page cache dropped before each I/O, fincore
after it shows no page of the file cached for A, except the nilfs2
writes, and cached pages for what ntfs3 and nilfs2 turned into buffered
I/O. Each O_DIRECT result is the same with and without the series, and
dmesg has no warnings.

The read in A on nilfs2 on the 4096-byte device returns zeros in the
last 2 bytes of each 4 KiB, with and without the series. That comes
from null_blk: with 4096-byte blocks it marks only the first sector of
each block it writes, and returns zeros for a read that starts at
another sector. The same read straight from the device does the same.
I'll look into null_blk separately.

affs is only built: Ubuntu has no mkfs for it, so the OFS check in
patch 2 is not tested.

W=1 builds of the changed objects have no warnings with gcc 15.2 for
arm64 and clang 21.1 for x86_64. The series also applies to
next-20261217, where the arm64 W=1 build has no warnings either.

Claude Code (Claude Opus 5.5, an AI coding assistant) wrote these
patches and this cover letter, and ran the tests above, after I asked
it to do what Christoph asked for in [2]. I reviewed them.

[1] https://lore.kernel.org/r/20261217143505.401025-1-zwwe1f@gmail.com
[2] https://lore.kernel.org/r/20261218075851.GA12127@lst.de

Chung-Wei Lan (11):
  fs: add generic_fill_statx_dioalign()
  affs: report the direct I/O alignment
  exfat: report the direct I/O alignment
  ext2: report the direct I/O alignment
  fat: report the direct I/O alignment
  hfs: report the direct I/O alignment
  hfsplus: report the direct I/O alignment
  jfs: report the direct I/O alignment
  nilfs2: report the direct I/O alignment
  ntfs3: report the direct I/O alignment
  udf: report the direct I/O alignment

 fs/affs/file.c     | 14 ++++++++++++++
 fs/exfat/file.c    |  1 +
 fs/ext2/inode.c    |  1 +
 fs/fat/file.c      |  1 +
 fs/hfs/inode.c     | 12 ++++++++++++
 fs/hfsplus/inode.c |  1 +
 fs/jfs/file.c      | 12 ++++++++++++
 fs/nilfs2/file.c   | 12 ++++++++++++
 fs/ntfs3/file.c    | 17 +++++++++++++++++
 fs/stat.c          | 30 ++++++++++++++++++++++++++++++
 fs/udf/file.c      | 12 ++++++++++++
 include/linux/fs.h |  2 ++
 12 files changed, 115 insertions(+)


base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023
-- 
2.53.0

