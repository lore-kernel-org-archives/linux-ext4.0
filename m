Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797174592;
	b=YO1j/p06VhFhNGPKucH8TshQTo/ByhOgOxAVvLaTqJ5w82Av6VyC8mdGo5vDcIbd7cza
	 cK34afFij7669yNQGDjPOHwvGJqwSIwaQ1kdiIh0dcVzSjdsSD9ZI89jZdfvXE3QBhf4p
	 HRXYIW48nv5Ztm37EwH0timo7TSzkLKgKCWgy5KKC393Qnm+FAiGSIW+I+xPFSEY0YaBv
	 VimWym1NekMfWQe+amYkI5Au32w6gYCJBIA8Ipq0cUQskg4oFrR/TnPHJ0cfS/M7c8KCb
	 VDyNwIcKo3l2WGGzQ6Hugf0FRK2fMHDaBlBdjupyZaCx2x85XtSO7wQPWefKe3ZcwFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797174592;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CfyFYX2MUVvCfKAEOLhyktEWotQcD2T4gKXfb4cH9f4=;
	b=Cqftk57ab6NkkyuKAwq7eNBHNcdSnVj6V1/i2l15XMd8ggl8X++czPVPYg0NSR1pseAv
	 SP2/nS1YRvF7D7YzTGjM8vgVtn2ih/8tMnnTaknGcNkf0E5L0rjvf5353EqdOIwcWarSu
	 ++xjXGEtIP63iVVcYmyP8sRvDOI2BWr/X8iOQ/Eu4C4yAC2g8ARY5zyd66os805OPSRwq
	 dpB8OHhfcRpjRbBHABvatrR/PvYwHui5JIMdHu95hBQ/LhY7uqSH9wcM323zownk7Tq48
	 0LYSaIVgXCnQCvCrbsKpn/FKq8PPyg0hF6hJqM/RhIjI2s8GEjid+KGvRifmHLRgkRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Th7rKgDo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B4F5606A327;
	Sun, 13 Dec 2026 15:09:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Th7rKgDo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4F141F01563;
	Sun, 13 Dec 2026 15:09:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797174592;
	bh=CfyFYX2MUVvCfKAEOLhyktEWotQcD2T4gKXfb4cH9f4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Th7rKgDot3qj9+Q4ME/8sPHkxQiAVBQE0bVtAu2xDfoECP8MNFuemgLu420UncKLk
	 3ospuspPyXtIaz6HATomHtzkZAGfzDOIx8pvNJKSsVA6b/RUQMJwgNDS8iOg9ikWJx
	 flIEPtAptsyym/uf4PqBWBykxNv1xOMM19k3OWLEVcHHDOrjghaiQ5zb1D1r3cdj2P
	 XDGq6xUKaU9TqwADbc8qAWPIYSPApKCzyQL7wLrv1PqTM4AqRcCKV1CWVsUBd5jloQ
	 V+wuVBZesHKlMw7nAN7i6s+gKRFM5rpWvKCzu2Jw7JOTVBNJs5sWR6nLglM0m98yQd
	 NoOX3SIQ6dShw==
Message-ID: <sashiko-outbox-266879@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] fs: report writeback errors to fsync after a
 synchronous write
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ding Feng" <dingf3ng@gmail.com>
Cc: "Jeff Layton" <jlayton@kernel.org>, NeilBrown <neil@brown.name>, "Christian
 Brauner" <brauner@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>, "Jan
 Kara" <jack@suse.cz>, "Matthew Wilcox" <willy@infradead.org>, "Jens Axboe" <axboe@kernel.dk>, "Trond
 Myklebust" <trondmy@kernel.org>, "Anna Schumaker" <anna@kernel.org>, "Chuck
 Lever" <cel@kernel.org>, "Miklos Szeredi" <miklos@szeredi.hu>, "Amir
 Goldstein" <amir73il@gmail.com>, "Tyler Hicks" <code@tyhicks.com>, "Namjae
 Jeon" <linkinjeon@kernel.org>, "Jan Harkes" <jaharkes@cs.cmu.edu>, "Dan
 Williams" <djbw@kernel.org>, "Vishal Verma" <vishal.l.verma@intel.com>, "Dave
 Jiang" <dave.jiang@intel.com>, "Alison Schofield" <alison.schofield@intel.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam
 R . Howlett" <liam@infradead.org>, "Suren Baghdasaryan" <surenb@google.com>, linux-cifs@vger.kernel.org, codalist@coda.cs.cmu.edu, linux-mm@kvack.org, nvdimm@lists.linux.dev, linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261212150819.32498-1-dingf3ng@gmail.com>
