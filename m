Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323164;
	b=EK+tNZnuR7SHXlmJNkrsrAQkemQc6l9kjESdIZZ5O9DUQVIkX8XX2fgmBkyEx67klVaY
	 A130gPIbRUoPFMvJZYEzxSrb8ZIAEXp0ViN/dJymhXBdm2B2K26dun8gxsvDkXaMu6zfu
	 Vnox60Tc5CLaKPcBQeptA8eX64TjoHd3f42/3DA0k7Dko3u6IIbLVUB/aVTV67uIdyhVo
	 qWEyydkOiyUvaPOamDz9EFXw/7vj9EeXkef9aYbCyHH0zkyE8EVr+d4dvM2PLB5x37ne3
	 Nmqv1Kq/N78IhytzrG5ObNn0dvFI7NB2dSueG6HfUgHeAgKobMAOf9paZx58to1blTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323164;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0g1EQ/dZJDG1dh8jbzZvFSqZmTcQ8M/y3iBx9vQcjB0=;
	b=iQTvRLOvghD/h31QXc0e4WtuKfZCgTs0+Yoei8F94a/gE9JTF3vc17Qo2heHagtVwWC4
	 /tlewcHc/ZbztkMfhM2iw8NqSFXgHHgJ/JowS/NCQMe//YlJkSk5Gs642l2LVojLooFaz
	 CL8wFLI5GCQEO2KC0jTgOHfG4+wsk3J+XLLK0TE++hRa2PXo0evn4z4R4FxH7dKpCFhYA
	 6jk1iNuCRfVyYPXiAuxjcf3CjkEaDPTnXRnS9b82uIux9y14yOlSuvbEgX475SX7TouN6
	 acwSQcotUxh0fVSu3+Pngd97rOGJLs9hPfbaGs4lwY8wJEiY+Jtik5ZO93OQGSax6zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OK86YkDq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A972606A31F;
	Tue, 15 Dec 2026 08:26:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OK86YkDq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9C741F00936;
	Tue, 15 Dec 2026 08:26:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797323164;
	bh=0g1EQ/dZJDG1dh8jbzZvFSqZmTcQ8M/y3iBx9vQcjB0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OK86YkDqIpqIx3WsFfGrymEiLdOtSwdBURyjL5imApppGE0N9zu14nsb5CYPMGN6r
	 rLWABAqk6uq0+F99nDki84tkhilQCT4hFF/JcR3Pg7A2vs9sJeNUS9NGW3PXuyNiwS
	 qjq6E0trgtizL8wqQPncJdmpSHjZSj0RbGtIgRP/Wi61wkTvmBGXRS5XENi87ODxj9
	 ZRGiLnRXmP0c0OFoz8ZaoougKshl0j2A5Mctb5cyF7N01+rkjJG9q6mpV2sVIGG0fX
	 Gexb6jv6CcmR1gxMHgJKOkfKhfFpAF1gEqmoEY4GlYpGlPF9xmZjqRBghrOwffXCl3
	 jGqyxlgcSAPzw==
Message-ID: <sashiko-outbox-270199@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 6/9] filelock: add inode_set_generation() helper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hungyu Lin" <dennylin0707@gmail.com>
Cc: linux-ext4@vger.kernel.org, linux-trace-kernel@vger.kernel.org, tytso@mit.edu, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261215081231.96219-7-dennylin0707@gmail.com>
References: <20261215081231.96219-1-dennylin0707@gmail.com>
 <20261215081231.96219-7-dennylin0707@gmail.com>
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
Date: Tue, 15 Dec 2026 08:26:03 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] filelock: unprivileged bloom-filter saturation via
  inode_set_generation()
- [Medium] filelock: inode_set_generation() desyncs with nfsd
  fi_deleg_hash recalls
- [Medium] filelock: inode_set_generation() skips propagation when
  i_flctx is NULL
- [Medium] filelock: inode_set_generation() design flaw vs omitting
  i_generation
- [Low] filelock: data race and ordering window in
  inode_set_generation()
--

commit 98ccd9dd41e25619ce2c4c0300e6819dcb8aa1a9
Author: Hungyu Lin <dennylin0707@gmail.com>

filelock: add inode_set_generation() helper

This commit adds an inode_set_generation() helper for filesystems that allow
userspace to modify i_generation via FS_IOC_SETVERSION.  When the inode's
previous generation hash is blocked in the delegation bloom filter, the
helper also inserts the hash for the new generation under ctx->flc_lock.

