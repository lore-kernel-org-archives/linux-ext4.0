Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797084945;
	b=itBLb6gPqYxrrMjoJJ7ztK3fbuPS99Scx/s8+0OlHmBQ1tdq+ZbEyUk4KjN/qFi961Jo
	 FQT462x5dzbA4rgf2hrsa8tJ5cFWzhap28FKJcBODuKHa+TC1MPNPto6e3lve6zy0NGob
	 Uq7uz2ugQjM11mAuYctP3O38OwAAw/zma6fEpGoYVPUqLIR/Zm33Cvu1Str5CaVbQOcsl
	 JGXJZ9ZM4Synza0lYq7rTV7svvnENtO0VqUBZ7Bx/N1zQ1zFhCBst6lTjzXMOFJbiVwGo
	 coJ1x42svHBY6MYj/bUCGLsbnS8AZvuG5M7wCSfZ31RwBR49E33VyUffGr9rLvJ6M1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084945;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eNgpo98OCqmKMiF5CkPPDwaZTwCVlrKt0fNlM8NRx3Y=;
	b=KSwL81modp39iY7vTS/nW9o68a+qHq0FjJ+qnqDMLul/qA8vL5Rj8TnpjUYT35otQ+Ly
	 WeATvK52/xYPNThVAEH6Gpi5Yith+xpoltkjsJWFQvexewxQbe8n9FSprrKdsRyMNmo5I
	 0CgehhKtFTzomWR+a4ZeNmSK7wdJLYGqzp6X6z1kG8O+fpMG6YLosXzQtwKFcyLjvl5KH
	 9S4N4T6EdExvtcUUmrxg/BO4QJeqdTLlQWwrWit0/JjCZmkZWSFp2f7JBCPY2lceyWL1D
	 ndA9Apg67nRYVPKcUzZZmHwm7i9h29pdwhMobcw70r7ok9k0t3krd5NCBf1EGjGxoZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M7kjjshc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA0EC606A31A
	for <linux-ext4@vger.kernel.org>; Sat, 12 Dec 2026 14:15:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M7kjjshc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 595EA1F00936;
	Sat, 12 Dec 2026 14:15:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797084945;
	bh=eNgpo98OCqmKMiF5CkPPDwaZTwCVlrKt0fNlM8NRx3Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M7kjjshc7FshsSfRRnHTGdgPdazKB4zBPI9EICbdyw4UPaG8KCvg+C3f5twfe8nEM
	 2+g9GSZvX8wSblE1CmvjMWC6VSXniHErW3rK+oD65sVnyM4w/VOCuIzDvoNH3C8McX
	 kZrM1r2uT3zM/eBFyziuldYYlrPG1Q3j5TQc1oONHF9llvw1cgWCT9hu+Oc3QS5e8r
	 q/rADGIVQBuV4hV0BMPStDybotP/JDol/K/7Qb2+GnN9rcHfxuXJJjoMsZLrcClG68
	 HmQ3B6EIvK0nMBvndS3DTQdf40aZ5GPv1uY5Q4R3r2AydkPaOsXstuBKfJgCANfm4w
	 bZsplnDZDCU5w==
Message-ID: <sashiko-outbox-265644@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] generic: kill a truncate just before it zeroes the EOF
 block
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christopher Lusk" <clusk@northecho.dev>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261212-generic-kill-zeroing-v1-1-8d0a02d26aba@northecho.dev>
References: <20261212-generic-kill-zeroing-v1-1-8d0a02d26aba@northecho.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 14:15:44 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] fstests: generic/816 fails on ext4 data=3Djournal as sync_range
  skips writeback
- [Medium] generic/816: post-remount data check passes on empty or short
  file
- [Medium] generic/816: hardcoded 8192-byte file inlined by Btrfs on
  16K/64K pages
- [Low] generic/816: poll loop ignores child exit and leaves stale PID
  in _cleanup()
--

commit 23ec2087c6f88570d073daa5111f3f69c2a9985e
Author: Christopher Lusk <clusk@northecho.dev>

generic: kill a truncate just before it zeroes the EOF block

