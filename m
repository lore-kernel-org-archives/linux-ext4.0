Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323243;
	b=j0WFVrQfI4+ZTlj1Kn3ShCi0YidG4By03CgRuG77EdqPLtjLfzXDVP26j52yA5xm5n5V
	 lOwQaQpv88xDxndJcYmm0yWhibpxrNh2nnnu6kJqBncftpxuoFTMNhm/4Ar5dt+776OQA
	 f9u+Xt6rZ8Y1dm6iUYUb3H1IuCCXnA7wKTsOdzF0Q02Nfg00u3gfn4jrqWz8sZI12tNg4
	 x9OBvX5rkrQgM7DW38xxDLWfJ83/7IVQR5AL2Nwyzv7j9ZDSYp88qTmD5e2lKmEvLIUtQ
	 9gWuROmN3KgLSdmvWcutrTeEqYO/sJ4sfbRBNoS030RMx98GXV+Bv/A61g8Md5rosGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323243;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mQ20QxFDq2V7Nn4TXG6UUvS2WE5EwLPElKPy5IbRfJs=;
	b=t1dto4w+XA3jX/V1fJtnjaY43TGXJlmHn4yVcCxgpXqlNE8Q81t7zJ3+AO4Q2F00uzbi
	 v3WFYf0rXUwv7g8RDkT3OyY6/3TihJwax1F4LdarjV1FYTTWZWlQzXiIxdy27UNSNxMkl
	 kFuq+nYCXnpq76rROZnDzQMYSqpCR8bfiZBNe605Yw9X79OPkdGt+AikF3qWRAj0EjkQC
	 UfN0nuOX5hGEzq/o1+2YLFrJSRNwOm3MhG0qOcYT9cKiQhSeEw+strdrPMHA8rtPMuo/H
	 6+N+f7zGJVQ++CwFGzjDWcwTiamiO0DLwLqoGi0HWcxnmz0tQM16zZhHJLSyPyhlT7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X0j7Z7H7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3249D606A31D;
	Tue, 15 Dec 2026 08:27:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X0j7Z7H7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F3F51F00936;
	Tue, 15 Dec 2026 08:27:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797323242;
	bh=mQ20QxFDq2V7Nn4TXG6UUvS2WE5EwLPElKPy5IbRfJs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X0j7Z7H7Sy3J2cpkVEtOXKS2Re0snFHHTH2Nzhzig5Eb0YZMM9n+39O6SzyMGFl1g
	 0PZSNy0xtUSHyf4XzBjJ20mMUuFTyAjkCTZWNWh9XH1RCVzUQdJqJBRk2i3b/s+Yh7
	 8CjMUCRyUWDNkj4JPu9uWeavpOcFVTAl1apW3j9mnu+YuGkYvKaLg967V7kO/4MmzW
	 8QMmARAoX8XJU+pxHytakbqiqnTRCG0PA7yvO9eRGvi4JqhhM//vrqofyie5xTqEE4
	 ieLWTjgB22V685F21gw7ru4S/tsV66emIqP1yx9tsRfHvOpWN/4vw4mJCV2g4UxPMC
	 aceyS29jsaECw==
Message-ID: <sashiko-outbox-270205@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 7/9] ext2: use inode_set_generation() for
 EXT2_IOC_SETVERSION
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hungyu Lin" <dennylin0707@gmail.com>
Cc: linux-ext4@vger.kernel.org, linux-trace-kernel@vger.kernel.org, tytso@mit.edu, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261215081231.96219-8-dennylin0707@gmail.com>
References: <20261215081231.96219-1-dennylin0707@gmail.com>
 <20261215081231.96219-8-dennylin0707@gmail.com>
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
Date: Tue, 15 Dec 2026 08:27:22 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] ext2: EXT2_IOC_SETVERSION allows single-inode global delegation
  filter DoS
- [Medium] filelock: inode_set_generation() skips block propagation when
  i_flctx is NULL
- [Medium] ext2: EXT2_IOC_SETVERSION leaves active delegations and
  fi_deleg_hash stale
- [Low] filelock: plain store/load race on inode->i_generation
--

commit 6b682253f6e950ea1a3dce0836f449d56afca3e3
Author: Hungyu Lin <dennylin0707@gmail.com>

ext2: use inode_set_generation() for EXT2_IOC_SETVERSION

This commit updates EXT2_IOC_SETVERSION in ext2_ioctl() to call
inode_set_generation() instead of assigning inode->i_generation directly,
so that an inode blocked from new delegations stays blocked after a
generation change.

