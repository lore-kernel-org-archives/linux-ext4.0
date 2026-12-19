Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797703830;
	b=C6rBrFP0lgMSnB55fk9hzCz9kDxyBxKiA4Q193+ALIVwMsOPUSr0M/4l18x/RwSo7xl/
	 +sOG8tUO4g+ce5oMgL5y62AF3ydg2RUy9JM5IJujQfcxQWHsdIukpRDUmHtJWu2esfcB2
	 PdTVr9ZTazP49DZnko5eOq9PX3qYzlXVedJEYeiDecOxHaDqkY7rzca5oZApttjeV9Mql
	 iSRinNrchYAyApS5sAFk1ZlUSyxeVQmCfs3LhD7SrsRliQEXZ7ESFY1AdbqG9YSEtUfpD
	 6raqJtJ3gMzcZfN0PzJENjY5K664subxzlR+hgzHAO+mpB+MeCPfB6cOFJt8PqtmE4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797703830;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jFH1JpnLuzcecln40tmKoy8GUBYb3GffUUQa6gQUfOA=;
	b=NzYlJu+Yy+WfEy1bz44RPYWrcfkdJsD3eJO1vVLx/nT6SMZ0Bk0zCU/4IRKfzvxQ9vCI
	 +2J7DyrXlKLtE9VZOuBDf5oxKAlRPbaNSl685KebzURomwW3Hw8dSpxvZDPqDOcyT8Tsm
	 93wy3MftzEDe1O/mmVeNQ2iHWXq+VBOe0cmDI4q/y3A0ZwZozhrXsLLaXDhlRPfBYjih+
	 oDs1Aj8GhTcL0q7sdD6RJZVzYOt4so0KXnTwuKQNIh8RmdX/OqAaCh7/f4NK+Q67lJG1a
	 k+g6zc/4pvuuyUqu3SMYahVQ0PW+D3JIuHtAcOnEENpOPiLcF1bj2ItyvgWda791xGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gVQG6b7e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2805A606A334
	for <linux-ext4@vger.kernel.org>; Sat, 19 Dec 2026 18:10:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gVQG6b7e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 747521F000D9;
	Sat, 19 Dec 2026 18:10:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797703829;
	bh=jFH1JpnLuzcecln40tmKoy8GUBYb3GffUUQa6gQUfOA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gVQG6b7e2T5Ug32bRCmSdv51IqSKLm3axe1R2OhzWBF3yryan4ShBKJZ4Z4hyXKXS
	 2Ve8kB3pgWmya/72PE+O5RMgvnzMRLzKeFwk3SgTuxvWHw6SUD2gaNteK6af9BsZu6
	 G/Ip1e6Z/jr5+q5lwyz/FxbU0IyYbj29SC1jd0CkgPklQojm+5KCVMUNUIX0GA3Up4
	 53UC9AXkyk1/t9CsFl9gxq/MZVRuFCykVh76J8BgYFRVwjunjeNtTBYsLpwLWux3Ki
	 JCJBGKGkhgZFaQqj7c71ki6se3hZVOdxrwZiS+noVAJwDiVFb3L3U2qu8kPagieiXS
	 vEMMcST08fpBQ==
Message-ID: <sashiko-outbox-279757@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/6] fs: fix 32-bit truncation of directory page count
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nikolai Dokutovich" <ndokutovich@gmail.com>, "Jan Kara" <jack@suse.cz>, "Ryusuke
 Konishi" <konishi.ryusuke@gmail.com>, "Christian Brauner" <brauner@kernel.org>, "Al
 Viro" <viro@zeniv.linux.org.uk>, "Matthew Wilcox" <willy@infradead.org>
Cc: linux-ext4@vger.kernel.org, linux-mm@kvack.org, tytso@mit.edu
In-Reply-To: <20261218180946.77-7-ndokutovich@gmail.com>
References: <20261218180946.77-1-ndokutovich@gmail.com>
 <20261218180946.77-7-ndokutovich@gmail.com>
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
Date: Sat, 19 Dec 2026 18:10:29 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] fs/minix: unfixed minix_add_link() 4 GiB cap and
  minix_readdir() 32-bit pos
- [Medium] fs: nilfs_add_link() and ufs_add_link() overflow 32-bit
  MAX_LFS_FILESIZE
- [Medium] fs: dir_pages() reads inode->i_size without i_size_read() on
  32-bit SMP
--

commit 69b72994b3bf064b6bd52718e7da1eb0aab6cfb5
Author: Nikolai Dokutovich <ndokutovich@gmail.com>

