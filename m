Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590645;
	b=f9j6LJpYfsdEbwsNngE+++AD0VTZGwQ6G6h7IFOC4XvIvOtTPsc6tXR+8V65kl0TCSCt
	 6bMTpbtj7NdE5qAe1ZfXOkkr8Nu++mEUqDy2JMzWgcxdbBTGf3n2GLDiQ5bhHynhqLABP
	 Lczvhnbvp/w+Gg5YvC0PE92Dhlp5HOF8JGRBfZHbPIgi0jOHXbzNXHNrAfe7B8g4+wzMz
	 UCmuRyGOScdl0kU+xLPCOKpL9w1U9JRFCi+NZQqGAFVb5k80YiUjObSDvkMw37wZb8+Xt
	 F/2Mf8e+MKmAWbJjyWPIC/JdVXl6aS/kDaMHrvIkK6KAySHU/dQxPevZEDQDLLThIAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XIcy80s8jExCwnT6Z//AZZ5CNS4g67Hus1nZJxReKEY=;
	b=rDZ45fM9o0+/KvUWHs0VWuPgNSFFEDtMoHuaOVQ94ZR3f/c/wKrpViDwkfSeNr436iht
	 CCeLmP8t5nqo6LYrlZ8RIuYBxBjtGjsDg1tBgh3s0Rl0jW4efXzQavQQli+8rnLCL6UDo
	 bFzH6cYqz9nSi7lwrXPMqb5O8CNkzExxE7vjtudAepxnOEDV//6RuHqJ0QWimCNUcivpS
	 uhy9Md0nAkl0vbSaBxzLOJ8yIFxro3DwNFMao6g5GWYBI4lrSNHn7ID0FTdaVSECdsNSI
	 GdKR64Fj68zt4h2J1N+kxDOv6bPPYG9lyQRL8PNUq+/2jrD+C8gVc0iRG11ldgp3tBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=peY532mw;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CB60606A32F
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 10:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CB60606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=peY532mw
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-36a6ce64b95so378359eec.1
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 02:44:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590644; x=1798195444; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XIcy80s8jExCwnT6Z//AZZ5CNS4g67Hus1nZJxReKEY=;
        b=peY532mwmVLAeW1AVGhZOTRJ6gcH36uwW6kcvAEFbDHErEzFWOTmR1VegBGd7Ziwmu
         sbrJzhBvlSHECz5J4KyPWVDndvkRdN0JsFmxy9lMrOUksUZjAfggnkMY6P8zCAEgAjYJ
         MH/eqChVtibj2H+sKAPEQZJw8PwuW2lnD+hQAfuJkGCONk0LwOqcAoIqIt45ZgZYx0r4
         CcDzFn+Tdop3CNiv4dWT636SVvCCQZI7VkDvaYtsUfO2RXRP8ibx9X4yr0dJ1BCIQfBh
         jTtvV8whFXHLfX1eK6Wjvco0jOcRI+taRaAPwjmbzmRNlqKmH+1Iwvxwd4pda/ZG6q/5
         mMhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590644; x=1798195444;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XIcy80s8jExCwnT6Z//AZZ5CNS4g67Hus1nZJxReKEY=;
        b=dSED5lnjyCPG7jpdLN3KOApCLxHSNBPTuVelSjEnN/WtiUfwuLYqmEFb0JThxyc7vS
         vrzlYIkq7E91mbrsoyfUYgpuRY2NwwR/Zcx9i4ef9RJZ713VXv1jRMELE+2tdj2/icmS
         OCcYjQOqC0lI3b0ZoRI2TWqKfwVzZRg5q4ZYyrf91bJe3EPwMUJdb1lOzHmyfJMjQ99e
         38NatFCosO7C5gHt1h32n26Mkqr1SsyBEMGa1KlhXq/jH+plz1kLHPjc9YMUyj0I+ClA
         PkXwM4n+R0SsAyPh5FBhzLGf3sQC5fzpkyaoAzHoOIiaMy8yNLefmRir6x0AbSFReW8G
         n0lw==
