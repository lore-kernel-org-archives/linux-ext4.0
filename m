Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502401;
	b=pb+0CgivSemH6L5OgvddwqHSpLF5jkEOHrVjHKF9/IdjBUOehZyOT4TjSqRCZ7iWZ/93
	 dIDrxR78MqW0W7NmiCVlnrrK1g2B/YAkX2Gdla8ghHuCn4nIW3iiuHunjlTK7JI9t6xvL
	 B/3ASkRzMwBWo6ymej4FQBKKfaqzDucelJ4b/h7BZ9DvFK5LbUXstinPlOtvVarxmjvwt
	 jIg/d9jiYbhJjJneB1820Zgccp8qXsUxVVLYh9nD5qtVHfsmcqaUsfetJ25Kqmm/tArvS
	 UlxT7q68URj9+azDdxQWJIFeczOSIK9OtbzwEU65bVtR/tCzqyQBwoubjLJeFjs4FJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502401;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=P5fwZ/3Zw/Ze1yE+IjYVGJr30aPbtA9EUFtd6QNWbZY=;
	b=hBdCS09vDPr8pi5GAwI6cHo+dAleG52cyx2wVUKIU7eC8ArPMxDpgibD1mdwd/+/B6E4
	 09nZDf1+SloaoEF40dxb4cW5fgxavF+EIfBhJKgDwaq4LZueQWO928tCZmd0Jnz37vhiw
	 Pf3IVJZq2AM2pBUvegkrFLFOXJ08AKuitp9+dPMI2mqG+X9rEMiF6/kWJ8FQjXPu51FDy
	 oJRx9a4u1W6aWoAsHoZC5Ye1/g9aSZ5BmvBSYBsLn4ayA2pRkBU352cjslAdQ7ku6koKi
	 fdWXKO/iw8nvtGnbkPLuWPq9k4klbiO7vifcrHnIC6/5dNH2/XrdxeSAcf+F8ZTvMhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PNDTBIBc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C617606A31D;
	Thu, 17 Dec 2026 10:13:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PNDTBIBc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30D2B1F00936;
	Thu, 17 Dec 2026 10:13:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502400;
	bh=P5fwZ/3Zw/Ze1yE+IjYVGJr30aPbtA9EUFtd6QNWbZY=;
	h=From:Subject:Date:To:Cc;
	b=PNDTBIBcpkZAaCqCWsPFhRiwo1oPdB/bYzfJaibCzfVXyeoSFLV/vaHH4TOxZ6Bge
	 JXyReqVds9+2XOg3EqNLZrDcIhbzFxZKXl3cBlNCkJQLlT9BYLYNHaPxcuhU7kcg0g
	 3ZEO9e52YRppNei2WO+FpnxZ1s74fFcvIljV3us1L3Pq1Cak2Jw0w9njaIPaDHnYDh
	 p1Xj/oOG6iaxyamh/8p6Ts53UFDCNOHwaXbCALOwEZJkHBRmOWl+zU/Jsha0HaxRtZ
	 3vCh7Rqpxa2z4PpcXnBzhU8enQEMrQS1B0mtocAYl9mF3CojaFgzgBODPJ0FC8F6gm
	 5cmFLkGuoAeHA==
From: Christian Brauner <brauner@kernel.org>
Subject: [PATCH v2 00/12] fs: don't copy fiemap extents to userspace under
 filesystem locks
Date: Thu, 17 Dec 2026 11:12:34 +0100
Message-Id: <20261217-work-fiemap-kbuf-v2-0-2ee947d01c84@kernel.org>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32Oyw6CMBBFf4V0bRtaeQRX/odh0alTqCglU0AN4
 d+lsHd5Zu49uQsLSA4DuyQLI5xdcL7fQJ0SZlrdN8jdfWOmUlVIJTP+9tRx6/ClB97BZHkFRgK
 qqoLcsq02EFr32ZW3+uAwwQPNGD0xATogB9K9aeMpGsVhFNEo4j/mWhdGT9992yyj78+MWfKU2
 xKKrCxyeU7h2iH1+BSeGlav6/oDA2n8BOsAAAA=
