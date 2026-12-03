Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323830;
	b=JHuB+Ex/+yaDK9Hpegvyr/nGPPK35JE+dsg2vx2r9NIFhvIUDLm3ZkA9u6dUv7p0Jgli
	 aGS2UbWp4b7ICQlrar9YT2O7bXoTy7vtIMllI6czelE+dI7o0pP8JNd5nprJ0oHhtnQa9
	 vMgWUC9bZ+c+ehfB/G97Ti2HzvfuRRPAMEoSJ9FXnhcO90LZwDRhLIkjnFN2MocJTWo4D
	 if6xpT6/tVmk6sImG9EaZSrh40kDWtWYksUtkqWoZVjM2h/KWyR0J6Kl5hCtK8SQM/AKX
	 5STB7fktBGnOEPo4mK+hSwvYQtdIMBnyIZTAbLre7yVbjFNSXGQxHLwXcxGHiCV/s0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aYdhmgf7QXr9G2i5PmKtVQFk6QwpmyM4Y8+at19AtI0=;
	b=T/MjCSb4Yn7tGu5R6Teb+xEZU9NPklY7UTMI373Q9N8yyN2z9uzCHSbzSLKWE+V8MpO7
	 EaYcKwfs+HR3Bw9A5NfX2orVrBSosAhCOmErXW3djLloqjPXpYcYwVmKXO08QPRmzTaur
	 jdGlxDtqBiXtd26dD56C7MobQnDkHK2NyX1U38RpS9sMkqolu3UVjjX7bHtiM0JiVuPsW
	 /k/5TYRikJk4BJSn/Hzx+zwhosQB27hZnQfGGWTnTjsLK3iAjzXCMgy3ZA+gjR6mNXmr+
	 UidKWCvx2fvonFdgm198LmPeKLvvc3wopTQyBzVTJ/1qdxo7idwOs4RSMl58Z7ASHlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h8QgQg4E;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBAB9606A322
	for <linux-ext4@vger.kernel.org>; Thu,  3 Dec 2026 18:50:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBAB9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h8QgQg4E
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-490d59c3edaso79032f8f.1
        for <linux-ext4@vger.kernel.org>; Thu, 03 Dec 2026 10:50:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796323828; x=1796928628; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aYdhmgf7QXr9G2i5PmKtVQFk6QwpmyM4Y8+at19AtI0=;
        b=h8QgQg4ETx15s9g41w4UUT+366cAIT26sk3qGNpcA3OiR3ZWuOEGsEuusUexv4pYCV
         x/5vMx4CJx4cqzI6yA2qQtBjYFJhpjvcYfRK0phpgYkTgUnCS+HMAZQzDPTVBXoANBKd
         HTB04P3YiDqY3WIoZ2mMw5EmYiFMFMobuXkYcYI/3LzSB+UbcDNDRIOvi0MrLn0Z6SEr
         mtTFiZeIjM7un+9ZaoAzffR04YlUFeICWDsYx5+LeCAqxmfyuMB3pFg2zUuTpVN5DtOi
         kkwDdWy/53ox7ex3S1McltOnxTP19EVijPG44tHbeNjRa+3nYSZNxPJ7yrdLkOmlNARK
         /EXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796323828; x=1796928628;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aYdhmgf7QXr9G2i5PmKtVQFk6QwpmyM4Y8+at19AtI0=;
        b=j2J9FpjLv31ns0meqDVJzsnz66DZ5XBa48rE5QbXfSe1hVjCq6/SYE7huSFdIHsY2E
         4d4dGfgJ4ZGq7zbDPhJfcyKHMIT3bDvQndubVN04Eb1Xozscl1k1wzu/I7nW+UH02aL5
         dRvy/R5CGckt94li5TTzIi/6jsxVoJFc1fPXoiXqtRuyDGZRQjvIN5oTVOLgWNENrWGt
         EDLRqxX/IkLirpv+nPK7TF5wTJFSfib9aVDQd611cxyDZ3N7+UxU+a6wzjLm73J3GdN1
         sD2ChhO/y23p0SdLW6DaG6k1PMiw10p4hEO98kezMFTHSSD74lLTScAmwyCoTClxaugk
         KJSw==
