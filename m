Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434671;
	b=PPs59BEUN49t3IE+77UT3R1GG+5ZECC9v+jFgAIE30YQGYc3dOXiUgk4XbQh1WNC5SGN
	 zX6Fkn8AJ4j3In1dpz2NsrXawSZMqfhbbrGerxrVcc3sf79EVZDwDghkdRUGUY3/Ve+Fz
	 Zxhm5rFU9Rpa0D9DGhD1NVEx3dKyGvQSt+jpb1MaQIryObLr9IW7OCwHrfte5dJyjQh2I
	 vagZfBuyB4QcvXvWCdssgmaNQv71/CehBY3OEHH0uNd531X4AOgj6PAHxoZnRYbtWv5nG
	 7TfLFY/RGi7j0FnJwzy5XcKFr5er6pxdsE3EVguwC51VNSYdXiGmsYHKzo85GPRw+Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434671;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uI8vaV/w7lf5mdqGtUa86tjWxPLyua3nfk+NVjqbPRo=;
	b=Lzjn3bd8dFzCYAWZkcK1AaWjBFjT3lGAQmpknqxoUfqJMmq8roFda5FQw2TQ6CDKcyF2
	 d8mvtdYUmqDFOP361YJZfgT7feEDWYNQXTZbjw9b8T8DeQltvq6YawNB0P0acbqN5VEOG
	 jbP4UCLAddmrOmsF3XdUZeb9OYQZ7qB2AkjW8RXPneu9ouzzAM/3bKOJ3IHhi/cudJi05
	 OBhcfUKh6gDq7GxKk07t/9f7imamwsRDHD4RC5+0NnVmFIInvOqMLg2MaxrxRaUE3Tbfj
	 ffCdDrDDVuQtQqG8y+K6wB0nxc9CcUvqX8SQ84ZqqLdBBaaqqPxkUHtnDk60xTdMdQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tjbk2AgZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47091606A33E;
	Wed, 16 Dec 2026 15:24:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tjbk2AgZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C08511F01562;
	Wed, 16 Dec 2026 15:24:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797434671;
	bh=uI8vaV/w7lf5mdqGtUa86tjWxPLyua3nfk+NVjqbPRo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Tjbk2AgZ3utgl0XMo7hNuB6t11RYm3oInYeDeVvGBwhSBmvniozc/kiVLtVTIuTzG
	 GgePbUlO3eYWuLOtWTCeSUkhxA94Ph5tJt9+Ic78VI386LM7OAHNRdJj+cKgca5mY8
	 ThH+yNfhMNBvZV8uuKJUMHEABz4iZU/PXRKsjjBlKf1OMgEFWZgdy0+qXUWuO9lav9
	 iIcMcEs6LvLTIt2aEePLeamkl34cmK1kP44sTlNQNOLOWMIG+COSm2HSvq8Pe3Vv2n
	 6z6BLQOmaZT9ow7Ze0ZTT3KxvMcYRpGhQso2K2ZqCywVRenb7AJF1MqHD03dsZ3Qs1
	 6Ye0yaYBI1/LQ==
Message-ID: <sashiko-outbox-273310@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 06/10] filelock: add inode_set_generation() helper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hungyu Lin" <dennylin0707@gmail.com>
Cc: linux-ext4@vger.kernel.org, linux-trace-kernel@vger.kernel.org, tytso@mit.edu, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261216150730.96063-7-dennylin0707@gmail.com>
References: <20261216150730.96063-1-dennylin0707@gmail.com>
 <20261216150730.96063-7-dennylin0707@gmail.com>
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
Date: Wed, 16 Dec 2026 15:24:30 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] filelock: unprivileged bloom filter saturation via
  inode_set_generation()
- [Medium] filelock: inode_set_generation() leaves nfs4_file
  fi_deleg_hash stale
--

commit b5b386829935605151cefead11c69ffbd5e24427
Author: Hungyu Lin <dennylin0707@gmail.com>

filelock: add inode_set_generation() helper

This commit adds inode_set_generation() to update an inode's i_generation
while updating active delegation hashes and propagating blocked-delegation
bloom filter entries to the new generation's hash.

> diff --git a/fs/locks.c b/fs/locks.c
> index 0c905a340a935..1e7795a430d43 100644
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
Does this leave nfs4_file->fi_deleg_hash stale after i_generation changes?

nfsd4_file_hash_insert() caches delegation_hash(inode) once in
new->fi_deleg_hash and never refreshes it.  When nfsd4_cb_recall_prepare()
runs, it passes that stale fi_deleg_hash to block_delegations() instead of
the hash for the new generation.

On direct directory-delegation recalls such as nfsd_recall_all_dir_delegs()
that bypass __break_lease(), lease_breaking(fl) is false in lease_modify().
Because nfsd4_cb_recall_prepare() is then the only place that inserts into
the bloom filter, the new generation is never blocked.

While the nfs4_file remains cached, __alloc_init_deleg() also checks
delegation_blocked() against the stale fi_deleg_hash.

> +	if (delegation_hash_blocked(old_hash))
> +		block_delegations(new_hash);

[Severity: High]
Can an unprivileged file owner saturate the blocked_delegations bloom filter
by calling FS_IOC_SETVERSION in a loop?

Once an inode's hash is blocked (for example after breaking a delegation on
the owner's own file), each generation change sees old_hash as blocked and
unconditionally inserts new_hash under blocked_delegations_lock.  A few
hundred calls set enough bits to saturate the 256-bit filter.

Because age_blocked_delegations() keeps the previous bitmap active for 30
seconds after each swap, the latest generation stays blocked across swaps
and the loop can keep both halves saturated indefinitely.

Once saturated, generic_add_lease() and __alloc_init_deleg() return -EAGAIN
for other inodes, denying VFS and NFSv4 delegations to other users and
clients while contending on blocked_delegations_lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216150730.9606=
3-1-dennylin0707@gmail.com?part=3D6
