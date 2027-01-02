Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798884776;
	b=ni/86epQTzD3voeTz2eBLxj7WIUHTHXFzj+/ET5FpxHctzVf1ri51znHTfRdLZiD6X7F
	 BDf7Rc1joNteYYtXKU7XJ46Je7Ah780qbx26UP6Y4JiXfVfU4lV2+J3FImSxGRK5ErCV5
	 d4NPnrZkdAYSCOgkT8OiU5DVf5GzZiqpEcBf4Q3uv409OG9AnpGu75gtKWSPVJvmBstAi
	 ZZi9z32G1wVs4aYqp1lL776Fy/znvwK4JnJGHfjY9Fy6MfxmU94Fgpv6y/C/r6YiblquB
	 tsQNJSwsqTMM6YNMar/d8bO3g5c0nrH6Rw4AvIZ4uVxOK6VeU8oMyByufW8ro5HzOeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798884776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3dRP461KanGB+o3tD5YFC5tSPo3gPAmgGoPWo805PNQ=;
	b=WG8fYTW8Z+6bZLjPu4IxmIiZhniYX5ftwz9Minv0I1RWJmCT/hMyFnP/LPPhVJpJ6EKJ
	 dJqaPjuc72ydgdMoOJYKo8Fh1vO7BKf+YLXfXPWHelXtCIl4EHD5I7hVmhYg+bsoCwyDC
	 kHx/3k36IHcRI6x4mFI+o7WcGx1OmpGadbsEiklsoyI5sfNn8sy/HgAgxeh74FcxiyAwq
	 VHMZHHxCpjKVTl2VxcPFLCv9ACjGYk2dYyUm/UgORFdUeSfNMMKikn/OU0NGVC+V7o1NJ
	 REwMYyrwsKdIiO0d+tfztJIhLkq4YGQVVw2rd0m8k3MbqhXVUlrIcCmWe3VJbZWkz5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OzUEdiPz;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE656606A683
	for <linux-ext4@vger.kernel.org>; Sat,  2 Jan 2027 10:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE656606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OzUEdiPz
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so54099365e9.3
        for <linux-ext4@vger.kernel.org>; Sat, 02 Jan 2027 02:12:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798884774; x=1799489574; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3dRP461KanGB+o3tD5YFC5tSPo3gPAmgGoPWo805PNQ=;
        b=OzUEdiPzducTXQEsWDw5sP6IFaTg0279WHGkDypSnl0OKS+ZfGAbSG3WvaA6PXoI0u
         8+OlIpD3Zg+kAr45hwchR460Z6mZw66Eb0LkMkiiSfATEp30FR50vqFizYkXV1QCUJe4
         frlziJLyV8QLl8duf5x3wvgSSBfdQ1HszZpS1ZHi3LleTFWmW8e1599JB7BikIKtqOHe
         457b0Ib6uUR56QeKGQ3qAO3bXUWvFG3a9zvbqjm6eHhh3p5fQDGywca2AWcYO1khT04b
         nv0YN9MzkHvv53umTRcuUgSDnHLlh+glCmoXQEgRg5JiwjNzoEtx2xprUCPFVgfx6Bmu
         Ko0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798884774; x=1799489574;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3dRP461KanGB+o3tD5YFC5tSPo3gPAmgGoPWo805PNQ=;
        b=vD/d1UY9jhXdyR/ng2mKviXrrLqtp7lF07vjiY81JBEXUXeGRoc/XDr9j9YhL5NMmP
         mM5tsrdHpnLJ6o1HxhiovyoZASeDekZc6UzxZ63otRRhqFuIHtHeCGU1DJFM2XJBWkyI
         EmXANbMJ9MTqXxLvwrdYuVCrikEA4XmyRFqsdcZPfy87rqUyT5X6mGA76jx952c9CKua
         8dBJ9pg8iNH5Srq6U3dg15Ds1DbZcn5fNm6ofiSmnXwlPchjefrOWWMWwFJ4OcIQwiAE
         zTXbeEIwcjcaB0Aub/x9FXnDHAdssR7qEvUcEDgh2kATu64XMSnnNgylv74KcB/Czo44
         j79w==