> diff --git a/fs/ext2/ioctl.c b/fs/ext2/ioctl.c
> index f2218455fa477..13011533399e6 100644
> --- a/fs/ext2/ioctl.c
> +++ b/fs/ext2/ioctl.c

[ ... ]

> @@ -78,7 +79,7 @@ long ext2_ioctl(struct file *filp, unsigned int cmd, un=
signed long arg)
> =20
>  		inode_lock(inode);
>  		inode_set_ctime_current(inode);
> -		inode->i_generation =3D generation;
> +		inode_set_generation(inode, generation);
>  		inode_unlock(inode);
> =20
>  		mark_inode_dirty(inode);

[Severity: High]
Can an unprivileged file owner use EXT2_IOC_SETVERSION to saturate the
global blocked_delegations bloom filter from a single file?

A file owner on a writable ext2 mount can trigger one recall on their file
(via F_SETDELEG, a conflicting open, and F_UNLCK) so its generation hash
enters blocked_delegations.  Looping EXT2_IOC_SETVERSION with distinct
generation values then causes inode_set_generation() to call
block_delegations() on every ioctl under blocked_delegations_lock.

A few hundred ioctls saturate the 256-bit filter (and a few thousand still
saturate a 1024-bit filter).  Because the previous bitmap stays full across
the 30-second rotation in age_blocked_delegations(), the loop keeps
refilling the cleared set indefinitely without another recall.

Once saturated, delegation_blocked() returns true for every inode across
all filesystems, rejecting all NFSv4 grants in __alloc_init_deleg() and
local grants in generic_add_lease() with -EAGAIN while contending on
blocked_delegations_lock.

Hashing only (i_ino, s_dev) in delegation_hash() would eliminate this
single-inode amplification vector and the need for inode_set_generation().

[Severity: Medium]
Does inode_set_generation() drop the delegation block if the inode was
evicted and reloaded within the recall cooldown window?

When locks_inode_context(inode) is NULL, inode_set_generation() updates
inode->i_generation and returns early without propagating the block.  If a
recalled ext2 inode is evicted from icache, destroy_inode() frees i_flctx
while the old generation hash stays in blocked_delegations for 30 to 60s.

Reopening the file via ext2_iget() leaves i_flctx NULL, so
EXT2_IOC_SETVERSION drops the block and allows immediate delegation grants.
Since callers hold inode->i_rwsem for write (excluding generic_add_lease()),
propagation can still run when ctx is NULL without taking flc_lock.

[Severity: Medium]
Can EXT2_IOC_SETVERSION leave nfsd's cached fi_deleg_hash stale and bypass
post-recall blocking for active delegations?

EXT2_IOC_SETVERSION does not break active delegations, and nfsd4_file_init()
caches fp->fi_deleg_hash once without refreshing it when i_generation
changes:

CPU0 (EXT2_IOC_SETVERSION)        CPU1 (nfsd)
                                  nfsd4_file_init()
                                    fi_deleg_hash =3D hash(G1)
inode_set_generation(inode, G2)
  hash(G1) not blocked yet
  inode->i_generation =3D G2
                                  nfsd4_cb_recall_prepare()
                                    block_delegations(fi_deleg_hash)
                                      <-- blocks stale hash(G1)

For direct directory-delegation recalls such as nfsd_recall_all_dir_delegs()
that bypass __break_lease(), lease_modify() sees lease_breaking(fl) is false
on return and skips block_delegations().  Generation G2 is never blocked, so
__alloc_init_deleg() hashes live G2 and grants new delegations immediately.

[Severity: Low]
Does inode_set_generation() introduce a data race on inode->i_generation
with lockless readers in nfsd?

inode_set_generation() writes inode->i_generation with a plain store under
inode->i_rwsem (and ctx->flc_lock when present), while delegation_hash()
reads it with a plain load.  nfsd4_file_init() and __alloc_init_deleg()
call delegation_hash() without holding either lock.

Concurrent EXT2_IOC_SETVERSION calls therefore trigger KCSAN data-race
warnings and allow compiler tearing on inode->i_generation.  Using
WRITE_ONCE() in inode_set_generation() and READ_ONCE() in delegation_hash()
(and lockless readers like EXT2_IOC_GETVERSION) would prevent the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215081231.9621=
9-1-dennylin0707@gmail.com?part=3D7
