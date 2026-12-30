Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663247;
	b=CYuqAVn2MOvm/QUhRku8ScQclVIwFAXhVqh7/ttFV/AmUQeT2Fb0PjM0bUwjnn2P72KN
	 2WAa/ER6VlFF7nzLARjWeNpYZMl0PFsdYbzHj19AfWe2DRQz/wIrsTPzwIEhA43jnJ+cP
	 NfuEHeUc5OLzKvnMtYyPTcv9/xT5moXT1Xwxpp+z7mf3GBpFh0J0ZnMHrpRK5z3UJYkwV
	 YZT4CfHnLptw+DUv8PN50OiZ1xjbU0A1LPffHBjGwPWQh59qobHEdDkg/geubcahtYflu
	 SPbBuV7FE6CZrosXxM1k7oPb1mfKwlFDe80jfoXOTBw54bMGx3v9EUlURlnE9ysGTpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663247;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YIM39VV4G09gy5BV//9mpz4BbSebvZQAQm/IXrh3mUY=;
	b=GYfQ1nAdFubhwOBIob+FGD5wIBTpnwXsdpYk9hSS817DmG1XhvqAl+CG21/Z/648G4QS
	 +8KLxBha6e4wRIRHzcIv+Xt4sscuIS8gRCN/0gKXJCXwysbvAgKx/BvrN52YFTEXydLa5
	 uuXRTSpfL5j9xDcBq+E44XOpWC0noT+RQZm9OBrPArTATezgdysIYM9o8UpGTVyCEJL8u
	 C1chJkMC0Dt1zNdMkI2a2jnlqDIkWW5bN/YUtnma5Vx9O9SdVLCDITwqNILUCKYEguiG5
	 LjvwDOPXPblpYW1S086ZIBD49jOtB8Y4HaltxGK1cYcsE5ujGty+PLCw3YIJNB/Ndgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kUYvWHQ0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12EAD606A31F
	for <linux-ext4@vger.kernel.org>; Wed, 30 Dec 2026 20:40:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kUYvWHQ0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2C411F000DB;
	Wed, 30 Dec 2026 20:40:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663246;
	bh=YIM39VV4G09gy5BV//9mpz4BbSebvZQAQm/IXrh3mUY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kUYvWHQ0bIKP8SxxMutfGG0KWGaY3iYDr4y70QAOimRwvBLQL6niQHiILBUDYqFl1
	 UVtcM5Nfk9MCapif7F9r3ntiYS8y5Fu1hikfJM9oAGInpXSac2s8++uo6RJgUR84k/
	 pFaykVUhRlgmCYs1OnOJUl18t0zJ3kLAMUfxvaucwB1ZJj/p9Rg2FNto2qqsbXptHf
	 R7QDRx3vl52y/+kfw88JOjG5w5sp/NkXb+w9lN4joqiE4CFZtS6kzEmBLmBbDt+6qa
	 VW2NvehfYa0/OAXWug2rh449NiU9RrZ6MvAcVkgFo53XEc0kvJSvn9lhaZqPuvYBDG
	 UHRakx8dE9Vjw==
Message-ID: <sashiko-outbox-293301@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] ext4: synchronize extent migration with writepages
 via per-inode atomic
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dom Huh" <domhuh@google.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261230202907.2066132-3-domhuh@google.com>
References: <20261230202907.2066132-1-domhuh@google.com>
 <20261230202907.2066132-3-domhuh@google.com>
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
Date: Wed, 30 Dec 2026 20:40:46 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ext4: atomic CAS contention and cacheline false sharing in
  ext4_writepages()
- [Medium] ext4: unnecessary per-inode atomic contention in
  ext4_dax_writepages()
--

commit c2e7b91bc2e334628f39249f8fab381fe5b0bd6c
Author: Dom Huh <domhuh@google.com>

ext4: synchronize extent migration with writepages via per-inode atomic

This commit replaces the filesystem-wide s_writepages_rwsem write lock in
ext4_ext_migrate() and ext4_ind_migrate() with a per-inode atomic counter
i_writepages_cnt synchronized via wait_var_event() and wake_up_var().

> diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
> index dc2c181337a16..d8341669f5c8d 100644
> --- a/fs/ext4/ext4.h
> +++ b/fs/ext4/ext4.h

[ ... ]

