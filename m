Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798657299;
	b=xyD34OAWRJ2yMrSPxU08i8lBDqqIGZyx6PTRtvafHgnBMuhawczGGBohEAn2uAS/DBYD
	 i608ZwrqbGtuvFHIUz/EHj+hY0uAxX6+yd3GT6MRbN0o9MBGv48Sy86+CZR6KbUPBdoPO
	 Y/4rm+Ta2bDZOt2Feg9duVB+6+77vfll0Nydlg3F+6HEkkhZjCR/tawzvJ3JyfXfgLGFM
	 cPgsCeBN1JNyPsuT7ZBwd6iR7MBa6jb68y1HH4wrVIJ0B+GPwqj43tvfH08SZMoD7kW8M
	 zbplHIKvdWS4zutbCEIvH6t5qkjnhriecCkPPVHo1rTrwymB0zz+vEgwtagFmzF6TOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798657299;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UTXo6jkSnELfDIkBOI37GMqoiVXUFeKsNokw7NVszeM=;
	b=tGFXYDw0gU96ZfCSKZdYGfKnneUtzSLznHsyRgggpNZstTSiE2XsLlnWHxMc/l+PJ1Ux
	 pO2igrqsRACIRrDW1Z7hBRdfdUDDWY7hx5Q5yNnVskLyVZaOvp8zYiwkfsf6BsOGIo4Yd
	 sva4lLI3mxh4uDp2dcq2AwuSL/BlE2ymAVDzwh14wB00TIquhnqfPSHJib/JqmvUtqqcd
	 xDSaM7NtMeMPgR+juEPMdlqeL31IGaY7h9BWufnORioGesNpMxdfbw53pXQVdm5uVuwd5
	 j1HBTL+mntSm3fNIXS9edjMDxh+rxV/N9CHgv07AhY8P3plo3QCGtIV7r5tQI4+NqSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TCz7mTi9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A922606A31F;
	Wed, 30 Dec 2026 19:01:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TCz7mTi9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0B041F000DB;
	Wed, 30 Dec 2026 19:01:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798657299;
	bh=UTXo6jkSnELfDIkBOI37GMqoiVXUFeKsNokw7NVszeM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TCz7mTi9xt47+H83Bs6CRUGcqVwlnl0OLpl3fNhn6dqpAg4QJZ+cbiqX7ZSvYXCct
	 j4gdDdJKBY1U0dSBQQAMu1O1DO9KG9x66MSA1zLhAJ1TkCOm4r4LyCeynp1frp5Gs5
	 EOIz1QE+/nnlhkFg3Xwy/38A909Xfy1dDZh8AbYXk5dPsebb7DB53O8OF7juyxlL4N
	 zCNjzQQ5kSZZTCHFqeP3QvCpihIWGhP1DWjbUNxv0Vj1ky0mQHiZabMYf5TMsFP26x
	 Z+Wr3hgXvvDG+sQjWlmRW/Wc6MtHjve4Ul1ivxoJQuw3Ycl+QVu0C05BN1KIDjnCRN
	 2G0MjgE+pxsIw==
Date: Wed, 30 Dec 2026 11:01:37 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Shawn Shao <shawnq1@163.com>
Cc: fstests@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-ext4@vger.kernel.org, fsverity@lists.linux.dev
Subject: Re: [PATCH v3] generic/574: test mixed sparse-hole fs-verity reads
Message-ID: <20261230190137.GD2498@sol>
References: <20261225103910.2552752-1-shawnq1@163.com>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261225103910.2552752-1-shawnq1@163.com>

On Fri, Dec 25, 2026 at 10:39:10AM +0000, Shawn Shao wrote:
> Add mixed sparse-hole layouts to generic/574. A leading data block followed
> by a hole tests ext4's mapped-prefix path, and a later data block exercises
> the generic fallback for an interior hole.
> 
> Corrupt the Merkle leaf hash for the hole and require reading that block to
> fail with EIO. Use the digest length and supported fs-verity block size to
> locate the hash.
> Signed-off-by: Shawn Shao <shawnq1@163.com>