> diff --git a/fs/locks.c b/fs/locks.c
> index 8faeeb3f0695c..6675aae2c1057 100644
> --- a/fs/locks.c
> +++ b/fs/locks.c
> @@ -1614,6 +1614,36 @@ void block_delegations(u32 hash)
>  }
>  EXPORT_SYMBOL_GPL(block_delegations);
> =20
> +/**
> + * inode_set_generation - change the generation of an inode
> + * @inode: inode to change
> + * @generation: new generation
> + *
> + * Filesystems that let userspace set i_generation should use this, so t=
hat
> + * an inode blocked from new delegations stays blocked under its new
> + * generation. The caller must hold the inode lock.
> + */
> +void inode_set_generation(struct inode *inode, u32 generation)
> +{

[Severity: Medium]
Instead of adding inode_set_generation() and requiring filesystems to hook
every i_generation write, could delegation_hash() omit inode->i_generation
and hash only inode->i_ino and inode->i_sb->s_dev?

Requiring each filesystem to opt in is fragile (for example, ext4's
swap_inode_boot_loader() also mutates i_generation on live inodes) and
keeping mutable i_generation in the key creates the saturation, eviction,
stale nfsd hash, and data-race issues below.

Omitting i_generation removes the cross-subsystem API altogether, with only
a transient false positive if an unlinked inode number is reused within 30
to 60 seconds, which the bloom filter already tolerates.

> +	struct file_lock_context *ctx =3D locks_inode_context(inode);
> +	u32 hash;
> +
> +	lockdep_assert_held_write(&inode->i_rwsem);
> +	if (inode->i_generation =3D=3D generation)
> +		return;
> +	if (!ctx) {
> +		inode->i_generation =3D generation;
> +		return;
> +	}

[Severity: Medium]
Can inode eviction and reload within the 30 to 60 second block window bypass
delegation blocking here?

Entries in blocked_delegations outlive the in-core inode, while
__destroy_inode() frees inode->i_flctx via locks_free_lock_context().  After
eviction and reopen, locks_inode_context() returns NULL, so
FS_IOC_SETVERSION returns early without blocking the new generation hash.

Since the caller holds inode->i_rwsem for write (excluding concurrent
generic_add_lease()), the helper can still check delegation_hash_blocked()
and call block_delegations() even when ctx is NULL.

> +	spin_lock(&ctx->flc_lock);
> +	hash =3D delegation_hash(inode);
> +	inode->i_generation =3D generation;
> +	if (delegation_hash_blocked(hash))
> +		block_delegations(delegation_hash(inode));
> +	spin_unlock(&ctx->flc_lock);

[Severity: High]
Can an unprivileged file owner saturate the global blocked_delegations bloom
filter through this path?

An owner of a single file on ext2 or ext4 without metadata_csum can seed one
blocked hash (via F_SETDELEG, a conflicting open, and unlock) and call
FS_IOC_SETVERSION in a loop with distinct generation values.  Each call sees
the prior hash blocked and sets three more bits under the global spinlock.

When age_blocked_delegations() swaps bitmaps at 30 seconds, the latest
generation stays set in the aged bitmap, letting the loop re-saturate the
cleared bitmap indefinitely.  Once saturated, generic_add_lease() and nfsd's
__alloc_init_deleg() fail with -EAGAIN across all users and NFSv4 exports.

[Severity: Medium]
Does updating i_generation here leave cached fi_deleg_hash values in active
nfs4_file instances stale?

nfsd4_file_init() computes fp->fi_deleg_hash once when creating struct
nfs4_file, and nfsd4_cb_recall_prepare() later blocks that cached hash
asynchronously without holding inode->i_rwsem or ctx->flc_lock:

CPU0 (FS_IOC_SETVERSION)          kworker (nfsd recall)
inode_set_generation(inode, G2)
  spin_lock(&ctx->flc_lock)
  hash =3D delegation_hash() // G1
  inode->i_generation =3D G2
  delegation_hash_blocked(G1) // false
  spin_unlock(&ctx->flc_lock)
                                  nfsd4_cb_recall_prepare()
                                    block_delegations(fi_deleg_hash)
                                      <-- blocks stale G1, not G2

On direct directory-delegation recall paths that bypass __break_lease()
(such as nfsd_recall_all_dir_delegs()), lease_breaking(fl) is false so
lease_modify() never calls block_delegations().  nfsd4_cb_recall_prepare()
is then the sole blocker, leaving the inode unblocked under G2 after recall.

[Severity: Low]
Is there a data race and ordering window between this plain store to
inode->i_generation and lockless readers in delegation_hash()?

nfsd's __alloc_init_deleg() and nfsd4_file_init() call delegation_hash()
without holding inode->i_rwsem or ctx->flc_lock, performing a plain load of
inode->i_generation concurrently with this plain store:

CPU0                              CPU1
inode_set_generation()            __alloc_init_deleg()
  inode->i_generation =3D gen         delegation_blocked(inode)
                                      delegation_hash()  <-- data race,
  block_delegations(...)                sees new gen before blocked

A concurrent __alloc_init_deleg() can see the new generation before
block_delegations() runs and allocate state before generic_add_lease()
rejects it.  Blocking the new hash before WRITE_ONCE() on i_generation,
paired with READ_ONCE() in delegation_hash(), closes both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215081231.9621=
9-1-dennylin0707@gmail.com?part=3D6