> @@ -1200,6 +1201,12 @@ struct ext4_inode_info {
> =20
>  	/* ialloc */
>  	ext4_group_t	i_last_alloc_group;
> +	/*
> +	 * Active ext4_writepages() count for this inode; EXT4_WP_MIGRATING
> +	 * is set while ext4_ext_migrate() / ext4_ind_migrate() runs.
> +	 * Fills the 4-byte hole before i_pending_tree on 64-bit kernels.
> +	 */
> +	atomic_t	i_writepages_cnt;
> =20
>  	/* pending cluster reservations for bigalloc file systems */
>  	struct ext4_pending_tree i_pending_tree;

[ ... ]

> @@ -1925,6 +1932,57 @@ static inline void ext4_writepages_up_write(struct=
 super_block *sb, int ctx)
>  	percpu_up_write(&EXT4_SB(sb)->s_writepages_rwsem);
>  }
> =20
> +#define EXT4_WP_MIGRATING	BIT(30)
> +
> +static inline bool __ext4_inode_wp_trylock_read(atomic_t *cnt)
> +{
> +	int v =3D atomic_read(cnt);
> +
> +	do {
> +		if (unlikely(v & EXT4_WP_MIGRATING))
> +			return false;
> +	} while (!atomic_try_cmpxchg_acquire(cnt, &v, v + 1));
> +	return true;
> +}
> +
> +static inline void ext4_inode_writepages_down_read(struct inode *inode)
> +{
> +	atomic_t *cnt =3D &EXT4_I(inode)->i_writepages_cnt;
> +
> +	if (unlikely(!__ext4_inode_wp_trylock_read(cnt)))
> +		wait_var_event(cnt, __ext4_inode_wp_trylock_read(cnt));
> +}
> +
> +static inline void ext4_inode_writepages_up_read(struct inode *inode)
> +{
> +	atomic_t *cnt =3D &EXT4_I(inode)->i_writepages_cnt;
> +
> +	/* Full barrier orders decrement before waitqueue_active(). */
> +	if (unlikely(atomic_dec_return(cnt) =3D=3D EXT4_WP_MIGRATING))
> +		wake_up_var(cnt);
> +}

[Severity: Medium]
Can i_writepages_cnt introduce atomic contention and cacheline false sharing
on the ext4_writepages() hot path?

Previously, ext4_writepages() only took the CPU-local percpu_down_read() on
s_writepages_rwsem.  Now every ext4_writepages() call with dirty pages
executes a retrying atomic_try_cmpxchg_acquire() loop on entry and a
full-barrier atomic_dec_return() on exit against i_writepages_cnt.

In struct ext4_inode_info on 64-bit kernels, i_writepages_cnt shares a
64-byte cacheline with read-mostly i_extra_isize and hot locks
i_block_reservation_lock and i_completed_io_lock.

When concurrent threads call fsync() on a shared dirty file (via
ext4_sync_file(), which does not hold inode->i_rwsem) while other CPUs
reserve delalloc blocks or complete bio I/O, i_writepages_cnt bounces this
cacheline across CPUs and can spin in cmpxchg retries.

[ ... ]

> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 80f30f24811ae..c48f9566dde7a 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c

[ ... ]

> @@ -3295,12 +3297,14 @@ static int ext4_dax_writepages(struct address_spa=
ce *mapping,
>  		return ret;
> =20
>  	alloc_ctx =3D ext4_writepages_down_read(inode->i_sb);
> +	ext4_inode_writepages_down_read(inode);
>  	trace_ext4_writepages(inode, wbc);
> =20
>  	ret =3D dax_writeback_mapping_range(mapping,
>  					  EXT4_SB(inode->i_sb)->s_daxdev, wbc);
>  	trace_ext4_writepages_result(inode, wbc, ret,
>  				     nr_to_write - wbc->nr_to_write);
> +	ext4_inode_writepages_up_read(inode);
>  	ext4_writepages_up_read(inode->i_sb, alloc_ctx);
>  	return ret;
>  }

[Severity: Medium]
Does ext4_dax_writepages() need ext4_inode_writepages_down_read() at all?

dax_writeback_mapping_range() only walks mapping->i_pages DAX entries to
write-protect PTEs and flush cachelines; it never inspects
EXT4_INODE_EXTENTS or ext4 block mappings.

In addition, unlike ext4_writepages(), ext4_dax_writepages() has no early
check for empty mappings or WB_SYNC_NONE even though
dax_writeback_mapping_range() returns 0 immediately in those cases.

On multi-threaded DAX workloads calling fsync() concurrently on a shared
file, this turns a previously CPU-local fast path into cross-CPU atomic
contention and cacheline bouncing on i_writepages_cnt without providing
any needed synchronization.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230202907.2066=
132-1-domhuh@google.com?part=3D2