X-Forwarded-Encrypted: i=1; AL+hErFHWfpJs5ibL+g8xKORZ7GE0W/Tx42uBC7qF0H0kxHctrlBK9dKC/BBDbpnhgx++fSqbxs1rrId22fU@vger.kernel.org
X-Gm-Message-State: AB4q+uGW5qoPdEhc3P8jKRRT871unzDhKXmgUHpyt8TyAh5ur2Mk5ipy
	kFpkDz2qeDdYzTE+hsu0mT3qXemham1Ps/YvOIbyittcH8wfd0BynzZi
X-Gm-Gg: AZFdTZfjVH6kFNlYoFWFd99SrApik6IDHGJ2Z5KC1AJAVrmMqei9G4OeU4GKXsCf1lv
	wKGwOdJZtqGnzUi3ldJOwku2kL+TnR85wS3QUIjsnYJWZha8Y9IbqZFy73KTAdcNsDfmK1baeSr
	6yn9VK8PN9kwMZOZdZbdi73w4MYX4qP7xzhepPwBboj8dPdIT0f9QJsuue69eUJVQ0P6EA8NhF2
	6JQSDZRsQrvWGpZrn+G+f05AKlaDJ/p5Y3WGCxXOa3kvH7+HYS4RMw8K586DhGf0Uy+fT+j5O2s
	5X65oXozl2HJ0P3KPAksiMoc8be4xQXHSGUeWPgD/FIge9j8h7vsaDOZELycLdFXaQ96xFLNBFf
	BHMqvK7OulL0Xv2bd9XQydjL/t9nhUVPwcqVooBznX/6yqF/KowJmFOOUXuS/xUhO3IXRE3HyDW
	rXbTi6RsvjrQKC7fuVylHGd5hto8xYSUnRoUYfb5GuJpYnPm08+TZHDTLUsWcOysmmTVwMlKp/o
	kIQlONI2kRvctusTVlVP77dzZfgk4dYyWTgMW4O1TzkTJBtqN1XAcHxldKpHGKbCDLY8mNA5dnT
	nVDIjDitUhuyOg8MqRN4YRkBmvQ5Tx+cmQ==
X-Received: by 2002:a05:600c:1990:b0:4bd:cad9:6b39 with SMTP id 5b1f17b1804b1-4bdcf8d76a3mr553560025e9.25.1798884774085;
        Sat, 02 Jan 2027 02:12:54 -0800 (PST)
Received: from LENOVO.zte.com.cn ([178.135.20.28])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102afe0sm931021385e9.6.2027.01.02.02.12.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 02:12:53 -0800 (PST)
From: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>
To: Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>
Cc: Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Jingbo Fan <fanjingbo1@gmail.com>,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] ext4: stale data and lost mmap writes when a file grows past a mapped EOF folio
Date: Sat,  2 Jan 2027 12:12:48 +0200
Message-ID: <20270102101250.534007-1-karimjobeily@gmail.com>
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

Hi,

this is v2 of the two patches for what a direct write that starts beyond
EOF leaves in the folio straddling the old EOF. Data stored through
mmap beyond EOF becomes file data and reaches the disk, and with
blocksize < PAGE_SIZE stores made through the mapping afterwards are
lost. Patch 1 fixes that and is reworked. Patch 2, for an EOF block
that is a hole, is as in v1.

v1: https://lore.kernel.org/r/20270101164304.472307-1-karimjobeily@gmail.com