X-Change-ID: 20261214-work-fiemap-kbuf-9bc1be299b5f
To: Jan Kara <jack@suse.cz>, Christoph Hellwig <hch@lst.de>, 
 linux-fsdevel@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
 Alexander Viro <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev, 
 ocfs2-devel@lists.linux.dev, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, 
 Andreas Gruenbacher <agruenba@redhat.com>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=9367; i=brauner@kernel.org;
 h=from:subject:message-id; bh=lpQjsM4J5DwTHij85b0QyTL8IhPseq5zRxjmYKZg8uw=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrI7WmfegUXtEAYKde9DaRjzKLrmk6VjDtJVR2B
 Wy7XnIm2/eJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayO1pgAKCRCOsFbVPuyx
 LR8ZEACYJhhDBwtxzgiaB7yV/N1s/mVhWJ8kLCvuFUUgqaXMH5Kx2U/n6i1bl4J02L8t03BfYhe
 YZ4JXU9IW27LFzNRDq6kAo68d8n3MTZq381D4VP0+cBxqGOPZgxeQm/iDvDog451/l4ixDsR5jo
 nOmaq/P1ISjpmDCEZBcwEp1wgYw+futvraBVBvMSDynivWJflZfM3b+R7I6rh5qPBXGPn/tJUrU
 PCP7eKS48jyT0BHb0TCOgNmN2Dv4IUBej1v7ddyGS/2L3OYWjd1iejY04EhWtgsczOGy/3AWlt/
 HNeZxPtAKLAulYmardieENGt8oGXn/GcVATkmDEmWcvG1xSUQIMqx2/ny/OVyggG2Cv8irAHg+E
 ElVZBa8LIzugFFBP6l7x/btfznYR/ACnVZrMF5kIiDbGPPokd4DBbo1hBjilFPs7i1ge8DvlkGm
 B40zLNmcv9bjD9ohPvksG0uk8JW2HIJ7zESQiVO44B8PLaSlZ2IVgwqZJf0helvhDmg+Bo0KRUW
 Qgw/Bdtrrt+EQEYJGr42ygeg8lh8zmYCaJ+Bj6K3Te9aDyseFtQwXUmO93sOVlu5/Z9J/+S6EeX
 pdFWTTUHlBayNE7FNzJAvjLdcQY2M2MClPGjRUVqa+YGP2B3OQ5ZLcF1Tug0FVlkUywsz7B81QR
 QscuHJtI/91Ig7A==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

FS_IOC_FIEMAP copies every extent to userspace from within ->fiemap().
That means the copy and with it any page fault on the caller's extent
array happens with whatever locks the filesystem holds at that point.
For ext4 that's inode_lock_shared(), for xfs it's the iolock and nilfs2
even holds inode_lock(). And ext4, f2fs, nilfs2 and gfs2 support fiemap
on directories so there it's the directory's i_rwsem.

We really shouldn't take page faults with filesystem locks held. A page
fault can take a very long time. It can wait for reclaim, for a memcg
that's at its limit, for a FUSE server or for userfaultfd. And every
task that needs the lock has to wait as well.

The page fault can also end up in the same filesystem again as the
extent array can be a mapping of the file that is being mapped. We've
been fixing bugs caused by this in individual filesystems for a while
now:

* commit b0ad381fa769 ("btrfs: fix deadlock with fiemap and extent locking")
* commit 04100f775c2e ("ocfs2: fix recursive semaphore deadlock in fiemap call")
* commit e411d74cc5ba ("gfs2: fiemap page fault fix")

That's three different workarounds for the same bug in three
filesystems and none of them helps anyone else. The gfs2 one doesn't
even help gfs2 with directories because it faults the array in with
i_rwsem held. All other filesystems are still exposed and the next
filesystem that takes a new lock in ->fiemap() will run into the same
problem.

So let's fix this in the VFS for all filesystems.

fiemap_fill_next_extent() now stores the extents in a kernel buffer and
we copy them to userspace after ->fiemap() returned when the filesystem
doesn't hold any locks anymore. xfs already does the same thing for
GETFSMAP. The buffer is 4k which is 73 extents. I'm not allocating
anything based on fm_extent_count. Userspace can request 76 million
extents. And I'm not sizing it by the number of extents of the file
either. Most filesystems don't know that number and any task that can
write to the file controls it. So we need a cap anyway.

If the caller's array has room for more extents than fit into the
buffer and the filesystem stopped because the buffer was full we call
->fiemap() again for the range after the last extent. That's what
userspace has to do anyway when its array is too small. filefrag,
xfs_io and e4defrag all do it and btrfs and cifs already do it
internally. A request that only counts extents doesn't need a buffer
and nothing changes for it.

Filesystems can now keep state across all calls of a request in
fi_private. btrfs keeps the cache there that tells it whether an extent
is shared. Otherwise mapping a file that shares its extents with a
snapshot takes 16% longer.

A few filesystems get continuing after the last extent wrong today.
That's already a bug without this series because userspace continues
the same way. But now a single fiemap call runs into it as well. These
are fixed first:

* btrfs reports the same extents again if the range starts in the
  middle of a prealloc extent or a hole that has delalloc ranges in it.
  filefrag gets duplicates and never gets past that extent. And btrfs
  does the same to itself when it searches the tree again after it
  flushed its own buffer. With 100 delalloc ranges in a prealloc extent
  a single fiemap call returns 100000 extents of which 99872 are
  duplicates. And a request that only counts extents loops in the
  kernel until writeback got rid of the delalloc ranges.

* EXT4_IOC_GET_ES_CACHE reports nothing if it starts in a gap of the
  extent status cache.

* f2fs can only map a compressed cluster from its first block. If the
  range starts inside of one the blocks of the cluster are reported as
  regular extents. Some of them are reported twice and the unused blocks
  show up as unwritten extents at physical address 0.

* ext2 and hpfs limit the range to i_size but don't take the start of
  the range into account. A request that starts at offset N maps up to
  N bytes past EOF block by block. filefrag on a 4GiB ext2 file takes
  75ms instead of 2.6ms.

What changes for userspace:

