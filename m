Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=18.9.28.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217743;
	b=nQm9AKrKYHA8J7KSCgzFy6NfdMSsXbwLQRdzW++umun0hujhojaUW/MlpUMU1ZzaMg/O
	 WofSZCs6vjfjl9TrCsGkFmt+iRtRNMMPlsHVyzfmnxrxyM2MdfvRloWZXPrFwvLfJe6tf
	 lNrWGVQ5gvOSqoIc+S9tAxTZClsWJWNNPW5RdrZyZYj+Kk06BwGAOv844ZCrNdOXaGVYz
	 tDswVJA9OrdQJLlBRe0OEhyAOxs3K6dxSucAgW62uHsTIhRJ2xyPZoYhiUjjQiGBwcRDZ
	 A/M1lAeYuE7UW3E1OwXGqtuosu5h1tE/6g7A4rRDVJVs88LjOO6sLnTKkiHmt2xkxCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217743;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=/YLSTzMsjPrlhcfwzqfHg96lQdMmA9CYCtJnN7xZO1o=;
	b=WrscJJDxg9bmhwVFk1bFL/fQ+BHQ3a5Ubmv87hCIhEI8CadpLHjdAfA6nXnX2bYjh+Uh
	 ROQbdrfYtGq7XPCjFHaAFkTcfFo4p9K+befkwh2qoolgW9n2/WFcBo/efdh7vZDSFyQ25
	 ElgiLKLKkHv00ANNGTWEaqEIBsNoBBjTbYzCrIHB4MtiTAlLegcITkya+Mg3u7QH5m1Zy
	 H2izlcD/FCa3sGX5wci+1Uyxb47x1s6DKe3ubzOfztMEj7HhWDOZheMorc99TjB1iehOO
	 9ooqi9QfDoz54dUnaIKDUSU34wQNdHIu0jqtxVBBSNH93aVSXAYjsrd4pLu//hLuv4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mit.edu;
	spf=pass smtp.mailfrom=mit.edu;
	dkim=pass header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=N2bHOtFh;
	arc=none smtp.remote-ip=18.9.28.11
