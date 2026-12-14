Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266175;
	b=4u/8ZmLfYP489qxAhRfuAE3N2m+rgzujUO2LsYJjH3RXW9yikhmjaobrN7Fl2WAplJsg
	 VBjIwMUA10pMCmR/75honn0MfEXblCdXFLpTuUPI5Jm9FjQ+bQNfply4fjU0QWT5ugaxe
	 FGbE/nwCtF52YUSB/K9x5lO1OykDAI7ZZjx7kgDK45nw/kKwW2BFC9N7l2cfGlW32AgLc
	 VUXJZEVN0ziscvNXfA2fIVkm5Zheu/h176+ipbqmFrxTEaWlbZmA2Hybn2G+4n+/kyQSB
	 l4T3PhyI7QuDISudOaNAh/ZGBGMx1+qQmo1au71gMVQQoE7V3GMrCcwBXwNf6vA1zgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266175;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=oKB/x8zKYVD7QFULlwX/bVMjEIT5dWw+yVvY+VvMUvk=;
	b=qu3oFlYwKY2nO0iVbWi1UIIWmgs3HRRZsBGLovzPkTEGHR3hwcD6qu5z1jawg8UOwr6Z
	 7ioOcw0Ntz3+q7NVN8zcNLER+bEFLSf7ag0/2J9yTsa6ZIYHdkDcpn5Y3Wr8/ayUoQSUF
	 yQkOqeo5n5rOx7KRdrM+sFxq3QQgnAAINwsGiJfBsdFMScsVRenIixdVpqjWemuT0ughH
	 vmft9LRtzb+ETkob9qPMCHoUCf8ePNDENQHRcw6U268StMMlU1273qmZLaSd44EvChVle
	 eG8NfSnhkT37kPupPDdsr0tb6tyaTsWXiuioQcbtPXEreuuUGbnolsKhfL12toaO0Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hpEU99XO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE511606A331;
	Mon, 14 Dec 2026 16:36:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hpEU99XO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 541561F01565;
	Mon, 14 Dec 2026 16:36:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266175;
	bh=oKB/x8zKYVD7QFULlwX/bVMjEIT5dWw+yVvY+VvMUvk=;
	h=From:Subject:Date:To:Cc;
	b=hpEU99XOCxtru2X34vcxps/JKCUlrV/vhdfz8ILMXcbFANfrNOtKo+jCwLJiyeBZ3
	 uWC4vryQ8pVq5G0c+H63PbUcvqcBXUO5ef4jVjxzwoImUtVVMBAVAIMSfiGXK5jr0g
	 2Pdg1eDvuqQyyKzOyOxhBhM6xOmxDhZqUQXn3gOyC12DIHH8cLbXHX7/UdA2oJjS6D
	 eIRAj9uHDYhc1LdvneQXLkDKt0lHOgvIx7UP9ysFfv0ZDprJTW31DI4zN7VYvEsIpp
	 zxUXXslH27RAeZsj2iQNX3HkMk3r8cDd1Dq0hDFDl609rfZ4MKjXa1aeS0qgB/LoY6
	 FKnf9rBfo1cmg==
From: Christian Brauner <brauner@kernel.org>
Subject: [PATCH 0/9] fs: don't copy fiemap extents to userspace under
 filesystem locks
Date: Mon, 14 Dec 2026 17:35:41 +0100
Message-Id: <20261214-work-fiemap-kbuf-v1-0-f7b64765130b@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXM2w7CIAyA4VdZem2JEDXBVzFeUCyuLrIFnJose
 3epu/x7+BaoXIQrnLsFCr+lyphb2F0HsQ/5zii31uD27mSdPeBnLAMm4WeYcKA5oadoiZ33dEz
 Q3qbCSb5/8nLdus704PhSRy8oVEYqIcdeRyqaTTQqGt3Duv4A/AFIj5wAAAA=