Changes since v1, all in patch 1 and all from the review that Sashiko
made of it. I wrote a test for each point first; the numbers are from
f69035c81d74 plus v1 in a 4-CPU KVM guest:

 - With O_SYNC or O_DSYNC and blocksize < PAGE_SIZE the stale data
   stayed in the file: generic_write_sync() commits the journal before
   iomap_dio_rw() returns, the ordered data writeback cleans the EOF
   folio with the new i_size, and the pagecache_isize_extended() call
   that v1 made after iomap_dio_rw() found a clean folio. dio-eof-mmap.c
   with O_SYNC or O_DSYNC: 400 of 400 bytes stale in every run with 1k
   and 2k blocks.

 - A store to the blocks just exposed, made between the i_size update
   in ->end_io and that call, was zeroed. With a thread that stores as
   soon as fstat() shows the new size, the data was gone in 1944 of
   2000 rounds with 1k blocks and in 1942 with 2k blocks.

   Both are fixed in the same way: the folio is handled in
   ext4_dio_write_end_io() before i_size is raised, with the invalidate
   lock held over both, and no longer by pagecache_isize_extended()
   afterwards. See the commit message for why the order matters.

 - ext4_block_zero_eof() before the write goes through the page cache,
   and v1 did not wait for direct I/O in flight to the EOF block. On a
   dm-delay device that holds writes for 30 ms, a 512 byte AIO
   overwrite inside the EOF block followed by a direct write beyond EOF
   lost the overwrite in 150 of 150 rounds, with 2k and with 4k blocks.
   Patch 1 now calls inode_dio_wait() first if EOF is inside a block.

 - v1 made the call only if iomap_dio_rw() returned more than 0, so not
   after an error that came once i_size had been raised. The return
   value plays no role any more.

With v2 all of these tests show 0, see below.

The helper that patch 1 adds, ext4_dio_zero_eof_folio(), is
pagecache_isize_extended() with the order changed: write-protect and
zero first, then raise i_size, with faults locked out over both. exfat
has exfat_pagecache_isize_extended() for the same order, and "[PATCH
-v2 27/32] ext4: zero dirty EOF folio tail before raising i_size in
ext4_setattr()" adds ext4_zero_eof_folio_tail() for the zeroing part in
truncate. If that one goes in first I will rebase and use what can be
shared. The XFS patch for the same problem has the same helper with
XFS locking; if you would rather have one function next to
pagecache_isize_extended() in mm/truncate.c that both call, I can do
that.

Not changed by this series:

 - With blocksize == PAGE_SIZE, data stored through the mapping beyond
   EOF while the write is in flight, after the zeroing and before
   i_size is raised, stays in the file. It is not lost, and the page
   cache and the disk agree; a buffered write has the same window.

 - Everything that is not a direct write still raises i_size first and
   calls pagecache_isize_extended() afterwards. On base with 1k blocks
   the test with the thread that stores as soon as the new size is
   visible loses the store in 1062 of 2000 rounds for a buffered write
   beyond EOF, in 908 for ftruncate() and in 1211 for fallocate(). As
   far as I know that window is known, and v1 simply had it too; what
   is different for a direct write is that generic_write_sync() sits
   inside it, so with O_SYNC it is hit every time. With -o data=journal
   a direct write is done through the page cache and shows the same
   (1383 of 2000 on base, 1543 with the series).

What this costs: an extending direct write holds i_rwsem exclusively
and is waited for on ext4 already, so nothing changes in the locking.
What is new is the zeroing before the write when EOF is inside a block:
ext4_block_zero_eof() reads that block, zeroes its tail and leaves it
to be written back, as for a buffered write. With 600 AIO direct writes
of 1024 bytes at offsets i * 8192 on a dm-delay device that holds
writes for 2 ms (six runs each): 1.70 to 1.75 s with and without the
series with 1k blocks, where EOF is block aligned each time, and 1.92
to 1.99 s instead of 1.71 to 1.79 s with 4k blocks.

