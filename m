Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591590;
	b=zIhy5iQHzV0HNy92a67gd3IzuTpajRmBwcs2R+bBx3PTom+Z0djb+u5hEsANmElW+trn
	 WhkMqOcbima4vcNLiAaEQC2yE+vFYN3F6m99AxhaQpE3wxyd7+njAlZUUgEDGJvn1DYwh
	 iwegbnCpNncEBu+6YEdLE+KFx2mnxHQKTWhje+i+c4GPRNjRUc4WTNbuvJneAPrfEM6V6
	 tL0VOMdBY7/mqyIPNttNL/ZoAr00luvK8XCpVRpWYeIjd3+NsVlnLQlhuYwOJ39Dqa4KV
	 LIMImkToSv6fnjvNUZflWVfmiKVhhTDQmJkz9uJRTPgTLxz3UBnheMjpKnj+juqKvvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591590;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=es+VOCMfwhH+FRxBhtmxkc3c6MXeaM5L2gGBLIKTesU=;
	b=O9wvyb02UxM0ioVklPkT8Vc3+U6bACfdKJk1KbJJJ9SdWuG1OToernfo7XgI7LwcpjAZ
	 oTNsDPDyPiQtDja0iiYniNxwrnldT/j/6qdQt7CeL1yccG6qH1Ogv9gI5BdgcwJfb6444
	 X7ic4PVyJKytWbGeErJ22CHXAizD/wRoG9o4GJfGFBD0pSM6ve5N2+zIL4q1xNHc/rax3
	 JKE5aOzE0DQEBpRe14vt9yjh54Q7VcDh5iHLFDzgfhuuvIm3DRwChdQZZV6+nLlpWfxbX
	 iY2hmhrE/JjMMZFvVO6sgbO10i9N2nSGfVMxz2d3EugsKZCDS9iuw/0OqjNaijalhvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kZ7urArf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03ACF606A331;
	Fri, 18 Dec 2026 10:59:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kZ7urArf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 661771F000D9;
	Fri, 18 Dec 2026 10:59:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797591589;
	bh=es+VOCMfwhH+FRxBhtmxkc3c6MXeaM5L2gGBLIKTesU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kZ7urArfVXEqnFxIzjngnHRqeDA4L2bX7BtIKOsQ44G33Wp8OVEuMkDKX4k7nP6GX
	 LyjZkYhjWmc9uElYEvdZoISHL9DoKdzB45MoFkxMRVUQ6u10e6TgDRdZiW1hZPVCv5
	 6DCQ0cbC4C1Ji+ESOFJo6b3DUK2Z/b4wHqEb6LU/Ol35klmd4jGZvLxb1eN9tVzL4J
	 QNw1pIPz9Atjp+c1KopNN8KfP0ajrL3Vo0hH2zHKZvfeFYBf33k/SLhc4LkcPrjKlR
	 dzmaW9Eleo0s6WXCSLT1cUeIZzLYoJMt/Si7w4P+WM1dxF45f9RiHqyS1B1Dm5U5dj
	 d5TbhdpjJ9V9Q==
Message-ID: <sashiko-outbox-277385@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/11] ntfs3: report the direct I/O alignment
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chung-Wei Lan" <zwwe1f@gmail.com>
Cc: exfat@lists.linux.dev, linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261218101202.241119-11-zwwe1f@gmail.com>
References: <20261218101202.241119-1-zwwe1f@gmail.com>
 <20261218101202.241119-11-zwwe1f@gmail.com>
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
Date: Fri, 18 Dec 2026 10:59:49 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ntfs3: ntfs_getattr() reports zero STATX_DIOALIGN for new
  resident files
- [Medium] ntfs3: ntfs_getattr() reports non-zero STATX_DIOALIGN when
  DIO is rejected
- [Low] ntfs3: lockless data race in ntfs_dio_alignment() called by
  ntfs_getattr()
--