X-Change-ID: 20261214-work-fiemap-kbuf-9bc1be299b5f
To: Jan Kara <jack@suse.cz>, Christoph Hellwig <hch@lst.de>, 
 linux-fsdevel@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
 Alexander Viro <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev, 
 ocfs2-devel@lists.linux.dev, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=5831; i=brauner@kernel.org;
 h=from:subject:message-id; bh=ALKLqIkcTu9s2iIN2tN6yQtcjf/KfrsbCXMFRsIS7cE=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIBrq8R0unZsBk2Rl+NJDIP2GyehYIsOBFsEEb
 b1eEaLn9LKJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayAa6gAKCRCOsFbVPuyx
 Lf6aD/9mKZgLJ7e8jOIsCjO12RkxbAkMpten3KcodFwLWj40ZB/rfpNyvhCqHLM3iWNvlwaJcEw
 1/sx/0wNFcWBvyrBybSzVIM5ZWGbtQuq0+OixsB7ED1OjKHuXRUu+xbxdTHqj9/XtM0pAKmC70D
 bO34DlWrwAcRe89reUTLSEEP/mf+h+8y5rvn3AdC24wLGVX1Gs1BF91kctkH4T0rrsEBPqSnb/U
 PxH1KmkRcBiomzkRoNv340pxfthVUIri7i5SUo0WFSbK5jH891rXtrXSWUQr7Sc3qEI3I1c7SLc
 lqfmXGGvnSELzSoDiSByTw1/uS3/grPJ+CYd+JBcUfkrBo/quMrFXHry4tZ7t4vq2wZnTAGu/Uu
 4YaWZ7kn1eo4VqU4d9AETcbnENzcS+p07Nbmq+O1kaFjvNmyThBmW4Boc7soTDbcc8w62fR/RGi
 UO8rGzz5wsOVGTNPwOhV7/lhsLEKWSfUmx6GkADeq3xZ/53GfZJIG/dqzbtIi+ElqpzvoEJbgom
 8nVX4945Rvx+/M00ybTTZ1c1/z/iaUNmidKxhZevBf0U6QSAwrHB+st6lqEEZJY9vYXI/tc7zZT
 3bPB697PbnK+amhDqs7toCIru1FkhMNbgPcluuMxSzgRn6NQWiLadkWMrqu31Dj2UHZ7iyJaQGC
 f6JPQNonzpDC2Bw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

FS_IOC_FIEMAP copies every extent to userspace from inside ->fiemap().
So the copy and with it any page fault on the caller's extent array
happens under whatever the filesystem holds at that point. For ext4
that's inode_lock_shared(), for xfs it's the iolock, nilfs2 even holds
inode_lock(). And ext4, f2fs, nilfs2 and gfs2 support fiemap on
directories so there it's the i_rwsem of the directory.

We should avoid taking page faults under filesystem locks. A page fault
can take a very long time. It can wait for reclaim, for a memcg that's
at its limit, for a FUSE server or for userfaultfd. And everyone who
needs the lock waits.

And the page fault can end up in the same filesystem again. The extent
array can be a mapping of the file that is being mapped. We've been
fixing bugs caused by this in individual filesystems for a while now:

* commit b0ad381fa769 ("btrfs: fix deadlock with fiemap and extent locking")
* commit 04100f775c2e ("ocfs2: fix recursive semaphore deadlock in fiemap call")
* commit e411d74cc5ba ("gfs2: fiemap page fault fix")

That's three different workarounds for the same bug in three
filesystems and none of them helps anyone else. The gfs2 one doesn't
even help gfs2 with the directory case because it faults the array in
with i_rwsem held. Everyone else is still exposed and the next
filesystem that takes a new lock in ->fiemap() will run into the same
problem.

So let's fix this in the VFS for all filesystems.

fiemap_fill_next_extent() stores the extents in a kernel buffer and we
copy them to userspace after ->fiemap() returned when the filesystem
doesn't hold any locks anymore. The buffer is a single page, same as the
buffer btrfs uses. I'm not allocating anything based on fm_extent_count.
Userspace can ask for 76 million extents.

