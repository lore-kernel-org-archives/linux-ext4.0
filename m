Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818083;
	b=r8VZgyHj7wwugVyDz5wyrTDRB6CpuCsKpwgUNMJVgaOi87e8msBJa1VnPhP38tW24vgT
	 zG7XkMC7hqj5ypAWEHDL81KlwclQb0lygK+ULxYhkbDoFoAdbxI7f7FT5LUcGu8O58xe6
	 yJtRYuurZJGgbZmFA1gA5ACFmyMbDYQV+7YVlgv5vC17GpLLV/lvc/wzGHMbevxoSItX6
	 MxhgTwxyciKLbq28KC1iubGSEvSEM8rZUZAj8DlfeYNUUk02XNElmFJ2svi0Yih5fNxjT
	 wmyyhoaXcuvNFbulPCld3/7JEjqQWtDZxdBjjD0t7wBXDHiScUH5efmrPKPjsxsCAZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818083;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=49qWVOHCBYA2j2ru4KJC5SGqTUGOP3740MJbQY3k1BU=;
	b=J2vkw32HysR8UI6cyQnt1oqXSyL6XuzSEO1ElGoqa3ZqeXx9ykZQ79oKvfg3nEAoEV+E
	 knxbSi3Ww6nZf/Cj9/dsKr9AsidGNqsphG+b4zs/x4SJBh4WFiKNZP4lpWSqHMOnTvUQd
	 CVeUxbaEo0Y4JeEAv27iNYmSCx0YWDq9jSRo0Ms9LRpKq2/jOXuvUypBJtrIMX/m7pSx6
	 kNnLmO2UbV4rfF4TyvTvzN4WB83ELOG7aMlGH8gxcDuJ04LK/pao5bup26kfuDM6VqFg7
	 ZuHVN8yKjB+mSBqXq/fOr103PJRBn929WRSYnHBBubByf6qO/ymm8dAo0gt6rLic2Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M7J3WfY3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D9D3606A683
	for <linux-ext4@vger.kernel.org>; Fri,  1 Jan 2027 15:41:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M7J3WfY3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8F0A1F000C4;
	Fri,  1 Jan 2027 15:41:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798818082;
	bh=49qWVOHCBYA2j2ru4KJC5SGqTUGOP3740MJbQY3k1BU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M7J3WfY3xA0e/36xKGn9D8kz78RpQeou6vNmR6LESsFIfDqBS3+u8WpTpApyrmX7k
	 RL81oPwCenswSY+51oeZiQTAk+pfaPA5daYBsOKptYvgHc6qMeUN3k6bGOcoqYRKy7
	 vjUtMc3jieJzfAiT+hPTEjSb7neMSth7w9UxxsjOxwKae42Cmbu06bQxxRnSSqk+5f
	 n5pgqEaMQhz8HrHL2jx1JU5wXsSXe2F565/IlGK1r9v4ID+zQh+NuKPl3YM6qwfD6o
	 SPqoVb6P/tKM9EO2B7MIhdC+htT+oDG/ZdtRf+lcrVTVsf5tBHQg0IfpKFJI3dIYbs
	 r2Z9mTWC6Vm9A==
Message-ID: <sashiko-outbox-294827@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/9] ext4: restore inline data when converting it to
 an extent fails
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?UGV0ciBWYW7Em2s=?= <petr.vanek@e2b.dev>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20270101151032.1913906-5-petr.vanek@e2b.dev>
References: <20270101151032.1913906-1-petr.vanek@e2b.dev>
 <20270101151032.1913906-5-petr.vanek@e2b.dev>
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
Date: Fri, 01 Jan 2027 15:41:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ext4: kmap_local_folio() OOB read restoring inline data >
  PAGE_SIZE
--

commit 055f66d6de605e8b1f387d12e32aee512e4bf87d
Author: Petr Van=C4=9Bk <petr.vanek@e2b.dev>

ext4: restore inline data when converting it to an extent fails

This commit restores the inline data from folio 0 in
ext4_convert_inline_data_to_extent() when ext4_block_write_begin() fails to
map block 0.

Link: https://lore.kernel.org/linux-ext4/sashiko-outbox-240817@kernel.org/

> diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
> index 9ea12485d52b1..6d67fe39ab03e 100644
> --- a/fs/ext4/inline.c
> +++ b/fs/ext4/inline.c

[ ... ]

> @@ -680,6 +683,17 @@ static int ext4_convert_inline_data_to_extent(struct=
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

[Severity: Medium]
Can this read past the mapped page when to exceeds PAGE_SIZE?

Under CONFIG_HIGHMEM, kmap_local_folio(folio, 0) maps only a single
PAGE_SIZE page.  On a large-block-size ext4 mount with s_blocksize and
s_inode_size larger than PAGE_SIZE, ext4_check_large_folio() permits
inline_data and ext4_get_inline_size(inode) can exceed PAGE_SIZE.

ext4_read_inline_folio() only checks min(inline_size, i_size) against
PAGE_SIZE, so an inode with i_size <=3D PAGE_SIZE < i_inline_size reaches
this rollback path with to > PAGE_SIZE.

ext4_restore_inline_data() -> ext4_write_inline_data() then memcpy()s past
kaddr + PAGE_SIZE into adjacent fixmap addresses, causing a kernel page
fault or copying unrelated data into the file's inline data xattr.

Copying from the folio via memcpy_from_folio() would avoid the
out-of-bounds read.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101151032.1913=
906-1-petr.vanek@e2b.dev?part=3D4
