Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003811;
	b=xMyVHRIWCRjcBVRUkOW5aT/Wj3xfX/OHfp+STSqdhVG6S/sIDCgzThNYbSNOmfGQzpeq
	 1IvMTNX3/hi0Be5QfhRtgRLdfbuq/yTLZubBHOlRV+2vtLR4dodl3tRVBLJ1cqX8TRUpu
	 rWIJlwc960tuqNuctNoyYKBV9rqDAKcHpQ8WzKyuULVemiqPjSWR9BEQt2SWKFM5r8ItM
	 rQZVyEbFrKhN/5nZ5rDTOBc27jHDpcyH/85IVaRFct/zwqbZczeT5v5SCw8zWyamFDPel
	 o2JI/twxXtbKNzz0KOsAuExaOIehmvFM1t4gCRB1dNZsl62gbHMw7ruUCHhTGKan2mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003811;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=pqyq+LLkp5hFTclwu9sClileAVnXG9fpHNYZMKv5f14=;
	b=V53DV75s4IQDZqjBl2Shj7FYIz7HtKpFRfNTm831e/Ia1SwqLkouqc5ar6go5DZCYcji
	 SbxOntJG317oi7qS0OWptv4SlliKrfgF4CiYo2ba5bcAHIAqkWpF5/UyxUqye7o8XBW2v
	 m1uwIIOiL0m/5nuV2yBLHig1sTzQ11LTednG/oNDrOuBf3gW189z8wlU+YxL/OLQL8Vh1
	 htYhuI6JySIF7uxn7S0G8/zRNd2c59z5hSQAHO6q4mDqbhVO1xAr6+M0Lo/6IDqvkpWiT
	 3qMlce0E/dYy8yIDbUk23B1uTBdtj6XIQL8kpIUtTkjivZ9RfPlHKnIRimnmtWBjSdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KyMGqnYK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6BDB606A31A;
	Fri, 11 Dec 2026 15:43:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KyMGqnYK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C366C1F01562;
	Fri, 11 Dec 2026 15:43:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003811;
	bh=pqyq+LLkp5hFTclwu9sClileAVnXG9fpHNYZMKv5f14=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KyMGqnYKGf0c/6/83yFAqtnOh3ygF26DfdQahKdrnquH/rim71UlK+yQnpJhVAUAn
	 ZvFuL0jinkDKPf5yvPP7uJABnnjc9nyK5bacpua43WNHFuNNZ6SVHTNa1pPiXNqReV
	 0ag6N7zoul1sRvuBcQ+Wkbbic8bG45RCd5/+MCE0O3R/CvVCw3Q3+XCgw9iskTlcR1
	 svbkSleTnPR624zJp+QuJm2UbSAWOSdi5twpgBEdxxX6jwApgXFmmC6LvsfqWIYifx
	 W0lDqoSExHDthb+/FXknRlzaeUVC+mz7hef1VDD5x4hQIWoys7yUjJW7MOVzTDry2v
	 T1IdBDx8LErLA==
Date: Fri, 11 Dec 2026 23:43:22 +0800
From: Zorro Lang <zlang@kernel.org>
To: Ding Feng <dingf3ng@gmail.com>
Cc: fstests@vger.kernel.org, linux-ext4@vger.kernel.org
Subject: Re: [PATCH v2] generic: punch a hole past EOF over preallocated
 blocks
Message-ID: <axwVLZKAuoaINVc0@zlang-mailbox>
Mail-Followup-To: Ding Feng <dingf3ng@gmail.com>, fstests@vger.kernel.org, 
	linux-ext4@vger.kernel.org
References: <20261203115229.50163-1-dingf3ng@gmail.com>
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
In-Reply-To: <20261203115229.50163-1-dingf3ng@gmail.com>

