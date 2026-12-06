Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581831;
	b=0Xv6FjpebUiBUuTX2SOr2mRefCwVFPBxRaC3DmrSC8YMLoNajn+RPK5rs4qFjv+lSKu6
	 4FFP0A67cp+4CYxo/yU3FtrBo6i20M3qsQ1tKlGo2znotH/MndIkacZaynoCkEHZEMhzp
	 5EbqxNPjkQVO92pLo/jdeyenzwYb0MmZ5uUT9/4OSLooKmDeXVPX0Ipqy+R/MtjcVnfG9
	 ov94wOFuCKPTHw5InK11obhNMhtOorrH38Q9eh9E2YZ37RLSmmgb6xnmqXpV8W7EoaC1N
	 PC4fExsYvNh2tI+iTeeLkzcaLRyklSdEZN9p0gS3r629bga8BCUeAdOPzqPjErhXX8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wucTQt1/MZSR34zr3Rj/2BTD5D2t9Oyg30AD2DxJAes=;
	b=xB57UTQ1B6yOBb+7+VnjfRJiRL4WQiE26EE/UDK3EtnwrHR7NFJTpZz0U2ZlanY6S+By
	 oBBHPneSJJYBs/nbPm8eHkRfeXnU4mxUaRRnDyCSRcoa5AhOJZ9R+9pVbsHsgeR1oqwKy
	 WCw03JvahmzOOoJAd8wqPXtxJUJyrXh6gQtusrB3XWLQscB0CIvOwNNRB/U90GE3/e4Hv
	 19+Ah1ZeXWd2RZRHkdfC4b2AkONISqT1R6S/XYc6STgZdTf8eHVBz6yvq1f18eBBtoss5
	 hN+16AYtakvqnkeTZbZbI+ax60sSTIowaq5BIiwI5t+gqxdf0wCSyAU3mi5HPMM1Obw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=dDHn+T1E;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 883DB606A322
	for <linux-ext4@vger.kernel.org>; Sun,  6 Dec 2026 18:30:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 883DB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=dDHn+T1E
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-387486ad5abso4332731eec.0
        for <linux-ext4@vger.kernel.org>; Sun, 06 Dec 2026 10:30:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796581829; x=1797186629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wucTQt1/MZSR34zr3Rj/2BTD5D2t9Oyg30AD2DxJAes=;
        b=dDHn+T1EV+wEJDrMHpmZF82AynWBi78GUXHeHfasBk1ZWtJf4YyiwDQ5tS/ppa+OuB
         53hESrgvhbh7pshnhS4hzSJkt/nQlU4mGHR4zY52RQiO4kJZGHgTT4tfoyWoacP49K28
         NCa+x78U6dhZt/IINXkqZsTqTqnKketTbXyMw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796581829; x=1797186629;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wucTQt1/MZSR34zr3Rj/2BTD5D2t9Oyg30AD2DxJAes=;
        b=Sv6iwMx5cWdQSz/H7WJx81xYZq4RQR2RKicBGySuxOYPVcQdosc8sxZnCLYjfHfiJG
         BK+lCTaowJsJtcjj4MqtqwWqOtTMnJ3KtPIkCrruXrnvzg5HZlXbSccA4rh3nj7cA4Jz
         Sho/VpCEV797XmH8EnFzHkSDHwLGilicVw2wuJ7NYYm0PMfAx+qY/AJDkgCDIiq4i5aj
         ftHTmgtw9gavjW8J+icNjBbKZV4GYbsT0Ycn9cgcvswRs0tIzKmZW8KJPPW5mAZlPQUy
         Cc78biNuSLhMxQIATrgFR7BcLEEe1u4l/ISSwXX9XN/5TDjCp14USNOwRLavaLDrZ87w
         3P4w==
X-Forwarded-Encrypted: i=1; AL+hErH7ZCD76E+pC1ctSlFIySP+rJDhJaerMOD1UEu8ADFxZvu0PZoaPFwFx1UEV09bki2kXp9JzWehJXE6@vger.kernel.org
X-Gm-Message-State: AB4q+uG1DzWSYwlS9FImAk+80myRiRMG3vvjOs1XEBzvbHC/RVp6BCZa
	eX/DoOvySmhsBDtinqZYzpho3dI/VMqMDK4dsjkq6miegRLTB8R1r5ETPQYdoUFRZD4=
