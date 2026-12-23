Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798055908;
	b=kMUJYLb05QMb/ZcAb2vIwu1ETcP+tu6Hr/oyfZjf7njhJ0YEeSMeripVYy50jXFdcZ4N
	 Q7TEQpCzVELzeXNXjjr+3WJMrmmkxqRVsJKzYbihUwKmXk1lZgbc1CJxPLxFxELX18joz
	 oGRvyg6Ri/cUjMa/GrL9RJKfYFU1iE15vAqGPVfdafpVnUJLQ8qsQFHUO7rWd+zxJboYt
	 mw1phDzOuQeszy1p7xg3Ud8LZvO5yU/Hr2kxeEwfc50zknfxV+t0r7fOq1oO5fLrlU3/a
	 1V272RIeSA8w9a0drtmoC/1Iwz6Wqvt1+VPigLmNcgTbVSkx5MauaJALbIUNQVQmnAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798055908;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4lyOcZmjvS68NvUBvGUmT4QtcwTbYVGWN5pmri70Z9I=;
	b=jLxG0Su0RCbwexu+FEphdBFeNnf9IS6KttmxPG1x+ubkCb5rERl6nABdqorrL0R+7ZgC
	 LDjcyHfUrLV29uy9z/7S9paraH4TJW93baNU5CW9IwDVJPPWoM5MyfsRWc5+nthgK9WD4
	 QSIW+P6RGb3WpjEf4lu362+vi/3DUuPRCLFiJALd6zK8J/dt6VHrJnmCHlPvOaDusurSq
	 q8fmaDW0r2dYQWS0Ib0gQKZXC+vj0zTBN8QtEkAoEGsntL8EJOpKV1Kahe+MVQQ4odQJV
	 2Q7wApSOCKFvbdXK62+zCYKcgJXGYN6qOSjVIERwHD5UVpNc0i/LAvDOWDwgm9o6ZQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G3nUfww1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A8E4606A31F;
	Wed, 23 Dec 2026 19:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G3nUfww1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 748B91F000D9;
	Wed, 23 Dec 2026 19:58:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798055907;
	bh=4lyOcZmjvS68NvUBvGUmT4QtcwTbYVGWN5pmri70Z9I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=G3nUfww1SOf9vUf3TYohYqJjFOl1RgqJtDwTdZxBwktzU8k6A8qHuEuDe7wbvLm5J
	 AU8LNnuPN1QQtywazX5GhX3wF8RCPCSL9DmO4j1O/I5fsZFuxAn2dKFAs43/O3wUl5
	 hvjwRMKih3JvbidP6VXlOepsoKHjAliOIXWOoNoa4X2rHY2DCJDm3QwGycIcMzr0Rb
	 dPGb0I28k8GE26aWt7h2k3Q851TU4BcQhnGcYguXfSBe+tpXRYBTAU/MiUKCPm0OSG
	 pK+m76eRKsYV/0KeOW4asnAjJUinkFcydlYU7m7dBMfjpYKs1GtZv04btoNh9mgMBW
	 7PVmVsA9s1UTQ==
Date: Wed, 23 Dec 2026 11:58:25 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Shawn Shao <shawnq1@163.com>
Cc: fstests@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-ext4@vger.kernel.org, fsverity@lists.linux.dev
Subject: Re: [PATCH v2] generic/574: test mixed sparse-hole fs-verity reads
Message-ID: <20261223195825.GC6642@quark>
References: <20261223070343.728073-1-shawnq1@163.com>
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
In-Reply-To: <20261223070343.728073-1-shawnq1@163.com>

On Wed, Dec 23, 2026 at 07:03:43AM +0000, Shawn Shao wrote:
> Extend generic/574 with mixed sparse-hole layouts. Read a hole between
> mapped filesystem blocks and a tail hole after a mapped prefix, and corrupt
> the corresponding Merkle leaf so both paths must report EIO.
> 
> Lay out the holes at filesystem block boundaries and use FSV_BLOCK_SIZE for
> the Merkle tree. This lets the common helper select a supported verity block
> size and allows an external MKFS_OPTIONS value to test 1 KiB ext4 blocks.
> Signed-off-by: Shawn Shao <shawnq1@163.com>

Add a blank line before Signed-off-by.

Also consider briefly explaining the motivation for testing mixed
sparse-hole layouts, such as what verification edge case or bug this
covers.

The note about FSV_BLOCK_SIZE and external MKFS_OPTIONS is already how
generic/574 works in general, so it can be dropped or tightened.

>  tests/generic/574 | 44 ++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 44 insertions(+)

This patch updates the output printed by the test but does not update
generic/574.out, so it now always fails.  It is not plausible that this
patch was tested.

> +mixed_sparse_hole_test()
> +{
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
> +		truncate -s $file_len "$fsv_orig_file"
> +		dd if=/dev/zero of="$fsv_orig_file" bs=$fs_block_size count=1 \
> +			seek=0 conv=notrunc status=none
> +		if [[ $layout == interior ]]; then
> +			dd if=/dev/zero of="$fsv_orig_file" bs=$fs_block_size count=1 \
> +				seek=2 conv=notrunc status=none
> +		fi
> +		cp "$fsv_orig_file" "$fsv_file"

$fsv_orig_file is only used to copy into $fsv_file and is never compared
or read again.  You can write directly to $fsv_file instead, which is
simpler and avoids relying on cp's sparse-file handling.

> +		_fsv_enable "$fsv_file" --block-size=$verity_block_size
> +		digest=$(_fsv_digest "$fsv_file" --block-size=$verity_block_size)
> +		hash_size=$((${#digest} / 2))

_fsv_digest returns <alg>:<hex>, not just <hex>.  For SHA-256,
${#digest} is 71 instead of 64, so hash_size evaluates to 35 instead of
32.  For SHA-512, it evaluates to 67 instead of 64.

Strip the prefix first, e.g. using:

	digest=${digest#*:}
	hash_size=$((${#digest} / 2))

Also, please add a brief comment noting that hash_offset assumes a
single-level Merkle tree where the leaf level starts at offset 0.

> +		hash_offset=$((hole_block * fs_block_size / verity_block_size *
> +			    hash_size))
> +
> +		# Corrupt only the Merkle leaf entry for the hole at block 1.
> +		printf X | _fsv_scratch_corrupt_merkle_tree "$fsv_file" \
> +			$hash_offset

Overwriting a single byte with X without checking its original value has
a 1/256 chance of being a no-op, since Merkle tree hashes are
pseudorandom.  As noted in the comment in test_block_size(), please
overwrite at least 5 bytes instead, e.g. printf XXXXX.

- Eric