References: <20261212150819.32498-1-dingf3ng@gmail.com>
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
Date: Sun, 13 Dec 2026 15:09:50 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] nfs: nfs_write_reported() can advance f_fsync_err past an
  unreported EIO
- [Medium] overlayfs/coda: fsync can advance f_fsync_err and swallow
  writeback errors
- [Medium] fs: struct file alignment hole inflates 32-bit filp slab by
  50%
- [Low] fs: unmarked store to f_fsync_err in
  file_check_and_advance_fsync_err()
--

commit 1a3ba74af187ec7738ee76ab91bb11a3d23a7120
Author: Ding Feng <dingf3ng@gmail.com>

fs: report writeback errors to fsync after a synchronous write

This commit adds a second errseq_t cursor (f_fsync_err) to struct file so
that fsync(), fdatasync(), msync(), sync_file_range(), and async fsync
requests still report writeback errors that were already observed by a
synchronous write.

Link: https://lore.kernel.org/r/87fub75xxr.fsf@notabene.neil.brown.name

[ ... ]

> diff --git a/fs/nfs/file.c b/fs/nfs/file.c
> index 38f830a6467c9..3004c120ea21a 100644
> --- a/fs/nfs/file.c
> +++ b/fs/nfs/file.c
> @@ -734,6 +734,13 @@ static const struct vm_operations_struct nfs_file_vm=
_ops =3D {
>  	.page_mkwrite =3D nfs_vm_page_mkwrite,
>  };
> =20
> +/* fsync() does not repeat these errors after write() has reported them.=
 */
> +static void nfs_write_reported(struct file *file, int error)
> +{
> +	if (error =3D=3D -EDQUOT || error =3D=3D -EFBIG || error =3D=3D -ENOSPC)
> +		file_check_and_advance_fsync_err(file);
> +}
> +
>  ssize_t nfs_file_write(struct kiocb *iocb, struct iov_iter *from)
>  {
>  	struct file *file =3D iocb->ki_filp;
> @@ -801,8 +808,10 @@ ssize_t nfs_file_write(struct kiocb *iocb, struct io=
v_iter *from)
>  					iocb->ki_pos - 1);
>  	}
>  	result =3D generic_write_sync(iocb, written);
> -	if (result < 0)
> +	if (result < 0) {
> +		nfs_write_reported(file, result);
>  		return result;
> +	}
> =20
>  out:
>  	/* Return error values */
> @@ -815,6 +824,7 @@ ssize_t nfs_file_write(struct kiocb *iocb, struct iov=
_iter *from)
>  	case -ENOSPC:
>  		nfs_wb_all(inode);
>  		error =3D file_check_and_advance_wb_err(file);
> +		nfs_write_reported(file, error);
>  		if (error < 0)
>  			result =3D error;
>  	}

[Severity: Medium]
Can nfs_write_reported() advance file->f_fsync_err past an unreported -EIO?

nfs_end_io_write() releases inode->i_rwsem before generic_write_sync() and
file_check_and_advance_wb_err(), and file->f_lock is dropped before
nfs_write_reported() calls file_check_and_advance_fsync_err():

CPU0                                  CPU1
nfs_file_write()
  nfs_end_io_write(inode)
  file_check_and_advance_wb_err()
    (f_wb_err =3D seq1/-ENOSPC)
                                      nfs_file_write() (O_SYNC)
                                        generic_write_sync()
                                          (f_wb_err =3D seq2/-EIO)
                                        nfs_write_reported(file, -EIO)
                                          (leaves f_fsync_err behind)
  nfs_write_reported(file, -ENOSPC)
    file_check_and_advance_fsync_err()
      f_fsync_err =3D f_wb_err          <-- swallows -EIO

Because file_check_and_advance_fsync_err() unconditionally copies f_wb_err
into f_fsync_err and nfs_write_reported() discards the return value, a later
fsync() sees f_fsync_err =3D=3D f_wb_err and returns 0, losing the -EIO.

The same happens on a single thread if an earlier synchronous write left an
unreported -EIO in f_wb_err and a later generic_write_sync() fails in
pnfs_sync_inode() with -ENOSPC, -EDQUOT, or -EFBIG without updating
mapping->wb_err.