X-Forwarded-Encrypted: i=1; AL+hErHtuX+KtERdLDn88igs1t4Qb1pOh8njr8phX97+Gt2PzVoGbv/wvnDJDqJVaszkMtlIPpjI8a8DrUUu@vger.kernel.org
X-Gm-Message-State: AB4q+uHJJtV3A3pTzF4PRDgzY73tKcMPIG2EqYh0XeaYXZwCAAaYqkau
	4TJNTu6nG2QsWeUTyWmvDy+7Y7b10XkKA0egVmNYm+v6ejy4wqtk55Y6
X-Gm-Gg: AZFdTZcJNF0T4cpuvY2+TNheV2o7FcPOdQpDkIlhq6eu8t+QsohSOVoj7NqVbGIOo6s
	Bewj/ptsS58TfU69GSVsnC7jh42Z4CA97SQX/OHON9KZMDCCvFm63jBKvkcbvBLv3YAAjPUDDkc
	SnNZj86gYbPpjXncaoE/pDdWAQ4mb6rqx3/+991uWzTf0xr7GOUoli3Tzu5CI/FnrpNisXuruWz
	Z0yJrSdEOX7K1Oe4GpxavcUXlG+tFzIYVTWmfRKiEEOmL5TxddPaju+myZ+/HOGPAttUUaPFVom
	sWMhvx8ROiNKQ+JPX7NdT1drXTO5+LS1qQU/fQ9FUJ/61WfbxG0a+4N44HgAGSW929djssLhr49
	MxBVnuWuqAB3kXVxs2ZWtMm5BZ/8B/LSEGh9plLSitQuBVDNFYMXrqF0RYBrah1H4GFSylgPmNO
	Ivo2tJqlh3Nex1VMTu5nEx1vwLFn72OJfQoP7YgytFxxX6DMFIf8HGYNrmvZxXZW96ELQExA38r
	WhsJGbPyDP5ydyejaIEGhdGH1bkqYYTwybsOLYt8jC3eSLLwuBlr5M6Jl2zLf6QiT91Cutp6LPA
	WoV/yDFlzcWvF8TjBV+PDdus3JnvL8DjlxSiVrae4jacvcDAoj0LRItxuL63WFA7KzhRjdpwSzV
	6nNV/z5199ea2xQRBjDYyDw9Kz6HFAUYFhX1Y+YHbCgUiD1i0h+Ln1zjMv74=
X-Received: by 2002:a05:7300:7488:b0:385:1e1c:9ab5 with SMTP id 5a478bee46e88-38a725df985mr6415324eec.20.1797590643756;
        Fri, 18 Dec 2026 02:44:03 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm21884803eec.18.2026.12.18.02.44.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:44:03 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jlayton@kernel.org
Cc: cel@kernel.org,
	alex.aring@gmail.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	neil@brown.name,
	okorniev@redhat.com,
	dai.ngo@oracle.com,
	tom@talpey.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	mjguzik@gmail.com,
	zhaogongyi@bytedance.com,
	hi@tychen.cc,
	linux-fsdevel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v7 00/10] filelock: share nfsd's delegation recall filter
Date: Fri, 18 Dec 2026 10:43:45 +0000
Message-ID: <20261218104355.47010-1-dennylin0707@gmail.com>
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

With F_SETDELEG the owner of a file can make unlink(), rename(),
chmod() and chown() of it hang: remove the delegation when it is
recalled and set it again right away. The new delegation was never
broken, so __break_lease() keeps waiting for it. nfsd already keeps
recently recalled delegations in a bloom filter, but that filter is
private to nfsd.

Move nfsd's filter to fs/locks.c and use it for both nfsd and
F_SETDELEG, with one pair of filters per superblock. When a delegation
being broken is removed, record its key; refuse a new delegation while
its key is in the filter. Refuse changes to an existing delegation once
an unlock is pending. The record and lookup for the local lease path
are serialized by the inode's flc_lock.

