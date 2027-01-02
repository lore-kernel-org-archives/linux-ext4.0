Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798885605;
	b=yHWzcOFrpnUsXnD/E1LvGfLBzyTKw26dupBBMEiW83E2Au0/5urUcO13Q8kbBNtb5q/b
	 M02mifLtoSFLicmspfVzGr0H4Yt58Hc3hIHF3KgR+sZ0Vl4Wpz504XxdqvfmmhvtBB5J0
	 HYjX5OqLaPvJRckXSqiC/TEukNshRsOG5TwExRCjv44hU9RSGyvVEKq6CzIJuq7VvmdMh
	 z8sjakJnenq3JsBDTXwkONhpbFMWSFlSdYJRo7W4mzw5I9wiR9UnbUDdbC5g4JjQpe0nH
	 kMUlE2/Zy6UD2+bJDmB/XtgRsETGQ9+IDnDXBbVXhsZlv2pbnIXpnL/fLw0ta8+NyEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798885605;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JvrSHpPIr5WPqwIYqtMAWRtZ5OJAmv/07TNIVV3TUfA=;
	b=JTqx5NmTDo2UJIs0sAl52x//k+xC0jLHCoaeVzQhEYUqtfUhUKp5O+bsPiNE7O1myC3F
	 z1KYZ09h0TX0aY3uQpKDILsz2Ucg4hrttnz8YedKxHYyquwVws4uJVtvZdtsYprJY7XaG
	 FyAmzHq3zPMn3nG8zbdMwUiPIntrGnvTjvj2h4pEcZs1wEFN+dxSc4cRgRzumZmCjGJjn
	 Cwh7VLLc00AwUP19CJ7EQ0QPeOlGlKcdI5PIBVQG38vtSRoIBkx3QETGZyMSdaT9lJFxU
	 3yb7qUEyV4VEti9knH/W+AiiHccGUlkEBUEUY//JrdDDc0KwRVnR84ZWGFKsVjjtbiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="A/KSboCI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A04606A31F
	for <linux-ext4@vger.kernel.org>; Sat,  2 Jan 2027 10:26:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A/KSboCI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DF461F000C4;
	Sat,  2 Jan 2027 10:26:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798885605;
	bh=JvrSHpPIr5WPqwIYqtMAWRtZ5OJAmv/07TNIVV3TUfA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A/KSboCI3YqxrL/97L7ru7ST7YV6MyAMO2PEuDZLN+U6nlIho7huVf9/pFH0ut8ba
	 kUFVE7iDqlo1dQg57wpVgtUUMrojKHggRDE5LFCC8je60hRn9vfteOYIPmxumMafZr
	 JtooV0HsUAE5Ff0rQ7X1EEKgcAGNARGg3FWev0gYXqDQCKWU3sXwCGcT8/0E2/uJT7
	 FEmFPlK6qB5y5TwGF3n0BKwQ7dKhocqMR2IXTmGNFHgRHp9wDlhUCIpov3NlQV0CZx
	 sacbrv9dEhPeY51NZnOJjqddDS1UMAvgn2VOHjIjP99+DXjk9y66ulUThYZ7V+wLlY
	 R4HDu1syAnltQ==
Message-ID: <sashiko-outbox-295313@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] ext4: zero stale pagecache data over a hole when
 zeroing the EOF block
Reply-To: sashiko-reviews@lists.linux.dev
To: "Karim Al Houssam al Jobeily" <karimjobeily@gmail.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20270102101250.534007-3-karimjobeily@gmail.com>
References: <20270102101250.534007-1-karimjobeily@gmail.com>
 <20270102101250.534007-3-karimjobeily@gmail.com>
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
Date: Sat, 02 Jan 2027 10:26:44 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ext4: ext4_load_tail_bh() fix leaves buffered_iomap and
  truncate.c broken
- [Medium] ext4: ext4_load_tail_bh() zeroing races with mmap writes
  before i_size update
--

commit 9b5b486f6901deb52dbc90328400d911dff1fc0a
Author: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>

ext4: zero stale pagecache data over a hole when zeroing the EOF block