fs: fix 32-bit truncation of directory page count

This commit casts inode->i_size to u64 before adding PAGE_SIZE - 1 and
shifting by PAGE_SHIFT in dir_pages(), so that 32-bit kernels do not
truncate directory sizes above 4 GiB - PAGE_SIZE before computing the page
count.

> diff --git a/include/linux/pagemap.h b/include/linux/pagemap.h
> index 73af18a373670..76e826cfcbe45 100644
> --- a/include/linux/pagemap.h
> +++ b/include/linux/pagemap.h
> @@ -1632,8 +1632,8 @@ static inline size_t readahead_batch_length(const s=
truct readahead_control *rac)
> =20
>  static inline unsigned long dir_pages(const struct inode *inode)
>  {
> -	return (unsigned long)(inode->i_size + PAGE_SIZE - 1) >>
> -			       PAGE_SHIFT;
> +	return (unsigned long)(((u64)inode->i_size + PAGE_SIZE - 1) >>
> +			       PAGE_SHIFT);
>  }

[Severity: Medium]
Does this expose unfixed 4 GiB bugs in fs/minix/dir.c on 32-bit kernels?

The series fixed ufs, nilfs2, ext2 (including commit "ext2: reject
directory growth beyond 32-bit size limit"), and qnx6, but omitted
fs/minix/dir.c.  On Minix V2/V3, raw_inode->i_size is __u32, yet
block_to_path() lets a directory with s_maxbytes =3D=3D U32_MAX reach 4 GiB.

With dir_pages() now returning 0x100000 on 32-bit, minix_add_link() has no
U32_MAX cap check, so dir_commit_chunk() can grow dir->i_size to
0x100000000.  V2_minix_update_inode() then silently truncates the on-disk
i_size to 0, making the directory appear empty after eviction or remount.

Separately, minix_readdir() truncates loff_t ctx->pos to 32-bit unsigned
long pos and runs ctx->pos =3D pos =3D ALIGN(pos, chunk_size).  At ctx->pos=
 =3D=3D
0x100000000 on a 4 GiB directory (or when seeking near U32_MAX), pos wraps
to 0 and readdir() loops forever instead of returning EOF.

[Severity: Medium]
Can nilfs_add_link() and ufs_add_link() now grow dir->i_size past 32-bit
MAX_LFS_FILESIZE and cause dir_pages() to wrap to 0?

On 32-bit kernels, MAX_LFS_FILESIZE is ((loff_t)ULONG_MAX << PAGE_SHIFT),
so dir_pages() now returns ULONG_MAX at that limit.  Both nilfs_add_link()
and ufs_add_link() loop with for (n =3D 0; n <=3D npages; n++) and lack a c=
heck
against dir->i_sb->s_maxbytes before appending a chunk.

At dir->i_size =3D=3D MAX_LFS_FILESIZE, iteration n =3D=3D ULONG_MAX extends
dir->i_size past MAX_LFS_FILESIZE in nilfs_commit_chunk() or
ufs_commit_chunk().  The next dir_pages() call then truncates to 0, letting
rmdir() remove a non-empty directory and causing add_link() to hit BUG().

In addition, if iteration n =3D=3D ULONG_MAX finishes without finding space=
 or
returning an error, n <=3D npages remains true for unsigned long n, so n++
wraps to 0 and the loop spins forever under i_rwsem.

[Severity: Medium]
Should dir_pages() use i_size_read(inode) to avoid torn 64-bit loads on
32-bit SMP?

Previously on 32-bit kernels, dir_pages() only depended on the low 32 bits
of inode->i_size.  Widening to (u64)inode->i_size performs two 32-bit loads
without i_size_seqcount protection, while exportfs reconnect_one() calls
nilfs_get_parent() and ufs_get_parent() without holding i_rwsem:

CPU0                                CPU1
reconnect_one()                     nilfs_add_link()
  nilfs_get_parent()                  nilfs_commit_chunk()
    nilfs_find_entry()                  i_size_write(dir, 0x100000000)
      dir_pages()                         write low 32 bits (0)
        load high 32 bits (0)
        load low 32 bits (0)  <-- torn read, returns 0 pages
                                          write high 32 bits (1)

A torn read across a 4 GiB boundary can return 0 pages and fail lookup with
-ENOENT/-ESTALE, or read 0x1fffff000 and scan ~1M pages past EOF.  Since
dir_pages() callers run in sleepable process context, i_size_read(inode)
can be used here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218180946.77-1=
-ndokutovich@gmail.com?part=3D6
