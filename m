Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859397;
	b=ES1Mib8Rb/Upqvsid4aHYBM4bEOXrSzXko6XNj5tmwIKviAqO4Fq9GY4bUUzGk1+jMd6
	 pomvwpsn7OtrDNBPC9eXiO6Af4ZkDHt/MzTRYcaUmNZ9QaqVzc4u+C7OL8zXZJFkTqR0x
	 nOGZSbhlT0a47dJD3GxZxF4bXO2LrBE1J5X8unrOL0ICZcKK/t1DOafXMwPYHXH2jqqtC
	 twXWDd32LC70o0hJwFr7PyIR9sV+xP4TOSHfmEZCQrHl+7yChAL+95OM31YzhTOkJKyVD
	 G58VlYiLgVHDp8JA/mBH3ewaiZn8o4sCTSIhz8ko1uehQhj9rv1G+KIdaui5BG15IRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859397;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5HUkW1Fh/NQfXDyemmcfHh+000S0O0qU66YWWHTk6eo=;
	b=viautLQAu674GamGvVzgls2WrpwXVb1IFhSkbGM7R1PehjWbtUQRF7GF+IxrQjm5dWbU
	 yvgoGZtyii63alapVTLKfH6jfajLBDyjoUTwYZHBvwH6w8v/09aoWaoYoSzBtdJm6sMiE
	 vvMvP24OuBgvBCJFR7Lw7GSGiha1ovRolj4yP2LjzdY/7CjoaWUiyVujrDH7cGULh4wSH
	 3WfN6u0evzsoBvtP8N7LYmsKNhjCvRzsiyLdMuJfr2W3sGNMED/Or4BbvpWXoNaJiG5AG
	 tuW7zByBDECqshlDbl9GpaJJKsowFpUtQpKMDbhBIAzLjpszPVsKcGNKrC2ctkGfo5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=H6RTqqeu;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8B6FF606A333
	for <linux-ext4@vger.kernel.org>; Mon, 21 Dec 2026 13:23:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B6FF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=H6RTqqeu
Received: by linux.microsoft.com (Postfix, from userid 1217)
	id 487DB20B7166; Mon, 21 Dec 2026 05:23:14 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 487DB20B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797859394;
	bh=5HUkW1Fh/NQfXDyemmcfHh+000S0O0qU66YWWHTk6eo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=H6RTqqeuPHs01A7zIo8e7VqqWv2iPzgtIEUJ9/eMoGd9yvJtGeQC+4+DiGtjpiHWb
	 xWw556iCoGHtVjbM5715gp4bS43iK9bwkthIjrinM6njEf0M2Qy0O7AAjG4idwu7vB
	 HPiG/JdthIfegt4+TcgQatU3AZAWPIrF+uhQPdh0=
From: Nandakumar Raghavan <naraghavan@linux.microsoft.com>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	adilger@dilger.ca,
	srivatsa@csail.mit.edu,
	Nandakumar Raghavan <naraghavan@linux.microsoft.com>
Subject: [PATCH v5 0/2] e2fsck: keep udev from probing a half-written superblock
Date: Mon, 21 Dec 2026 05:23:08 -0800
Message-ID: <cover.1797857488.git.naraghavan@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <ax8aKNEBfzjxhhJJ@mit.edu>
References: <ax8aKNEBfzjxhhJJ@mit.edu>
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

At boot, systemd-fsck runs e2fsck on a partition before mounting it.
e2fsck may open and close the device several times, and each close of a
writable fd makes udev run blkid on the partition.  e2fsck updates the
primary superblock with several write() calls, with s_checksum last.  If
blkid reads the superblock in between, it sees a checksum mismatch and
reports no file system, so udev removes the /dev/disk/by-label and
/dev/disk/by-uuid symlinks and the mount unit that depends on them fails.

Patch 1 fixes the split write itself, as suggested in the review of v4:
when the device is opened exclusively, write the whole superblock in one
I/O.  It's independent of patch 2 and useful on its own.

Patch 2 keeps the whole-disk lock.  A single 1024-byte write isn't atomic
with respect to a concurrent buffered read, because readers copy from the
page cache without taking the page lock, so patch 1 narrows the window
but doesn't close it.  The lock closes it for udev.

Testing, with blkid -p in a loop against a loop device while e2fsck -fy
replays the journal of a metadata_csum file system:

 - Without these patches, at normal speed, about 1 run in 100 lost the
   file system.  With every write() delayed by 300ms under strace, every
   run did (about 1,400 failed probes per run).
 - Patch 1 alone, with the delay: no failures.
 - Both patches, with a prober that respects the lock like udevd: no
   failures; the probes were deferred until e2fsck finished.
 - Lock behaviour: taken with -p and -y; not taken with -n,
   -E no_lock_whole_disk or lock_whole_disk = false; no hang when the
   disk is already locked; SIGINT while waiting exits with status 32
   before the journal is replayed; released on fatal_error() and
   preenhalt().
 - make check passes; e2fsck.static links.
 - Tested on hardware where the original failure was seen.

Changes since v4, following the review:

 - Added patch 1, fixing the split write in write_primary_superblock().
   I left out the suggested metadata_csum condition, because tune2fs
   on a mounted file system could then overwrite fields the kernel
   changed, such as s_last_orphan.
 - Patch 2:
   - Find the whole disk with blkid_devno_to_wholedisk() instead of
     libsystemd.  This removes the libsystemd dependency, the
     e2fsck.static breakage and the use-after-free of the device name.
   - Never block in flock(): retry for lock_whole_disk_timeout seconds,
     then continue without the lock, so "udevadm lock -- e2fsck" can't
     deadlock.
   - Exit with FSCK_CANCELED if a signal arrives while waiting, instead
     of continuing unlocked into journal replay.
   - Don't lock with -n or in interactive mode, and take the lock after
     the check for a terminal.
   - Release the lock only after the file system is closed or flushed,
     including on fatal_error() and preenhalt(), then re-trigger udev
     for udevd versions that drop events instead of requeueing them.
   - Add -E no_lock_whole_disk.
   - Mark the stub's parameter unused.
   - Document the effect on sibling partitions in e2fsck.conf(5).

Previous versions:
v4: https://lore.kernel.org/linux-ext4/20261019071646.1394267-1-naraghavan@linux.microsoft.com/
v2: https://lore.kernel.org/linux-ext4/20260824161512.1332649-1-naraghavan@linux.microsoft.com/
v1: https://lore.kernel.org/linux-ext4/20260720143246.4141501-1-naraghavan@linux.microsoft.com/

Nandakumar Raghavan (2):
  libext2fs: write the primary superblock in a single I/O when opened
    exclusively
  e2fsck: take flock(LOCK_EX) on the whole-disk device while checking

 configure               |  50 ++++++++++++++
 configure.ac            |   3 +
 e2fsck/e2fsck.8.in      |   7 ++
 e2fsck/e2fsck.conf.5.in |  33 +++++++++
 e2fsck/e2fsck.h         |   4 ++
 e2fsck/unix.c           | 145 ++++++++++++++++++++++++++++++++++++++++
 e2fsck/util.c           |   6 ++
 lib/config.h.in         |   3 +
 lib/ext2fs/closefs.c    |  12 +++-
 9 files changed, 262 insertions(+), 1 deletion(-)

-- 
2.55.0