X-Gm-Gg: AZFdTZfmzGYWEmZA64alSDtdDVNWQnW+KEGf//IFtkzCNol7ebkmPmL3BNSNoXcqgRw
	9ybSlAavKDS94Gbmssd/jckYtNs+jkcEsGI96/cu65pcBq/eNy/NKqqte9Wo6p18CnV5lMaqxMN
	Kt/z5asSG4ZJRKUcHiP3W4p+8rQREV2XNLVOtuuEK/0A/kChlSpeJ/fIC/qAAvbt605uOALLLwq
	Z/j10J/h0pfWVPr0sshNmorlzsd6zwuPwMbRbEJW4sSQId0Po/zKNlScecNnIkO0V4+417alnKU
	SCHjrYiXgOGuR+BpmpIWVePMx+C/+UwPezZIUx4bBVkRsiCwW/NI0wzUOG9aAX+g+tmIvd1KgrW
	LZwPVO/E2etfIDGD4s54J3AlRt2fURVtnjQu3aCHvuGZpa+DJPbLQ8zXs3W5wK04XVS6P7Fs/Nu
	ivqdLUS+o1Xyj2kxJmhd91NTD/sSxECfFM5dXqogtD3lUR7kP9zKK1F7rK5ZPxNNTmQ/QgDnMnT
	4H+2Jpa7+TmQzQOrgmwe4Rcloa81Tkiz2nroJoIGkoqEPf+9wbGDPZX+ZwHZT1m4Qw85vsIjute
	l9e+/M9HeNs1niFlMj5PP8qTpUVy9D8KHBZ0QQNarKb7uHCyUSQeRoxLo0fThZgY3FREWdkSXSE
	kntqhlb9dK/xJo8EsnF0zW1PTqFoxij0fCWjabesTGkboChujyOFTDxP3A1Yct2Ba
X-Received: by 2002:a05:7301:c88:b0:387:3f07:4869 with SMTP id 5a478bee46e88-3875221b1fdmr7780969eec.37.1796581829036;
        Sun, 06 Dec 2026 10:30:29 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm36746231eec.19.2026.12.06.10.30.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:30:28 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: "Theodore Ts'o" <tytso@mit.edu>,
	linux-ext4@vger.kernel.org
Cc: Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [BUG] ext4: setxattr compares an xattr block re-read from disk without checking it, up to 64 KiB past the block
Date: Mon,  7 Dec 2026 00:00:22 +0530
Message-Id: <ext4-xattr-cache-cmp.20261206@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

