Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859243;
	b=0i4SGKjXl2NHwUomKcpLwdGeUmC1GTIP9NslOLSyCyUdHSo1cQrujfpx6bAWnBr4qRtE
	 rA7bC0e+8RC6bwhF9ZDOPVxHA1UM4ist8COOyAA6ngKdnBZ25hXD9z1Sa09jkYxG7daqP
	 0qFMA20gjgcH+La/nLFpv1Kd1zT5DMwa3sP3pRe4TgsYxjuPY5AkVJlrD/at5j8OVEBVe
	 7bGSO7NAmVV9lSfMDS6uHvUR6r/TiLwpcchs3ywuC7uVUAxc88SProrCca6roz4Z6lOBs
	 XXugCf6RjlZKFZvFcet/mTOKeiRzliuEzQp1NR3a3VbRoidKzxijLG3mYaF072evZhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859243;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=4rz5dacHGLjI5lAmTqb+Sr1djhR8pvjMVnSe2ZrcKv0=;
	b=0q9SOBCSbMXQ7H6m+yp1BChFPpHRzlnktlUqzOM88lON2ft6igj/IsHFCrVvBeXbyyyt
	 Zcx37qqZr2/rdQiMQquIAPdQSFlJXfG8lbbipnfaVa180oKTue35ATxvTux9lhKzdhw6X
	 vTzCiPghh+TokZTPVA7+8cqrIvk8/HzfdK2hB3KN/Caz//kWtdmd7XAeovkkfDkiYjkrH
	 ZQxSWKN1uomDz3/LThxexFMxHjUXeW6HIDJ1HmAyy0k4KTfVUGExX3aH8N7G7qP6Xcu67
	 kN++O468DlOi5quCvj8lbm2HmIbA6ieK+ZYrw7TXKcrsEX/cz/ilfG/DB5cNVDegSXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=krSJG+10;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5B3CD606A31A
	for <linux-ext4@vger.kernel.org>; Mon, 21 Dec 2026 13:20:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B3CD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=krSJG+10
Received: by linux.microsoft.com (Postfix, from userid 1217)
	id 0FEDA20B7166; Mon, 21 Dec 2026 05:20:40 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 0FEDA20B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797859240;
	bh=4rz5dacHGLjI5lAmTqb+Sr1djhR8pvjMVnSe2ZrcKv0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=krSJG+10m/jmQn5/HHiX7zAVXIiZyzW4D47ltNsp+X6t3G2i5r9a3QJmdFjdBGwi6
	 DOsZmz30p7C70SWqhbpJBCHVc+LgY/i/XMbX0JKnh46jemm1/hhurJ+XSDh26gWbj/
	 q82wjheUjiodPesS5sllr0VAUmtv6liQK9cfdioQ=
Date: Mon, 21 Dec 2026 05:20:40 -0800
From: Nandakumar Raghavan <naraghavan@linux.microsoft.com>
To: Theodore Tso <tytso@mit.edu>
Cc: linux-ext4@vger.kernel.org, adilger@dilger.ca, djwong@kernel.org,
	srivatsa@csail.mit.edu
Subject: Re: [PATCH v4] e2fsck: take flock(LOCK_EX) on whole-disk device
 during filesystem check
Message-ID: <ayknqBpzuXi5jaV9@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
References: <20261019071646.1394267-1-naraghavan@linux.microsoft.com>
 <awblTZzUqhFmQOCP@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
 <ax8aKNEBfzjxhhJJ@mit.edu>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ax8aKNEBfzjxhhJJ@mit.edu>

