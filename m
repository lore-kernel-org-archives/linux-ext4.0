Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796859632;
	b=w/JT/SfJ+8QwGgyWhwuB3uvPa+K/Bb5L816yVX466MOSX0OLyr5PZ5eaJnhKoZlAxuOQ
	 PAnnUSF77WuJNJYvQvQonuPBDg6gPdgS5vdhU2JSKXlLIgYs8s8aM1GsztGSagf6K31Op
	 zhjfJakLyTUqHpXTaRqJ+c4o9td0+vlZAKDNzKx/P5k8UOQJ1cuKF05g/GVAuF7Z7O2m3
	 uLy0GsvWH5MZIiejMZeVfbksQ9TXIBEpnP/NK2j3nbLOi/xRHFYb8s0bWCw52mJqHpumK
	 q/v4G8GdQobSbnscFkHGXRDYq/51dVjBDN5dgs2+h8xgVRWXHJ033KtvzUQi+2reT4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796859632;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3rQYKvYA+ZBF+D46UyXypF5ujFggBlFmemKwBUxpe+8=;
	b=fQla/8QVu3UQOOUxKmCckmsirnbqSzH/IcXLhNPU57SFslz44begxKgTUii/yG90o7Ni
	 KVOSJgo5t8O2E1Gzi9GvGZZ8TmT6n08A6LY/bPiICbFgd8Lcs71jy6nLFlfWzyUV27ivs
	 D49hQnrF/YyE3BVjLt3ALgT9S6VAkgpLf/nyATWG9Br484rMQ8NQOnT6FdPDm50WgESOz
	 3juThwOrUG5gFJUwq+xeDyMWMKIht/vACT79kfXNq7CnJp1OOYbcqMh95uJx2X5O62Zcl
	 S6Aw7o/UHwVBtLxjB4kipl6/ZCM2ZdERIxWzs9Z8qK+4pjQOnJz7+01MNebuyPaJMLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WB3ni3Wz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6561606A31A;
	Wed,  9 Dec 2026 23:40:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WB3ni3Wz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 567BD1F0092B;
	Wed,  9 Dec 2026 23:40:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796859632;
	bh=3rQYKvYA+ZBF+D46UyXypF5ujFggBlFmemKwBUxpe+8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WB3ni3WzN5DPYrQhhOZCpZ/F72KEJ0cYNqfhMPrYsyq2LXCRjEtRaQbgbKK9ksBd/
	 xstzAuDMnPrqAsTl1R0PZsz7qtzqhxO+1JkHe0Tzgpe6Z/WNdZzZX/hvs8lHNAWvC0
	 //XB4xzCv5YGz1JXWik7kNuYbg1xJ6EV0epVdJJqjaRuRw67vuyYCcW9SmjpgQAyHe
	 RlU0Vro8fdcRZ7/byWouB9qNPag2urdNgw5FWwSMW5KC5QCfVTtwg1dex8SMdQu30s
	 IKYsKrOFBY0THwWstZcCDM/xCekN70zuAc+X8bbQQF2vP7UiCuN4PfI/5XP+8TbsMs
	 JYfyUWADSUR0w==
Message-ID: <sashiko-outbox-259867@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] fsverity: Hold inode lock while building the Merkle
 tree
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Biggers" <ebiggers@kernel.org>, fsverity@lists.linux.dev
Cc: linux-ext4@vger.kernel.org, "Andrey Albershteyn" <aalbersh@kernel.org>, "Christoph
 Hellwig" <hch@lst.de>, dsterba@suse.cz, tytso@mit.edu
In-Reply-To: <20261209231745.53819-1-ebiggers@kernel.org>
References: <20261209231745.53819-1-ebiggers@kernel.org>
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
Date: Wed, 09 Dec 2026 23:40:31 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] fsverity: enable_verity() i_rwsem hold allows unprivileged VFS
  lock DoS
- [Medium] fsverity: enable_verity() holds i_rwsem across
  request_module()
--

commit 24ac2a9f6aa2241aebe26aac52e0925776fd4d0c
Author: Eric Biggers <ebiggers@kernel.org>

fsverity: Hold inode lock while building the Merkle tree

This commit holds i_rwsem continuously from ->begin_enable_verity()
through ->end_enable_verity() to exclude concurrent operations that
modify inode state without a writable fd, and switches Merkle tree data
reads from __kernel_read() to filemap_read().

Link: https://lore.kernel.org/r/20261209073318.GJ2380@sol

> diff --git a/fs/verity/enable.c b/fs/verity/enable.c
> index fe8493280b77a..364a1d61bc7af 100644
> --- a/fs/verity/enable.c
> +++ b/fs/verity/enable.c

[ ... ]