X-Gm-Message-State: APuU4Z/nz6LzbHrZyVPjPfYpkNUVRRGVHwBbc/ZAcXkc/+hH3GuPUWIU
	K70T8fwwevZWOT/KFSwHz9qpJOAQTZF4xoDnXzZ8jfF2VSyP8/xqlSZ7kYUCwqZC
X-Gm-Gg: AZFdTZeDb5newI52K5F7VEq/1Cw6iaZj/CTkiVqC/83hXMDkwi5p27G0D3qS1zV5qCI
	dx0ozDPYWKCSXSK7oLu3GvEZWtqOF7qYB79X9pgHYPJYP4z6vKYxoLg0OaJskQm+19Mue79x8hK
	jjyS7UAQjadDW1EEFnQ1d0EDy0iVlyLAtFp99G5hXwdMWHxrr7HOyp0IlchaK1nMlVbmLmDzGLg
	5t6wHkKPZQIpKxRL9H9yJiPNe8cCMlTM7D66Z2B39CaYJhSkSnYPShyM6oJyw89NR7h8VeNSTEG
	iYQN08MXQu0h4BMsBaMb9gcp7pgrsYoE02NDvESsx+KNr4VxVAXzONVo1U9Nu0FfrVfLZNfXbYo
	YH/W4k0h7I5TYYM6kBUWqp8CRP5yBIH+1Uzo9U9PKeFXaLMKP5e9/XSxnK68GhyLONKzrFM5z2p
	XlPhbHNNYIjNX6l3XNMd+ZvQxKY7jDRxn3bsQC6G2kT+iStSUsDXSRne6gRrbL9idXEoER6elpj
	O2RDBmaHVXVO+5kQ1j5+L/V6Nu50cGPkPppaIL0bFSkJS4LUe9B+ZKd0U2GsUK1L+zQ+chlHyL6
	jJJTtqCtDW2BESJPQlG4UwCU1ZICJ+ppHEdzLXRMyvVJDvLSgbJs+98vmGttgncmSJcABikDg51
	/4fuo
X-Received: by 2002:a05:6000:288a:b0:491:eb12:e151 with SMTP id ffacd0b85a97d-4cf44614e6emr6267026f8f.4.1796323828044;
        Thu, 03 Dec 2026 10:50:28 -0800 (PST)
Received: from Cluster2.powerhub ([2a0a:ef40:979:8501:225:90ff:fefc:9ffe])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm753124f8f.41.2026.12.03.10.50.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:50:27 -0800 (PST)
From: Artem Blagodarenko <artem.blagodarenko@gmail.com>
X-Google-Original-From: Artem Blagodarenko <ablagodarenko@thelustrecollective.com>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	jack@suse.cz,
	adilger.kernel@dilger.ca,
	ablagodarenko@thelustrecollective.com
Subject: [PATCH v15 00/13] Data in direntry (dirdata) feature, with KUnit tests
Date: Thu,  3 Dec 2026 18:49:22 +0000
Message-ID: <20261203184938.422849-1-ablagodarenko@thelustrecollective.com>
X-Mailer: git-send-email 2.52.0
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

The dirdata feature adds a small, self-describing area after the name in
struct ext4_dir_entry_2.  The unused high 4 bits of file_type say which
records follow the NUL after the name; each record starts with a 1-byte
length, so a reader can skip records it does not know.

It is for per-name data that has to come back from readdir without
reading the child inode, and has to stay with the name across rename.
An xattr on the child can do neither without an inode lookup per entry,
which is what very large directories cannot afford.

The on-disk format is not new.  INCOMPAT_DIRDATA was reserved in ext4 in
2010 (f710b4b96ba2), e2fsprogs knows the feature name, and Lustre servers
have written this format for over 15 years through ldiskfs, a patched
ext4.  The series lets upstream ext4 and e2fsck read and write it.

