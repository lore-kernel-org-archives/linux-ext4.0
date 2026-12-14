Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267562;
	b=OxG7i6k/o2vsIONb4dawq+Y0pJWzZITXMjXpAagfCGNBNZC7erFph4W1q7w0+7DpHAhg
	 oS1A4mvKVD+rXq84thweQVw51Ce80MgGTM6/VxEbgOJQDoN9vSO9vCXcrb1jfcTDZYC5I
	 6nCTaFaJQ81BFBcwJo6vanW98Fg2gUvQsYl2fGp16CpXE5xm38zzAy+NLvBYRm9aRUnI7
	 8HoRdGKtf9UQkDUVJhbWwhURdUl4KMHN4xKCCGXykvEllVTZsnQBa1UmWWP7pkPw7eQnS
	 L3widqbjeTz9dlKDhg7nH6uOvN0JZkqaTAz7mpGPN18CTtFJhfXLh607oWt/hs0k1zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267562;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TYuLrH4h0rPIK/k5EVgERgcFa+yQwj+VGoXq2EMAdZk=;
	b=f5WexdQcnC4TfjcfRcTSSFSXGFfrbZe8ntGibskvW8hKlkemwksbp5LqA0HZR/P8LyqM
	 9UYiergvTXfvfmo41TwKaIvxIEPwX5Tnkxa0XrHsEmdzLV6wMSyO13zJAcOSFx2igoIRb
	 PiZm5djBf8CahGHuhS+WQClAZ3uFkuNfAghlG7W2F9nc7QnTI2kl1uF2dcrlnvDlGEZWj
	 rH1uzb4sLNrzkmNOooLpDW9u7NXftex1aC2QnN1ZLKPSpIC56DaxjyZ88RTIbaLd+rekf
	 AL1+D+WwL6lcuaN9NPcWB3Vt6XrCWoBYMOaEWpbUW67vP21Iok8nIsiesJQ1treYQeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TbOQ5nWs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8EAC606A31D;
	Mon, 14 Dec 2026 16:59:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TbOQ5nWs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED4741F01564;
	Mon, 14 Dec 2026 16:59:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267562;
	bh=TYuLrH4h0rPIK/k5EVgERgcFa+yQwj+VGoXq2EMAdZk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TbOQ5nWsTqtJfXmZVeaRc2hqTk/lYW/7e9p+MuuXYbRzWN9GSBIazWf0wIpTilYaS
	 RvHhmGUfEj4/1HjHi0xefHnIs4vc6XV7Sz1EcCn401pba50i/K6g6EDFUlJD9Ur0i+
	 EGsT1/UUDOeMojOLcEMRoYmC47elE8oRGLQmU7iYHMJ5OUncx0QF6KEG274ToAaMqi
	 4lESHI/feMmKKOB8FxnA4O3Zk+LxrHnY2DXKefXKis3E/EUS24kQzkSqqXx2GzCsaq
	 5Gk0gvfx0WkCTNzfnfgvr2NoKxhdCFLmpetS7F6ERcFXOGg0lDv3EFgBsYU09kr1yj
	 uoemOSdvwJ61g==
Message-ID: <sashiko-outbox-269080@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/9] fs: copy fiemap extents to userspace after
 ->fiemap() returned
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>, "Jan Kara" <jack@suse.cz>, "Christoph
 Hellwig" <hch@lst.de>
Cc: "Chris Mason" <mason@kernel.org>, "Josef Bacik" <josef@toxicpanda.com>, linux-ext4@vger.kernel.org, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev, ocfs2-devel@lists.linux.dev, dsterba@suse.cz, tytso@mit.edu, "Mark
 Fasheh" <mark@fasheh.com>, "Joel Becker" <jlbec@evilplan.org>, "Joseph Qi" <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261214-work-fiemap-kbuf-v1-5-f7b64765130b@kernel.org>
References: <20261214-work-fiemap-kbuf-v1-0-f7b64765130b@kernel.org>
 <20261214-work-fiemap-kbuf-v1-5-f7b64765130b@kernel.org>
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
Date: Mon, 14 Dec 2026 16:59:21 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] smb: 73-extent vfs_fiemap() batching causes ~14x RPC
  amplification
- [Medium] btrfs: 73-extent vfs_fiemap() batching thrashes backref
  sharedness cache