> @@ -228,27 +252,25 @@ static int enable_verity(struct file *filp,
>  	trace_fsverity_enable(inode, &params);
> =20
>  	/*
> -	 * Start enabling verity on this file, serialized by the inode lock.
> -	 * Fail if verity is already enabled or is already being enabled.
> +	 * Hold the inode lock continuously from ->begin_enable_verity() through
> +	 * ->end_enable_verity().  This serializes concurrent enables, and it
> +	 * excludes operations that deny_write_access() doesn't, i.e. ones that
> +	 * take i_rwsem but don't need a writable fd, such as FS_IOC_SETFLAGS.
> +	 * It's also required because ->write_merkle_tree_block() may do
> +	 * buffered writes to the pagecache.
>  	 */
> -	inode_lock(inode);
> -	if (IS_VERITY(inode))
> -		err =3D -EEXIST;
> -	else
> -		err =3D vops->begin_enable_verity(filp);
> -	inode_unlock(inode);
> +	err =3D inode_lock_killable(inode);
>  	if (err)
>  		goto out;
> +	if (IS_VERITY(inode)) {
> +		err =3D -EEXIST;
> +		goto out_unlock;
> +	}
> +	err =3D vops->begin_enable_verity(filp);
> +	if (err)
> +		goto out_unlock;
> =20
> -	/*
> -	 * Build the Merkle tree.  Don't hold the inode lock during this, since
> -	 * on huge files this may take a very long time and we don't want to
> -	 * force unrelated syscalls like chown() to block forever.  We don't
> -	 * need the inode lock here because deny_write_access() already prevents
> -	 * the file from being written to or truncated, and we still serialize
> -	 * ->begin_enable_verity() and ->end_enable_verity() using the inode
> -	 * lock and only allow one process to be here at a time on a given file.
> -	 */
> +	/* Build the Merkle tree. */
>  	BUILD_BUG_ON(sizeof(desc->root_hash) < FS_VERITY_MAX_DIGEST_SIZE);
>  	err =3D build_merkle_tree(filp, &params, desc->root_hash);
>  	if (err) {

[Severity: High]
Can an unprivileged user hold i_rwsem here long enough to pin
sb->s_vfs_rename_mutex across the entire filesystem?

build_merkle_tree() hashes every block up to inode->i_size without
skipping holes.  With PAGE_SIZE blocks and SHA-256, a sparse file only
writes about 1/128th of its logical size as Merkle tree blocks, so a user
with minimal disk usage can hold inode->i_rwsem for minutes to hours.

A concurrent cross-directory rename() on that file acquires
sb->s_vfs_rename_mutex in lock_rename() and then blocks uninterruptibly
on inode_lock() in vfs_rename() -> lock_two_nondirectories().

This stalls all cross-directory renames on the filesystem for all users
and triggers hung-task warnings (or panics with kernel.hung_task_panic=3D1).
A concurrent unlink() similarly pins the parent directory's i_rwsem in
vfs_unlink().

[ ... ]

> @@ -285,13 +307,8 @@ static int enable_verity(struct file *filp,
>  		goto rollback;
>  	}
> =20
> -	/*
> -	 * Tell the filesystem to finish enabling verity on the file.
> -	 * Serialized with ->begin_enable_verity() by the inode lock.
> -	 */
> -	inode_lock(inode);
> +	/* Tell the filesystem to finish enabling verity on the file. */
>  	err =3D vops->end_enable_verity(filp, desc, desc_size, params.tree_size=
);
> -	inode_unlock(inode);

[Severity: Medium]
Will calling fsverity_create_info() with i_rwsem held deadlock against
request_module() when IMA is active?

With builtin signatures enabled and a non-empty .fs-verity keyring,
fsverity_create_info() -> fsverity_verify_signature() calls
crypto_alloc_shash() in pkcs7_digest() and crypto_alloc_sig() in
public_key_verify_signature() without CRYPTO_NOLOAD.

If the algorithm is not yet loaded, crypto_larval_lookup() calls
request_module() and waits for /sbin/modprobe to exit.  If modprobe mmaps
the target file (such as libc.so) with PROT_EXEC, IMA's
process_measurement() blocks on uninterruptible inode_lock():

FS_IOC_ENABLE_VERITY                /sbin/modprobe
--------------------                --------------
enable_verity()
  inode_lock_killable(inode)
  fsverity_create_info()
    fsverity_verify_signature()
      ...
        crypto_larval_lookup()
          request_module()
            call_usermodehelper_exec()
            (waits for modprobe)
                                    ima_file_mmap()
                                      process_measurement()
                                        inode_lock(inode)  <-- deadlock

Both modprobe and the kworker waiting on it hang in uninterruptible sleep
until the FS_IOC_ENABLE_VERITY caller receives SIGKILL, stalling other
operations on that inode across the system.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209231745.5381=
9-1-ebiggers@kernel.org?part=3D1