Changes in v7:
- nfsd computes its key and takes its reference to the filters the
  first time it tries to grant a delegation on a file, instead of in
  nfsd4_file_hash_insert() for every OPEN (Jeff)
- zero the buffer that the filehandle is encoded into (Jeff)
- describe in this letter how FS_IOC_SETVERSION can fill the filters
  (Jeff)
- Link to v6: https://lore.kernel.org/r/20261216150730.96063-1-dennylin0707@gmail.com

Changes in v6:
- key the filters on a hash of the filehandle that exportfs_encode_fid()
  returns, and of the inode number and i_generation only if it returns
  none, so files in btrfs snapshots no longer share a key (Tianyi, Jeff)
- compute the key only where sleeping is allowed and keep the hash in
  nfs4_file and in a new file_lease field, fl_deleg_hash (Jeff)
- FILE_LOCKING selects EXPORTFS
- keep the filters per superblock, so that filling them on one
  filesystem no longer refuses delegations on the others (Jeff)
- inode_set_generation() also gives the delegations on the inode the new
  key, and carries a blocked key over when the inode has no lock context
- check the filter after leases_enable, so F_SETDELEG still fails with
  -EINVAL when leases are disabled
- say in patch 3 that F_SETDELEG now fails with -EAGAIN for 30 to 60
  seconds after a recall
- delegation_blocked() takes the key along with the inode
- Link to v5: https://lore.kernel.org/r/20261215081231.96219-1-dennylin0707@gmail.com

Changes in v5:
- move nfsd's bloom filter into fs/locks.c and share it with
  F_SETDELEG (Jeff)
- drop the lease manager of its own for F_SETDELEG and check the
  filter in generic_add_lease() for every delegation (Jeff)
- use an inode-based key for both callers and carry a blocked key across
  ext2/ext4 SETVERSION changes
- age the filters by elapsed time
- refuse changes to a delegation pending unlock
- move the refusal trace into the shared lookup so nfsd refusals are
  counted too
- make the shared filters 1024 bits; nfsd's were 256
- no Cc: stable any more, see below
- new subject, was "filelock: don't hand out a delegation that was just
  recalled"
- Link to v4: https://lore.kernel.org/r/20261210234108.29596-1-dennylin0707@gmail.com

Changes in v4:
- note the inode again when a recalled delegation is given up or times
  out, and block for two to four lease break times, as the breaker can
  still be waiting after one to two
- keep the time the filters were last swapped, like nfsd, instead of
  dividing the time by lease-break-time, so that a change of
  lease-break-time only changes how long they are kept
- don't take the lock when the filters are empty, like nfsd
- hash s_dev instead of the super_block pointer
- Link to v3: https://lore.kernel.org/r/20261209122806.87651-1-dennylin0707@gmail.com

Changes in v3:
- block new delegations after a recall in a lease manager of their own
  for F_SETDELEG, like nfsd, instead of in __break_lease() and
  generic_add_lease() (Jeff)
- block for one to two lease break times (Jeff)
- add a tracepoint for refused delegations (Jeff)
- __break_lease(), try_break_deleg(), struct delegated_inode,
  struct file_lock_context and the trace flags are not changed any more
- new subject, was "filelock: don't hand out a delegation that is being
  recalled"
- Link to v2: https://lore.kernel.org/r/20261204024948.26010-1-dennylin0707@gmail.com

Changes in v2:
- don't lift the block early, set it only once a breaker waits again
- break the leases that are set while __break_lease() is waiting
- Link to v1: https://lore.kernel.org/r/20261116061502.44674-1-dennylin0707@gmail.com

nfsd's key changes from a hash of its knfsd_fh to a hash of the
filehandle that exportfs_encode_fid() returns for the inode. That one
depends neither on the export nor on the parent directory, so nfsd and
F_SETDELEG get the same key for an inode, and the knfsd filehandles of
one inode share it. Like the knfsd_fh, it tells files in btrfs snapshots
apart. Encoding may sleep, so nfsd computes the key the first time it
tries to grant a delegation on a file, and generic_add_lease() before
taking flc_lock.