When setxattr builds a new xattr block, ext4_xattr_block_set() asks
the mbcache for an identical block to share.  The lookup reads each
candidate and compares it with no check of what it read:

  fs/ext4/xattr.c:3189 (ext4_xattr_block_cache_find)
	while (ce) {
		struct buffer_head *bh;

		bh = ext4_sb_bread(inode->i_sb, ce->e_value, REQ_PRIO);
		if (IS_ERR(bh)) {
			...
		} else if (ext4_xattr_cmp(header, BHDR(bh)) == 0) {

and ext4_xattr_cmp() compares each value at the candidate's own offset:

  fs/ext4/xattr.c:3152 (ext4_xattr_cmp)
		if (!entry1->e_value_inum &&
		    memcmp((char *)header1 + le16_to_cpu(entry1->e_value_offs),
			   (char *)header2 + le16_to_cpu(entry2->e_value_offs),
			   le32_to_cpu(entry1->e_value_size)))

e_value_size was compared equal to the new block's just before; the
candidate's e_value_offs is not looked at.  A block is entered in the
mbcache only after ext4_xattr_check_block() has checked it (getxattr
:620, listxattr :791, and setxattr's ext4_xattr_block_find() :1914
before the in-place insert at :2166) or when ext4 has just written it
(:2222), and that check bounds every value by the block.  But the
mbcache entry outlives the buffer.  Once the clean buffer has been
reclaimed, ext4_sb_bread() reads the block from disk again, without the
verified bit, and nothing checks it before the memcmp().  If the block
on disk is not the one that was checked, e_value_offs can be anything
up to 65535.

A CRAFTED IMAGE IS ENOUGH: nothing has to write the device or the
image file while it is mounted.  If a regular file's extent points at
another file's xattr block (a cross-linked block; nothing looks for
those at mount), writing that file through the mounted filesystem
changes the xattr block on disk behind its cached, checked buffer.
Our reproducer makes the image with mkfs.ext4 (1 KiB blocks, 128-byte
inodes), one mount that gives f1 the xattr user.v (64 x 'A', in a
block X) and the file b one block, and one debugfs edit while it is
unmounted - b's only extent pointed at X.  It then mounts it and, only
through the mounted filesystem:

  1. listxattr(f1): X is read, checked and entered in the mbcache
  2. reads b (X's bytes), writes them back with e_value_offs changed,
     fsync(b): the bytes go to X on disk; X's buffer is not touched
  3. X's clean buffer is dropped, the mbcache entry stays: below, by
     writing to memory.reclaim of a cgroup of its own; as root,
     echo 1 > /proc/sys/vm/drop_caches does the same
  4. setxattr(f2, "user.v", 64 x 'A'): the new block has X's hash, so
     the mbcache offers X, which is read from disk and compared

  (all four steps as uid 65534, no groups, no capabilities, in a cgroup
  delegated to it the way systemd delegates one to every logged-in
  user; nothing ran as root after the mount)

  BUG: KASAN: use-after-free in memcmp (lib/string.c:665)
  Read of size 8 at addr ffff8880230d13c0 by task poc/9572
  CPU: 0 UID: 65534 PID: 9572 Comm: poc ... 7.4.0-rc4-01180-gd70570cf8003 #1
   memcmp (lib/string.c:665)
   ext4_xattr_cmp (fs/ext4/xattr.c:3153) [inline]
   ext4_xattr_block_cache_find (fs/ext4/xattr.c:3199) [inline]
   ext4_xattr_block_set (fs/ext4/xattr.c:2074)
   ext4_xattr_set_handle (fs/ext4/xattr.c:2518)
   ext4_xattr_set (fs/ext4/xattr.c:2622)
   ext4_xattr_user_set (fs/ext4/xattr_user.c:41)
   ...
   __x64_sys_setxattr (fs/xattr.c:764)
  The buggy address belongs to the physical page:
  page_type: f0(buddy)
  page_owner tracks the page as freed

Our fuzzer got there the other way, by writing e_value_offs into the
loop device's backing file while the filesystem was mounted, then
drop_caches and the same setxattr; on 7.4-rc5:

  BUG: KASAN: use-after-free in memcmp lib/string.c:665
  Read of size 8 at addr ffff88804fde9959 by task syz-executor/9683
   memcmp+0x51/0xd0 lib/string.c:665
   bcmp+0x36/0x60 lib/string.c:697
   memcmp include/linux/fortify-string.h:675 [inline]
   ext4_xattr_cmp+0x224/0x360 fs/ext4/xattr.c:3153
   ext4_xattr_block_cache_find+0x119/0x210 fs/ext4/xattr.c:3199
   ext4_xattr_block_set+0x599/0x12b0 fs/ext4/xattr.c:2074
   ext4_xattr_set_handle+0x8a2/0xcb0 fs/ext4/xattr.c:2518
  The buggy address belongs to the physical page:
  page_type: f0(buddy)

What the compare reads, and what it does with it:

  - memcmp() reads e_value_size bytes - the new value's size, which
    the candidate's entry must have too; at most about a block - from
    the candidate's buffer plus e_value_offs: anywhere from the block
    itself to 64 KiB past its start.  The buffer is in a page of the
    block device's page cache, so what lies there is whatever pages
    the allocator put after it.  KASAN reports it when that memory is
    poisoned (in our runs: free pages, freed slab objects and a slab
    redzone), and otherwise the compare runs on whatever is there.

  - Nothing that is read is copied anywhere.  What comes out is the
    result: when the bytes differ from the new value (every
    out-of-bounds compare we ran), f2 gets a block of its own; when
    they match, f2 shares the block nothing has checked.  We made one
    match on purpose, leaving e_value_offs alone and setting h_blocks
    to 2, which ext4_xattr_cmp() ignores and the block check rejects:
    setxattr(f2) succeeded and shared X, and f2's own getxattr() then
    failed with EUCLEAN ("corrupted xattr block 660: invalid header"),
    as root and as uid 65534.  Whether f2 shares the block is visible
    to the user (FS_IOC_FIEMAP with FIEMAP_FLAG_XATTR), so each
    attempt tells whether memory at that offset equals the value; we
    have not tried to use that.

  - Without KASAN, by the source: the range is in the kernel's direct
    map, so the read faults only where that has no mapping - past the
    end of a RAM range, a page memfd_secret() has taken out of the
    direct map, a free page under debug_pagealloc.  We did not run a
    kernel without KASAN.

Impact - who can trigger it:

  - The image has to be mounted.  ext4 is not FS_USERNS_MOUNT, so
    that needs CAP_SYS_ADMIN in the initial user namespace: root, or a
    service that mounts on a user's behalf.  We have not tested whether
    desktop auto-mounting of removable media mounts such an image.

  - The image needs one cross-linked block and nothing else; it
    reproduced with the fuzzer's features (no journal, no
    metadata_csum) and with mkfs.ext4's defaults (journal,
    metadata_csum: the re-read is not checksummed either).

  - After the mount, every step can be done as uid 65534 with no
    groups and no capabilities: listxattr(f1), writing b (mode 0666 in
    the image), dropping X's buffer, setxattr() on its own file in a
    1777 directory.  KASAN's report then has "UID: 65534" (above).

  - Dropping the buffer without root takes a delegated cgroup, which
    systemd gives every logged-in user's session (user@UID.service,
    Delegate=).  X's page is charged to the cgroup of the task that
    read it, and the user can write memory.reclaim of a cgroup it
    creates under its own.  We set that up as systemd does (the memory
    controller available; the directory, cgroup.procs, cgroup.threads
    and cgroup.subtree_control chowned to uid 65534; the process
    started inside it).  From there on nothing ran as root: KASAN
    reported in 2 of 2 boots, and the equal case above shared the
    unchecked block in 4 of 4 attempts.
    Without such a cgroup we did not get it dropped: plain memory
    pressure from uid 65534 left the checked buffer in memory in 14 of
    14 attempts in 2 boots of our 2 GiB VM, the harder boot touching
    anonymous memory until MemAvailable was under 64 MiB (Cached fell
    from 173 to 75 MiB, no OOM kill).  drop_caches (root) dropped it
    every time.

  - The fuzzer's way needs write access to the image file while it is
    mounted: root, or the file's owner.  Measured with the image file
    owned by uid 65534 and mounted by root: uid 65534 opened it O_RDWR
    while it was mounted, rewrote X, and KASAN reported with "UID:
    65534".  CONFIG_BLK_DEV_WRITE_MOUNTED does not cover this: in the
    same boot, with it not set, opening the mounted /dev/loop0 for
    writing failed with EBUSY even for root, while the backing file
    opened; the loop driver does not deny writes to its backing file.