Received: from outgoing.mit.edu (outgoing-auth-1.mit.edu [18.9.28.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D42ED606A31D
	for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 03:09:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D42ED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=N2bHOtFh
Received: from macsyma.thunk.org (pool-173-48-102-67.bstnma.fios.verizon.net [173.48.102.67])
	(authenticated bits=0)
        (User authenticated as tytso@ATHENA.MIT.EDU)
	by outgoing.mit.edu (8.14.7/8.12.4) with ESMTP id 6BE38qxV006721
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 22:08:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mit.edu; s=outgoing;
	t=1797217734; bh=/YLSTzMsjPrlhcfwzqfHg96lQdMmA9CYCtJnN7xZO1o=;
	h=Date:From:Subject:Message-ID:MIME-Version:Content-Type;
	b=N2bHOtFh0OxsVNN/OfRE4oSPxWibhOKJgEF/eipCzd9bJE/S1WvRAbWCVxJs1Mi7q
	 V9zsTo0/yGZWi5VP+qhGIhjbRzSCS1PAATlXa5SRJLphvt+a0rWdKeJkohhECxHB+z
	 tBKEo7i+JpSEQ+BexZUpUiALLqNfDhnKcxGe4w6b1BM12FRhKQafGaGlcWZUzfjRcv
	 Ju7bkx3f6L1RInuL3v/BR9MaEEoLuNIT68zXTnGiPSP6Z7lO4g/2XbOufcVOswZsZE
	 dV8eOhtrgBBuSuTbX5/3MKSBKcdT1jnQvywgBlltXsR+l0+oKu+WAISamPgMxq8S5a
	 IfjMwVqCc8cJA==
Received: by macsyma.thunk.org (Postfix, from userid 15806)
	id 628062C84A88; Sun, 13 Dec 2026 22:08:52 -0500 (EST)
Date: Sun, 13 Dec 2026 22:08:52 -0500
From: "Theodore Tso" <tytso@mit.edu>
To: Eric Sandeen <sandeen@redhat.com>
Cc: linux-ext4@vger.kernel.org, agruenba@redhat.com
Subject: Re: [PATCH 0/8] e2fsprogs: fix extended attribute iteration loop
 bounds checking
Message-ID: <ax9ZoEfvcn7oESmx@mit.edu>
References: <20260924222944.3683556-1-sandeen@redhat.com>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="62pl6vsd5l4563wb"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20260924222944.3683556-1-sandeen@redhat.com>


--62pl6vsd5l4563wb
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Thu, Sep 24, 2026 at 05:23:34PM -0500, Eric Sandeen wrote:
> This is also the result of some LLM scanning that Red Hat did.

Hey, apologies for the delay.  I finally got around to reviewing them
now that I've set up an Agentic-assisted review process.
Unfortunately, it found quite a lot of problems, including *adding*
some new memory pointer bugs.  Would you be willing to take a look and
fix up the patches?  I've attached the review.

Thanks!!

					- Ted
							
P.S.  The technique which I used involves saving a bunch of patches
into a Unix mbox file, running a python script which strips out
useless mail headers (e.g., received-by, dmarc signatures, etc.) to
reduce input token burning, and then asking two models (Gemini Neon
and Fable 5.2) to review them.  I then went a few for an hour or two
while the models will build with and without ASAN, as well as doing
static code analysis to find issues or test regressions.

I then asked an LLM to validate the gemini-authored and fable-authored
reviews for a double check, and then combined them to create a single
combined-review.md file.  I then cut out only the portions of that
file to include only the bits relevant to this patch series.


--62pl6vsd5l4563wb
Content-Type: text/plain; charset=utf-8
Content-Disposition: attachment; filename="review-s4.md"
Content-Transfer-Encoding: 8bit

# Combined Patch Review Report: `pw-e2fsprogs.mbox`

Synthesizes and cross-validates [review-fable.md](file:///usr/local/google/home/tytso/e2fsprogs/e2fsprogs-verification/review-fable.md) (0-indexed: `00`–`29`) and [review-gemini.md](file:///usr/local/google/home/tytso/e2fsprogs/e2fsprogs-verification/review-gemini.md) (1-indexed: `#01`–`#30`) against the extracted patches in `/tmp/pw-review/msgs/` and the local `e2fsprogs` repository. Every disagreement and unique finding from either review has been independently verified against the source code, git history, and test outputs; one unsubstantiated claim (`inc_ea_inode_refs` OOB read on unpatched `maint`) has been corrected.

## 2. Master Summary Table

| # | `mbox` | Subject | Series | Author | Message-ID | Validated Verdict |
|---:|---:|---|---|---|---|---|
| 11 | 10 | `[PATCH 1/8] e2fsck: fix in-inode extended attribute checking` | **S4** (EA loops 1/8) | Andreas Gruenbacher (Eric Sandeen) | `<20260924222944.3683556-2-sandeen@redhat.com>` | **Reject / Rework** (off-by-4 OOB read; bad `expect.1`; u32 wrap) |
| 12 | 11 | `[PATCH 2/8] e2fsck: fix extended attribute block checking` | **S4** (EA loops 2/8) | Andreas Gruenbacher (Eric Sandeen) | `<20260924222944.3683556-3-sandeen@redhat.com>` | **Reject / Rework** (OOB read under `e2fsck -n`; u32 wrap; OOB `e_value_offs` on size 0) |
| 13 | 12 | `[PATCH 3/8] e2fsck: fix ea loop in inc_ea_inode_refs` | **S4** (EA loops 3/8) | Andreas Gruenbacher (Eric Sandeen) | `<20260924222944.3683556-4-sandeen@redhat.com>` | **Valid with Minor Revisions** (consistency fix; `-Wpointer-arith`; `< 4` guard) |
| 14 | 13 | `[PATCH 4/8] libext2fs: fix ea loop in ext2fs_ext_attr_block_rehash` | **S4** (EA loops 4/8) | Andreas Gruenbacher (Eric Sandeen) | `<20260924222944.3683556-5-sandeen@redhat.com>` | **Reject / Rework** (breaks `tst_ext_attr`; empty-range OOB; `-Wpointer-arith`) |
| 15 | 14 | `[PATCH 5/8] libext2fs: fix ea loop in read_xattrs_from_buffer` | **S4** (EA loops 5/8) | Andreas Gruenbacher (Eric Sandeen) | `<20260924222944.3683556-6-sandeen@redhat.com>` | **Reject / Rework** (4 GiB `memcpy` OOB via `EXT2_EXT_ATTR_SIZE` wrap) |
| 16 | 15 | `[PATCH 6/8] tune2fs: fix ea loop in update_xattr_entry_hashes` | **S4** (EA loops 6/8) | Andreas Gruenbacher (Eric Sandeen) | `<20260924222944.3683556-7-sandeen@redhat.com>` | **Reject / Rework** (OOB on fsck-clean `i_extra_isize=124`; `-Wpointer-arith`) |
| 17 | 16 | `[PATCH 7/8] resize2fs: fix ea loop in update_xattr_entry_hashes` | **S4** (EA loops 7/8) | Andreas Gruenbacher (Eric Sandeen) | `<20260924222944.3683556-8-sandeen@redhat.com>` | **Reject / Rework** (OOB on `i_extra_isize=124`; silent `exit(1)`; wrong subject) |
| 18 | 17 | `[PATCH 8/8] libext2fs: fix ea loop in ext2fs_xattr_inode_max_size` | **S4** (EA loops 8/8) | Andreas Gruenbacher (Eric Sandeen) | `<20260924222944.3683556-9-sandeen@redhat.com>` | **Reject / Rework** (256B leak; wrong error code; UBSAN/OOB on `i_extra_isize=122`; u32 wrap) |



### 3.4 Series S4: Extended Attributes (EA) Entry-Walk Series (`#11`–`#18` / Fable `10`–`17`)

**Disposition:** **Do not merge as-is — request v2 built on a shared bounds-checking helper.** All eight apply cleanly to `maint` and none is already merged. Three sites (`#16` tune2fs, `#17` resize2fs, `#18` `ext2fs_xattr_inode_max_size`) are real memory errors on `maint` today, while `#11`, `#12`, `#13`, `#15` are leniency/consistency improvements. However, **7 of the 8 patches introduce new verified memory-safety regressions, unit test failures, or logic bugs**.

#### Systemic Flaws Across the Series
1. **32-bit unsigned wraparound in `EXT2_EXT_ATTR_SIZE(e_value_size)` (`#11`, `#12`, `#15`, `#18`):** In [ext2_ext_attr.h](file:///usr/local/google/home/tytso/e2fsprogs/e2fsprogs-verification/lib/ext2fs/ext2_ext_attr.h#L49-L50), `EXT2_EXT_ATTR_SIZE(0xFFFFFFFD..0xFFFFFFFFU)` wraps to `0U`, bypassing `> remain` checks across all four patches.
2. **Unchecked `remain = end - start - sizeof(__u32)` unsigned underflow (`#14`, `#16`, `#17`, `#18`; latent in `#13`, `#15`):** Dropping `entry < end` and subtracting `4` without ensuring `end - start >= 4` underflows `remain` to ~`4 GiB` and dereferences `*(__u32 *)entry` out of bounds.
3. **Non-standard `void *` pointer arithmetic (`#13`, `#14`, `#16`, `#17`):** Introduces 4 `-Wpointer-arith` warnings under `make gcc-wall-new` (`e2fsck/pass1.c:419`, `lib/ext2fs/ext_attr.c:171`, `misc/tune2fs.c:782`, `resize/resize2fs.c:2056`).
4. **No regression tests added** (only one faulty `expect.1` edit in `#11`), plus copy-paste errors across 8 open-coded loops.

#### Per-Patch Validated Findings
- **`#11` (1/8, `e2fsck/pass1.c:check_ea_in_inode`) — REJECT / REWORK:**
  - **Off-by-4 `remain` → new 4-byte heap OOB read:** `storage_size` includes the 4-byte `EXT2_EXT_ATTR_MAGIC` header, so `remain = storage_size - sizeof(__u32)` is `end - start`, *not* `end - start - 4`. A name record ending at `end` leaves `remain == 0` and dereferences `*(__u32 *)end` OOB (clean on `maint`, ASAN crash patched).
  - **Bad `tests/f_inode_ea_collision/expect.1` update:** Inspecting inode 13 in `image.gz` proves Entry 0's value `"bar\0"` sits at rel `96..99` right after Entry 1 (`namelen = 56`, rel `24..95`). Because `remain` is 4 bytes too large, Entry 1 falsely passes and the loop reads `"bar\0"` as a 3rd entry whose `e_name_len` is `0x62` = **98 (`'b'`)**. The updated `expect.1` (`namelen (98)`) codifies the off-by-4 bug; with `remain = end - start - 4`, Entry 1 is properly flagged as `namelen (56)`.
  - **`EXT2_EXT_ATTR_SIZE(0xFFFFFFFF)` wraparound:** Bypasses `PR_1_ATTR_VALUE_SIZE` (`PR_PREEN_OK`) and falls into `PR_1_INODE_EA_ALLOC_COLLISION` (not `PR_PREEN_OK`).
  - Minor commit-message typo: `"has Aa namelen"`.
- **`#12` (2/8, `e2fsck/pass1.c:check_ext_attr`) — REJECT / REWORK:**
  - **New heap OOB read under `e2fsck -n`:** Dropping `entry->e_value_offs + entry->e_value_size > fs->blocksize` removes its `break;`, while `region_allocate()` immediately below ([pass1.c](file:///usr/local/google/home/tytso/e2fsprogs/e2fsprogs-verification/e2fsck/pass1.c#L2740-L2749)) has *no* `break;` when `fix_problem()` returns `0`. With `e_value_offs = 65000` (or `0xfff0`), `e2fsck -n` passes a wild pointer to `ext2fs_ext_attr_hash_entry()` (clean on `maint`, ASAN crash patched).
  - **`EXT2_EXT_ATTR_SIZE(0xFFFFFFFF)` wraparound:** Bypasses `PR_1_EA_BAD_VALUE`.
  - **Silent acceptance of OOB `e_value_offs` when `e_value_size == 0`:** Because `region_allocate()` is skipped when `e_value_size == 0`, arbitrary out-of-range `e_value_offs` is no longer flagged.
- **`#13` (3/8, `e2fsck/pass1.c:inc_ea_inode_refs`) — VALID WITH MINOR REVISIONS:**
  - *Validation correction:* Unpatched [inc_ea_inode_refs()](file:///usr/local/google/home/tytso/e2fsprogs/e2fsprogs-verification/e2fsck/pass1.c#L411-L435) is **not** OOB on `maint` (its `while ((void *) entry < end && (void *) np < end && ...)` guard stops before entering the loop whenever `np >= end`, and both callers guarantee `end - first >= 4`), so this is a consistency cleanup.
  - Fix `void *` subtraction (`-Wpointer-arith`) to `(char *)end - (char *)first` and add a defensive `if ((char *)end < (char *)first + sizeof(__u32)) return;` guard. Belongs with the respun series.
- **`#14` (4/8, `lib/ext2fs/ext_attr.c:ext2fs_ext_attr_block_rehash`) — REJECT / REWORK:**
  - **Breaks `make check` (`lib/ext2fs/tst_ext_attr` `block_rehash_bounded_by_end`):** Changes the public API contract of exported `ext2fs_ext_attr_block_rehash()` by requiring 4 extra bytes beyond `end`.
  - **New ASAN heap OOB read on empty range (`end == header + 1`):** `remain` underflows to `0xFFFFFFFC` and dereferences `*(__u32 *)here` past the 32-byte header (clean on `maint`).
  - `-Wpointer-arith` on `(void *)end - (void *)here`.
- **`#15` (5/8, `lib/ext2fs/ext_attr.c:read_xattrs_from_buffer`) — REJECT / REWORK:**
  - **New 4 GiB ASAN heap OOB read in `memcpy()`:** With `e_value_inum == 0`, `e_value_size = 0xFFFFFFFD..0xFFFFFFFF`, and `e_value_offs = 40`, `EXT2_EXT_ATTR_SIZE()` wraps to `0` (passing Loop 1) and `e_value_offs + e_value_size` wraps in 32-bit unsigned arithmetic to `39 <= values_size` (passing Loop 2), reaching `ext2fs_get_mem(0xFFFFFFFF)` + `memcpy(..., 0xFFFFFFFF)` (unpatched `maint` safely returned `EXT2_ET_EA_BAD_VALUE_SIZE`).
- **`#16` (6/8, `misc/tune2fs.c:update_xattr_entry_hashes`) — REJECT / REWORK:**
  - Fixes a real `maint` OOB read on entry names beyond `cda3b670`, **but introduces a new 4-byte heap OOB read** (and potential OOB `e_hash` write) when `i_extra_isize == inode_size - 132` (124 on a 256-byte inode) with `0xEA020000` at bytes `252..255`: `start == end`, `remain` underflows to `0xFFFFFFFC`, and **`e2fsck` considers this image completely clean** ([pass1.c](file:///usr/local/google/home/tytso/e2fsprogs/e2fsprogs-verification/e2fsck/pass1.c#L665-L666)).
  - Misses pre-existing caller bug in [update_inline_xattr_hashes()](file:///usr/local/google/home/tytso/e2fsprogs/e2fsprogs-verification/misc/tune2fs.c#L805-L811) (`>` instead of `>=` reads `*ea_magic` 4 bytes OOB when `i_extra_isize == 128`).
  - `-Wpointer-arith` and copy-paste comment typo `/* end->e_name_len ... */`.
- **`#17` (7/8, `resize/resize2fs.c:fix_ea_entries`) — REJECT / REWORK:**
  - Fixes the most serious `maint` bug in the series (OOB read and potential 4-byte `e_value_inum` write past inode buffer), **but introduces:**
    1. **Same new ASAN heap OOB read on fsck-clean `i_extra_isize == 124`** (and caller [fix_ea_ibody_entries()](file:///usr/local/google/home/tytso/e2fsprogs/e2fsprogs-verification/resize/resize2fs.c#L2060-L2079) still performs zero `i_extra_isize` validation — e.g. `i_extra_isize = 4000` reads ~2 KiB OOB).
    2. **Silent `exit(1)` mid-resize:** `inode_scan_and_fix()` installs `quiet_com_err_proc`, so `fatal_err`'s `com_err()` prints **nothing** before calling `exit(1)`. `fix_ea_entries()` / `fix_ea_ibody_entries()` / `fix_ea_block_entries()` should propagate `errcode_t` through `fix_ea_inode_refs()` instead of calling `exit(1)`.
    3. **Wrong function name in subject:** says `update_xattr_entry_hashes` instead of `fix_ea_entries`.
    4. **Macro/style bugs:** trailing semicolon after `while (0);`, GNU variadic `args...` instead of C99 `...`, `-Wpointer-arith`, and copy-paste comment typo `/* end->e_name_len ... */`.
- **`#18` (8/8, `lib/ext2fs/ext_attr.c:ext2fs_xattr_inode_max_size`) — REJECT / REWORK:**
  - Fixes a real unbounded walk on `maint` (AISLE report), **but introduces:**
    1. **256-byte memory leak of `inode`** on both new `return` statements (skipping `goto out;`; confirmed with LSAN).
    2. **Wrong error code (`EXT2_ET_INLINE_DATA_NO_SPACE`):** Callers treat this code as normal out-of-space — [fileio.c](file:///usr/local/google/home/tytso/e2fsprogs/e2fsprogs-verification/lib/ext2fs/fileio.c#L381-L384) silently converts the file to blocks (`goto expand`) and [e2fsck/pass2.c](file:///usr/local/google/home/tytso/e2fsprogs/e2fsprogs-verification/e2fsck/pass2.c#L910-L914) shrinks by 4 bytes and retries. Corrupt EA metadata should return an EA corruption error code (`EXT2_ET_EA_BAD_NAME_LEN` / `EXT2_ET_EA_BAD_VALUE_SIZE`).
    3. **UBSAN misaligned load + 2-byte OOB read on unaligned `i_extra_isize` (e.g., 122):** [ext_attr.c](file:///usr/local/google/home/tytso/e2fsprogs/e2fsprogs-verification/lib/ext2fs/ext_attr.c#L1239-L1241) does not check `i_extra_isize & 3`, so `end - start == 2` underflows `remain` to `0xFFFFFFFE`.
    4. **`EXT2_EXT_ATTR_SIZE(0xFFFFFFFF)` wraparound** returning `err = 0`.
    5. Unfixed pre-existing bugs in `ext2fs_xattr_inode_max_size()` (`minoff` hardcodes `sizeof(*inode)` = 160; `*size` can underflow `size_t` to ~18 EiB) plus `/* end->e_name_len ... */` comment typo.

--62pl6vsd5l4563wb--