The key is only as precise as the filesystem's filehandle. Filesystems
without export operations, such as cifs and exfat, and handles larger
than MAX_HANDLE_SZ get the inode number and i_generation, as in v5. A
filesystem that fails to encode a handle only some of the time, as
overlayfs can when an allocation fails, gives that inode two keys, and
a request under the other key is not refused, as before this series.

The owner can change i_generation with FS_IOC_SETVERSION on ext2, or
on ext4 without metadata_csum, and the filehandle contains it. The
SETVERSION paths go through inode_set_generation(), which gives the
delegations on the inode the new key and records the new key if the old
one is blocked. A real generation change starts the 30 to 60 seconds
again; setting the same value does not. Each change to a new value while
the key is blocked adds one more entry, so the owner of a file can also
fill the filters of its filesystem with repeated FS_IOC_SETVERSION calls
on that one file, more cheaply than with recalls. As with recalls, this
stays within the filters of that filesystem. A limit on how often the
key is carried over would let the owner get past the filter again by
changing the generation once more than the limit allows, so the series
does not add one.

A recall that nfsd starts on its own, without a VFS break, records the
key kept in nfs4_file, which is still the one from before a generation
change, so a request under the new generation can miss it. The previous
knfsd_fh key contained i_generation as well and had the same boundary.
When a delegation is removed after a VFS break, lease_modify() records
the key kept in its file_lease, which follows the generation.

Patch 9 enlarges each filter from 256 to 1024 bits to reduce false
positives with both callers adding entries. Patch 10 gives each
superblock its own filters; they are allocated the first time a
delegation is requested on the superblock or nfsd first tries to grant
one on a file there, and nfsd holds a reference to them for its recall
callback. The filters remain approximate, and the users of one
filesystem can still fill its filters with repeated recalls.

Nothing is marked for stable: the fix needs patch 1, which is larger
than the stable rules allow. A backport would need patches 1 to 4 and
6 to 8.

The delegation tests in xfstests (src/locktest.c, generic/786 and
generic/787) set a delegation again on the same inode right after a
recall and fail with this. I will send a change for locktest that gives
each of those tests a new file and retries F_SETDELEG for a while when
it gets EAGAIN, since an unrelated inode can now hit the filter too.

The series is based on nfsd-testing, because "NFSD: Report
WND4_CONTENTION for a recently recalled file" changes the line that
patches 1 and 5 touch in __alloc_init_deleg(). On mainline, only that
line of context differs.

Hungyu Lin (10):
  filelock: move nfsd's delegation bloom filters into file locking
  filelock: age delegation bloom filters by elapsed time
  filelock: block new delegations after a recalled one is removed
  filelock: reject changes to delegations pending unlock
  filelock: trace delegation grants blocked by the bloom filter
  filelock: add inode_set_generation() helper
  ext2: use inode_set_generation() for EXT2_IOC_SETVERSION
  ext4: use inode_set_generation() for EXT4_IOC_SETVERSION
  filelock: enlarge the shared delegation bloom filters
  filelock: keep the delegation bloom filters per superblock

 fs/Kconfig                      |   1 +
 fs/ext2/ioctl.c                 |   3 +-
 fs/ext4/ioctl.c                 |   3 +-
 fs/locks.c                      | 267 ++++++++++++++++++++++++++++++++
 fs/nfsd/nfs4state.c             | 100 ++++--------
 fs/nfsd/state.h                 |   3 +
 fs/super.c                      |   2 +
 include/linux/filelock.h        |  41 +++++
 include/linux/fs/super_types.h  |   4 +
 include/trace/events/filelock.h |  20 +++
 10 files changed, 370 insertions(+), 74 deletions(-)


base-commit: b333863075709f5f14764c4cbd580a6873f74619
-- 
2.43.0