Seen on 7.4.0-rc5 (the fuzzer's reports) and REPRODUCED ON UPSTREAM:
on ksmbd-for-next (d70570cf8003, 2026-12-04), our upstream base, whose
fs/ext4 is identical to mainline master (9437ee8b6cf6) and to the ext4
tree's dev branch (aceadbccd428, merged in 9437ee8b6cf6), with KASAN.
fs/ext4/xattr.c is also unchanged in mainline c3500c5ef648
(2026-12-04).  Same config and image recipe before and after, the
patch the only change, a fresh image for every program:

  without the patch (default KASAN, one report per boot; each program
  first in its boot):
    the crafted image, as root          KASAN in 2 of 2 boots (attempt 1)
      with mkfs.ext4's defaults         1 of 1 (attempt 1)
      as uid 65534 after the mount      1 of 2 (attempt 1; nothing in 30
                                        attempts in the other boot)
      as uid 65534, no root after the
        mount (delegated cgroup)        2 of 2 (attempts 1 and 3)
    the image file rewritten while
      mounted by its owner, uid 65534   1 of 1 (attempt 2)
    the fuzzer's programs, unchanged    run 2139 (40 rounds): 1 of 1;
                                        run 2138 (one compare): 0 of 1
    KASAN named a free page ("use-after-free") in 7 of the 8 boots and
    a slab redzone ("slab-out-of-bounds") in 1.  An attempt rewrites X
    with e_value_offs in the next of the 15 pages after X's page;
    whether that memory is poisoned varies from boot to boot.
    The equal case (h_blocks 2, e_value_offs left alone, run before
    the counted program in the cgroup boots; it reads only inside the
    block): f2 shared X and its getxattr() failed with EUCLEAN in 9 of
    9 boots in which the buffer was dropped.
  with the patch (2 boots, one with kasan_multi_shot): no KASAN report.
    The crafted image as root and as uid 65534 and the rewritten image
    file as root and as uid 65534 (30 attempts each, 240 in all) and
    both of the fuzzer's programs: setxattr() fails with EUCLEAN and
      EXT4-fs error (device loop0): ext4_xattr_block_cache_find:3207:
      inode #2050: comm poc: corrupted xattr block 660: e_value out of
      bounds
    ("invalid header" in the equal case; with metadata_csum the
    rewritten block's checksum is stale: EBADMSG, "invalid checksum").
  control, X written back unchanged: f2 shares X and reads the value
    back, on both kernels (16 of 16 setxattr()s each).

A patch follows in reply to this mail.  It checks the candidate with
ext4_xattr_check_block() before ext4_xattr_cmp() reads it, as every
other reader of an xattr block does, and fails the setxattr with that
error, as the read error just above it already does (dc1c4663bc49).  A
buffer still marked verified gets only the magic and h_blocks test,
so a block that stayed in memory costs what it did before.  (Since
513f86d73855 that test is applied even to a verified buffer because a
block can also be some other metadata; this is the same kind of
cross-linked block.)

This was found by AI-driven fuzzing built on top of syzkaller; its
analysis was then checked by hand against the code, and every access
above was reproduced.  The reproducer is one program that makes the
image with mkfs.ext4 and debugfs, and we are happy to send it on
request.

Kapil Vaswani
Piyus Kedia