On Thu, Dec 03, 2026 at 07:52:29PM +0800, Ding Feng wrote:
> Blocks that fallocate(FALLOC_FL_KEEP_SIZE) allocates past EOF should be
> freed by a later FALLOC_FL_PUNCH_HOLE over them; fallocate(2) says whole
> blocks in the range are removed. XFS and tmpfs do so. ext4 returns
> early for a hole that starts at or past i_size and leaves them allocated.
> 
> Write one block, preallocate 16 blocks with KEEP_SIZE, punch the 15
> blocks past EOF, and check with fiemap that no extent is left there, and
> that the size and the data below EOF are unchanged.
> 
> Signed-off-by: Ding Feng <dingf3ng@gmail.com>
> ---
> v2, from the Sashiko review [1]:
> - Look for extents past EOF with fiemap instead of reading st_blocks,
>   which also counts xattr and extent tree blocks.
> - Size the write, the preallocation and the punch in file blocks, and
>   skip the test when falloc -k allocates nothing past EOF.
> - Remove the test file on exit.
> - Renumbered to 811: 810 is "generic: test that insert range respects
>   RLIMIT_FSIZE".
> 
> On v7.4-rc5, x86_64 under QEMU, it fails on ext4 (an unwritten extent
> stays past EOF), passes with v2 of "ext4: punch hole beyond i_size",
> and passes on XFS with and without it.
> 
> v1: https://lore.kernel.org/all/20261203091452.74081-1-dingf3ng@gmail.com/
> [1] https://lore.kernel.org/all/sashiko-outbox-247464@kernel.org/
> 
>  tests/generic/811     | 52 +++++++++++++++++++++++++++++++++++++++++++
>  tests/generic/811.out |  2 ++
>  2 files changed, 54 insertions(+)
>  create mode 100755 tests/generic/811
>  create mode 100644 tests/generic/811.out
> 
> diff --git a/tests/generic/811 b/tests/generic/811
> new file mode 100755
> index 00000000..b8ec6a2e
> --- /dev/null
> +++ b/tests/generic/811
> @@ -0,0 +1,52 @@
> +#! /bin/bash
> +# SPDX-License-Identifier: GPL-2.0
> +# Copyright (c) 2026 Ding Feng.  All Rights Reserved.
> +#
> +# FS QA Test No. 811
> +#
> +# Punch a hole past EOF over blocks preallocated with FALLOC_FL_KEEP_SIZE
> +# and check that the blocks are freed while the size and the data below
> +# EOF stay unchanged.
> +#
> +. ./common/preamble
> +_begin_fstest auto quick punch prealloc
> +
> +# Override the default cleanup function.
> +_cleanup()
> +{
> +	cd /
> +	rm -f $tmp.* $file
> +}
> +
> +_fixed_by_fs_commit ext4 xxxxxxxxxxxx \
> +	"ext4: punch hole beyond i_size"
> +
> +_require_test
> +_require_xfs_io_command "falloc" "-k"
> +_require_xfs_io_command "fpunch"
> +_require_xfs_io_command "fiemap" "ranged"
> +
> +file=$TEST_DIR/$seq.file
> +bs=$(_get_file_block_size $TEST_DIR)
> +
> +# Print the extents of $file in [$bs, 16 * $bs), holes left out.
> +extents_past_eof()
> +{
> +	$XFS_IO_PROG -c "fiemap $bs $((15 * bs))" $file | tail -n +2 | grep -v hole
> +}
> +
> +rm -f $file
> +$XFS_IO_PROG -f -c "pwrite -S 0x61 0 $bs" -c "falloc -k 0 $((16 * bs))" \
> +	-c fsync $file >> $seqres.full
> +[ -n "$(extents_past_eof)" ] || _notrun "falloc -k allocated nothing past EOF"
> +before=$(md5sum < $file)

_md5_checksum $file

> +
> +$XFS_IO_PROG -c "fpunch $bs $((15 * bs))" -c fsync $file >> $seqres.full
> +
> +extents_past_eof
> +[ $(stat -c %s $file) -eq $bs ] || echo "size changed to $(stat -c %s $file)"
> +[ "$(md5sum < $file)" = "$before" ] || echo "data below EOF changed"

_md5_checksum $file

And I'd like to write this part as:

  $XFS_IO_PROG -c "fpunch $bs $((15 * bs))" -c fsync $file >> $seqres.full
  extents_past_eof

  after=$(_md5_checksum $file)
  fsize=$(stat -c %s $file)

  [ "$fsize" -eq "$bs" ] || echo "size changed to $fsize"
  [ "$after" = "$before" ] || echo "data below EOF changed: $before -> $after"

> +
> +echo "Silence is golden"
> +status=0
> +exit

_exit 0

Others good to me, with above changes:

Reviewed-by: Zorro Lang <zlang@kernel.org

> diff --git a/tests/generic/811.out b/tests/generic/811.out
> new file mode 100644
> index 00000000..cf30f69b
> --- /dev/null
> +++ b/tests/generic/811.out
> @@ -0,0 +1,2 @@
> +QA output created by 811
> +Silence is golden
> -- 
> 2.55.0
> 