This commit passes the zeroing length into ext4_load_tail_bh() and calls
folio_zero_range() on uptodate folios when the EOF tail buffer is
unmapped, clearing stale post-EOF pagecache data over holes or clean
unwritten blocks.

> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index e15b4b001e57d..69c2d8872e611 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c

[ ... ]

> @@ -4783,13 +4785,18 @@ static struct buffer_head *ext4_load_tail_bh(stru=
ct inode *inode, loff_t from)
>  		if (err < 0)
>  			goto unlock;
>  		/*
> -		 * It's a hole or a clean unwritten block - nothing to do.
> -		 * Note that a lookup-only get_block (without
> +		 * It's a hole or a clean unwritten block - nothing to do on
> +		 * disk. Note that a lookup-only get_block (without
>  		 * EXT4_GET_BLOCKS_CREATE) never sets BH_Mapped for clean
>  		 * unwritten extents.
> +		 *
> +		 * The folio can still hold data in this range that was
> +		 * stored through mmap beyond EOF, so zero it in memory.
>  		 */
>  		if (!buffer_mapped(bh)) {
>  			BUFFER_TRACE(bh, "still unmapped");
> +			if (folio_test_uptodate(folio))
> +				folio_zero_range(folio, offset, length);
>  			goto unlock;
>  		}
>  	}

[Severity: Medium]
Does zeroing only in ext4_load_tail_bh() leave buffered_iomap inodes
broken?  In ext4_block_zero_range(), inodes using buffered_iomap dispatch
to ext4_block_iomap_zero_range() -> iomap_zero_range() instead of
ext4_load_tail_bh().

For a hole, ext4_iomap_zero_begin() returns IOMAP_HOLE without
IOMAP_F_FOLIO_BATCH, so iomap_zero_range() advances past it without
zeroing the folio.  The reproducer in the commit message still exposes
stale post-EOF bytes as file content on buffered_iomap mounts.

The shared root cause is the early return in pagecache_isize_extended()
(and ext4_dio_zero_eof_folio() for extending direct writes) when
rounded_from is page-aligned or to <=3D rounded_from.  Fixing those helpers
would cover both buffer_head and buffered_iomap paths.

Also, the commit message above the --- line does not note that
buffered_iomap inodes remain uncovered; that caveat is only below ---
where git am strips it.

[Severity: Medium]
Can a concurrent shared mmap write race with this zeroing before i_size
is updated and leave stale post-EOF data in the file?

ext4_load_tail_bh() unlocks the folio without calling folio_mkclean()
while i_size is still at the old EOF.  Callers like ext4_dio_write_iter()
hold only i_rwsem, not filemap_invalidate_lock, while ext4_page_mkwrite()
does not take i_rwsem:

CPU0 (extending direct write)       CPU1 (shared mmap write)
ext4_dio_write_iter()
  inode_lock(inode)
  ext4_block_zero_eof(..., 3500, 8192)
    ext4_load_tail_bh()
      folio_zero_range(..., 3500, 596)
      folio_unlock(folio)
  iomap_dio_rw() [in progress]
                                    ext4_page_mkwrite()
                                      filemap_invalidate_lock_shared()
                                      folio_lock(folio)
                                      block_page_mkwrite() [i_size =3D=3D 3=
500]
                                      folio_unlock(folio)
                                    store 0xee to bytes 3500..4095
  ext4_dio_write_end_io()
    i_size =3D 8192
    ext4_dio_zero_eof_folio()
      returns early (page-aligned)  <-- stale 0xee survives

When ext4_dio_zero_eof_folio() (or pagecache_isize_extended() on buffered
write or fallocate) returns early because rounded_from is page-aligned,
the pre-extension post-EOF stores survive in the dirty block and are
written back to disk.

Even in ext4_truncate_up(), which holds filemap_invalidate_lock, omitting
folio_mkclean() lets stores through an already-writable PTE overwrite the
zeroed bytes between folio_zero_range() and the i_size update.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102101250.5340=
07-1-karimjobeily@gmail.com?part=3D2