ext4 already keeps one such item after the name: the casefold+fscrypt
hash.  This series gives it a proper record (CFHASH) so it can sit next
to others.  The first new record is LUFID, a 128-bit file identifier
that must survive rename and be visible to readdir.

Lustre is not meant to stay out of tree: the upstreaming project is
under way [1][2], with the client and server expected to be posted for
review around 2027Q1 [3].  The first server submission only has the
in-memory backend; an ext4 backend needs ext4 changes, which are being
prepared separately so they can be reviewed on their own.  dirdata is
one of them, and one of the reasons the Lustre server needs ldiskfs
today.

Patches 01-04 are fixes and cleanups that do not depend on the feature
and can be taken on their own; 02 fixes a bug in current upstream for
casefolded+encrypted directories.  Patches 05-12 are the feature, and
13 adds KUnit tests for it.

The KUnit tests are new in this version.  They reuse the fixture of the
namei.c tests now in ext4 dev, so the dirdata on-disk format is checked
without a disk image: record parsing and corruption checks, htree roots
with dirdata on '.' and '..', make_indexed_dir() and leaf splits with a
LUFID on every entry, rename and RENAME_EXCHANGE, EXT4_IOC_SET_LUFID,
the casefold+fscrypt hash and the index node limits from patch 02.
They run under UML with

  ./tools/testing/kunit/kunit.py run --kunitconfig=fs/ext4

e2fsprogs support is in
  [PATCH v4 00/13] e2fsprogs: Add support for dirdata feature
and fstests coverage in
  [RFC PATCH v6 0/8] ext4: tests for the dirdata feature
Both are unchanged since they were posted with v14.

[1] https://lwn.net/Articles/1025268/
[2] https://wiki.lustre.org/Lustre_Upstreaming_to_Linux_Kernel
[3] "[RFC] Lustre Upstreaming Project Update", linux-fsdevel, 2026-02-23

Changes in v15 (no human review of v14 yet; this addresses the Sashiko
review of v14):

- New patch 13: KUnit tests for dirdata (9 tests), as a second suite,
  ext4_dirdata_test, in namei-test.c next to ext4_namei_test.

- Rebased onto ext4.git dev (aceadbccd428), which moved the htree
  structures and helpers from namei.c into namei.h (b82144c319f9) and
  added KUnit tests for namei.c and dir.c.  The series now changes
  namei.h, and the tests follow the changed signatures of
  ext4_check_dx_root(), dx_release(), dx_root_limit() and
  ext4_find_dest_de().  struct dx_root stays in namei.h as the layout of
  a root without dirdata, and struct dx_root_info is now a top-level
  struct.

- Patches 01 and 04: the count and limit in the "dir seems corrupt"
  messages are added in 01, where the messages are introduced, instead
  of in 04, which is about ext4_dir_entry_is_tail() (Sashiko).  The two
  messages now have the same spacing.

- Patch 06: ext4_check_dx_root() checks '.' as well as '..', and bounds
  the entry after '..' by the checksum tail, so the length of the
  entries make_indexed_dir() moves out cannot underflow (Sashiko on
  08/09).

- Patch 07 (was "ext4: add ext4_dir_entry_len()"): dx_root_limit()
  takes the offset of the dx_entry array, which both callers already
  have, instead of looking the root up again.  New title and message,
  which now also mention the get_dtype() change (Sashiko).

- Patch 08: when do_split() hands over a half with no room for the new
  entry, that half is still dirtied before the error is returned
  (Sashiko).

- Patch 09:
  * a dirdata record that does not fit in its entry is reported as
    corruption by __ext4_check_dir_entry() and dx_get_dx_info(),
    instead of reading as "no dirdata"; the length of an entry then
    never depends on its current rec_len (Sashiko on 06-09);
  * ext4_inlinedir_to_tree() lets ext4_check_dir_entry() report a bad
    entry instead of skipping it silently (Sashiko);
  * the dirdata copy into struct fname in ext4_htree_store_dirent() is
    gone; nothing read it (Sashiko).
  * ext4_insert_dentry() and ext4_init_new_dir() are now inline
    wrappers, so the test exports name ext4_insert_dentry_data() and
    ext4_init_new_dir_data() instead; with CONFIG_EXT4_KUNIT_TESTS=m
    modpost failed on the rebased v14.