- [Medium] fs: multi-pass vfs_fiemap() triggers past-EOF hole scans in
  ext2 and hpfs
- [Medium] fs: vfs_fiemap() batching splits fragmented f2fs compressed
  clusters
- [Low] fs: missing Fixes trailer for VFS fiemap deadlock and lock-hold
  fix
- [Low] fs: vfs_fiemap() over-allocates full PAGE_SIZE buffer for small
  requests
--

commit 61c4b98e53ed98157450e8396edbb9a1da861fce
Author: Christian Brauner <brauner@kernel.org>

> fs: copy fiemap extents to userspace after ->fiemap() returned
>
> FS_IOC_FIEMAP passes the caller's extent array to the filesystem and
> fiemap_fill_next_extent() copies each extent to userspace from inside
> ->fiemap(). So the copy runs under whatever the filesystem holds at that
> point. ext4 holds inode_lock_shared(), xfs holds the iolock, nilfs2
> holds inode_lock(). And ext4, f2fs, nilfs2 and gfs2 support fiemap on
> directories so there it is the i_rwsem of the directory. A page fault in
> the extent array holds that lock for as long as the fault takes. With
> userfaultfd a fiemap on an ext4 directory blocks every create in that
> directory and, once a create is waiting, every lookup of an uncached
> name until the fault is resolved:
>
>   handle_userfault
>   __handle_mm_fault
>   handle_mm_fault
>   do_user_addr_fault
>   exc_page_fault
>   asm_exc_page_fault
>   _copy_to_user
>   fiemap_fill_next_extent
>   iomap_fiemap
>   ext4_fiemap
>   do_vfs_ioctl
>   __x64_sys_ioctl
>
> The extent array can also be a mapping of the file that is being mapped.
> btrfs, ocfs2 and gfs2 all deadlocked that way and all three have their
> own workaround. btrfs collects the extents in a buffer first, ocfs2
> drops ip_alloc_sem around the copy and gfs2 disables page faults and
> retries.
>
> Fix this in the VFS for all filesystems. Let fiemap_fill_next_extent()
> store the extents in a kernel buffer and copy them to userspace after
> ->fiemap() returned when the filesystem doesn't hold any locks anymore.
> The buffer is a single page, same as the buffer btrfs uses. If the
> caller's array has room for more extents than fit into the page and the
> filesystem stopped because the page was full we call ->fiemap() again
> for the range behind the last extent. That is what userspace has to do
> when its array is too small and what btrfs and cifs already do
> internally so filesystems have to deal with it already. FIEMAP_FLAG_SYNC
> and FIEMAP_FLAG_CACHE are only passed to the first call. A request that
> only counts extents doesn't need a buffer and nothing changes for it.
>
> Note that a caller with a large array could rely on most filesystems
> mapping all extents without dropping i_rwsem so far. Now it is dropped
> after each page of extents, i.e., after 73 extents with 4k pages, and
> the file can change in between just like it can change between two
> calls. Also, if the extent array is bad we only notice after a page of
> extents has been mapped and not at the first extent.
>
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

[Severity: Low]
This fixes a longstanding deadlock and lock-hold bug in the VFS fiemap
path.  Should it include:

  Fixes: c4b929b85bdb ("vfs: vfs-level fiemap interface")

> diff --git a/fs/ioctl.c b/fs/ioctl.c
> index c52d900fbe737..0b6b2a682b46e 100644
> --- a/fs/ioctl.c
> +++ b/fs/ioctl.c

[ ... ]

> @@ -196,6 +196,39 @@ int fiemap_prep(struct inode *inode, struct fiemap_e=
xtent_info *fieinfo,
>  }
>  EXPORT_SYMBOL(fiemap_prep);
> =20
> +/*
> + * The filesystem returned from ->fiemap(). Figure out whether it stopped
> + * because the kernel buffer is full and where it has to continue.
> + */
> +static bool fiemap_next_range(const struct inode *inode,
> +			      const struct fiemap_extent_info *fieinfo,
> +			      u64 *start, u64 *len)
> +{

[ ... ]

> +	*len -=3D next - *start;
> +	*start =3D next;
> +	return true;
> +}

[Severity: Medium]
Can advancing *start past 0 while keeping *len near ~0ULL cause
ext2_fiemap() and hpfs_fiemap() to scan far past EOF on multi-pass
requests?