commit 000dfb62ed8159ca4ead79077b91b0410d2a6248
Author: Chung-Wei Lan <zwwe1f@gmail.com>

ntfs3: report the direct I/O alignment

This commit adds STATX_DIOALIGN reporting to ntfs_getattr() for regular
files using ntfs_dio_alignment() and bdev_dma_alignment().

> diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
> index f72e8483a8337..5e6200b10bafd 100644
> --- a/fs/ntfs3/file.c
> +++ b/fs/ntfs3/file.c
> @@ -297,6 +297,23 @@ int ntfs_getattr(const struct mnt_idmap *idmap, cons=
t struct path *path,
>  	stat->attributes_mask |=3D STATX_ATTR_COMPRESSED | STATX_ATTR_ENCRYPTED=
 |
>  				 STATX_ATTR_IMMUTABLE | STATX_ATTR_APPEND;
> =20
> +	/*
> +	 * Direct I/O that ntfs_should_use_dio() turns down goes through the
> +	 * page cache, so report the alignment it checks, 0 if it turns down al=
l.
> +	 */
> +	if ((request_mask & STATX_DIOALIGN) && S_ISREG(inode->i_mode)) {
> +		u32 align =3D ntfs_dio_alignment(inode);
> +
> +		stat->result_mask |=3D STATX_DIOALIGN;
> +		if (align) {
> +			struct block_device *bdev =3D inode->i_sb->s_bdev;
> +
> +			stat->dio_mem_align =3D max(align,
> +						  bdev_dma_alignment(bdev) + 1);
> +			stat->dio_offset_align =3D align;
> +		}
> +	}

[Severity: Medium]
Should STATX_DIOALIGN report zero alignment for newly created regular files?

ntfs_create_inode() creates every new regular file as resident with
run_da.count =3D=3D 0, so ntfs_dio_alignment() returns 0.  Still,
ntfs_file_open() accepts O_DIRECT, and ntfs_file_write_iter() calls
ntfs_set_size() before ntfs_should_use_dio(), converting it to non-resident.

Reporting 0 here tells userspace that direct I/O is unsupported on every new
file, and nfsd_file_get_dio_attrs() caches that zero alignment for the
lifetime of the nfsd_file even after extending writes convert it.

[Severity: Medium]
Does this report non-zero alignment for files where direct I/O is rejected
with -EOPNOTSUPP?

ntfs_dio_alignment() only returns 0 for resident files without delalloc.
For non-resident compressed, encrypted, deduplicated, and QUERY_STREAMS
files, ntfs_getattr() reports non-zero alignment even though
ntfs_file_open() or the read/write paths reject O_DIRECT with -EOPNOTSUPP.

Callers relying on STATX_DIOALIGN will attempt direct I/O on those files and
fail with -EOPNOTSUPP rather than seeing 0.  Excluding those file types
before populating dio_mem_align and dio_offset_align would match the actual
direct I/O checks.

[Severity: Low]
Can calling ntfs_dio_alignment() from ntfs_getattr() race with concurrent
updates to ni->ni_flags and ni->file.run_da.count?

ntfs_getattr() runs without holding ni->ni_lock or ni->file.run_lock, and
ntfs_dio_alignment() reads both fields with plain loads:

CPU0                              CPU1
vfs_getattr_nosec()               ntfs_file_write_iter()
  ntfs_getattr()                    ...
    ntfs_dio_alignment()              attr_make_nonresident()
      is_resident(ni)                   ni->ni_flags &=3D ~NI_FLAG_RESIDENT
      ni->file.run_da.count           run_add_entry()
                                        run->count +=3D 1  <-- data race

Concurrent statx(STATX_DIOALIGN) and file writes or truncates cause an
unmarked data race on these fields, which triggers KCSAN reports and risks
compiler load/store tearing.  Using READ_ONCE()/WRITE_ONCE() or locking
around the reads would close the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218101202.2411=
19-1-zwwe1f@gmail.com?part=3D10