Testing on f69035c81d74 with and without the series, in a 4-CPU KVM
guest (x86-64, 4k pages, CONFIG_TRANSPARENT_HUGEPAGE=y, e2fsprogs
1.47.0), with 1k, 2k and 4k blocks:

 - dio-eof-mmap.c from v1 ("stale" of 400 bytes stored beyond EOF
   before the write, "lost" of 2000 bytes stored after it), modes
   direct, aio, aio-store and unaligned: 400 stale with all three block
   sizes and 2000, 1452 and 0 lost on base; 0 and 0 with the series.
   New in v2: direct, aio and unaligned also with O_SYNC and with
   O_DSYNC, three runs each: 0 and 0.

 - The test for the window that v1 left, 2000 rounds each without a
   flag, with O_SYNC and with O_DSYNC: 0 rounds fail with 1k, 2k and 4k
   blocks.

 - Four AIO direct writes beyond EOF submitted at once while a thread
   stores into the mapped EOF page, 300 rounds: no failure. On base the
   first five rounds fail with all three block sizes.

 - The test with a direct write in flight to the EOF block (dm-delay),
   150 rounds with 2k and with 4k blocks: 0 lost, as on base.

 - All of the above also with -o buffered_iomap, -o nodelalloc and
   -O bigalloc -C 16384: same results.

 - fsx from fstests, 30000 operations per run:
   fsx -q -S 0 -e 1 -Z with -r/-w/-t 4096, 1024 and 512, two runs each,
   with 1k blocks (default options, -o buffered_iomap, -o nodelalloc)
   and with 4k blocks (default options, -o data=writeback,
   dioread_nolock): 30 of 30 runs pass. On base with 1k blocks 6 of 6
   fail ("READ BAD DATA").

 - The tester that found this (buffered, direct and mmap I/O against an
   in-memory model, data stored beyond EOF up to the end of the page),
   2500 operations per run, seeds 1 to 7, in the same five
   configurations: 35 of 35 runs pass. On base with 1k blocks 6 of 7
   fail.

 - fsx -q -e 1 without -Z, which is what generic/363 runs, 30000
   operations, seeds 1 to 12: with 4k blocks 12 of 12 pass with and
   without the series. With 1k blocks 5 of 12 fail on base and 3 of 12
   with the series, and not the same seeds: that is the buffered write
   path, see the v1 cover letter.

 - With PROVE_LOCKING, DEBUG_ATOMIC_SLEEP and DEBUG_VM in addition: all
   of the above in shorter form with 1k and 2k blocks, default options
   and -o buffered_iomap, and fsstress -n 1500 -p 6 with more weight on
   dwrite, mwrite, truncate, fallocate, punch and zero. Also a direct
   write beyond EOF whose source buffer is a shared mapping of the EOF
   page of the same file, so that the write faults the page in when it
   is submitted and handles it when it completes, sync and AIO. No
   hang, right data, no lockdep report, nothing else in the kernel log,
   e2fsck -fn clean. One fsx run without -Z failed there (2k blocks,
   -o buffered_iomap); on base 4 of 12 such runs fail with these
   options, see the previous point.
   fstests -g quick with 1k blocks on that kernel: 696 tests, 280 not
   run, no failure.

 - fstests (51346b3cce8c), with the series:

   -g quick, 1k blocks: 696 tests, 280 not run, no failure.
   -g quick, 4k blocks: 696 tests, 275 not run, no failure.
   -g auto -x quick, 4k blocks: 167 tests, 67 not run, 4 failures:
   ext4/053 and generic/044, 045 and 046, which fail in the same way
   without the series.
   -g auto -x quick, 1k blocks: 167 tests, 68 not run, 5 failures: the
   same four and generic/363, which is fsx -e 1 without -Z, see above.

   Most of the tests that did not run need reflink, encryption or
   verity.

Not tested: real hardware, page sizes other than 4k.

