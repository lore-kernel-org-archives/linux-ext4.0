Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929195;
	b=xXdrGYldQOymTOTaPdNC/vpUOdTkHeNrXgijcxGK9jiR9PHrHovYBssYasmj/mBwkn60
	 FWCkykMXikYep++XhYemRH4yoUgfxVDIwObO1Aplc4ZjL6fr3NtUXT+4iEnj8E8PxyKkb
	 FpvHHd78Z8zURCiBDBufwPjTg15pl0WV6HM0zVQW4AxjGuQcPXUdxF7mNpR5gpUsIpVcu
	 BYXkKLG5ZY0l00BQTsRt5r4E4zzuBrwCKo7QaBju5I8BwG1ZlIqYOJ9G2DVAFE+ybB5lI
	 cOP8EVQbGEbNZtfzR3soUvfrHEJg/t1tK57zxrzLBCYM9kunXp6ENoR79NlbfAcUImA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929195;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=t0tYksD9fHX0tpR+Db/luzo5+8h48RMyOlnGH370ZWE=;
	b=LFkL/efyrCXhSfML6CswgcWVd9h0kLNbFPgVSAzTPpIGWq8noeGiypmojnwWbsi6yt+x
	 gbkt/amO+c/KBE9LRUk+hXoAI07kvs86YQXF41aWQp/oU5az4gUeyXZvc0NxJ0oue+mp7
	 FKqc54pkbTyroQYqVy0MaFk0CThaA7qWLbM9ZZKiLevrZrQXn0RGiwHBrBdSpVFTWmhLi
	 qTnkbBuZijWcPim3qaLzgECn2OV1/be9RB2bM/nGXS9EsN97Huwek0GPAULogalGLt157
	 2Fk8PZdyCToYfKFoz1F7i+0hJGy5USns/T1tbyLeXgsHpxcZMatQIgOO5VokP4KiySg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZbIAAnDM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B60D606A333
	for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 08:46:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZbIAAnDM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE65D1F000D9;
	Tue, 22 Dec 2026 08:46:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797929194;
	bh=t0tYksD9fHX0tpR+Db/luzo5+8h48RMyOlnGH370ZWE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZbIAAnDMIau0AfykI6csEPwgj6SmHkmKTuA2bzYaG7AVFg7spoNlDKTI0ENiqhr21
	 kknArUAtPA12EazIH4Hrvq56d+Dx3ODV56gaWXpcXf7jUy6YNQZLsM+fe14r4YCJtG
	 Z/qMgVbuA5Qwvzy3jgIZL24nZrTGWOhNihuTRUjPROIyFXjIfVoAUAMT7bzTloRox/
	 syldPcA+XBQAdCRkEbVC7DZjs2YBduJtJ01uiCN9c/OHOIUhn7zFlz6n7cenvL4eOZ
	 Pb72Wod2wI9Q/e/eHjw4/IOqpuL+3+2bTUleAIqigH+iVuVr5UhgZWA4vIC2kE9B8G
	 2w/13WPdNhZjQ==
Message-ID: <sashiko-outbox-284018@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/8] ext4: restore inline data when converting it to
 an extent fails
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?UGV0ciBWYW7Em2s=?= <petr.vanek@e2b.dev>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261222082857.734341-4-petr.vanek@e2b.dev>
References: <20261222082857.734341-1-petr.vanek@e2b.dev>
 <20261222082857.734341-4-petr.vanek@e2b.dev>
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
Date: Tue, 22 Dec 2026 08:46:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ext4: inline rollback races with unlocked
  ext4_convert_inline_data()
- [Medium] ext4: kmap_local_folio() OOB read restoring inline data >
  PAGE_SIZE
--

commit 5cfcb40c0115c55a219b92a446f6b2dc4bff8cd9
Author: Petr Van=C4=9Bk <petr.vanek@e2b.dev>

ext4: restore inline data when converting it to an extent fails

This commit restores inline data from folio 0 in
ext4_convert_inline_data_to_extent() when ext4_block_write_begin()
fails, so that the inline data is not lost on failure or retry.

Link: https://lore.kernel.org/linux-ext4/sashiko-outbox-240817@kernel.org/

> diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
> index 360c06441c8f1..29ddd1654d075 100644
> --- a/fs/ext4/inline.c
> +++ b/fs/ext4/inline.c

[ ... ]

> @@ -654,6 +657,17 @@ static int ext4_convert_inline_data_to_extent(struct=
 address_space *mapping,
>  	} else
>  		ret =3D ext4_block_write_begin(handle, folio, from, to,
>  					     ext4_get_block);
> +	/*
> +	 * Block 0 is not mapped, so put the inline data back from the folio:
> +	 * a retry would find nothing to convert, and the data would survive
> +	 * only in the clean folio.
> +	 */
> +	if (ret) {
> +		void *kaddr =3D kmap_local_folio(folio, 0);
> +
> +		ext4_restore_inline_data(handle, inode, &iloc, kaddr, to);
> +		kunmap_local(kaddr);
> +	}

[Severity: High]
Can restoring inline data here race with the unlocked fast-path check in
ext4_convert_inline_data()?

ext4_page_mkwrite() calls ext4_convert_inline_data() without holding
i_rwsem, folio 0's lock, or xattr_sem.  If it runs between
ext4_destroy_inline_data_nolock() and ext4_restore_inline_data(), it sees
!ext4_has_inline_data(inode) and returns 0 while rollback is in progress:

CPU0                              CPU1
ext4_convert_inline_data_to_extent()
  ext4_destroy_inline_data_nolock()
  ext4_block_write_begin()
                                  ext4_page_mkwrite()
                                    ext4_convert_inline_data()
                                      !ext4_has_inline_data() -> 0
                                      clear EXT4_STATE_MAY_INLINE_DATA
  ext4_restore_inline_data()
    set EXT4_INODE_INLINE_DATA
    set EXT4_STATE_MAY_INLINE_DATA
  folio_unlock(folio)
                                    ext4_da_map_blocks()
                                      add_delayed (dirties folio 0)
  ...
  ext4_do_writepages()
    BUG_ON(EXT4_STATE_MAY_INLINE_DATA)  <-- panic

Under delalloc, ext4_da_map_blocks() inserts a delayed extent and dirties
folio 0 with both EXT4_INODE_INLINE_DATA and EXT4_STATE_MAY_INLINE_DATA
set, hitting the BUG_ON() in ext4_do_writepages() on writeback.

If CPU1 clears EXT4_STATE_MAY_INLINE_DATA after restore sets it, later
buffered writes also fail with -ERANGE in _ext4_get_block() until inode
eviction.

[Severity: Medium]
Does kmap_local_folio(folio, 0) read out of bounds when inline data
exceeds PAGE_SIZE?

ext4_check_large_folio() allows s_blocksize > PAGE_SIZE with inline_data
enabled, and ext4_inode_info_init() permits s_inode_size up to
s_blocksize, so to (from ext4_get_inline_size(inode)) can exceed
PAGE_SIZE.

When folio_test_partial_kmap(folio) is true (such as 32-bit CONFIG_HIGHMEM
with CONFIG_TRANSPARENT_HUGEPAGE), kmap_local_folio() maps only one page,
so ext4_write_inline_data() linearly memcpy()s past the mapping.  This can
oops or leak adjacent fixmap contents into the inline data xattr.

Copying the data with memcpy_from_folio() into a buffer would avoid
reading past the single-page mapping.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222082857.7343=
41-1-petr.vanek@e2b.dev?part=3D3