On Sun, Dec 13, 2026 at 05:36:23PM -0500, Theodore Tso wrote:
> Apologies for the delay in getting back to you.  Things have been
> rather busy with lots of AI generated security issues (some of which
> are slop / hallucinations, and/or with massively inflated CVSS scores
> by security labs trying to make their business model work, but some of
> them which are real).
> 
> I'll also admit that given that Lennart just asserted this "standard"
> without gaining consensus on linux-fsdevel, just trying to force the
> rest of commubnity to adopt it in 2020 (hopefully the systemd
> community will get better about gaining consensus before imposing
> their "standards" that they expect other people to adopt, but I'm not
> all that hopeful...), this isn't exactly something I consider high
> priority.
> 
> In any case, I asked an LLM help review my backlog, and this is what
> Gemini had to say after running various tests and doing its analysis
> (see attached).  If you could take a look at the blockers that it
> flagged, I'd appreciate it.  (The use-after-free is in particular an
> example of something that that certain security labs would try to
> claim as a high-severity CVSS, although I'm sure they would try to
> claim the deadlock was a denial of service attack.  :-)
> 
> Cheers,
> 					- Ted
> 
> 
> # Review Report: Whole-Disk `flock(LOCK_EX)` Patch Series for `e2fsck` (Messages 01, 02, 29, 30)
> 
> Reviewed against repository HEAD `maint` (`9f20ae24`), plus cross-checked against `master`/`next` (`76b5934a`) and `pu` (`cf354a9d`).
> 
> ---
> 
> ## 1. Executive Summary & Verdicts
> 
> | Msg | Version | Subject | Verdict | Primary Reason |
> |---|---|---|---|---|
> | **01** | v2 | `[PATCH v2] e2fsck: take flock(LOCK_EX) on whole-disk device during filesystem check` | **DROP (Superseded)** | Superseded by v3 (#02) and v4 (#29); raw sysfs parsing, malformed `Reviewed-by`, no config knob, and shares Ctrl-C / `-n` / deadlock / close-order bugs. |
> | **02** | v3 | `[PATCH v3] e2fsck: take flock(LOCK_EX) on whole-disk device during filesystem check` | **DROP (Superseded)** | Superseded by v4 (#29); introduces heap UAF, `e2fsck.static` breakage, `-Wunused-parameter`, and has no `e2fsck.conf` disable knob. |
> | **29** | v4 | `[PATCH v4] e2fsck: take flock(LOCK_EX) on whole-disk device during filesystem check` | **REJECT / NEEDS MAJOR REWORK (NACK as-is)** | Multiple blockers: (1) heap use-after-free on `whole_disk_devname`, (2) permanent self-deadlock under `udevadm lock` / parent `LOCK_EX` (enabled by default, blocking `flock`), (3) Ctrl-C/`SIGTERM` fails to cancel and proceeds **unlocked** into journal replay, (4) direct `-lsystemd` linking breaks `e2fsck.static` and `e2fsprogs-udeb` + no `--without-systemd` + `-Wunused-parameter` warnings + stale `lib/config.h.in` fails `git apply`, (5) locks in `-n` read-only mode and interactive prompts, (6) `IN_CLOSE_WRITE` vs `close(lock_fd)` race drops events on systemd 240–249, (7) serializes NVMe/SSD partitions and risks `udevadm settle` boot timeouts, (8) does not fix the underlying split superblock write in `lib/ext2fs/closefs.c`. |
> | **30** | v4 (dup) | `[PATCH v4] e2fsck: take flock(LOCK_EX) on whole-disk device during filesystem check` | **DROP (Exact Duplicate)** | Exact 447-line duplicate of Message 29 (identical `Message-ID`, `Date`, headers, and body). |
> 
> ---
> 
> ## 2. Per-Message Metadata & Series Relationship
> 
> ### Message 01 (v2)
> - **Subject:** `[PATCH v2] e2fsck: take flock(LOCK_EX) on whole-disk device during filesystem check`
> - **Author:** `Nandakumar Raghavan <naraghavan@linux.microsoft.com>`
> - **Date:** `Mon, 24 Aug 2026 09:15:11 -0700`
> - **Message-ID:** `<20260824161512.1332649-1-naraghavan@linux.microsoft.com>`
> - **In-Reply-To:** `<aoxF8FvVffocUSyI@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>`
> - **References:** `<aoxF8FvVffocUSyI@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>`
> - **Trailers:** `Signed-off-by: Nandakumar Raghavan <naraghavan@linux.microsoft.com>`; malformed `Reviewed-by: Andreas Dilger <adilger@dilger.ca <mailto:adilger@dilger.ca>>`
> - **Diffstat:** `e2fsck/unix.c | 101 ++++++++++++++++++++++++++++++++++++++++++++++++++` (1 file)
> - **Series status:** Superseded by Message 02 (v3) and Message 29 (v4). Uses `#ifdef __linux__` and raw sysfs path resolution (`/sys/dev/block/MAJ:MIN/partition`, `../dev`, `/dev/block/MAJ:MIN`, falling back to `dev_name`).
> 
> ### Message 02 (v3)
> - **Subject:** `[PATCH v3] e2fsck: take flock(LOCK_EX) on whole-disk device during filesystem check`
> - **Author:** `Nandakumar Raghavan <naraghavan@linux.microsoft.com>`
> - **Date:** `Thu, 10 Sep 2026 05:04:41 -0700`
> - **Message-ID:** `<20260910120441.1017866-1-naraghavan@linux.microsoft.com>`
> - **In-Reply-To:** `<apCRFu5vpNxRLO8Y@mit.edu>`
> - **References:** `<apCRFu5vpNxRLO8Y@mit.edu>`
> - **Trailers:** `Signed-off-by: Nandakumar Raghavan <naraghavan@linux.microsoft.com>` (Andreas's `Reviewed-by` appropriately dropped after rewrite).
> - **Diffstat:** 6 files (`MCONFIG.in`, `configure`, `configure.ac`, `e2fsck/Makefile.in`, `e2fsck/unix.c`, `lib/config.h.in`), `188 insertions(+), 3 deletions(-)`.
> - **Series status:** Superseded by Message 29 (v4). Rewrote whole-disk resolution from sysfs to `libsystemd`'s `sd-device` API (`sd_device_new_from_devnum`, `sd_device_get_parent_with_subsystem_devtype`, `sd_device_get_devname`), added `AC_CHECK_LIB(systemd, ...)` and `#ifdef HAVE_SD_DEVICE_GET_PARENT_WITH_SUBSYSTEM_DEVTYPE` with an unconditional stub `lock_whole_disk()` returning `-1` on `#else`.
> 
> ### Message 29 (v4)
> - **Subject:** `[PATCH v4] e2fsck: take flock(LOCK_EX) on whole-disk device during filesystem check`
> - **Author:** `Nandakumar Raghavan <naraghavan@linux.microsoft.com>`
> - **Date:** `Mon, 19 Oct 2026 00:16:46 -0700`
> - **Message-ID:** `<20261019071646.1394267-1-naraghavan@linux.microsoft.com>`
> - **In-Reply-To / References:** None (broken thread link).
> - **Trailers:** `Signed-off-by: Nandakumar Raghavan <naraghavan@linux.microsoft.com>`
> - **Diffstat:** 7 files (`MCONFIG.in`, `configure`, `configure.ac`, `e2fsck/Makefile.in`, `e2fsck/e2fsck.conf.5.in`, `e2fsck/unix.c`, `lib/config.h.in`), `207 insertions(+), 3 deletions(-)`.
> - **Series status:** Latest version of the series. Delta from v3 (#02) is purely adding the `[options] lock_whole_disk` boolean (default `true`) read via `profile_get_boolean()` in `lock_whole_disk()` after the `S_ISBLK` check, plus 14 lines of documentation in `e2fsck/e2fsck.conf.5.in`. All `configure.ac`, `configure`, `MCONFIG.in`, `e2fsck/Makefile.in`, `lib/config.h.in`, and core `lock_whole_disk()` hunks are identical to v3. (Minor note: the `v3:`, `v2:`, and `v1:` Lore URLs in `Notes:` are all copy-pasted identically pointing to the v2 Message-ID.)
> 
> ### Message 30 (Duplicate of v4)
> - **Subject:** `[PATCH v4] e2fsck: take flock(LOCK_EX) on whole-disk device during filesystem check`
> - **Author:** `Nandakumar Raghavan <naraghavan@linux.microsoft.com>`
> - **Date:** `Mon, 19 Oct 2026 00:16:46 -0700`
> - **Message-ID:** `<20261019071646.1394267-1-naraghavan@linux.microsoft.com>`
> - **In-Reply-To / References:** None.
> - **Comparison with Message 29:** Confirmed identical across all 447 lines (same headers, `Message-ID`, `Date`, commit message, notes, and diff). Pure mbox duplicate; drop.
> 
> ---
> 
> ## 3. Repository State (`maint`, `master`, `next`, `pu`) & Root-Cause Verification
> 
> ### Existing `flock` / Locking Support in Git History
> - **`maint` (`9f20ae24`) & `pu` (`cf354a9d`):** No `flock()` usage on block devices or in `e2fsck` or `libext2fs` (only `fcntl` `struct flock` in `tdb.c`, `gen_uuid.c`, `uuidd.c`, `e4defrag.c`).
> - **`master` / `next` (`76b5934a`):** Contains Darrick J. Wong's `io_channel_flock` / `io_channel_funlock` infrastructure merged via `039f3d05` (`Merge tag 'fuse2fs-locking_2026-03-12' into next`):
>   - `44ce8e42` (`libext2fs: add POSIX advisory locking to the unix IO manager`): adds `io_channel_flock()` / `io_channel_funlock()` in `lib/ext2fs/unix_io.c` (guarded by `HAVE_SYS_FILE_H`) operating on `data->dev` (the opened filesystem/partition fd itself, **not** whole-disk parent resolution). Commit message explicitly notes: *"We may some day want to adopt this in e2fsck."*
>   - `e9dad24e` (`fuse2fs: try to lock filesystem image files before using them`): **critically documents why `fuse2fs` had to STOP flocking block devices:**
>     > *"However, flocking block devices for the duration of a mount creates stalling problems with udev, because it will not process a uevent for a block device until it can flock(LOCK_SH) the block device. As a result, udevsettle blocks for 2 minutes until it times out and exits with failure."*
> - Therefore, whole-disk locking for `e2fsck` is **not** yet implemented on any branch (`maint`, `master`, `next`, `pu`), and `master`'s `io_channel_flock()` locks the opened target fd (for image files) rather than resolving parent whole-disk devices.
> 
> ### Verification of the Reported Root Cause
> The commit message's root-cause description is **genuinely real** in `e2fsprogs`:
> 1. In `lib/ext2fs/closefs.c:192-233` (`write_primary_superblock()`, originally added in `c180ac86` before `metadata_csum` existed so `tune2fs` could modify individual fields on a mounted filesystem), when `fs->io->manager->write_byte && fs->orig_super` are set, changed 16-bit runs are written via separate `io_channel_write_byte()` -> `write()` syscalls (`lib/ext2fs/unix_io.c:1504-1542`).
> 2. Because `s_checksum` sits at the very end of the 1024-byte superblock (offset `0x3fc`), updating e.g. `s_feature_incompat` (offset `0x60`) or `s_wtime` + `s_checksum` issues at least **two separate `write()` syscalls**: the payload fields land first while the old `s_checksum` is still on disk/page cache, creating a real transient bad-checksum window.
> 3. Worse, during journal replay, `e2fsck_run_ext3_journal()` (`e2fsck/journal.c:2030`) calls `ext2fs_free(ctx->fs)` -> `close(rw_fd)` to reload the superblock from disk, immediately triggering `IN_CLOSE_WRITE` -> `systemd-udevd` -> `blkid` probing right as `e2fsck` reopens the device (`journal.c:2031`), clears `NEEDS_RECOVERY`, and enters `ext2fs_close_free(&ctx->fs)` (`e2fsck/unix.c:1822`) -> `write_primary_superblock()`!
> 
> ---
> 
> ## 4. Build, Applicability, and Test Results
> 
> All testing was performed on an isolated copy of tracked `maint` files in `/tmp/swarm-flock/src` with out-of-tree VPATH builds in `/tmp/swarm-flock/build`.
> 
> ### Patch Applicability
> - **Zero-fuzz (`patch --fuzz=0 --dry-run`, matching `git apply` / `git am`):**
>   - `01.patch` (v2): applies cleanly with line offsets (up to +33 lines in `e2fsck/unix.c`).
>   - `02.patch` (v3) & `29.patch` (v4): **FAIL zero-fuzz application on `maint` (and `master`)** at `lib/config.h.in` hunk #1 (`Hunk #1 FAILED at 352`) because `maint` and `master` both contain `HAVE_SBRK` between `HAVE_SA_LEN` and `HAVE_SECURE_GETENV` (added before/after the older base tree the author used). Standard `patch -p1` only succeeds with **fuzz 2** on `lib/config.h.in` plus offsets on `configure` (+6), `configure.ac` (+1), `e2fsck/unix.c` (+1 to +33), and `lib/config.h.in` (-12/-6).
> - **Regenerated autotools files:** `configure` in the repo is generated by GNU Autoconf 2.72 (`29.patch` includes hand-diffed/stale `configure` and `lib/config.h.in` hunks).
> 
> ### Build & Warning Sweep
> - **Host environment:** Linux x86_64, `libsystemd.so.0` (runtime) present, `libsystemd-dev` (`systemd/sd-device.h`) and `libblkid-dev` absent -> default `configure` selects private `lib/blkid` and `SYSTEMD_LIB=` (empty).
> - **Default `configure` + `make -j$(nproc) V=1 CFLAGS_WARN="-Werror"`:** Builds cleanly (0 errors).
> - **`make -C build/e2fsck e2fsck.static` (without `libsystemd-dev`):** Builds cleanly (`LIBSYSTEMD` is empty).
> - **`make -C build/e2fsck gcc-wall-new unix.o` (`-Wall -W` / `-Wextra`):** **FAILS warning-cleanliness** on the `#else` (no-`libsystemd`) path with two `-Wunused-parameter` warnings:
>   ```
>   e2fsck/unix.c:1406:37: warning: unused parameter 'ctx' [-Wunused-parameter]
>   e2fsck/unix.c:1406:54: warning: unused parameter 'dev_name' [-Wunused-parameter]
>   ```
>   Both parameters lack `EXT2FS_ATTR((unused))` (violating `AGENTS.md` coding conventions and breaking `-Wunused-parameter -Werror` builds on all non-Linux and non-libsystemd builds).
> - **Simulated `libsystemd` compile (`-DHAVE_SD_DEVICE_GET_PARENT_WITH_SUBSYSTEM_DEVTYPE` with mock `<systemd/sd-device.h>`):** Compiles with 0 new warnings under both `gcc` (`WFLAGS` and default `CFLAGS -Werror`) and `clang` (`-Wall -Wextra -Wshadow`). Note `e2fsck/unix.c:12` defines `_XOPEN_SOURCE 600`, which works only because `lib/config.h` subsequently defines `_GNU_SOURCE 1` via `AC_USE_SYSTEM_EXTENSIONS` (exposing `O_CLOEXEC` and `flock`/`LOCK_EX`).
> - **Manpage syntax:** `groff -man -Tutf8 -ww e2fsck.conf.5` exits cleanly with no warnings.
> 
> ### Unit & Regression Tests (on v4 applied to `maint`)
> - **`e2fsck` unit tests (`make -C build/e2fsck check`):** `tst_refcount`, `tst_region`, `tst_problem` — **ALL PASS**.
> - **Journal regression tests (`tests/j_*`):** **41/41 PASS, 0 FAIL**.
> - **`e2fsck` regression tests (`tests/f_*`):** **252 PASS, 0 FAIL** (`f_detect_junk` skipped due to no `libmagic`; multi-minute `f_large_dir` and `f_large_dir_csum` excluded).
> - **Edge-case functional tests:** Regular ext4 image (`-fn`, `-fp`), symlink to image (`-fn`), `E2FSCK_CONFIG` with `lock_whole_disk = false` and `true`, broken symlink (`RC=8`), and non-existent path (`RC=8`) all behave normally without spurious warnings.
> - **Standalone ASAN & deadlock verification:**
>   - Compiled minimal reproducer of v3/v4 lines 359–386 under `gcc -fsanitize=address`: **confirmed `AddressSanitizer: heap-use-after-free`** reading `whole_disk_devname` after `sd_device_unref(dev)`.
>   - Compiled forked parent-child `flock(LOCK_EX)` reproducer: **confirmed indefinite self-deadlock** (`EINTR` after 1s `SIGALRM`) when parent holds `LOCK_EX` and child opens the same file and calls blocking `flock(LOCK_EX)`.
> 
> ---
> 
> ## 5. Deep Technical Review of v4 (and v2/v3 Flaws)
> 
> ### Blocker 1: Heap Use-After-Free in `lock_whole_disk()` (v3 & v4)
> In `e2fsck/unix.c` (`02.patch:302-329`, `29.patch:359-386`):
> ```c
> 	r = sd_device_get_devname(whole_dev, &whole_disk_devname);
> ...
> 	fd = open(whole_disk_devname, O_RDONLY | O_CLOEXEC, 0);
> 	if (fd < 0) {
> 		com_err(ctx->program_name, errno,
> 			_("while trying to open %s for locking"), whole_disk_devname);
> 		sd_device_unref(dev);
> 		return -1;
> 	}
> 	sd_device_unref(dev);   /* <-- FREES dev, whole_dev, AND whole_disk_devname! */
> 
> 	while (flock(fd, LOCK_EX) != 0) {
> 		...
> 		com_err(ctx->program_name, errno,
> 			_("while trying to lock %s"), whole_disk_devname); /* <-- UAF! */
> 		close(fd);
> 		return -1;
> 	}
> ```
> In `libsystemd`, `sd_device_get_parent_with_subsystem_devtype()` returns a borrowed pointer owned by `dev` (no refcount increment), and `sd_device_get_devname()` returns a borrowed pointer to an internal string owned by `whole_dev`. Calling `sd_device_unref(dev)` before the `flock()` loop frees both `dev` and `whole_dev` (including `whole_disk_devname`). If `flock()` fails with any non-`EINTR` error (e.g., `ENOLCK`, `EOPNOTSUPP`, `EINVAL`, `ENOMEM`), `com_err()` dereferences freed heap memory. Empirically confirmed with ASAN. (Note: v2 did not have this UAF because `opened_path` pointed to a stack buffer or `dev_name`.)
> 
> ### Blocker 2: Permanent Self-Deadlock with `udevadm lock` / Callers Holding `LOCK_EX` (v2, v3, v4)
> - `lock_whole_disk` defaults to **`true`** and calls **blocking** `flock(fd, LOCK_EX)` without `LOCK_NB` or timeout.
> - `flock(2)` locks are associated with an **open file description**, not a PID. Opening `whole_disk_devname` inside `e2fsck` creates a brand-new open file description that conflicts with any `LOCK_EX` already held by a parent/ancestor process.
> - Any caller already following `https://systemd.io/BLOCK_DEVICE_LOCKING` by wrapping `e2fsck` with `udevadm lock --device=/dev/sda1 -- e2fsck -p /dev/sda1` — as well as installers, provisioning scripts, `systemd-repart`, storage managers, or older `util-linux < 2.25` `fsck -l` — will **permanently self-deadlock**: parent holds `LOCK_EX` and `waitpid()`s for `e2fsck`, while `e2fsck` blocks forever in `flock(fd, LOCK_EX)` waiting for parent.
> - While v4 added `e2fsck.conf`'s `lock_whole_disk = false` specifically acknowledging *"if another tool legitimately holds the disk"*, defaulting it to `true` breaks existing `udevadm lock` callers on upgrade, and there is not even a CLI extended option (`-E`) for a caller to opt out without overriding `E2FSCK_CONFIG`.
> 
> ### Blocker 3: Broken `SIGINT`/`SIGTERM` Cancellation — Proceeds Unlocked into Journal Replay (v2, v3, v4)
> The v2/v3/v4 changelog explicitly asserts:
> > *"No change needed for the Ctrl-C/EINTR concern: the SIGINT handler is installed before lock_whole_disk() runs and is not SA_RESTART, so a blocked flock() is interrupted and the existing E2F_FLAG_CANCEL check unwinds cleanly"*
> 
> **This is false.** Tracing `e2fsck/unix.c` after `lock_whole_disk()` returns `-1` on `EINTR` with `ctx->flags & E2F_FLAG_CANCEL` set:
> 1. `main()` has **no** check for `E2F_FLAG_CANCEL` / `E2F_FLAG_SIGNAL_MASK` after `lock_whole_disk()` (`unix.c:1490` / `29.patch:409`).
> 2. `git grep` confirms the **very first** `E2F_FLAG_SIGNAL_MASK` check in `main()` is at **`e2fsck/unix.c:1888`**.
> 3. Between `lock_whole_disk()` and line 1888, `e2fsck` proceeds **without the whole-disk lock** through:
>    - `try_open_fs()` (`unix.c:1533`) — opens the block device `O_RDWR | O_EXCL`,
>    - `get_backup_sb()` (`unix.c:1564`),
>    - `e2fsck_check_mmp()` (`unix.c:1757`),
>    - `e2fsck_check_ext3_journal()` (`unix.c:1776`),
>    - **`e2fsck_run_ext3_journal()` (`unix.c:1809`) — replays the entire journal and writes to the filesystem AFTER the user pressed Ctrl-C / sent SIGTERM**,
>    - `goto restart` (`unix.c:1824`), and
>    - `check_super_block()` (`unix.c:1887`).
> 4. Only at line 1888 does `e2fsck` finally notice `E2F_FLAG_SIGNAL_MASK` and call `fatal_error(ctx, 0)`, exiting with `FSCK_ERROR` (`8`, or `9` if modified) instead of `FSCK_CANCELED` (`32`), after already mutating the disk unlocked.
> 5. Also, `lock_whole_disk()` does not check `ctx->flags & E2F_FLAG_CANCEL` *before* calling `flock()`.
> 
> ### Blocker 4: Build System, `libblkid` vs `libsystemd`, and Distro Packaging Breakage (v3 & v4)
> 1. **Breaks `make e2fsck.static` whenever `libsystemd-dev` / `systemd-devel` is installed:**
>    - `e2fsck/Makefile.in` appends `$(LIBSYSTEMD)` (`-lsystemd`) to `STATIC_LIBS`.
>    - Fedora/RHEL/Arch and upstream systemd default builds do **not** ship `libsystemd.a` -> `e2fsck.static` fails with `cannot find -lsystemd`.
>    - Even on Debian where `libsystemd-dev` ships `libsystemd.a`, `configure.ac` sets `SYSTEMD_LIB=-lsystemd` instead of using `pkg-config --static --libs libsystemd`, omitting all transitive static dependencies (`-lcap`, `-lgcrypt`, `-llz4`, `-llzma`, `-lzstd`, etc.) -> `e2fsck.static` still fails to link. (`debian/rules:87` builds `e2fsck.static` by default!)
> 2. **Hard `DT_NEEDED: libsystemd.so.0` dependency on `e2fsck`:**
>    - Unlike `libmagic` (`lib/support/plausible.c`) and `libarchive` (`misc/create_inode_libarchive.c`), which use `dlopen()` by default in `e2fsprogs` (`configure.ac:1308,1356`), v3/v4 links `e2fsck` directly against `-lsystemd`.
>    - `e2fsprogs` is `XB-Important: yes` (`debian/control:194`), sits in initramfs/rescue environments, and builds `e2fsprogs-udeb` (`debian/control:141`) for debian-installer (which has **no** `libsystemd0` udeb). Direct linking is a major packaging regression.
> 3. **No `--with-systemd` / `--without-systemd` configure flag & no `PKG_CHECK_MODULES`:**
>    - Pure automagic detection with no way for distros, cross-compilers, `udeb`, or static builds to opt out when `libsystemd-dev` happens to be present on the build host (contrast `--without-libarchive` immediately below in `configure.ac:1315`).
> 4. **Why `libsystemd` instead of `blkid_devno_to_wholedisk()`?**
>    - Internal `lib/blkid` (`lib/blkid/blkid.h.in`) does **not** implement `blkid_devno_to_wholedisk()` (only `blkid_devno_to_devname()`).
>    - However, **system/util-linux `libblkid`** (used by virtually all Linux distros via `--disable-libblkid` and already linked into both `e2fsck` and `e2fsck.static` via `STATIC_LIBBLKID=\`$PKG_CONFIG --static --libs blkid\``!) has provided `blkid_devno_to_wholedisk()` since util-linux 2.18 (2010), and `configure.ac:1209-1218` **already** probes util-linux-only `libblkid` functions (`blkid_probe_get_topology`, `blkid_topology_get_dax`, `blkid_probe_enable_partitions`) inside `if test -n "$BLKID_CMT"`.
>    - Using `blkid_devno_to_wholedisk()` (or `dlopen("libsystemd.so.0")` if `sd-device` is strongly preferred) avoids adding a brand-new `libsystemd` dependency, keeps `e2fsck.static` and `e2fsprogs-udeb` working, and handles `sd*`, `nvme*`, `loop*`, `md*`, and `dm-*` via sysfs `/sys/dev/block/` just like `sd-device`.
> 5. **Stale generated files & compiler warnings:**
>    - `lib/config.h.in` fails `git apply` / zero-fuzz `patch`.
>    - Missing `EXT2FS_ATTR((unused))` on `ctx` and `dev_name` produces `-Wunused-parameter` warnings in `make gcc-wall-new` whenever built without `libsystemd`.
> 
> ### Major 5: Unconditional Locking in Read-Only (`-n`) Mode and Interactive Mode (v2, v3, v4)
> - `lock_whole_disk()` runs unconditionally even when `ctx->options & E2F_OPT_READONLY` (`e2fsck -n`).
>   - `-n` makes **no writes** and skips journal replay (`unix.c:1791`), so it cannot trigger the superblock checksum race at all.
>   - Running `e2fsck -n` on a **mounted** filesystem (explicitly allowed by `check_mount()` at `unix.c:257-268`) now takes whole-disk `LOCK_EX` and stalls `systemd-udevd` across **all** partitions of that disk for potentially hours, risking `udevadm settle` timeouts and interfering with live mounts/hotplug.
>   - Non-root users with read access only to a single partition (`/dev/sda1`, e.g., delegated device) but not `/dev/sda` get a noisy `com_err` failure (`Permission denied while trying to open /dev/sda for locking`) even during read-only `-n`.
> - `lock_whole_disk()` runs **before** the `!ctx->interactive` check (`unix.c:1492-1498`), needlessly blocking on `flock()` before immediately aborting with `"need terminal for interactive repairs"`.
> - In interactive mode (no `-p`/`-y`/`-n`), `e2fsck` holds whole-disk `LOCK_EX` indefinitely while waiting at a human `Fix<y>?` prompt, freezing udev for the entire disk until someone answers.
> 
> ### Major 6: `IN_CLOSE_WRITE` vs `close(lock_fd)` Ordering Race & Lost Events on `systemd 240–249` (v2, v3, v4)
> - `lock_whole_disk()` opens `whole_disk_devname` with `O_RDONLY | O_CLOEXEC`.
> - At exit (`29.patch:415-419`):
>   ```c
> 	ext2fs_close_free(&ctx->fs);
> 	free(ctx->journal_name);
> 
> 	if (lock_fd >= 0)
> 		close(lock_fd);
>   ```
>   `ext2fs_close_free()` closes the writable partition fd **before** `close(lock_fd)` releases `LOCK_EX`. (The same ordering also occurs in `check_if_skip()` at `unix.c:483-485`, where `ext2fs_close_free(&ctx->fs)` runs before `e2fsck_free_context()` and process `exit()` tears down `lock_fd`.)
> - Closing the writable partition fd immediately fires `IN_CLOSE_WRITE` to `systemd-udevd` **while `LOCK_EX` is still held**.
> - On **systemd v240–v249** (explicitly targeted by this patch's v240 API floor!), `systemd-udevd` **drops/skips** events when `flock(LOCK_SH|LOCK_NB)` returns `EAGAIN` rather than requeueing them (requeueing was introduced later around systemd v250+). Because `lock_fd` was opened `O_RDONLY`, closing `lock_fd` does **not** emit a follow-up `IN_CLOSE_WRITE` event — so `udevd` can completely miss post-repair updates (leaving stale/missing `/dev/disk/by-uuid/` symlinks).
> - Even on `systemd >= 250`, closing the RW fd before releasing `lock_fd` causes unnecessary `EAGAIN` backoff/requeue delays.
> - Note the subtlety that makes simple reordering non-trivial: `ext2fs_close2()` (`lib/ext2fs/closefs.c:508-521`) can mark the superblock dirty **again** to update `s_kbytes_written` and call `ext2fs_flush2()` -> `write_primary_superblock()` right before `close(rw_fd)`! So simply moving `close(lock_fd)` before `ext2fs_close_free()` would re-open the unlocked `write_primary_superblock()` window unless the final superblock write happens before unlocking.
> 
> ### Major 7: Performance Impact, NVMe/SSD Serialization, and Boot Stalls
> - Modern systems (`systemd-fsck@.service` + `util-linux fsck -l`) deliberately **avoid** serializing `fsck` across sibling partitions on non-rotational NVMe/SSD drives (`util-linux` checks `is_irrotational_disk()` and locks via `/run/fsck/<disk>.lock` rather than flocking the block device, specifically because of historical udev stalls in Freedesktop bug #79576).
> - Holding whole-disk `LOCK_EX` for the entire `e2fsck` lifetime:
>   1. Forces strict serialization of all concurrent `e2fsck` checks on sibling partitions of the same NVMe/SSD drive, regressing parallel boot times.
>   2. Blocks `systemd-udevd` from processing uevents on **all** sibling partitions of that disk for the full duration of a potentially hours-long `e2fsck` (causing `udevadm settle` 2-minute timeouts or 90s systemd `.device` unit timeouts during boot — the exact hazard documented in `master` commit `e9dad24e`).
> 
> ### Major 8: Architectural — Does Not Fix the Underlying Split Superblock Write in `lib/ext2fs/closefs.c`
> - Paragraph 1 of the commit message accurately identifies the proximate cause of the bad-checksum window: `write_primary_superblock()` (`lib/ext2fs/closefs.c:192-233`) splits superblock updates across multiple `io_channel_write_byte()` calls, landing modified fields before `s_checksum`.
> - When `fs->flags & EXT2_FLAG_EXCLUSIVE` is set (as in `e2fsck`) or when `metadata_csum` is enabled (where partial byte-range writes are inherently non-atomic with respect to `s_checksum`), taking the single-write `fallback:` path (`io_channel_write_blk64(fs->io, 1, -SUPERBLOCK_SIZE, super)`) writes all 1024 bytes in one `write()` syscall — eliminating the multi-syscall split window across **all** `e2fsprogs` tools (`e2fsck`, `tune2fs`, `resize2fs`, `debugfs`) on **all** platforms with zero new dependencies, zero deadlocks, and zero partition serialization!
> - Note: Whole-disk locking *does* address an additional window (suppressing intermediate `IN_CLOSE_WRITE` udev probes triggered when `e2fsck_run_ext3_journal()` closes and reopens the device at `journal.c:2030` and `unix.c:1822`, or during multi-step journal replay/repair). If whole-disk locking is still desired as defense-in-depth alongside fixing `write_primary_superblock()`, it should be revisited with:
>   - fixing `write_primary_superblock()` first (and/or avoiding unnecessary close/reopen churn),
>   - resolving whole-disk via `blkid_devno_to_wholedisk()` or `dlopen("libsystemd.so.0")` (plus `--without-systemd` if libsystemd is used, never breaking `e2fsck.static` or `udeb`),
>   - skipping locking on `E2F_OPT_READONLY` (`-n`),
>   - non-deadlocking behavior (e.g., opt-in or `LOCK_NB` fallback or CLI `-E` option, and scoping the lock tightly — e.g., around journal replay / superblock writeout rather than interactive prompts),
>   - proper `E2F_FLAG_CANCEL` handling right after `lock_whole_disk()`,
>   - fixing the `whole_disk_devname` UAF and unused-parameter warnings.
> 
> ### Minor / Other Observations
> - **Portability & devices:**
>   - `dm-*` (LVM/LUKS/dm-linear) and `md*` devices have `DEVTYPE=disk` in sysfs, so v3/v4 locks `/dev/dm-X` or `/dev/mdX` itself (matching `systemd.io/BLOCK_DEVICE_LOCKING` for standalone LVs/RAID arrays; `nvme0n1p1` and `loop0p1` resolve to `nvme0n1` and `loop0`).
>   - In containers/chroots with custom block device paths where `/dev/<DEVNAME>` returned by `sd_device_get_devname()` does not exist in the mount namespace, `open()` fails with `com_err` (v2 fell back to `dev_name`, v3/v4 do not).
>   - External journal devices (`-j <dev>`) are not locked.
>   - `goto restart` paths in `e2fsck/unix.c` (lines 1654, 1707, 1765, 1824, 2104) are all **below** `lock_whole_disk()`, so `lock_fd` is not leaked across restarts; `set_up_logging()` (`logfile.c`'s `log_dir_wait` `fork()`) runs **before** `lock_whole_disk()` (`unix.c:1453`), so the daemonized log child does not inherit `lock_fd`; `badblocks` (`popen()`) closes `lock_fd` on `exec` thanks to `O_CLOEXEC`. (Good!)
> - **Commit message & docs nits:**
>   - Commit message says "`e2fsck.c` only compiles in the locking code" — actual file is `e2fsck/unix.c`.
>   - Notes in v4 (`29.patch`) copy-paste the v2 Lore URL for `v1:`, `v2:`, and `v3:`.
>   - `e2fsck/e2fsck.conf.5.in` omits critical operational caveats (sibling-partition serialization, `-n` read-only behavior, `udevadm lock` deadlock).
>   - No unit or regression test included (per `AGENTS.md`).
> 
> ---
> 
> ## 6. Recommended Action
> 
> 1. **Drop** Messages **01** (v2, superseded), **02** (v3, superseded), and **30** (exact duplicate of 29).
> 2. **NACK / Request major rework** on Message **29** (v4):
>    - Point out the concrete bugs that must be fixed (heap UAF on `whole_disk_devname`, `udevadm lock` self-deadlock with default-on blocking `LOCK_EX`, broken Ctrl-C/`SIGTERM` handling proceeding unlocked into journal replay, `e2fsck.static`/`udeb` breakage from direct `-lsystemd` linking, `-Wunused-parameter` in `gcc-wall`, stale `lib/config.h.in`, `-n` read-only locking, `IN_CLOSE_WRITE` close ordering on systemd 240–249, and NVMe/SSD serialization / `udevadm settle` stall risks).
>    - Strongly recommend addressing the underlying split-superblock-write bug in `lib/ext2fs/closefs.c` (`write_primary_superblock()`) first, and if whole-disk `flock` is still pursued, switching to `blkid_devno_to_wholedisk()` (or `dlopen`), avoiding `e2fsck.static` breakage, scoping the lock safely (not during `-n` or interactive prompts, and without deadlocking `udevadm lock`), and rebasing cleanly onto current `maint`/`master`.

Thanks, Ted.  I've addressed the blockers that are flagged and will post v5.
