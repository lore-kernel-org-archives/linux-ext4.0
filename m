Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254573;
	b=LbhWdqsT4VRO3TdNaiaVy6sJhEPuLpJg7cm64jKJJoWqMzZXLluSEEPHGSHr2g/cA0Lx
	 gXWRL7b4i9rAP0CxUiVlp9WgMU9JSu0bRnDig4zONSrGC0bEdOwszsyZgj60WjUlqajzY
	 9fQOH/GW5i/phbbCkKQjvmprzu4tOF5d9ag6A07AfirnBI7ufJNKyvapfPzTuMG1SkCNA
	 sWtQCJgQdwBE7MvoiaSg/6d/bhZ8PiC5nFb5atDSLwQi9MVfeRAkfVM3WK9257w65sE+z
	 v7+QrJqR/GU6PCHw9hjV2OdhKCNkXyHtqSlwjSeosr+oCmHGbnxkX+Idop7xNZhlzSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254573;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lJZa5p9h7QGc4Is7ml7k0X9D7bGc9C+R6y7hVwSYCVQ=;
	b=4JrMi/HCCTAPJ5Q0NuUYyRDIL8dx9etHnpAvwYOICV0Epy9fBx0h6lCZ8dDB1DABmCia
	 ZgKWdTorPUvKYjWaDg5YdjduWHI1nGpj5xEmBpNxrXSdQf+JktpvgaKgH3GwoEOYcYO3t
	 SQPXfl3vvcOAbSWvk6Pgs25u2YvyF9946MwvKCzqvs7s+bvugQz67evtDCC7bXopq7Xbp
	 HLMTXY3a7lcoVoh7eDVP3LnnbrbLKKFZMZNrITb5Up0nhrRatYaMGzMoc8WKe5dNG1SkY
	 E5CmKKGW8Cufys1ZfRuWAaAysP0TA7yTVpwKkX7FM689p8hZVfE8VpEc3LW3chdfusA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U6Ox0gTX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3C0F606A329
	for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 13:22:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U6Ox0gTX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33EE81F01564;
	Mon, 14 Dec 2026 13:22:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797254573;
	bh=lJZa5p9h7QGc4Is7ml7k0X9D7bGc9C+R6y7hVwSYCVQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U6Ox0gTXq4tWC/ZUrYIMpEOfsyr42O/JABFEbu3tHjImMRbPgt0Qo13N15BGIjL1w
	 jaw4Obeb8eOa8UIIwmYqZB2MTq1rQ0aawPdbcnSzq5erRqryp7f7bU5DHY6f/2UA3b
	 sf+C7kRWMpRDVmFXHUApkIBF8KQnkFg+k8nf8g+/pwFPCjuuhC/X7LlFAEAsBhCljV
	 rMnZDtqV/YG20ZJzp6OvakH7Fx2JOaGyVMBS4GmrXtmGIB/ar0N0A+aA/2+WES5qSt
	 YKqZHKLQj3hwDHmUVEmBrF9XRxVfrqP5JMPM5cJ8pafW9C9sXS4yTdjoRW1uvDuWyK
	 CWAjehFKblyDg==
Message-ID: <sashiko-outbox-268583@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/8] ext4: restore inline data when converting it to
 an extent fails
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?UGV0ciBWYW7Em2s=?= <petr.vanek@e2b.dev>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261214130526.1892040-4-petr.vanek@e2b.dev>
References: <20261214130526.1892040-1-petr.vanek@e2b.dev>
 <20261214130526.1892040-4-petr.vanek@e2b.dev>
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
Date: Mon, 14 Dec 2026 13:22:52 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ext4: inline rollback races with unlocked
  ext4_convert_inline_data() check
- [Low] ext4: unnecessary GFP_NOFS passed to kmalloc() inside journal
  handle
--

commit d1ea7ed27fd952bafb9e1e84cc237d0bf87ab675
Author: Petr Van=C4=9Bk <petr.vanek@e2b.dev>

ext4: restore inline data when converting it to an extent fails

This commit saves a copy of an inode's inline data before destroying it in
ext4_convert_inline_data_to_extent() and restores it if mapping block 0
fails.

Link: https://lore.kernel.org/linux-ext4/sashiko-outbox-240817@kernel.org/

> diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
> index 360c06441c8f1..c94bfebdb8779 100644
> --- a/fs/ext4/inline.c
> +++ b/fs/ext4/inline.c

[ ... ]

> @@ -643,6 +647,15 @@ static int ext4_convert_inline_data_to_extent(struct=
 address_space *mapping,
>  			goto out;
>  	}
> =20
> +	buf =3D kmalloc(to, GFP_NOFS);

[Severity: Low]
Can this use GFP_KERNEL instead of GFP_NOFS?  ext4_journal_start()
already enters a memalloc_nofs_save() scope for the lifetime of the
handle.

[ ... ]

>  	ext4_fc_track_inode(handle, inode);
>  	ret =3D ext4_destroy_inline_data_nolock(handle, inode);
>  	if (ret)
> @@ -654,6 +667,13 @@ static int ext4_convert_inline_data_to_extent(struct=
 address_space *mapping,
>  	} else
>  		ret =3D ext4_block_write_begin(handle, folio, from, to,
>  					     ext4_get_block);
> +	/*
> +	 * Block 0 is not mapped, so put the inline data back: a retry would
> +	 * find nothing to convert, and the data would survive only in the
> +	 * clean folio.
> +	 */
> +	if (ret)
> +		ext4_restore_inline_data(handle, inode, &iloc, buf, to);

[Severity: High]
Can restoring inline data here race with the unlocked
ext4_has_inline_data() check in ext4_convert_inline_data()?

ext4_page_mkwrite() calls ext4_convert_inline_data() without holding
xattr_sem or folio_lock.  If that check runs between destroying and
restoring inline data, the fault proceeds on a restored inline-data
inode:

CPU0                                CPU1
ext4_convert_inline_data_to_extent()
  ext4_destroy_inline_data_nolock()
    /* inline data cleared */
                                    ext4_page_mkwrite()
                                      ext4_convert_inline_data()
                                        if (!ext4_has_inline_data())
                                          return 0;  /* unlocked */
                                      block_page_mkwrite()
                                        /* waits for folio 0 lock */
  ext4_block_write_begin() /* fails */
  ext4_restore_inline_data()
    /* restores INLINE_DATA and
       MAY_INLINE_DATA */
  folio_unlock(folio)
                                        ext4_da_map_blocks()
                                          /* dirties folio 0 with
                                             MAY_INLINE_DATA set */
                                    ...
                                    ext4_do_writepages()
                                      BUG_ON(...)  <-- kernel panic

On delalloc mounts, ext4_da_map_blocks() falls through to add_delayed
and dirties folio 0 with EXT4_INODE_INLINE_DATA and
EXT4_STATE_MAY_INLINE_DATA set, hitting BUG_ON() in ext4_do_writepages().

On nodelalloc or data=3Djournal mounts, _ext4_get_block() returns -ERANGE
and the fault fails with VM_FAULT_SIGBUS.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214130526.1892=
040-1-petr.vanek@e2b.dev?part=3D3
