Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798360267;
	b=Ia+ZYKmXrpBjMJL60RqqrjGrfKIPhjGW7TqtnwtvSQaBS/+ck4uWMM9ThfiS1B5OmW5H
	 PrSPDyMPqaqWzEVkw0oz5EYlCLCP3gk3hl3v1/TJQJbj/AHT7vKAK6LU7+gIbFZfwWZS9
	 1jyqrrBXN/dlADNpcOf0etcEtujRS/Qc+jnqf8pYioyBx773YwNJQ/zryZLT6sRl6Jb7z
	 /nxoIBFuUp3DGHZSYtgNULTuJLatWy5RhQSEQyl2llikPm/l9f4SAoV+YS6QVAt+dCtcA
	 O1dIIXQNkplPbCMrgs3pt8Pgqe7quWbHEZH5zBozeWO7QZYppNvpd0VoY38hRdq6z9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798360267;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kRCX7H6XpzGi7b0l+QyxFmN+vJqRSsZ8cekoApt2ALU=;
	b=e333phAPf+mVCXemmM0ct+JySSr35K987P+lKjD+TjytJ/vQVsHwbgjAShVJ0yG/E8Vl
	 SQ0e9CsEc0euBwGHQSvLLUzAXzSjUmXEpZlhyFtreD+NPBTmU0L0nEtdOcCBm2TDUnvAB
	 qJwHtRfP/U+wNxAfyv4xS7ixiVHfN7ngbX9LxgomRD3MBc8BmQMjPBAdRkSMNgB/vl6Jo
	 96mHwut/Dfgsydc5mhBQbma0KFQf5f/tL6gCzyHnT3FT/hKN8sdaISyav5/RyneSE6gj4
	 O4lt6TEm2kdcZB21lfk1eNESxk7BUJJoIibreWvqzdoPDrE2xWpwk0zxIdrQtbrsFZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EDwgNmFz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 259BF606A31A
	for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 08:31:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EDwgNmFz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C44AC1F000E4;
	Sun, 27 Dec 2026 08:31:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798360266;
	bh=kRCX7H6XpzGi7b0l+QyxFmN+vJqRSsZ8cekoApt2ALU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EDwgNmFz5MQjpt392900NoJPBqs1wWH9nXQ7ZhVsiTOoZq3BTPCXGfN5tDb/KNsIC
	 v9StqD3nkSSLe2chM6ifOPbbA77l6LPhvMAUBK9Q46ZMC1ta1mO7XFT+yE186WdmlL
	 r3vW3s0vOoBthf/VGYSXTRuEkYAz5QvwluO1yfJTn+qy3Mv37fhtD+6QkMs1qBnT4K
	 sA2Hf6ZAjWsU8HpxVg6xIJGE4YqemrWqJgu6yFRUHvkn5N+nnRJU/vMG1uFbhowcnb
	 lQwJmtusFZfTv3WO14a5mVQtTSTB28mlQdb3RGecERaRugy0z4Co9Poji5hR9ul2Z0
	 PX/Kc/3epWreg==
Message-ID: <sashiko-outbox-289485@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: enforce append-only flags on open files and
 mappings
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261227081441.3016472-1-shawnq1@163.com>
References: <20261227081441.3016472-1-shawnq1@163.com>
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
Date: Sun, 27 Dec 2026 08:31:06 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] ext4: ext4_page_mkwrite() fast path races with
  ext4_ioctl_setflags()
- [Medium] ext4: unconditional unmap_mapping_range() in
  ext4_ioctl_setflags()
- [Medium] ext4: ext4_ioctl_setflags() holds invalidate_lock across I/O
  and commit
- [Low] ext4: file_update_time() runs JBD2 under invalidate_lock in page
  faults
- [Low] ext4: missing ext4_break_layouts() for DAX pins in
  ext4_ioctl_setflags()
--

commit 7821ebf24cdd3e416063c1bbeec54d76626febc5
Author: Shawn Shao <shawnq1@163.com>

ext4: enforce append-only flags on open files and mappings

This patch rejects non-append writes on append-only inodes and rejects
buffered and DAX write faults on immutable or append-only files.  When
either flag is added to a regular file, it unmaps existing mappings and
writes back dirty pages while holding mapping->invalidate_lock through
the journal update.

> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 07a62d8569d31..9f628e8325d8f 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -7985,13 +7985,17 @@ vm_fault_t ext4_page_mkwrite(struct vm_fault *vmf)
>  	get_block_t *get_block =3D ext4_get_block;
>  	int retries =3D 0;
> =20
> -	if (unlikely(IS_IMMUTABLE(inode)))
> +	if (unlikely(IS_IMMUTABLE(inode) || IS_APPEND(inode)))
>  		return VM_FAULT_SIGBUS;
> =20
>  	sb_start_pagefault(inode->i_sb);
> -	file_update_time(vma->vm_file);
> -
>  	filemap_invalidate_lock_shared(mapping);
> +	if (unlikely(IS_IMMUTABLE(inode) || IS_APPEND(inode))) {
> +		filemap_invalidate_unlock_shared(mapping);
> +		sb_end_pagefault(inode->i_sb);
> +		return VM_FAULT_SIGBUS;
> +	}
> +	file_update_time(vma->vm_file);

[Severity: Low]
Can moving file_update_time() inside filemap_invalidate_lock_shared()
stall concurrent exclusive invalidate_lock waiters on JBD2?