Please add a blank line before Signed-off-by.

It would also help to briefly explain the high-level scenario in the
commit message: when a folio contains both mapped blocks and holes, such
as with fs_block_size < PAGE_SIZE or large folios, the filesystem must
still verify the hole blocks rather than only verifying mapped ranges.

> +mixed_sparse_hole_test()
> +{

How about calling this from test_block_size() whenever block_size <=
fs_block_size and the leaf hashes fit in a single Merkle tree block?

That would also cover sub-fs-block Merkle tree block sizes and avoid
changing tests/generic/574.out.

> +	local fs_block_size=$(_get_block_size "$SCRATCH_MNT")
> +	local verity_block_size=$FSV_BLOCK_SIZE
> +	local file_len=$((fs_block_size * 4))
> +	local hole_block=1
> +	local hash_size
> +	local hash_offset
> +	local digest
> +	local layout
> +
> +	for layout in tail interior; do
> +		rm -rf "${SCRATCH_MNT:?}"/*
> +		echo "Testing $layout hole verification" >> "$seqres.full"
> +		truncate -s "$file_len" "$fsv_file"
> +		dd if=/dev/zero of="$fsv_file" bs=$fs_block_size count=1 \
> +			seek=0 conv=notrunc status=none
> +		if [[ $layout == interior ]]; then
> +			dd if=/dev/zero of="$fsv_file" bs=$fs_block_size count=1 \
> +				seek=2 conv=notrunc status=none
> +		fi

Consider writing non-zero bytes to the mapped blocks and verifying that
reading the uncorrupted file after _scratch_cycle_mount succeeds and
returns the expected contents.

As proposed, the test never reads the uncorrupted file from disk.  So a
filesystem bug that makes mixed sparse-hole verity reads always return
EIO would result in the test still passing.

A leading-hole layout where block 0 is a hole and block 1 is mapped
would also be worth covering.

> +		_fsv_enable "$fsv_file" --block-size=$verity_block_size
> +		digest=$(_fsv_digest "$fsv_file" --block-size=$verity_block_size)
> +		digest=${digest#*:}
> +		hash_size=$((${#digest} / 2))
> +		hash_offset=$((hole_block * fs_block_size / verity_block_size *
> +			    hash_size))

Calling _fsv_digest inside the loop re-hashes the file in userspace on
every iteration just to get hash_size, and an error there would silently
leave hash_offset=0.

Passing --hash-alg=sha256 to _fsv_enable and setting hash_size=32, as
generic/624 does, is simpler and safer.

> +
> +		# Four data blocks fit in one Merkle block; corrupt block 1's hash.

Also, the comment above is inaccurate when fs_block_size >
verity_block_size, where the file has more than four verity blocks and
hash_offset is the first verity block of filesystem block 1.

Please clarify the comment and check that the leaf level actually fits
in one Merkle tree block so offset 0 is guaranteed to be level 0.

> +		printf XXXXX | _fsv_scratch_corrupt_merkle_tree "$fsv_file" \
> +			$hash_offset
> +		if dd if="$fsv_file" bs=$fs_block_size skip=$hole_block count=1 \
> +			status=none of=/dev/null 2>$tmp.err; then
> +			echo "Unexpectedly read corrupted $layout hole"

Starting the read at skip=$hole_block only includes block 0 in the same
folio when fs_block_size < PAGE_SIZE. When fs_block_size == PAGE_SIZE,
even with large folios enabled, starting at page index 1 skips block 0
and cannot allocate an aligned multi-page folio covering blocks 0..3.

Since only the hole's Merkle hash is corrupted, reading the full file
from offset 0 with cat "$fsv_file" >/dev/null would exercise both
sub-page blocks and multi-page readahead while still failing if and only
if the hole is verified.

Testing mmap via _mread and direct I/O as well, matching
corruption_test(), would also make the coverage consistent with the rest
of generic/574.

- Eric