t_dio_beyond_eof_mmap.c at the end of this mail has the two cases of
dio-eof-mmap.c and the test for the window in one program, each also
with O_SYNC and O_DSYNC. It is written as a test program for fstests,
and I have the test that runs it as well; it fails on base with 1k and
with 4k blocks and passes with the series. I will send it to fstests
once it is clear what the fix looks like. The dm-delay test is a longer
script; I can send it on request.

For transparency: an AI coding assistant (Claude) was used to write the
test programs, to analyse the failures and to prepare these patches.
The test results above come from runs on the commit named.

Thanks,
Karim

Karim Al Houssam al Jobeily (2):
  ext4: fix stale data and lost mmap writes after direct write beyond
    EOF
  ext4: zero stale pagecache data over a hole when zeroing the EOF block

 fs/ext4/file.c  | 97 +++++++++++++++++++++++++++++++++++++++++++++++++
 fs/ext4/inode.c | 19 +++++++---
 2 files changed, 110 insertions(+), 6 deletions(-)


--- t_dio_beyond_eof_mmap.c ---
// SPDX-License-Identifier: GPL-2.0
/*
 * Copyright (c) 2027 Karim Al Houssam al Jobeily.  All Rights Reserved.
 *
 * Direct write that starts beyond EOF while the page that straddles EOF is
 * mapped shared and writable.
 *
 *   t_dio_beyond_eof_mmap [-s|-d] [-r rounds] file
 *
 * The file gets 1000 bytes and its first page is mapped.  A direct write of
 * one page at the start of the third page then extends the file, with O_SYNC
 * (-s) or O_DSYNC (-d) if asked for.
 *
 * Without -r: data is stored through the mapping beyond EOF before the write.
 * It must read back as zeroes after the write.  Data stored through the
 * mapping after the write, beyond the old EOF, must be on disk after msync().
 *
 * With -r: a second thread stores through the mapping as soon as fstat()
 * shows the new size, which can be before the write returns.  What it stores
 * must stay in the page cache and must be on disk after msync().
 *
 * Prints nothing and exits with 0 if all is as it must be.
 */
#ifndef _GNU_SOURCE
#define _GNU_SOURCE
#endif

#include <sys/mman.h>
#include <sys/stat.h>
#include <sys/types.h>
#include <err.h>
#include <fcntl.h>
#include <pthread.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

#define OLD_SIZE	1000
#define JUNK_LEN	400
#define STORE_LEN	2000

static const char *path;
static long ps;
static int extra_flags;
static int fd, dfd;
static unsigned char *map, *wbuf, *rbuf;
static size_t junk_off, store_off;
static volatile int go, stored;

