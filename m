Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=18.9.28.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797219901;
	b=0luoi7SCUZdkzw7mhBJS51viZFxoGCcMX7eRL6yvv16KhDyK4Cssk8QqSugNYLLh66zr
	 xyQOMvFs190ktH8W04FmeBOLuNnXwQqmiwIBpRGO1BNpFLxhbTyzGlcSOhY1WMuDnRxzi
	 uc0raSpiVeqDYtcMBfE+QrFV4VEnl4AdVXGnJrUYRmYcIjB0f2lIsY4GasKA1uHQ0Tx9E
	 e/0krB2GloOBmKQ35v/vJwomkLsppsCFxYt0WJIcjVAxdcPwc1bMZ/hxzPK4KkFaze0sl
	 vI6aOCYKj5wlRKvQsWFKYLsFJ7+K93+AtJ3m2/mpKLYR/vNDAuAdLY5P8vXgqoj82uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219901;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=I+D5mr6oLe1ai+K+kkQJhMoxIgCE2Kpoh5DzHPZmVto=;
	b=Rr0Je0ozLBV71fdnJelmh1y5VoP2zD6+q5Zd0lwIbRC2/aDESMWw1du5bTwf5XKRGxfz
	 7BXQKfP++0iiYCSlP5Xsd19PQaXc+zps5yaBRSpFukoANIN6jw12mRXZ+9Lf3lq87Qz+a
	 I3tlFEMBJVd5ZHjGC2/Nf4eCja6Hw1K+Y5bN2eLJQXPsl1wVbcKvJLSEFtWBk4N/bykUy
	 ZKe1tMvY2GVLEmxkJee9fbyRCitsjIsINUmP8VturujIcASeSmUiTqX8pqRG3OGdj81F1
	 bwh9dSRpvfu7YfRxkembJk8qfsbYwnRBObz19mW12b6aMKaxMP5yytWGRpuHPCyzn4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mit.edu;
	spf=pass smtp.mailfrom=mit.edu;
	dkim=pass header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=dfOCIgu9;
	arc=none smtp.remote-ip=18.9.28.11
