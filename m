Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591373;
	b=HF+O7t1RlGojWx3eJ3m+RxDyK67eE4pLf3mMquRB+1vspcIm+hjxgvf9wOB7mzUFKxg8
	 JoN2niRAEnVFYDcNuQRo+HaZbIY5rgqvBoFmr9p3Q7+ztPYvZNqqWASR1iSpOZtBC5VT2
	 vi0ZcmDY35LEhg1If/kdtEbg8gPKmBr7BXa970O8C1B5LavW+MfnaiYH8SN7TI4MJgcgc
	 51QZRPkIoqt7cMpFjHs+j7IlaD0x2m3Td80N6c4xdA7QgGF5D03uBOLbV7uXQoEnKrZvM
	 WKIqFYI1REWJF+o5KKorzEwfYHx5Wvpc0SVhC6Vhm9SFE6zaQbPEErOVXS92BMqWNJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591373;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RRYqiDY8PD+999VU3Wp/O89cEbbursryDV6QfJPSdKs=;
	b=qqVfeTSz7anJBsJDNdKITTjcP/L5peqI7KH7NsEDBmNT3mD8Ex2eAjhfDmZbS6G+bjCS
	 y6NAtbdDoxKQsVXsLHdqc3KWPUrVnUUZuMDhd2r0ew0hs9L27zWCW3QldeKFcx+URccrW
	 rwO9IFsqctzp/qJh+d3vkSQkdZmlFT7pIZkbcY0Q6FIMfx91Qcz2WdAY1e0OOW6VUDULW
	 Rns7jREBq6t4iujlN1wDBcZdCiFao7DE2zERNSoi1zdDvLn0J9TvkkT5IDilon1OZjEiD
	 KcZ9HF2ON9lR5hD1wTRykNNXNx5HzlgaEAOfdswhWSXV4CkNdjlzVH9SiXoaxsP2Mjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aF93PTTV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12C9A606A32D;
	Fri, 18 Dec 2026 10:56:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aF93PTTV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BA741F000D9;
	Fri, 18 Dec 2026 10:56:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797591372;
	bh=RRYqiDY8PD+999VU3Wp/O89cEbbursryDV6QfJPSdKs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aF93PTTVKX3zEDn58aJzOSqGperTKQ65zW5xSVvIu90he/iihOvD+hh9b6BKPMUEs
	 ojTFzBdNiUoK0XmbBCrJ2988GVhshP4adgoAw+D+DzRgOHncm310RdMoRSno6E6luL
	 acGrPliAOshGCBs9spPdKknQgmAYv7GeKMQyVQcvp8/ngGMPVJWFzIFkLkIkv99llm
	 KA7MxZ/b7EA2s+KjV+PXXT+mZXjOAUQu20sbullnZ/IuuuD8dIp3TInBotOGpFENp9
	 rSX6lG+mYCwtE4PKu184CChuW0SnnmdNysoLGZcqUDTBTOdV0UQGsHbGS0ccahte+9
	 6ys5ourxHKWSg==
Message-ID: <sashiko-outbox-277376@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 06/10] filelock: add inode_set_generation() helper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hungyu Lin" <dennylin0707@gmail.com>
Cc: linux-ext4@vger.kernel.org, linux-trace-kernel@vger.kernel.org, tytso@mit.edu, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261218104355.47010-7-dennylin0707@gmail.com>
References: <20261218104355.47010-1-dennylin0707@gmail.com>
 <20261218104355.47010-7-dennylin0707@gmail.com>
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
Date: Fri, 18 Dec 2026 10:56:11 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] filelock: self-chaining bloom filter saturation via
  inode_set_generation()
- [Medium] filelock: inode_set_generation() leaves nfs4_file
  fi_deleg_hash stale
--

commit 7010dad507099b35343ebcde23d1e97dbda15adc
Author: Hungyu Lin <dennylin0707@gmail.com>

filelock: add inode_set_generation() helper

This commit adds inode_set_generation() so filesystems that let userspace
change i_generation can update fl_deleg_hash on active delegations and carry
over blocked delegation state to the new hash.

> diff --git a/fs/locks.c b/fs/locks.c
> index 34e613c249e1d..87dcb4673d73e 100644
> --- a/fs/locks.c
> +++ b/fs/locks.c
> @@ -1631,6 +1631,41 @@ void block_delegations(u32 hash)

[ ... ]

> +void inode_set_generation(struct inode *inode, u32 generation)
> +{
> +	struct file_lock_context *ctx =3D locks_inode_context(inode);
> +	struct file_lease *fl;
> +	u32 old_hash, new_hash;
> +
> +	lockdep_assert_held_write(&inode->i_rwsem);
> +	if (inode->i_generation =3D=3D generation)
> +		return;
> +	old_hash =3D delegation_hash(inode);
> +	inode->i_generation =3D generation;
> +	new_hash =3D delegation_hash(inode);
> +	if (ctx) {
> +		spin_lock(&ctx->flc_lock);
> +		list_for_each_entry(fl, &ctx->flc_lease, c.flc_list)
> +			if (fl->c.flc_flags & FL_DELEG)
> +				fl->fl_deleg_hash =3D new_hash;
> +		spin_unlock(&ctx->flc_lock);
> +	}

[Severity: Medium]
Does this leave nfs4_file->fi_deleg_hash stale when i_generation changes?

nfsd4_file_set_deleg_key() computes delegation_hash() once per nfs4_file and
caches it in fi_deleg_hash for the lifetime of the object.
nfsd4_cb_recall_prepare() runs asynchronously on the callback workqueue and
records that cached hash:

CPU0                              kworker
inode_set_generation()
  old_hash =3D H(G1)
  inode->i_generation =3D G2
  fl->fl_deleg_hash =3D H(G2)
  delegation_hash_blocked(H(G1))
    -> false
                                  nfsd4_cb_recall_prepare()
                                    block_delegations(fi_deleg_hash)
                                      <-- records stale H(G1)

On direct directory-delegation recalls such as nfsd_recall_all_dir_delegs(),
nfsd_break_deleg_cb() bypasses __break_lease(), so lease_breaking(fl) is
false and lease_modify() skips block_delegations(fl->fl_deleg_hash).  That
leaves nfsd4_cb_recall_prepare() as the only insert, so G2 is never blocked.

While struct nfs4_file remains cached, __alloc_init_deleg() also checks
delegation_blocked() against the stale fi_deleg_hash.  In addition,
nfsd4_file_set_deleg_key() reads inode->i_generation without inode->i_rwsem,
so it can race with inode_set_generation() and permanently cache the old ha=
sh.

> +	if (delegation_hash_blocked(old_hash))
> +		block_delegations(new_hash);

[Severity: High]
Can an unprivileged file owner saturate blocked_delegations by calling
FS_IOC_SETVERSION in a loop?

Once a single generation of a file is blocked (for example, by breaking and
unlocking an F_SETDELEG delegation on the owner's own file), each
FS_IOC_SETVERSION with a new generation sees delegation_hash_blocked(old_ha=
sh)
return true and inserts three fresh bits into blocked_delegations.

A few hundred calls fill the 256-bit bloom filter, causing generic_add_leas=
e()
and __alloc_init_deleg() to reject delegations with -EAGAIN across the host.
Because age_blocked_delegations() keeps the previous bitmap for 30 seconds
after each swap, the same inode can re-saturate the cleared bitmap forever.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218104355.4701=
0-1-dennylin0707@gmail.com?part=3D6