static void setup_file(void)
{
	unlink(path);
	fd = open(path, O_RDWR | O_CREAT, 0644);
	if (fd < 0)
		err(2, "%s", path);
	dfd = open(path, O_WRONLY | O_DIRECT | extra_flags);
	if (dfd < 0)
		err(2, "%s: O_DIRECT", path);
	memset(rbuf, 0x41, OLD_SIZE);
	if (pwrite(fd, rbuf, OLD_SIZE, 0) != OLD_SIZE)
		err(2, "pwrite");
	if (fsync(fd))
		err(2, "fsync");
	map = mmap(NULL, ps, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
	if (map == MAP_FAILED)
		err(2, "mmap");
	map[0] = 0x42;				/* mapped writable now */
	memset(map + junk_off, 0xee, JUNK_LEN);	/* beyond EOF */
}

static void extend_file(void)
{
	ssize_t ret = pwrite(dfd, wbuf, ps, 2 * ps);

	if (ret < 0)
		err(2, "direct write beyond EOF");
	if (ret != ps)
		errx(2, "direct write beyond EOF: short write");
}

static int count(const unsigned char *p, size_t off, size_t len, int want)
{
	int bad = 0;
	size_t i;

	for (i = 0; i < len; i++)
		bad += p[off + i] != want;
	return bad;
}

/* msync, drop the page and read it back from disk */
static void reread_first_page(void)
{
	if (msync(map, ps, MS_SYNC))
		err(2, "msync");
	munmap(map, ps);
	posix_fadvise(fd, 0, 0, POSIX_FADV_DONTNEED);
	if (pread(fd, rbuf, ps, 0) != ps)
		err(2, "pread");
}

static int test_once(void)
{
	int stale, lost;

	setup_file();
	extend_file();
	if (pread(fd, rbuf, ps, 0) != ps)
		err(2, "pread");
	stale = count(rbuf, junk_off, JUNK_LEN, 0);

	memset(map + store_off, 0x44, STORE_LEN);	/* inside the file now */
	reread_first_page();
	lost = count(rbuf, store_off, STORE_LEN, 0x44);
	close(dfd);
	close(fd);

	if (stale)
		printf("%d of %d bytes stored beyond EOF before the write are in the file\n",
		       stale, JUNK_LEN);
	if (lost)
		printf("%d of %d bytes stored through the mapping after the write are lost\n",
		       lost, STORE_LEN);
	return stale || lost;
}

static void *writer(void *arg)
{
	while (!go)
		;
	extend_file();
	return NULL;
}

static void *storer(void *arg)
{
	struct stat st;

	while (!go)
		;
	for (;;) {
		if (fstat(fd, &st))
			err(2, "fstat");
		if (st.st_size > OLD_SIZE)
			break;
	}
	memset(map + store_off, 0x55, STORE_LEN);
	stored = 1;
	return NULL;
}

static int test_race(int rounds)
{
	int r, bad_cache = 0, bad_disk = 0, stale = 0;
	pthread_t tw, ts;

	for (r = 0; r < rounds; r++) {
		setup_file();
		go = stored = 0;
		if (pthread_create(&tw, NULL, writer, NULL) ||
		    pthread_create(&ts, NULL, storer, NULL))
			errx(2, "pthread_create");
		go = 1;
		pthread_join(tw, NULL);
		pthread_join(ts, NULL);

		if (pread(fd, rbuf, ps, 0) != ps)
			err(2, "pread");
		bad_cache += count(rbuf, store_off, STORE_LEN, 0x55) != 0;
		stale += count(rbuf, junk_off, JUNK_LEN, 0) != 0;
		reread_first_page();
		bad_disk += count(rbuf, store_off, STORE_LEN, 0x55) != 0;
		close(dfd);
		close(fd);
	}
	if (stale)
		printf("data stored beyond EOF before the write is in the file in %d of %d rounds\n",
		       stale, rounds);
	if (bad_cache)
		printf("data stored once the new size was visible is lost from the page cache in %d of %d rounds\n",
		       bad_cache, rounds);
	if (bad_disk)
		printf("data stored once the new size was visible is not on disk in %d of %d rounds\n",
		       bad_disk, rounds);
	return stale || bad_cache || bad_disk;
}

int main(int argc, char **argv)
{
	int c, rounds = 0;

	while ((c = getopt(argc, argv, "sdr:")) != -1) {
		switch (c) {
		case 's':
			extra_flags = O_SYNC;
			break;
		case 'd':
			extra_flags = O_DSYNC;
			break;
		case 'r':
			rounds = atoi(optarg);
			break;
		default:
			errx(2, "usage: %s [-s|-d] [-r rounds] file", argv[0]);
		}
	}
	if (optind != argc - 1)
		errx(2, "usage: %s [-s|-d] [-r rounds] file", argv[0]);
	path = argv[optind];

	ps = sysconf(_SC_PAGESIZE);
	/* both in the second half of the page, so in a block beyond the EOF block */
	store_off = ps / 2 - 548;
	junk_off = ps - 496;
	if (posix_memalign((void **)&wbuf, ps, ps) ||
	    posix_memalign((void **)&rbuf, ps, ps))
		errx(2, "out of memory");
	memset(wbuf, 0x43, ps);

	return rounds ? test_race(rounds) : test_once();
}

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.43.0

