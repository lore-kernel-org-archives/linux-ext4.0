Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=18.9.28.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797219302;
	b=oIa6GEmAy3cizzI3w61vqi3iYXauCWTmU9KSmhRmDytTDhHmXFDKD1wHoMV8omOyyxit
	 TmVJS7tthVFpUTxWdyO3Cl57ZDe/HKsHxUtboBva6rIEVuF1q8PJjKPJxx1iCeFv1L+Q/
	 ZiGNxe+GDrOSasDE8tA55q0e7IsR9u+pElrodFFhhmTobixQAkfHTEjGA0Mdhhfh/Efhh
	 /Prysg3be41g201+hL3DLSWqeRIehfDBghj5blLHBAyz5OqoHXAMaFnryyo35Qo2qaSJq
	 LE21UuuAl87T5CE/TVh04avAeNR9tHZI1mncR5xbx2fvxbvwq/dysFc1h+WY3HUkOhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219302;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=1gPoBic/8GVHEkvi2qt66UYVIoLVpgqM4OP+mrz/JIE=;
	b=cOXfb8QZOlxA5ZfZP1VT8gkH1/GzfO3x//8nurOOZuwZUcl5rsf38Jlz7HWR3oz/52xw
	 4ce7z+62nOjXNV41P3cqiY3e6gr9I/2JcY2Yd0cZiHloI4buGW6606JEq8bIXeBBfiFDr
	 GrnZX4IrMsAwzxVakPe47BedfcpVLltrj9TTbOW3RPN/gNDZzc9N8bnIUT1Vw6Wal1zJg
	 bBXFHW3u40N51BavlcwIKim+kp7+VluAJl3e2V64Cja3WyItkZLMUAHyUhdHbp3eqssxO
	 AV24ICd9htW2LX9Ytzoeo9oEUSKEM40gK/Fi+JX38iQ5VIEPpNcXUd0P6YeZhxYTS2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mit.edu;
	spf=pass smtp.mailfrom=mit.edu;
	dkim=pass header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=VcTkeyk3;
	arc=none smtp.remote-ip=18.9.28.11
Received: from outgoing.mit.edu (outgoing-auth-1.mit.edu [18.9.28.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE98D606A31D
	for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 03:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE98D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=VcTkeyk3
Received: from macsyma.thunk.org (pool-173-48-102-67.bstnma.fios.verizon.net [173.48.102.67])
	(authenticated bits=0)
        (User authenticated as tytso@ATHENA.MIT.EDU)
	by outgoing.mit.edu (8.14.7/8.12.4) with ESMTP id 6BE3YvWK015097
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 22:34:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mit.edu; s=outgoing;
	t=1797219298; bh=1gPoBic/8GVHEkvi2qt66UYVIoLVpgqM4OP+mrz/JIE=;
	h=Date:From:Subject:Message-ID:MIME-Version:Content-Type;
	b=VcTkeyk3mivUBjz58ef+tYlbEQeA1IkiuWlkbHPnG9SrNpvYSBdNZUK0oMluWLhAS
	 lgR0PnU/3n+JjXBBx+BwxcYRi2XLNEggykeH3Qb17RNX/rQbAbAGLuZNI00zSmEyWf
	 iHnNFnGHIvI/hjs4BDTp+nXivJXOR3fsKA0hruIJ0hKLB+GUQtBUrvQOaqVlF0hYWV
	 C3bEpMPpLzEG8X4k12KuHi1i+u+8vACOm3A6VzycA9/v5WDUAs5Lqoi5wYqU7fnebv
	 dZr8Xews5yGuKPr14xgnfqZrZOzpUw7ROGIIGRBgPzbg1Yc9dAT+bptDLszD0lVlnQ
	 JLF291UCjd11Q==
Received: by macsyma.thunk.org (Postfix, from userid 15806)
	id 17D9A2C86ECC; Sun, 13 Dec 2026 22:34:57 -0500 (EST)
Date: Sun, 13 Dec 2026 22:34:57 -0500
From: "Theodore Tso" <tytso@mit.edu>
To: Matthias Goergens <matthias.goergens@gmail.com>
Cc: linux-ext4@vger.kernel.org
Subject: Re: [PATCH e2fsprogs 0/2] e2fsck: fix a self-deadlock that hangs
 fsck on corrupt images
Message-ID: <ax9gghBOkLg5HCQD@mit.edu>
References: <20260922110435.1528332-1-matthias.goergens@gmail.com>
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
In-Reply-To: <20260922110435.1528332-1-matthias.goergens@gmail.com>

Thank you for your contribution!

Apologies for not getting to this until now.  As it turns out, since
you sent your patches, I've added LLM-authored unit tests for all of
lib/ext2fs, and while it was creating the unit tests, it found quite a
few bugs as incidental findings.  This included the issue that you've
reported. which was addressed by commit 09ce957b ("libext2fs: fix
deadlocks when writing back the unix_io cache fails").

For the record, my agentic-assisted review did find a few issues with
your patches:

- **`#1` Superseded & Buggy:**
  - Does not apply to `maint` because `09ce957b` (`libext2fs: fix deadlocks when writing back the unix_io cache fails`) already fixed this in both `maint` and `master`.
  - `unconditionally drops `mutex_lock(data, CACHE_MTX)` before `goto retry;`, **breaking `FLUSH_NOLOCK` callers** (`shrink_cache`, `grow_cache`, `unix_set_blksize`) with unlocked cache scans and double `mutex_unlock()`.
 - **misses the `BOUNCE_MTX` deadlock / lock-order inversion** in `unix_set_blksize()` (verified: applying `#1` to `09ce957b~1` still deadlocks `tst_unix_io`'s `test_flush_write_error_threads`).

- **`#2` — Drop (Redundant & Defective):**
  - Redundant with `test_flush_write_error_threads()` in `lib/ext2fs/tst_unix_io.c` (added by `09ce957b`).
 - **Can hang the test suite:** when `timeout -v` is unavailable, falls back to unbounded `TIMEOUT=` instead of skipping; also probes `timeout -v` without probing `-k`.
 - **Fragile indirect trigger:** relies on an unintended side effect where read-only `e2fsck -fn` attempts to write dirty blocks (`EBADF`) and prints `FILE SYSTEM WAS MODIFIED`; if `-n` stops dirtying blocks, the test silently stops exercising the lock path.
  - Ships a 695-byte binary fuzzed `image.gz` (replaceable with three `debugfs set_bg` commands on a 256-block FS, violating `AGENTS.md`), does not compare the transcript (only exit status), has a 113-char `name` file.

Cheers,

					- Ted