This commit adds a new fstest, generic/816, that suspends a dm-delay
device to keep EOF block writeback in flight, kills a shrinking truncate
while it waits on that writeback, and checks that the filesystem remains
writable and data below the new EOF stays intact.

> diff --git a/tests/generic/816 b/tests/generic/816
> new file mode 100755
> index 0000000000000..4f8a1d16888ed
> --- /dev/null
> +++ b/tests/generic/816
> @@ -0,0 +1,101 @@

[ ... ]

> +file=3D$SCRATCH_MNT/file
> +$XFS_IO_PROG -f -c "pwrite -S 0x58 0 8192" -c fsync $file >> $seqres.full
> +
> +# Dirty the file again and start its writeback with the device suspended=
, so
> +# that the writeback stays in flight until the device is resumed.
> +$XFS_IO_PROG -c "pwrite -S 0x59 0 8192" $file >> $seqres.full

[Severity: Medium]
Can this hardcoded 8192-byte file cause spurious failures on Btrfs with
16K or 64K page and sector sizes?

With -o compress, the 8192 repeated 0x59 bytes fit in one sector, so
btrfs_run_delalloc_range() -> run_delalloc_inline() inlines the extent
into metadata and immediately ends writeback without submitting a bio
to dm-delay.

The truncate then never enters D state and the test fails.  Sizing the
file to at least twice the larger of block size and page size avoids
single-sector inlining.

> +$DMSETUP_PROG suspend --nolockfs $DELAY_NAME || _fail "suspend failed"
> +$XFS_IO_PROG -c "sync_range -w 0 8192" $file || _fail "sync_range failed"

[Severity: Medium]
Will sync_range -w fail this test on ext4 mounted with -o data=3Djournal?

SYNC_FILE_RANGE_WRITE uses WB_SYNC_NONE, so ext4_do_writepages() skips
committing the running jbd2 transaction.  Uncommitted journalled buffers
only have BH_JBDDirty set, so ext4_bio_write_folio() submits no bio and
immediately ends writeback.

The truncate then finishes without entering D state, and the test spins
for 10 seconds before failing instead of passing as a control.
Excluding data=3Djournal with _exclude_scratch_mount_option would avoid
the false failure.

[ ... ]

> +$XFS_IO_PROG -c "truncate 100" $file &
> +pid=3D$!
> +for ((i =3D 0; i < 100; i++)); do
> +	state=3D$($AWK_PROG '{ print $3 }' /proc/$pid/stat 2> /dev/null)
> +	[ "$state" =3D D ] && break
> +	sleep 0.1
> +done
> +echo "truncate state after $i polls: $state" >> $seqres.full
> +[ "$state" =3D D ] || _fail "the truncate did not block on the writeback"

[Severity: Low]
What happens if the backgrounded xfs_io exits early without blocking in
D state?

Running awk and sleep in the loop lets bash reap the exited child,
removing /proc/$pid/stat and releasing the pid.  Because the loop
ignores an empty or Z state, it stalls for 10 seconds, and _fail leaves
pid set so _cleanup() runs kill -KILL $pid on a stale pid as root.

Breaking when state is empty or Z, reaping the child if needed, and
clearing pid before calling _fail avoids both the stall and signaling a
recycled pid.

[ ... ]

> +# The data below the new size must be intact.
> +_unmount_delay
> +_mount_delay
> +[ "$(head -c 100 $file | tr -d Y | wc -c)" =3D 0 ] || \
> +	echo "data below EOF changed"

[Severity: Medium]
Does this check silently pass if $file is empty or shorter than 100
bytes after remounting?

The file size is only checked before _unmount_delay, and tr -d Y only
counts non-Y bytes.  If on-disk recovery leaves fewer than 100 bytes,
head -c 100 outputs those bytes, tr -d Y outputs nothing, and wc -c
prints 0.

Checking [ "$(head -c 100 $file | tr -cd Y | wc -c)" =3D 100 ] (or
re-checking stat -c %s $file after remount) verifies both the length
and contents.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-generic-ki=
ll-zeroing-v1-1-8d0a02d26aba@northecho.dev?part=3D1