- Patch 10: a RENAME_WHITEOUT rename that fails before the old entry is
  replaced no longer rewrites that entry, which dropped its LUFID
  (Sashiko).

- Patch 11: the five readers of the casefold+fscrypt hash go through
  one helper, ext4_dirent_hash_get().  It reads the CFHASH record when
  there is one, and the fixed place after the name only when the entry
  is long enough and carries no other record there.  Previously '.'
  (12 bytes) and corrupted entries were read 8 bytes past their end
  (Sashiko).

- Patch 12 (Sashiko):
  * a failed re-add puts the old entry back into the block it was
    deleted from, not into whichever block a lookup by name picks;
  * fscrypt_prepare_readdir() is called before checking for the key;
  * check_sticky() is mapped to -EPERM;
  * the inode is checked as ext4_lookup() checks it;
  * the idmap is const, following the VFS.

Tested on ext4.git dev:
- every patch builds with W=1, and links vmlinux and modules with the
  ext4 KUnit tests as a module; the tip also builds with DX_DEBUG;
- KUnit (./tools/testing/kunit/kunit.py run --kunitconfig=fs/ext4):
  571/571 on UML, and the ext4-test module passes on x86_64; each of
  three regressions put back by hand (no corruption check in
  dx_get_dx_info(), no bound on the legacy hash read, the fixed root
  limit) fails its dirdata test;
- in a VM, fstests ext4/024, ext4/064-069 and the casefold and encrypt
  groups pass with and without -O dirdata (34 tests each, 4 not run for
  missing hardware or tools); 1k-block directories with 250-byte names
  and 48-byte LUFIDs split cleanly; RENAME_WHITEOUT keeps the LUFID,
  also when it fails with ENOSPC; a multi-level casefolded+encrypted
  directory (12000 entries, with and without dirdata) passes e2fsck v4
  before and after e2fsck -fD and after more kernel inserts.

v14: https://lore.kernel.org/linux-ext4/20261103134921.610047-1-ablagodarenko@thelustrecollective.com/
v13: https://lore.kernel.org/linux-ext4/20261029122413.230409-1-ablagodarenko@thelustrecollective.com/
v12: https://lore.kernel.org/linux-ext4/20260801181227.5198-1-ablagodarenko@thelustrecollective.com/

Artem Blagodarenko (13):
  ext4: validate count against limit in ext4_dx_csum_verify/_set
  ext4: use the e2fsck limit for htree index nodes
  ext4: replace ext4_dir_entry with ext4_dir_entry_2
  ext4: add ext4_dir_entry_is_tail()
  ext4: add dirdata format definitions and access helpers
  ext4: refactor dx_root to support variable dirent sizes
  ext4: size the htree root from where its dx_entry array starts
  ext4: rename ext4_dir_rec_len() and clarify dirdata usage
  ext4: dirdata feature
  ext4: add dirdata LUFID support for directory entry rename
  ext4: add dirdata set/get helpers
  ext4: Add EXT4_IOC_SET_LUFID ioctl for setting LUFID on directory
    entries
  ext4: add KUnit tests for dirdata

 fs/ext4/dir.c             |   25 +-
 fs/ext4/ext4.h            |  318 ++++++++-
 fs/ext4/fast_commit.c     |    1 +
 fs/ext4/fast_commit.h     |    1 +
 fs/ext4/inline.c          |   47 +-
 fs/ext4/ioctl.c           |   87 +++
 fs/ext4/namei-test.c      |  808 +++++++++++++++++++++-
 fs/ext4/namei.c           | 1326 +++++++++++++++++++++++++++++++------
 fs/ext4/namei.h           |   72 +-
 fs/ext4/sysfs.c           |    2 +
 include/uapi/linux/ext4.h |   14 +
 11 files changed, 2415 insertions(+), 286 deletions(-)


base-commit: aceadbccd428fb8e6593b27a3091d961f80225d1
-- 
2.52.0