Advancing f_fsync_err under file->f_lock should check that file->f_wb_err
still encodes one of the suppressed errors (or the specific errseq_t observ=
ed
by that write).

[ ... ]

> diff --git a/fs/overlayfs/file.c b/fs/overlayfs/file.c
> index 7433220d4ad6c..4eb5f06b58893 100644
> --- a/fs/overlayfs/file.c
> +++ b/fs/overlayfs/file.c
> @@ -462,7 +462,11 @@ static int ovl_fsync(struct file *file, loff_t start=
, loff_t end, int datasync)
>  		return PTR_ERR(upperfile);
> =20
>  	with_ovl_creds(file_inode(file)->i_sb)
> -		return vfs_fsync_range(upperfile, start, end, datasync);
> +		ret =3D vfs_fsync_range(upperfile, start, end, datasync);
> +	/* msync() syncs upperfile directly and must not repeat the error. */
> +	if (ret)
> +		file_check_and_advance_fsync_err(upperfile);
> +	return ret;
>  }

[Severity: Medium]
Can ovl_fsync() swallow a pending writeback error on upperfile when
vfs_fsync_range() returns an unrelated error?

If an earlier synchronous write failed with -EIO and left f_fsync_err behind
f_wb_err, and a later fsync() fails in vfs_fsync_range() with a non-writeba=
ck
error such as -EINTR or -ENOMEM, file_check_and_advance_fsync_err(upperfile)
advances f_fsync_err past the -EIO and discards it.  A subsequent msync() on
the mapped upperfile then returns 0, so neither fsync() nor msync() reports
the writeback error.

coda_fsync() has the same problem on host_file.  In ovl_fsync(), which does
not hold inode_lock(), a concurrent synchronous ovl_write_iter() can also
advance upperfile->f_wb_err to a newer -EIO before
file_check_and_advance_fsync_err() runs, dropping the newer error.

> diff --git a/fs/sync.c b/fs/sync.c
> index 4a84dd837b863..8931ac07a1860 100644
> --- a/fs/sync.c
> +++ b/fs/sync.c

[ ... ]

> +int file_check_and_advance_fsync_err(struct file *file)
> +{
> +	int err;
> +
> +	if (READ_ONCE(file->f_fsync_err) =3D=3D READ_ONCE(file->f_wb_err))
> +		return 0;
> +
> +	spin_lock(&file->f_lock);
> +	err =3D errseq_check(&file->f_wb_err, file->f_fsync_err);
> +	file->f_fsync_err =3D file->f_wb_err;
> +	spin_unlock(&file->f_lock);
> +	return err;
> +}

[Severity: Low]
Should the store to file->f_fsync_err use WRITE_ONCE()?  The lockless fast
path reads file->f_fsync_err with READ_ONCE(), so a plain assignment here
triggers a KCSAN data race when two threads call
file_check_and_advance_fsync_err() concurrently on the same open file.

[ ... ]

> diff --git a/include/linux/fs.h b/include/linux/fs.h
> index 016eeea5da5bf..b3bd78958920e 100644
> --- a/include/linux/fs.h
> +++ b/include/linux/fs.h

[ ... ]

> @@ -1286,6 +1287,7 @@ struct file {
>  	/* --- cacheline 2 boundary (128 bytes) --- */
>  	errseq_t			f_wb_err;
>  	errseq_t			f_sb_err;
> +	errseq_t			f_fsync_err;
>  #ifdef CONFIG_EPOLL
>  	struct hlist_head		*f_ep;
>  #endif

[Severity: Medium]
Does placing f_fsync_err here inflate the filp slab object by 50% on 32-bit
SMP?

On 32-bit EABI SMP (such as ARMv7 with 64-byte L1 cache lines,
CONFIG_SECURITY, and CONFIG_EPOLL), inserting f_fsync_err before f_ep creat=
es
a 4-byte alignment hole before the 8-byte aligned f_ra union, growing
sizeof(struct file) from 128 to 136 bytes.  Because files_init() creates
__filp_cache with SLAB_HWCACHE_ALIGN, each filp slab object rounds up from
128 to 192 bytes and f_ref is pushed onto a third cache line.

Placing f_fsync_err after f_ref fills the existing 4-byte tail hole on 32-b=
it
while keeping sizeof(struct file) at 184 bytes on 64-bit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212150819.3249=
8-1-dingf3ng@gmail.com?part=3D1
