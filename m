Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859401;
	b=LtNwyFPvrP37FH4sKL+XKiwwPdaENvSeCglGj+Kzq7LlkuG2/AOK23maoMR0VKd54hcn
	 P3jhYFGol5jynSQqk127MWHIYTOHb9yRacj7ceJqMC9pQCyzMXA4FitRtVZSTtkOfLvDV
	 o4Z2z1hAjy3eBJYA/CPjkB1dfnCC7jkd8MKSNnwfL+xitYasClddhbDKuxSqQUDYRVest
	 Tkc9ZFbAzJEIUPsoneHLvhEGtb5Epukj0++e3b+ARIXtO6iceASusifRfWHE5ESRnGtmu
	 YvxVP6z16Mm+DuXU5BmC732IpkDMj/tx1eBg2dU6GUuD61Suzr6LtoQD7KQXJ8jx7ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859401;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Loxj9/KnT735kUM3M+atzB+zhPFxwPK5E1a4GAG6geI=;
	b=Cyhhp+JKieiiNa1Xm9f2IVXMwTiJGmEd71xyiaP/FR31XrOp4bpQhQo98xbQMmw5D+9T
	 pzrV3uF+B8B7L5SAK4vJK9Ns1L0NScaLqpi4gK67jh9d1r7xicMsOjynOTocHo67w1GHp
	 /wgB70g8JVS1kqXIzj8APqYLgR5LXqRMSWrukq942P5xSfKgIR2PW/d3GUlCqdHqPR++d
	 VGhaqid0wqEMBFXoz8iRtWUNEwBaZyIjdtfnMByMK3xaX1hrLI6h4OUsth/faERS4JZjs
	 W5QMetjEfNASPiO3mpUx3mwHRlih+mZrvOBcE7+Nmq3K7b6PRlredn/PK8qfCma3cuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=sEQEsFr1;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4F78F606A31A
	for <linux-ext4@vger.kernel.org>; Mon, 21 Dec 2026 13:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F78F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=sEQEsFr1
Received: by linux.microsoft.com (Postfix, from userid 1217)
	id 2BCD220B7166; Mon, 21 Dec 2026 05:23:19 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 2BCD220B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797859399;
	bh=Loxj9/KnT735kUM3M+atzB+zhPFxwPK5E1a4GAG6geI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=sEQEsFr14UyMtO65xIHOvsQ4Gz4uAyd8fTpAZpwAwtla4AmtA3lOiYQAZCpzqH1kG
	 /ztHvwxJAu7h7pGyt9pDJ9u5MMSFX6BYTUf34JC0peOBEXgl3nL9ZkKlz70qS3nWLN
	 CzNoOE+My6dYEAsuzLUMxlrrMtMzjwjdOHyZoyTE=
From: Nandakumar Raghavan <naraghavan@linux.microsoft.com>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	adilger@dilger.ca,
	srivatsa@csail.mit.edu,
	Nandakumar Raghavan <naraghavan@linux.microsoft.com>
Subject: [PATCH v5 1/2] libext2fs: write the primary superblock in a single I/O when opened exclusively
Date: Mon, 21 Dec 2026 05:23:09 -0800
Message-ID: <060a03a57543903becb3cf6e5b0382fe9b210313.1797857488.git.naraghavan@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <cover.1797857488.git.naraghavan@linux.microsoft.com>
References: <ax8aKNEBfzjxhhJJ@mit.edu> <cover.1797857488.git.naraghavan@linux.microsoft.com>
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

write_primary_superblock() compares the new superblock with the copy it
read at open time, and writes each changed run of 16-bit words with its
own io_channel_write_byte() call.  s_checksum is the last field of the
superblock, so the changed fields reach the device before the new
checksum.  Until the final write, a concurrent reader sees new fields
with the old checksum.

This happens in practice.  At boot, systemd-fsck runs e2fsck on a
partition before mounting it.  e2fsck may open and close the device
several times, and each close of a writable fd makes udev run blkid on
the partition.  If blkid reads the superblock between e2fsck's writes,
it finds a checksum mismatch and reports no file system, so udev removes
the /dev/disk/by-label and /dev/disk/by-uuid symlinks and the mount unit
that depends on them fails.  Retrying in udev only makes this less
likely, since nothing orders blkid's read against e2fsck's writes.

The partial write exists so that tune2fs doesn't overwrite fields the
kernel may have changed on a mounted file system.  That can't happen
when the device was opened with EXT2_FLAG_EXCLUSIVE, since the kernel
refuses to mount it, so write all 1024 bytes in a single I/O in that
case.  This covers e2fsck on an unmounted file system, and resize2fs.

This doesn't change the mounted case, so tune2fs still preserves the
kernel's fields.  Writing the whole superblock whenever metadata_csum is
enabled was considered, but would let tune2fs overwrite fields such as
s_last_orphan on a live file system.

A single write() of 1024 bytes is still not atomic with respect to a
concurrent buffered read, but it reduces the window from the time
between several system calls to the time taken to copy 1024 bytes into
the page cache.  The next patch closes it for udev.

Signed-off-by: Nandakumar Raghavan <naraghavan@linux.microsoft.com>
---
 lib/ext2fs/closefs.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/lib/ext2fs/closefs.c b/lib/ext2fs/closefs.c
index 4a71b926..1ab36e04 100644
--- a/lib/ext2fs/closefs.c
+++ b/lib/ext2fs/closefs.c
@@ -196,7 +196,17 @@ static errcode_t write_primary_superblock(ext2_filsys fs,
 	int		check_idx, write_idx, size;
 	errcode_t	retval;
 
-	if (!fs->io->manager->write_byte || !fs->orig_super) {
+	/*
+	 * Writing only the changed fields lets tune2fs update a mounted
+	 * file system without overwriting fields the kernel may have
+	 * changed.  But it puts each changed run in its own write(), with
+	 * s_checksum (at the end of the superblock) written last, so a
+	 * concurrent reader such as blkid can see the new fields with the
+	 * old checksum.  If the device was opened exclusively it can't be
+	 * mounted, so write the whole superblock in a single I/O instead.
+	 */
+	if (!fs->io->manager->write_byte || !fs->orig_super ||
+	    (fs->flags & EXT2_FLAG_EXCLUSIVE)) {
 	fallback:
 		io_channel_set_blksize(fs->io, SUPERBLOCK_OFFSET);
 		retval = io_channel_write_blk64(fs->io, 1, -SUPERBLOCK_SIZE,
-- 
2.55.0