* A caller with a large array could rely on most filesystems mapping
  all extents without dropping i_rwsem. Now it's dropped after every 73
  extents and the file can change in between just like it can between
  two calls. I don't think that's a problem. It was never a snapshot as
  neither writeback nor mmap writes care about i_rwsem and all the tools
  I looked at have to continue across calls anyway.

* If the extent array is bad we only notice after ->fiemap() returned.
  It's still -EFAULT.

* btrfs reports a prealloc extent from the start of the range if the
  range starts in the middle of it. That's what ext4 and xfs do for all
  extents.

* f2fs reports the extents of the whole compressed cluster if the range
  starts inside of it. btrfs and erofs report compressed extents the
  same way.

* cifs requests the allocated ranges from the server again in each
  call. Mapping a file with a lot of extents with a large array needs up
  to 14 times as many requests to the server.

* On btrfs a write that waits for the extent range lock while another
  task maps a big file with a large array can wait longer. The range is
  locked again for each call and the write has less time to get in
  between two calls. With 100000 extents a write waited up to 51ms
  instead of up to 1.2ms on mainline.

I've compared the fiemap output of mainline and this series for files
and directories on ext4, ext2, xfs, btrfs, f2fs, nilfs2, gfs2, ocfs2,
ntfs3 and overlayfs from the same images. It's identical apart from the
things above. The fstests fiemap group gives the same results on ext4,
xfs, btrfs and f2fs.

Mapping a file with 100000 extents is about 6% faster on ext4 and about
12% faster on xfs because we do one copy_to_user() for every 73 extents
instead of one per extent. btrfs is unchanged. A call that maps a single
extent takes up to 4% longer because of the allocation.

A bigger buffer doesn't buy us much. I've tried buffers of up to 128k
sized by fm_extent_count. Mapping 100000 extents on xfs was about 1%
faster than with 4k. But anything above 8k comes from the page allocator
and filefrag on a file with a single extent took about 25% longer.

This series removes the workarounds in ocfs2 and gfs2. btrfs keeps its
buffer because it also makes btrfs drop the extent range lock every 128
extents when it only counts extents. Without that a write to a big file
waited for seconds while another task counted its extents in a loop.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
Changes in v2:
- Rebase onto current mainline.
- Rename vfs_fiemap() to fiemap_ioctl() and only export it for ext4 as
  suggested by Christoph.
- btrfs: also skip a file extent item that doesn't end after the
  previous one. Otherwise we can report a prealloc extent of length zero
  or with an underflowed length.
- ext4: return the start of the next cached extent from the same lookup
  so the walk can't go backwards if the extent status tree changes.
- Add fixes for f2fs compressed clusters and for ext2 and hpfs mapping
  past EOF block by block.
- Let filesystems keep state across ->fiemap() calls and let btrfs keep
  its backref cache there.
- Use a 4k buffer instead of a page so we don't allocate 64k for each
  call with 64k pages.
- Keep the btrfs fiemap buffer.
- Drop the selftest. It'll go into fstests as suggested by Christoph.
- Add Andreas' Reviewed-by to the gfs2 patch.
- Link to v1: https://patch.msgid.link/20261214-work-fiemap-kbuf-v1-0-f7b64765130b@kernel.org

---
Christian Brauner (12):
      btrfs: don't report ranges before the fiemap range
      ext4: continue EXT4_IOC_GET_ES_CACHE after a gap
      f2fs: fix fiemap starting inside a compressed cluster
      ext2: stop fiemap at a hole past EOF
      hpfs: stop fiemap at a hole past EOF
      fs: add fiemap_ioctl()
      ext4: use fiemap_ioctl() for EXT4_IOC_GET_ES_CACHE
      fs: copy fiemap extents to userspace after ->fiemap() returned
      fs: let ->fiemap() keep state across calls
      btrfs: keep the fiemap backref context across calls
      gfs2: don't handle page faults in gfs2_fiemap()
      ocfs2: don't drop ip_alloc_sem in ocfs2_fiemap()

 Documentation/filesystems/fiemap.rst |  29 +++++--
 fs/btrfs/backref.c                   |  10 +++
 fs/btrfs/backref.h                   |   1 +
 fs/btrfs/fiemap.c                    |  51 +++++++++--
 fs/ext2/inode.c                      |  14 +--
 fs/ext4/extents.c                    |   9 +-
 fs/ext4/extents_status.c             |   7 ++
 fs/ext4/ioctl.c                      |  29 +------
 fs/f2fs/data.c                       |  15 ++++
 fs/gfs2/inode.c                      |  16 ----
 fs/hpfs/file.c                       |   5 +-
 fs/ioctl.c                           | 163 ++++++++++++++++++++++++++++-------
 fs/ocfs2/extent_map.c                |   6 --
 fs/overlayfs/inode.c                 |   7 +-
 include/linux/fiemap.h               |  23 ++++-
 15 files changed, 278 insertions(+), 107 deletions(-)
---
base-commit: 03b7d7c0643bfc79f56f3b94ba170b808d483b79
change-id: 20261214-work-fiemap-kbuf-9bc1be299b5f

