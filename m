Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798822739;
	b=wByU6tyS6V8k1R32mXbwR+EnMAmmcZEwX85A94pB3ZfVwOaHzmv+R2QwlfrtOiAoXNfZ
	 BdcLJ2oG0AysL/lk10UA8OZ1gDKwungEdoOg4yh9ET0FIs9xubOEYrls0WDC+nKlODiRS
	 Pxv2A/Lc/yDdPIyc4A3VNbfxVw4sXDsbP7cLZxUO03F8vYCtd0LmiEynz4PgfOUAREKUe
	 LPf2EOqfNzR7Jpohk43giKjGqEwTddXyPYOvcXaY+lhQ3AKlHxMcSvBOG1NBxUHR0XpuR
	 0QNs8B5OpONUUFOc0uUk4WyBkxiThfIk0B694M9VGomVW6JraTALFFN71V3yBjAP8TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798822739;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5kjxzKk0J9nIBRpR95XRgaX8dmMYB40Dr0Q0mBEbVhY=;
	b=Bn/fD+P1WamFjvWwFBdQmjs36+F4N6rqXUJeP8+iKBxu4iRlX5sPy/WDLFzv2PU169J6
	 p+XGYo4lVXRY6t0cJlmRVGQNJNVV77Cg8oKIogAhptzb1hjZkDJ1SpvsiIISgcp/uChuC
	 5rIuLRgLPk7QmMw+pgrGgc5tWAi0BmN+OjP7ckP+o8hlzNOUbE3z+NHTYpiutz4Hsa+he
	 RWRj32tz9SWbaCW+g5K5ZFY9bmHYgpTrdqgoPyUfgW9iE+RBBpkiwUuELjFeZfy7LgI9f
	 kasdvoDXGzssvp1GlNnbq8WrGrFbEqZqSjTtWc2W2rfi4yyAtHtoaNaQxHjQQX28ehA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LPb0ucPB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3AED606A31F
	for <linux-ext4@vger.kernel.org>; Fri,  1 Jan 2027 16:58:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LPb0ucPB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 469111F000C4;
	Fri,  1 Jan 2027 16:58:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798822739;
	bh=5kjxzKk0J9nIBRpR95XRgaX8dmMYB40Dr0Q0mBEbVhY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LPb0ucPBNf06/KYwp+Docy53BPaaC0NDlH0HKwjUJOkkpeU43ZeCB/7lyo56NzFA/
	 8U+RtO/dhUkiWWHwvAes68RAWhcEMxrPZj7plnKPlSBriLc2sY+SL4R70CDE7POWnr
	 J3rm8dGbyI7cuJ6MEhq0FyrkwxToIx2hCqwfsLNhT8VxUP5frtGxi7Q8X+v9DgYVcg
	 790S9xFTgsYGNlkAn+kKVmUR/Wr4+unh7hmGM6ObLQP2gFAy67do53BMX/tFQ71l4C
	 CpcVyAZDI0nEWT+ln5chqtr+Wbiq4n5MiTEFVq/dan94qmiOMyYiCPiehn9uiMStfE
	 MsphjXSMeRpVQ==
Message-ID: <sashiko-outbox-294866@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] ext4: fix stale data and lost mmap writes after
 direct write beyond EOF
Reply-To: sashiko-reviews@lists.linux.dev
To: "Karim Al Houssam al Jobeily" <karimjobeily@gmail.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20270101164304.472307-2-karimjobeily@gmail.com>
References: <20270101164304.472307-1-karimjobeily@gmail.com>
 <20270101164304.472307-2-karimjobeily@gmail.com>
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
Date: Fri, 01 Jan 2027 16:58:58 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ext4: deferred pagecache_isize_extended() exposes stale mmap
  data on O_SYNC
- [High] ext4: ext4_dio_write_iter() lacks inode_dio_wait() before
  zeroing EOF block
- [Medium] ext4: ext4_dio_write_iter() skips pagecache_isize_extended()
  on sync errors
--

commit bcb5b50838fd89de6c11ebffbca9ed94d52f3a84
Author: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>

ext4: fix stale data and lost mmap writes after direct write beyond EOF

This commit zeroes the partial block beyond the old EOF before an
extending direct write that starts past EOF and calls
pagecache_isize_extended() after iomap_dio_rw() returns.

> diff --git a/fs/ext4/file.c b/fs/ext4/file.c
> index 1957311b5eb50..1cc468a2d4126 100644
> --- a/fs/ext4/file.c
> +++ b/fs/ext4/file.c

[ ... ]

