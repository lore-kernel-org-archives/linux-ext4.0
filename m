Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798885789;
	b=sgaM1RXK7XRmzNdK3WmyOB4O8lrNkM6yLlGwyR+23r3sfE/XTLs394gBpsjo7ohOmeR1
	 koMPjOKURn5I2pLOjdEhggpFYPrHZf8LGqWP4LqkQJChCRDQTGB+6EYzk1Pij49VVivRx
	 gtpQdulHBMTZ8Ko88e4zNok9aOmRATxQZP2LX2Mkon3f/bcc4XV3G14756n77UlI3u1mc
	 9VIqHYiPD4Xg4x6rJmw+8QOmyg68Hl3z4wKrUo5nIZrlJuQmwYExamyIQ/TjxAEE/ZtnG
	 2MqhTUu8Ow/btA473yYKn86JAVibGsMVqKcJM0GdAypWZOnYJ388NoTRFg1nWWqvSBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798885789;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NPeIJWuaus5j293fpxwpzXpXlOeEqTQMce04MHGpWmg=;
	b=FBbx9Fj7ogM4mBg4/uLVQ5WnCQDyMd5Yxuxb0p3ZyumU4Khf15yKXYXiTPx3Ms3o6JEX
	 Ghbd0dHIM10jyzxpHVzH/s0v8wLXSu8Lb7d1lnpcYyHDxCpBJ7TVhivLLw2tyMLU/GFJf
	 Xa5ku+GKUXP4UBvl8reDnJqyv7tfA2kxvh7zjG2p1rxOvQzxoq6wpVu1bvzCaDb428l72
	 WHztB2at9LqSlxyHTgnGigQ7uPttTD3b7Y4fJmRyRGcKw/gLp2+axQEc8pzbQTapoB5H1
	 brsAp0IcvmCEj3VZwMOWw1cDszajHl4vHWyjahJHgB9MMcAKSDHJCyMpXJqmvnRpSuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oqkxxNkJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 274E5606A31F
	for <linux-ext4@vger.kernel.org>; Sat,  2 Jan 2027 10:29:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oqkxxNkJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99EEC1F000C4;
	Sat,  2 Jan 2027 10:29:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798885788;
	bh=NPeIJWuaus5j293fpxwpzXpXlOeEqTQMce04MHGpWmg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oqkxxNkJ3ZOILo9xk49ro0xf7s3VLeUfsh91rog9Vw7Ik7hEUEtS8X6CbI26FI6tT
	 YGS6L5QsxCBtU2hkE7fsBP+XXvKxtd16CtjBaLWbgfYrmzb6IIhMnE8u5c4r5KyBwG
	 klYRqRK35HUfPhl7pyXqmczsYfRXBfGcc+NbHX8IKJ0kXQhv1RlM2bBIPk7Z02f0yD
	 t360v/3jochMpYQ7EavcNe7hknkZH8sVQBmJvKTnr4ZEyopFKVGUwh2amCp9WMCADS
	 kPT+lXnR5NeH0NHeyP2dPpY11HAUMqJH46tjKkYRPwkr7+QDRioTTj0ICT86nt4XOL
	 nIhJQXnDerHCA==
Message-ID: <sashiko-outbox-295315@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] ext4: fix stale data and lost mmap writes after
 direct write beyond EOF
Reply-To: sashiko-reviews@lists.linux.dev
To: "Karim Al Houssam al Jobeily" <karimjobeily@gmail.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20270102101250.534007-2-karimjobeily@gmail.com>
References: <20270102101250.534007-1-karimjobeily@gmail.com>
 <20270102101250.534007-2-karimjobeily@gmail.com>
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
Date: Sat, 02 Jan 2027 10:29:48 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ext4: wrong pos <=3D rounded_isize check in
  ext4_dio_zero_eof_folio()
- [Medium] ext4: overly wide filemap_invalidate_lock() hold in
  ext4_dio_write_end_io()
- [Medium] ext4: DIO drain and buffered RMW amplification in
  ext4_dio_write_iter()
--

commit 94d484b38338ca334dc148183a05b6f92ab5baba
Author: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>

ext4: fix stale data and lost mmap writes after direct write beyond EOF

This commit zeroes the partial tail of the old EOF block before an extending
direct write starts beyond EOF, and write-protects and zeroes the remaining
blocks of the EOF folio under filemap_invalidate_lock() before updating
i_size in ext4_dio_write_end_io().

> diff --git a/fs/ext4/file.c b/fs/ext4/file.c
> index 1957311b5eb50..091920b623aed 100644
> --- a/fs/ext4/file.c
> +++ b/fs/ext4/file.c

[ ... ]

> @@ -487,11 +489,79 @@ static void ext4_inode_extension_cleanup(struct ino=
de *inode, bool need_trunc)
>  	}
>  }
> =20

[ ... ]

