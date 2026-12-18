Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592259;
	b=XHNs7vMlvZk2ToA/g44iowtA+DaUOfK4Xv7QA5vJKc9DPC1e6IGWXDig5Q8d9n/moMcY
	 qDT8XPsorp68HxX+BfGGuWFOVcHRKWRk04Yw/ASxl+VmdbrZC/K+QakK44hMtCli9d7++
	 VFy5XKifyohTt7ZA0LFr3uDypnOaMqNkB1n2pIu4mA87btxxHX1LKQUXr7FqTW27d0W8B
	 zMiYANSaNxjk5EtVO3g7SNjbydd3d95aBisflNfphjypscwzOSw5O1HnrRIbBNDYo2cDi
	 AnfKouKFZVeSr7910RANA8RRZUPezAY+a8rmQM9XAlqBbny+3HuTLND+Gu32GqvLnYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592259;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ajFg4FgRp1hZJSUBBHnkjvv9Kz1ti5Qjq2+UDJj7R+Q=;
	b=4aKco6+rFqNvuzg6b8P5kLX1zDHVqPxXlSe6Wg9oXTyMsNLZW5mNt6Wi9I1Qcqvu7TlE
	 qLrZcHZtZINyF7xUYE1lWIojQMG15cru8MIWAAqK1CVlHIh8fh5DRVZadiiUFLfklBcjz
	 CY3SSmpMV54dm7qj0I2Sya5lej2UFNHkbomlwDSFBAFtupn6Iu/9SrOex3D5g6TyDKFvw
	 xaoy1N9PYkKaPzImRmjEbpTt+hLyjynp6ZifmIiXKLuEKhtPiyoKqOJGim1FP0q4TiEgx
	 iCDKNRFtWL1I2ibdpbSohb+vRMpwFRDO5e+foV301DbCTnC8Blr3yHbs3TxNQPWfqWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V40pjYy3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5868B606A32D;
	Fri, 18 Dec 2026 11:10:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V40pjYy3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B498C1F000D9;
	Fri, 18 Dec 2026 11:10:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797592259;
	bh=ajFg4FgRp1hZJSUBBHnkjvv9Kz1ti5Qjq2+UDJj7R+Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V40pjYy3pgMYYFCXCEerzETXlpLKCHLrqvkIoRSdUZd0e274NE41ofZNY1BO9kl98
	 C6+7iuFr0g5xhK8BJnVJUVZz+x264CLrY7PZ8qQpP21d/hBG9sQP9pI+dNNT6AySAZ
	 x26qaSPG2U/FYTW6wLxP2+PF62QLygp576VZOadWsnLOCROmtiXJYbvUoh/aiF5WeP
	 0b/EJSC9jy4OcNN6u8G5jGYieuPC6HygZAYlDAJ+89eeZG48islcu+8lJ6hnynQV4T
	 u5I684Tg57dAxC9+hpXn+61FB7JVYDdJATwJc0ykwE/2KmNO8AH0gXxgo+hlKz7IQD
	 fwN0c1xFLr+2w==
Message-ID: <sashiko-outbox-277416@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 10/10] filelock: keep the delegation bloom filters
 per superblock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hungyu Lin" <dennylin0707@gmail.com>
Cc: linux-ext4@vger.kernel.org, linux-trace-kernel@vger.kernel.org, tytso@mit.edu, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261218104355.47010-11-dennylin0707@gmail.com>
References: <20261218104355.47010-1-dennylin0707@gmail.com>
 <20261218104355.47010-11-dennylin0707@gmail.com>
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
Date: Fri, 18 Dec 2026 11:10:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] filelock: cacheline false sharing in blocked_delegations
  refcount
--

commit 6a117fc6213f5ac9b2b42e1189d5359c80eb4a37
Author: Hungyu Lin <dennylin0707@gmail.com>

filelock: keep the delegation bloom filters per superblock

This commit moves the delegation recall bloom filters from a single global
instance into a per-superblock struct blocked_delegations allocated on first
use and reference-counted for NFSD recall callbacks.

> diff --git a/fs/locks.c b/fs/locks.c
> index 671ee93b2d5bf..fd93dd94bf8f6 100644
> --- a/fs/locks.c
> +++ b/fs/locks.c

[ ... ]

> -static DEFINE_SPINLOCK(blocked_delegations_lock);
> -static struct bloom_pair {
> +struct blocked_delegations {
> +	refcount_t ref;
> +	spinlock_t lock;
>  	int	entries, old_entries;
>  	time64_t swap_time;
>  	int	new; /* index into 'set' */
>  	DECLARE_BITMAP(set[2], 1024);
> -} blocked_delegations;
> +};

[Severity: Medium]
As reported by Jeff Layton on v6 [1], can parallel NFSv4 open and close
traffic on one superblock bounce bd->ref and cause false sharing with the
bloom filter fields?

nfsd4_file_set_deleg_key() takes a reference on each distinct nfs4_file's
first delegation attempt and put_nfs4_file() drops it on teardown.  Because
ref shares cacheline 0 with lock, entries, swap_time, and part of set[0],
those updates invalidate delegation_hash_blocked() reads and bd->lock.

Since struct blocked_delegations is already 288 bytes (kmalloc-512), placing
ref on its own cacheline (for example with ____cacheline_aligned_in_smp on
lock) avoids this at no extra slab cost.

In addition, nfs4_set_delegation() and nfsd_get_dir_deleg() call
__alloc_init_deleg() before kernel_setlease() checks f_op->setlease, so
filesystems without ->setlease support such as CephFS still allocate
s_blocked_delegations and bounce bd->ref on every distinct file open/close.

[1] https://lore.kernel.org/r/d21f71de462bacb5eb69c45ee1a0de4a43b3a12e.came=
l@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218104355.4701=
0-1-dennylin0707@gmail.com?part=3D10