If the caller's array has room for more extents than fit into the page
and the filesystem stopped because the page was full we call ->fiemap()
again for the range behind the last extent. That is what userspace has
to do anyway when its array is too small. filefrag, xfs_io and e4defrag
all do it and btrfs and cifs already do it internally. A request that
only counts extents doesn't need a buffer and nothing changes for it.

Unfortunately two filesystems get continuing behind the last extent
wrong today:

* btrfs reports the same extents again if the range starts in the
  middle of a prealloc extent or a hole that has delalloc ranges in it.
  That's already a bug without this series. filefrag gets duplicates
  and never gets past that extent. And btrfs does the same to itself
  when it restarts after it flushed its own buffer. With 100 delalloc
  ranges in a prealloc extent a single fiemap call returns 100000
  extents of which 99872 are duplicates and a request that only counts
  extents spins in the kernel until writeback got rid of the delalloc
  ranges.

* EXT4_IOC_GET_ES_CACHE reports nothing if it starts in a gap of the
  extent status cache.

What changes for userspace:

* A caller with a large array could rely on most filesystems mapping
  all extents without dropping i_rwsem. Now it's dropped after each
  page of extents, i.e., after 73 extents with 4k pages. So the file can
  change in between just like it can between two calls. I don't think
  that's a problem. It was never a snapshot as neither writeback nor
  mmap writes care about i_rwsem and all the tools I looked at have to
  continue across calls anyway.

* If the extent array is bad we only notice after a page of extents has
  been mapped. It's still -EFAULT.

* btrfs reports a prealloc extent from the start of the range if the
  range starts in the middle of it. That's what ext4 and xfs do for all
  extents.

I've compared the fiemap output of v7.4-rc1 and this series for files
and directories on ext4, ext2, xfs, btrfs, f2fs, nilfs2, gfs2, ocfs2,
ntfs3 and overlayfs from the same images. It's identical apart from the
things above. The fstests fiemap group gives the same results on ext4,
xfs, btrfs and f2fs. And there's a selftest.

Mapping a file with 100000 extents is about 6% faster on ext4 and about
12% faster on xfs because we do one copy_to_user() per page of extents
instead of one per extent. btrfs is unchanged.

The workarounds in btrfs, ocfs2 and gfs2 are removed in this series.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
Christian Brauner (9):
      btrfs: don't report ranges in front of the fiemap range
      ext4: continue EXT4_IOC_GET_ES_CACHE behind a gap in the cache
      fs: add vfs_fiemap()
      ext4: use vfs_fiemap() for EXT4_IOC_GET_ES_CACHE
      fs: copy fiemap extents to userspace after ->fiemap() returned
      gfs2: don't handle page faults in gfs2_fiemap()
      ocfs2: don't drop ip_alloc_sem in ocfs2_fiemap()
      btrfs: remove the fiemap extent buffer
      selftests/filesystems: add fiemap tests

 Documentation/filesystems/fiemap.rst              |  17 +-
 fs/btrfs/fiemap.c                                 | 165 ++----------
 fs/ext4/extents.c                                 |  16 +-
 fs/ext4/ioctl.c                                   |  29 +--
 fs/gfs2/inode.c                                   |  16 --
 fs/ioctl.c                                        | 163 +++++++++---
 fs/ocfs2/extent_map.c                             |   6 -
 include/linux/fiemap.h                            |   8 +-
 tools/testing/selftests/filesystems/.gitignore    |   1 +
 tools/testing/selftests/filesystems/Makefile      |   2 +-
 tools/testing/selftests/filesystems/fiemap_test.c | 297 ++++++++++++++++++++++
 11 files changed, 489 insertions(+), 231 deletions(-)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261214-work-fiemap-kbuf-9bc1be299b5f