> @@ -694,6 +695,23 @@ static ssize_t ext4_dio_write_iter(struct kiocb *ioc=
b, struct iov_iter *from)
>  	count =3D ret;
> =20
>  	if (extend) {
> +		/*
> +		 * If the write starts beyond EOF, zero out the partial block
> +		 * beyond the existing EOF, as it may contain stale data
> +		 * written through mmap. iomap_dio_rw() writes back and
> +		 * invalidates the page cache only over the range being
> +		 * written, which does not reach the old EOF block here.
> +		 */
> +		old_size =3D i_size_read(inode);
> +		if (offset > old_size) {
> +			ret =3D ext4_block_zero_eof(inode, old_size, offset);
> +			if (!ret)
> +				ret =3D ext4_iomap_sync_zeroed_eof(inode, 0,
> +								 LLONG_MAX);
> +			if (ret)
> +				goto out;
> +		}

[Severity: High]
Can ext4_block_zero_eof() race with an in-flight asynchronous direct
write to the old EOF block and overwrite it with stale data?

On a 4 KiB-block filesystem backed by a 512-byte sector device, a
non-extending sub-block async direct write into an already-mapped partial
EOF block keeps ilock_shared =3D true (ext4_dio_needs_zeroing() returns
false) and unlocks i_rwsem while its BIO is still in flight.  A
subsequent block-aligned extending direct write skips inode_dio_wait() in
ext4_dio_write_checks() because needs_zeroing is false:

CPU0                              CPU1
ext4_dio_write_iter() (async)
  inode_lock_shared()
  iomap_dio_rw()
    kiocb_invalidate_pages()
    inode_dio_begin()
    submit write BIO [0..1023]
  inode_unlock_shared()
                                  ext4_dio_write_iter() (extending)
                                    inode_lock()
                                    ext4_dio_write_checks()
                                      /* skips inode_dio_wait() */
                                    ext4_block_zero_eof()
                                      read block 0 (stale data)
                                      zero [1536..4095], mark dirty
  <BIO [0..1023] completes>
                                    writeback block 0  <-- overwrites DIO

Calling inode_dio_wait(inode) before ext4_block_zero_eof(), as
ext4_buffered_write_iter() and ext4_fallocate() do, would prevent this
race.

[ ... ]

> @@ -719,6 +737,13 @@ static ssize_t ext4_dio_write_iter(struct kiocb *ioc=
b, struct iov_iter *from)
>  		 */
>  		WARN_ON_ONCE(ret =3D=3D -EIOCBQUEUED);
>  		ext4_inode_extension_cleanup(inode, ret < 0);
> +		/*
> +		 * i_size now covers the gap between the old EOF and the start
> +		 * of the write, so do for the folio straddling the old EOF
> +		 * what the buffered write path does.
> +		 */
> +		if (ret > 0 && offset > old_size)
> +			pagecache_isize_extended(inode, old_size, offset);

[Severity: High]
Does deferring pagecache_isize_extended() until after iomap_dio_rw()
returns still expose stale post-EOF mmap data on O_DIRECT | O_SYNC writes
with blocksize < PAGE_SIZE?

On a data=3Dordered mount, ext4_block_zero_eof() only zeroes up to the end
of the old EOF block and registers that range with
ext4_jbd2_inode_add_write(), leaving stale mmap bytes in the rest of the
folio.  Inside iomap_dio_complete(), ext4_dio_write_end_io() raises
i_size before generic_write_sync() runs:

  iomap_dio_complete()
    ext4_dio_write_end_io() -> ext4_handle_inode_extension() (raises i_size)
    generic_write_sync() -> ext4_sync_file() -> jbd2 commit
      mpage_submit_folio()
        folio_clear_dirty_for_io()
        ext4_bio_write_folio() (sees raised i_size, skips zeroing)

By the time pagecache_isize_extended() runs here, the folio is already
clean and its PTEs are write-protected, so both folio_mkclean() and
folio_test_dirty() return false and the stale bytes beyond the old EOF
block remain readable.

Calling pagecache_isize_extended() in ext4_dio_write_end_io() right after
ext4_handle_inode_extension() would handle the folio before
generic_write_sync() flushes it.

[Severity: Medium]
Can iomap_dio_rw() return a negative error after inode->i_size has
already been extended, causing pagecache_isize_extended() to be skipped?

In iomap_dio_complete(), ext4_dio_write_end_io() raises i_size before
generic_write_sync() runs, so a sync failure returns ret < 0 with i_size
already extended.

ext4_inode_extension_cleanup() only truncates beyond the current i_size,
leaving the old EOF folio unzeroed and still writably mapped on
blocksize < PAGE_SIZE mounts.

Checking whether i_size_read(inode) grew past old_size (and passing
min(offset, new_size)) instead of gating on ret > 0 would cover these
error paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101164304.4723=
07-1-karimjobeily@gmail.com?part=3D1