On non-lazytime mounts, file_update_time() -> generic_update_time() ->
__mark_inode_dirty() -> ext4_dirty_inode() starts and stops a JBD2
transaction and may read the inode-table buffer.  Doing this while
holding mapping->invalidate_lock shared re-introduces blocking JBD2
work into the delalloc and mapped-buffers fast paths of
ext4_page_mkwrite(), as well as an extra journal transaction before the
write handle in ext4_dax_huge_fault(), delaying concurrent truncate or
fallocate waiters and queueing subsequent readers behind them.

> diff --git a/fs/ext4/ioctl.c b/fs/ext4/ioctl.c
> index 83630cd40712c..6b57fd46cc0ac 100644
> --- a/fs/ext4/ioctl.c
> +++ b/fs/ext4/ioctl.c

[ ... ]

> @@ -651,9 +652,13 @@ static int ext4_ioctl_setflags(struct inode *inode,
>  	 * subsequent attempt to write to the file (particularly mmap pages)
>  	 * will come through the filesystem and fail.
>  	 */
> -	if (S_ISREG(inode->i_mode) && !IS_IMMUTABLE(inode) &&
> -	    (flags & EXT4_IMMUTABLE_FL)) {
> +	if (S_ISREG(inode->i_mode) &&
> +	    ((flags & (EXT4_IMMUTABLE_FL | EXT4_APPEND_FL)) &
> +	     ~(oldflags & (EXT4_IMMUTABLE_FL | EXT4_APPEND_FL)))) {
>  		inode_dio_wait(inode);
> +		filemap_invalidate_lock(inode->i_mapping);
> +		lock_mapping =3D true;
> +		unmap_mapping_range(inode->i_mapping, 0, 0, 0);

[Severity: Medium]
Should unmap_mapping_range() be guarded with
mapping_writably_mapped(inode->i_mapping)?

Even with even_cows set to 0, unmap_mapping_range() walks every VMA in
mapping->i_mmap and zaps clean file-backed PTEs in read-only,
executable, and MAP_PRIVATE mappings.  Running chattr -R +i on mapped
binaries or shared libraries will trigger unnecessary per-VMA TLB
shootdowns and minor fault storms even when no writable shared mapping
exists.

>  		err =3D filemap_write_and_wait(inode->i_mapping);
>  		if (err)
>  			goto flags_out;
>  	}

[Severity: Medium]
Can an in-flight write fault in the mapped-buffers fast path of
ext4_page_mkwrite() still install a writable PTE after
ext4_ioctl_setflags() returns?

On nodelalloc mounts (or when ext4_nonda_switch() is active),
ext4_page_mkwrite() takes its mapped-buffers fast path on a clean folio
and returns VM_FAULT_LOCKED after dropping invalidate_lock without
calling folio_mark_dirty().  For an initial fault on a pte_none slot,
unmap_mapping_range() is a no-op and filemap_write_and_wait() skips the
untagged folio without waiting on folio_lock():

CPU0 (do_shared_fault)            CPU1 (ext4_ioctl_setflags)
ext4_page_mkwrite()
  filemap_invalidate_lock_shared()
  folio_lock(folio)
  /* mapped buffers, stays clean */
  filemap_invalidate_unlock_shared()
  return VM_FAULT_LOCKED
                                  filemap_invalidate_lock()
                                  unmap_mapping_range() /* pte_none */
                                  filemap_write_and_wait() /* skips */
                                  ext4_set_inode_flags()
                                  filemap_invalidate_unlock()
finish_fault()
  vmf_pte_changed() =3D=3D false
  set_pte_range()  <-- writable PTE installed

Because the PTE is still pte_none, finish_fault() installs a live
writable PTE and an unprivileged user can keep modifying the file after
FS_IOC_SETFLAGS succeeds.  Calling folio_mark_dirty(folio) under
folio_lock(folio) in the mapped-buffers fast path would force
filemap_write_and_wait() to wait for the folio lock and write-protect
the PTE.

[Severity: Low]
Does this path also need ext4_break_layouts(inode) for DAX mappings?

Short-term FOLL_PIN | FOLL_WRITE pins on fsdax pages (such as an
O_DIRECT read from another device into a writable MAP_SHARED DAX
mapping of this file) are permitted.  unmap_mapping_range() only zaps
PTEs and PMDs without waiting for pinned DAX pages, so an in-flight DMA
transfer can still write to persistent storage after FS_IOC_SETFLAGS
returns.  Calling ext4_break_layouts(inode) under
filemap_invalidate_lock(), as ext4_setattr() and ext4_fallocate() do,
drains those pins.

[ ... ]

> @@ -692,6 +697,10 @@ static int ext4_ioctl_setflags(struct inode *inode,
>  	err =3D ext4_mark_iloc_dirty(handle, inode, &iloc);
>  flags_err:
>  	ext4_journal_stop(handle);
> +	if (lock_mapping) {
> +		filemap_invalidate_unlock(inode->i_mapping);
> +		lock_mapping =3D false;
> +	}
>  	if (err)
>  		goto flags_out;

[Severity: Medium]
Can holding exclusive mapping->invalidate_lock across full-file
writeback and ext4_journal_stop() stall concurrent readers?

Exclusive invalidate_lock blocks buffered read cache misses, readahead,
and major or DAX read faults, and causes IOCB_NOWAIT readers to fail
with -EAGAIN.  On IS_SYNC inodes, ext4_handle_sync() makes
jbd2_journal_stop() wait for a full synchronous JBD2 commit even though
ext4_set_inode_flags() has already published S_IMMUTABLE and S_APPEND.

Flushing dirty pages once before taking filemap_invalidate_lock() and
unlocking it before ext4_journal_stop() would keep readers from waiting
on bulk writeback and the synchronous journal commit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227081441.3016=
472-1-shawnq1@163.com?part=3D1