Received: from outgoing.mit.edu (outgoing-auth-1.mit.edu [18.9.28.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2232C606A31D
	for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 03:45:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2232C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=dfOCIgu9
Received: from macsyma.thunk.org (pool-173-48-102-67.bstnma.fios.verizon.net [173.48.102.67])
	(authenticated bits=0)
        (User authenticated as tytso@ATHENA.MIT.EDU)
	by outgoing.mit.edu (8.14.7/8.12.4) with ESMTP id 6BE3ijd4018231
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 22:44:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mit.edu; s=outgoing;
	t=1797219887; bh=I+D5mr6oLe1ai+K+kkQJhMoxIgCE2Kpoh5DzHPZmVto=;
	h=Date:From:Subject:Message-ID:MIME-Version:Content-Type;
	b=dfOCIgu9KMMH3Ei/3PBqisTjCgXgtjZf50OyOSHIx5MGD7fye6Xju7reYUfcD+qId
	 lJD6+VuwgMOzT7Wtyp8+UT41zXGrKt4FR1ORMICaq3g3BvpTTiZ3gSdWpn9QGIJtIj
	 49AupULwwyvSgZTroOOuIEU7UO40Gb8YCYPAySwzy/nSjWp5acQOgod3mYeh+g4sI9
	 vDnTCCh/zPXhhKVDKGP8sMeneXGlI488VD62hHEpNV1tRXf7adBFtIWEHlYGjfwTXf
	 hxEXRlkrpzu3YiMO3cUSFOOuOonJqKpeRRFLtQ/dSkL5O0zQkbvqLb2mIwOxBghv+z
	 A3TW9wd/uanIg==
Received: by macsyma.thunk.org (Postfix, from userid 15806)
	id 306692C87D54; Sun, 13 Dec 2026 22:44:45 -0500 (EST)
Date: Sun, 13 Dec 2026 22:44:45 -0500
From: "Theodore Tso" <tytso@mit.edu>
To: Lukas Czerner <lukas@czerner.cz>
Cc: linux-ext4@vger.kernel.org
Subject: Re: [PATCH 0/4]  e2fsck, libext2fs: fix resize_inode with too many
 backup groups
Message-ID: <ax9lk7Uuu9XYuxJR@mit.edu>
References: <20261024160452.1818872-1-lukas@czerner.cz>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="adjbmnol3s6owpyt"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261024160452.1818872-1-lukas@czerner.cz>


--adjbmnol3s6owpyt
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Sat, Oct 24, 2026 at 06:04:48PM -0500, Lukas Czerner wrote:
> A crafted image with resize_inode, no sparse_super and more than
> blocksize/4 groups makes e2fsck read and write past a one-block buffer.
> Patches 1-2 add the missing bounds checks, patch 3 makes e2fsck disable
> resize_inode on such a filesystem so the repair can finish, and patch 4
> adds a test.

Hi Lukas,

If you could make the some changes to reflect the review comments from
my agentically-asisted review process, I'd really appreciate it.
Thanks!!

						- Ted


--adjbmnol3s6owpyt
Content-Type: text/plain; charset=utf-8
Content-Disposition: attachment; filename="review-s6.md"
Content-Transfer-Encoding: 8bit


## 2. Master Summary Table

| # | `mbox` | Subject | Series | Author | Message-ID | Validated Verdict |
|---:|---:|---|---|---|---|---|
| 25 | 24 | `[PATCH 1/4] libext2fs: limit index in ext2fs_create_resize_inode()` | **S6** (`resize_inode` 1/4) | Lukas Czerner | `<20261024160452.1818872-2-lukas@czerner.cz>` | **Reject / Rework** (checks too late → leaks `dindir_blk`, writes corrupt inode 7) |
| 26 | 25 | `[PATCH 2/4] e2fsck: limit index in check_resize_inode()` | **S6** (`resize_inode` 2/4) | Lukas Czerner | `<20261024160452.1818872-3-lukas@czerner.cz>` | **Valid — Accept** (minor `"backup backup"` commit-msg typo) |
| 27 | 26 | `[PATCH 3/4] e2fsck: disable resize_inode when too many backups` | **S6** (`resize_inode` 3/4) | Lukas Czerner | `<20261024160452.1818872-4-lukas@czerner.cz>` | **Reject / Rework** (fatal `exit=9` crash if group 0 itable relocated; `meta_bg` order; O(N) loop) |
| 28 | 27 | `[PATCH 4/4] e2fsck: add test for resize inode with too many backups` | **S6** (`resize_inode` 4/4) | Lukas Czerner | `<20261024160452.1818872-5-lukas@czerner.cz>` | **Reject / Rewrite** (0% coverage of 1/4 & 2/4; wrong commit msg; 69 KB binary `image.gz`) |

---

### 3.9 Series S6: Lukas Czerner `resize_inode` Series (`#25`–`#28` / Fable `24`–`27`)

**Disposition:** **Accept `#26` (2/4)** (fixing commit-message typo); **Request v2 for `#25` (1/4), `#27` (3/4), and `#28` (4/4).**

- **Underlying bugs & reachability (verified on `maint`):** Both heap-buffer-overflows are real and reproduced under Clang ASAN+UBSAN on `maint` (`lib/ext2fs/res_gdt.c:206` via `e2fsck -fy` and via `resize2fs` growing a clean 200-group non-sparse FS to 258 groups; `e2fsck/super.c:1547` via `e2fsck -fn` with block 11 populated with 256 valid pointers). Overflow occurs only on non-sparse (`^sparse_super`, `^sparse_super2`) filesystems with `group_desc_count > blocksize/4 + 1` (≥ 258 groups at 1 KiB blocks). `mke2fs` refuses this combination, so reaching it requires a crafted/foreign image or `debugfs`, though `resize2fs` can grow a clean 200-group non-sparse FS into the overflow.
- **`#25` (1/4, `lib/ext2fs/res_gdt.c`) — REJECT / REWORK:**
  - Checks `if (last >= apb) { retval = EXT2_ET_RESIZE_INODE_CORRUPT; goto out_dindir; }` **too late**: by then line 137 has already allocated `dindir_blk` (dirtying block bitmap/group counts), set `dindir_dirty = inode_dirty = new_inode = 1`, populated `dindir_buf[gdt_off] = gdt_blk`, and incremented `inode.i_blocks` 256 times (`516` sectors).
  - Jumping to `out_dindir:` skips writing `gdt_blk` (leaving it all zeros) while **still writing `dindir_buf` and inode 7** to disk — leaking `dindir_blk` and leaving a half-constructed corrupted inode 7 (`i_blocks = 516` vs 4 real sectors). Confirmed empirically (and `#28`'s own `image.gz` is in this exact state).
  - **Fix:** Pre-check whether `ext2fs_list_backups()` exceeds `apb` *before* allocating `dindir_blk` (jumping to `out_free:`), keep `last >= apb` as defense-in-depth, and add a `tst_filsys.c` unit test.
- **`#26` (2/4, `e2fsck/super.c:check_resize_inode`) — VALID, ACCEPT:**
  - Clean, exact, warning-free bounds check (`(unsigned) ind_off >= fs->blocksize / sizeof(__u32)`) fixing the reproduced ASAN OOB read.
  - Minor commit-message typo: `"walks the backup backup superblock groups"`.
- **`#27` (3/4, `e2fsck/super.c` + `problem.{c,h}`) — REJECT / REWORK:**
  - **Fatal crash (`exit=9`) when group 0's inode table is missing/relocated:** Calls `e2fsck_write_inode(ctx, EXT2_RESIZE_INO, &inode, "clear_resize")` unconditionally *before* `ext2fs_read_inode()` at [super.c](file:///usr/local/google/home/tytso/e2fsprogs/e2fsprogs-verification/e2fsck/super.c#L1471-L1476). Because [e2fsck_write_inode()](file:///usr/local/google/home/tytso/e2fsprogs/e2fsprogs-verification/e2fsck/util.c#L550-L561) calls `fatal_error(ctx, 0)`, a relocated group 0 inode table (`set_bg 0 inode_table 200000`) aborts fatally instead of letting Pass 1 relocate the table. **Fix:** Remove `memset`/`e2fsck_write_inode`/`goto cleanup;` so it falls through to lines 1469–1494 exactly like `PR_0_DISABLE_RESIZE_INODE` (which also removes the duplicated feature-clearing code).
  - **Ordering vs `meta_bg`:** Runs *before* `PR_0_DISABLE_RESIZE_INODE`, printing `"Too many backup superblock groups"` even when `meta_bg` already makes `resize_inode` invalid; move *after* the `meta_bg` check.
  - **O(`group_desc_count`) spin loop:** Counts every backup group without early exit; since `sparse_super` ≤ 45 and `sparse_super2` ≤ 2, `backups > apb` can only happen when neither is set, where `backups = group_desc_count - 1` in O(1).
  - **Behavior change to document:** Because [super.c](file:///usr/local/google/home/tytso/e2fsprogs/e2fsprogs-verification/e2fsck/super.c#L1534) loops `< s_reserved_gdt_blocks / 4`, unpatched `e2fsck` declared non-sparse >257-group images with `s_reserved_gdt_blocks` in `1..3` clean; with `#27`, `e2fsck -p -f` newly exits `4`. Flagging it is right, but should be noted in the commit message.
  - **Minor style nit:** Problem string in `problem.c` (`0x000056`, free & properly sorted) writes `superblock`, `groups`, `block` literally alongside `@i` instead of `@S`/`@g`/`@b`.
- **`#28` (4/4, `tests/f_resize_inode_many_backups`) — REJECT / REWRITE:**
  - **Zero coverage for `#25` and `#26`:** Passes unchanged with both `#25` and `#26` reverted (because `#27` intercepts at the top of `check_resize_inode()`, and block 11 in `image.gz` is all zeros so even `e2fsck -fn` never reaches `ind_off == 256`).
  - **Factually inaccurate commit message:** Claims inode 7 is zeroed, whereas `debugfs -R "stat <7>"` shows `Blockcount: 516`, `BLOCKS: (DIND):25, (IND):11` (the broken output of `#25`'s bug).
  - **Opaque 69 KB binary `image.gz` with heavy unrelated damage (violates `AGENTS.md`):** 142 of 144 `expect.1` lines are unrelated corruptions (missing root dir, bad bitmaps). Replace with a programmatic `SKIP_GUNZIP="true"` script (`$MKE2FS -Fq -t ext2 -o Linux -b 1024 -g 2048 -I 128 -N 4128 -G 512 -E resize=800000 -O flex_bg,resize_inode,sparse_super ...` + `$DEBUGFS -w -R "features -sparse_super"`, ~0.10 s) covering both `-fn` (for `#26`) and `-fy` (for `#27`), plus a `tst_filsys.c` test for `#25`.


--adjbmnol3s6owpyt--