> +static bool ext4_dio_zero_eof_folio(struct inode *inode, loff_t pos)
> +{
> +	struct address_space *mapping =3D inode->i_mapping;
> +	unsigned int bsize =3D i_blocksize(inode);
> +	loff_t isize =3D i_size_read(inode);
> +	loff_t rounded_isize;
> +	struct folio *folio;
> +
> +	if (bsize >=3D PAGE_SIZE)
> +		return false;
> +	/* Is there a block behind the EOF block in the page with EOF? */
> +	rounded_isize =3D round_up(isize, bsize);
> +	if (pos <=3D rounded_isize || !(rounded_isize & (PAGE_SIZE - 1)))
> +		return false;

[Severity: Medium]
Should this check compare pos + size against rounded_isize instead of pos,
the way pagecache_isize_extended() checks to <=3D rounded_from?

With 1KB blocks, 4KB pages, i_size =3D=3D 1000 (rounded_isize =3D=3D 1024),=
 and an
extending direct write at pos =3D=3D 1024, size =3D=3D 1024, pos <=3D round=
ed_isize is
true even though the new i_size crosses into block 1:

CPU0 (DIO write [1024, 2048))      CPU1 (MAP_SHARED)
kiocb_invalidate_pages()
  evicts folio 0
  submits DIO (i_size =3D=3D 1000)
                                   store to p[0]
                                     ext4_page_mkwrite()
                                       maps block 0, leaves block 1 unmapped
                                       installs writable PTE, dirties folio=
 0
ext4_dio_write_end_io()
  ext4_dio_zero_eof_folio(..., 1024)
    pos <=3D rounded_isize -> false
  ext4_handle_inode_extension()
    raises i_size to 2048
                                   store to p[1024]  <-- no mkwrite, unmapp=
ed
kiocb_invalidate_post_direct_write()
  unmaps folio 0, returns -EBUSY

Because ext4_dio_zero_eof_folio() returns false, folio 0 remains writably
mapped with block 1 unmapped across the i_size update.  A concurrent store
to [1024, 2048) before post-DIO invalidation unmaps folio 0 bypasses
ext4_page_mkwrite(), so ext4_bio_write_folio() later clears buffer_dirty()
and drops the write.  Any stale post-EOF data written to [1000, 1024) during
the DIO also stays unzeroed in the dirty folio when invalidation returns
-EBUSY.

If this is changed to pass pos + size and test new_size <=3D rounded_isize,
folio_zero_segment() will also need a guard for pos <=3D isize so end cannot
underflow or fall below offset.

> +
> +	filemap_invalidate_lock(mapping);
> +
> +	folio =3D filemap_lock_folio(mapping, isize >> PAGE_SHIFT);
> +	if (IS_ERR(folio))
> +		return true;

[ ... ]

> @@ -515,7 +585,11 @@ static int ext4_dio_write_end_io(struct kiocb *iocb,=
 ssize_t size,
>  	if (pos + size <=3D READ_ONCE(EXT4_I(inode)->i_disksize) &&
>  	    pos + size <=3D i_size_read(inode))
>  		return 0;
> +
> +	locked =3D ext4_dio_zero_eof_folio(inode, pos);
>  	error =3D ext4_handle_inode_extension(inode, pos, size, size);
> +	if (locked)
> +		filemap_invalidate_unlock(inode->i_mapping);
>  	return error < 0 ? error : 0;
>  }

[Severity: Medium]
Can mapping->invalidate_lock be released earlier instead of being held
across the entire ext4_handle_inode_extension() call?

Right now ext4_dio_zero_eof_folio() takes exclusive invalidate_lock and
keeps it held across ext4_mark_inode_dirty(), ext4_orphan_del(), and
ext4_journal_stop() -- even when filemap_lock_folio() returned -ENOENT.

Unlike exclusive i_rwsem, exclusive invalidate_lock blocks concurrent
filemap_fault(), ext4_page_mkwrite(), buffered read cache misses, and
readahead across the entire inode while inode table buffer I/O, orphan
locking, or a synchronous journal commit runs.  On 64KB-page systems with
4KB ext4, 15 of every 16 block-aligned EOF offsets hit this path.

Releasing invalidate_lock immediately after ext4_update_inode_size()
publishes the new i_size would keep the stall window minimal.

[ ... ]

> @@ -694,6 +768,29 @@ static ssize_t ext4_dio_write_iter(struct kiocb *ioc=
b, struct iov_iter *from)
>  	count =3D ret;
> =20
>  	if (extend) {
> +		loff_t old_size =3D i_size_read(inode);
> +
> +		/*
> +		 * If the write starts beyond EOF, zero out the partial block
> +		 * beyond the existing EOF, as it may contain stale data
> +		 * written through mmap.  iomap_dio_rw() writes back and
> +		 * invalidates the page cache only over the range being
> +		 * written, which does not reach the old EOF block here.
> +		 *
> +		 * The zeroing goes through the page cache, so first wait for
> +		 * direct I/O that is in flight to that block.
> +		 */
> +		if (offset > old_size) {
> +			if (old_size & (i_blocksize(inode) - 1))
> +				inode_dio_wait(inode);
> +			ret =3D ext4_block_zero_eof(inode, old_size, offset);
> +			if (!ret)
> +				ret =3D ext4_iomap_sync_zeroed_eof(inode, 0,
> +								 LLONG_MAX);
> +			if (ret)
> +				goto out;
> +		}

[Severity: Medium]
Is the unconditional inode_dio_wait() and buffered read-modify-write zeroing
here avoidable when the old EOF block is a hole or uncached?

For sparse extending O_DIRECT writes when old_size is not block-aligned (for
example 512-byte-aligned sparse writes on 4KB ext4), this drains all
in-flight async DIO overwrites on the inode before checking whether the old
EOF block is even mapped or cached.

ext4_block_zero_eof() then allocates a page-cache folio and synchronously
reads the old EOF block from disk even if a prior O_DIRECT write already
zeroed its tail, leaving dirty page cache and taking an extra EXT4_HT_MISC
journal handle in data=3Dordered mode.  On buffered_iomap inodes,
ext4_iomap_sync_zeroed_eof() also forces a synchronous writeback wait before
iomap_dio_rw() can submit the write, turning one direct write into up to
three serialized I/Os.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102101250.5340=
07-1-karimjobeily@gmail.com?part=3D1