Both ext2_fiemap() and hpfs_fiemap() clamp len with
min_t(u64, len, i_size) instead of i_size - start.  Previously, a
standard full-file FS_IOC_FIEMAP call (fm_start =3D 0, fm_length =3D ~0ULL)
stopped at i_size, but on subsequent batches with start > 0 they now
scan up to start + i_size.

Because ext2_iomap_begin() and hpfs_iomap_begin() advance IOMAP_HOLE one
block or 512-byte sector at a time without cond_resched() or
fatal_signal_pending() checks in iomap_fiemap(), a fragmented file with
more than 73 extents stalls under exclusive inode_lock(inode) (and
global hpfs_lock(sb) on hpfs) for O(i_size / blocksize) iterations.

[ ... ]

> +	if (fiemap.fm_extent_count) {
> +		extents =3D kmalloc_objs(struct fiemap_extent,
> +				       FIEMAP_BATCH_EXTENTS);
> +		if (!extents)
> +			return -ENOMEM;
> +	}

[Severity: Low]
Should this size the allocation with min_t(unsigned int,
fiemap.fm_extent_count, FIEMAP_BATCH_EXTENTS)?

As written, even a small probe (such as fm_extent_count =3D 1 or xfs_io's
default 32 extents) allocates a full page (4 KiB, or 64 KiB on 64K-page
kernels) even though fieinfo.fi_extents_max is capped to
min_t(unsigned int, left, FIEMAP_BATCH_EXTENTS) below.

[ ... ]

> +	for (;;) {
> +		fieinfo.fi_flags =3D flags;
> +		fieinfo.fi_extents_mapped =3D 0;
> +		fieinfo.fi_extents_max =3D min_t(unsigned int, left,
> +					       FIEMAP_BATCH_EXTENTS);
> +
> +		error =3D fiemap_fn(inode, &fieinfo, start, len);

[Severity: Medium]
Can splitting a large FS_IOC_FIEMAP request at 73 extents corrupt the
extents returned by f2fs_fiemap() on a compressed file?

In f2fs, a compressed cluster stores COMPRESS_ADDR at logical block C,
its compressed data blocks at C + 1 .. C + valid_nr_cpages, and NEW_ADDR
or NULL_ADDR in the trailing slots.  If a fragmented compressed cluster
emits its first physical extent P1 as the 73rd extent in a batch,
f2fs_fiemap() returns 0 mid-cluster and fiemap_next_range() resumes the
next pass at start_blk =3D C + 1.

That second pass enters f2fs_fiemap() with compr_cluster =3D false and
misses COMPRESS_ADDR at C, so it reads dnode slot C + 1 without the +1
offset, emits P1 a second time without FIEMAP_EXTENT_ENCODED, drops
FIEMAP_EXTENT_ENCODED on the remaining cluster blocks, and reports
trailing NEW_ADDR/NULL_ADDR slots as spurious FIEMAP_EXTENT_UNWRITTEN
extents or holes.  Before this patch, a caller with fm_extent_count > 73
mapped the file in one pass without splitting clusters.

[Severity: Medium]
Does capping fi_extents_max to 73 extents cause ~14x RPC amplification
in smb3_fiemap()?

smb3_fiemap() unconditionally requests 1024 ranges per
SMB2_ioctl(FSCTL_QUERY_ALLOCATED_RANGES) call without bounding the
request by fei->fi_extents_max.  When fiemap_fill_next_extent() returns
1 on the 73rd extent, smb3_fiemap() jumps to out:, frees out_data, and
discards up to 951 already-fetched ranges, while cifs_fiemap() also
repeats filemap_fdatawait() and find_readable_file() on every 73-extent
pass.

[Severity: Medium]
Does exiting extent_fiemap() every 73 extents thrash btrfs's backref
sharedness cache on snapshotted or fragmented files?

Previously, btrfs_fiemap() ran once per ioctl and preserved backref_ctx,
btrfs_path, and btrfs_inode_lock across its internal 128-entry flushes.
Returning every 73 extents frees btrfs_backref_share_check_ctx on each
pass, causing repeated cold misses in lookup_backref_shared_cache()
within the same 16 KiB leaf and forcing full backref tree walks, along
with repeated path allocations, inode relocking, and extra
fiemap_find_last_extent_offset() lookups.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-work-fiema=
p-kbuf-v1-0-f7b64765130b@kernel.org?part=3D5
