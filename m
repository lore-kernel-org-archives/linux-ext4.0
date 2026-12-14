Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267017;
	b=X89K8LFyaq0NpnkDZNyqyjDVUdrZLsbKgW10rajG7a2OJHfdL7p8AFw8inWNzY0aV3Mp
	 faVNVsSfxBfHqyPmH2FYOvPwrXSTOeaSaYVPwVS8bPlC+qQBk7NYC0oqMSLMf5ftl5VtP
	 olPvv1t/9rPJVI5f7DjZ5AKZDVD6whUzLT/1Gjd36cJ9M4ONizWOwO1aY2g8UG2mert41
	 a1igargKUy3MmwdUQj53XjfE21q/4YfbMiV6FhBr6+NBtL7sjOzO1WATBE3WfdV2XRmRX
	 89YFIKYLMlcELt+P23mPfojjf5DVx2UIQuC697VZkv4wRq0YtrEn8rp9jiJBuJmn9Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267017;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dXtSLC3RyJxNPEAxqRvXsQ4DWaWgsbj2BJFAEeVfMmI=;
	b=AKs02t2bOod9rZFbozFoIrV71hkyl3WbgM/Tv4MsrH03zg3sB7tNhU/NFwNfNc4dJUPE
	 BO8jAzYvIkuL6IcnrgtnNx+9oUsLGVgbqaJ+9U/LCqjS6uUlGmdA29vBqbeQWze0aoZeT
	 MOTApVPmTqQTKkAxEg4kXDxk2owv2ZbhPE2YcP1Z2j6B0bgb3GyEDmvpefQpC0dCog8ZK
	 3+Me/Thz4dx6y9DUKu/lBzUWKqSiNSt3l9M53G7Ep8wksjjoQtgAF0zgPKajsRyyoI4lZ
	 T4I/Gz4/INM3zUYmlRy8NU5R8CpBG8I4zuUi/gbzDKmuywbPnXxpJW/mrdFvLFHfkBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bsB3qu7F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB762606A32C;
	Mon, 14 Dec 2026 16:50:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bsB3qu7F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDE781F00936;
	Mon, 14 Dec 2026 16:50:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267017;
	bh=dXtSLC3RyJxNPEAxqRvXsQ4DWaWgsbj2BJFAEeVfMmI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bsB3qu7F2YbSV0b5oJQ3OJjYI3RWSwS1QGp0w7xLj6cKs/FAUAxQ1gXOi888czBTl
	 L8ql0hp9NC+hC4nrwKHFZ610WXJhZUs5wc1tmeLJqOdNyGk2rXzLjXy70pKXBDs6KO
	 O8O3wdSw9YBsY4/WDxUtweUqyUCO2VhWnAxvCXo4PBbech16YaWzBx0fyqxh71VbdV
	 UT5QNtWPLUD5+llagaLKC1+6MrNz6/enyd/xMS1YjPRqUQ04tmfKo0QMXIS0laXjj1
	 mO+9PejkwEkNehL5ZiwdvCqhRjRuJGJYr2/qaG5QQB/UutN9pp6SMZYPbUZBjKaIpm
	 aqMMDbPEHf4hA==
Message-ID: <sashiko-outbox-269052@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/9] btrfs: don't report ranges in front of the fiemap
 range
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>, "Jan Kara" <jack@suse.cz>, "Christoph
 Hellwig" <hch@lst.de>
Cc: "Chris Mason" <mason@kernel.org>, "Josef Bacik" <josef@toxicpanda.com>, linux-ext4@vger.kernel.org, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev, ocfs2-devel@lists.linux.dev, dsterba@suse.cz, tytso@mit.edu, "Mark
 Fasheh" <mark@fasheh.com>, "Joel Becker" <jlbec@evilplan.org>, "Joseph Qi" <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261214-work-fiemap-kbuf-v1-1-f7b64765130b@kernel.org>
References: <20261214-work-fiemap-kbuf-v1-0-f7b64765130b@kernel.org>
 <20261214-work-fiemap-kbuf-v1-1-f7b64765130b@kernel.org>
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
Date: Mon, 14 Dec 2026 16:50:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] btrfs: extent_fiemap() can pass start > end to
  fiemap_process_hole()
--

commit 39266e24fc8c4ad12203ec7be3d241d968d84e97
Author: Christian Brauner <brauner@kernel.org>

btrfs: don't report ranges in front of the fiemap range

This commit clamps the starting offset passed to fiemap_process_hole()
for prealloc extents and explicit holes to max(key.offset,
prev_extent_end) so that delalloc and prealloc sections before the
requested fiemap range are not reported.

> diff --git a/fs/btrfs/fiemap.c b/fs/btrfs/fiemap.c
> index 7a2a971800993..fdd3611d659a8 100644
> --- a/fs/btrfs/fiemap.c
> +++ b/fs/btrfs/fiemap.c

[ ... ]

> @@ -731,6 +732,11 @@ static int extent_fiemap(struct btrfs_inode *inode,
>  			}
>  		}
> =20
> +		/*
> +		 * The first extent may start before our range. Don't report
> +		 * the delalloc and prealloc sections in front of our range.
> +		 */
> +		hole_start =3D max(key.offset, prev_extent_end);
>  		extent_len =3D extent_end - key.offset;
>  		ei =3D btrfs_item_ptr(leaf, path->slots[0],
>  				    struct btrfs_file_extent_item);
> @@ -756,15 +762,16 @@ static int extent_fiemap(struct btrfs_inode *inode,
>  			ret =3D fiemap_process_hole(inode, fieinfo, &cache,
>  						  &delalloc_cached_state,
>  						  backref_ctx,
> -						  disk_bytenr, extent_offset,
> -						  extent_gen, key.offset,
> +						  disk_bytenr,
> +						  extent_offset + hole_start - key.offset,
> +						  extent_gen, hole_start,
>  						  extent_end - 1);
>  		} else if (disk_bytenr =3D=3D 0) {
>  			/* We have an explicit hole. */
>  			ret =3D fiemap_process_hole(inode, fieinfo, &cache,
>  						  &delalloc_cached_state,
>  						  backref_ctx, 0, 0, 0,
> -						  key.offset, extent_end - 1);
> +						  hole_start, extent_end - 1);
>  		} else {
>  			/* We have a regular extent. */
>  			if (fieinfo->fi_extents_max) {

[Severity: Medium]
Can extent_fiemap() pass start > end to fiemap_process_hole() here?

extent_fiemap() only skips items with extent_end <=3D range_start, not
extent_end <=3D prev_extent_end.  Since it only locks [range_start,
range_end - 1] in inode->io_tree, concurrent writeback before
range_start can split a prealloc extent at the end of a cloned leaf:

CPU0 (fiemap [512K, 2M))            CPU1 (writeback [0, 256K))
extent_fiemap()
  lock_extent([512K, 2M - 1])
  process cloned leaf's last item
    prealloc [0, 1M), delalloc at
    [768K, 1M) -> prev_extent_end=3D1M
                                    btrfs_finish_one_ordered()
                                      lock_extent([0, 256K - 1])
                                      btrfs_mark_extent_written()
                                        splits [0, 1M) into [0, 256K)
                                        and prealloc [256K, 1M)
  fiemap_next_leaf_item()
    btrfs_next_old_leaf() finds
      newly split prealloc [256K, 1M)
  hole_start =3D max(256K, 1M) =3D 1M
  fiemap_process_hole(..., 1M, 1M-1)  <-- start > end

Inside fiemap_process_hole(), the delalloc loop does not run, so
last_delalloc_end stays 0 and the trailing prealloc branch computes
prealloc_len =3D end + 1 - start =3D 0.

Because offset =3D=3D cache_end (1M), emit_fiemap_extent() does not discard
the duplicate as it did when key.offset was passed, and instead emits a
bogus zero-length FIEMAP_EXTENT_UNWRITTEN extent to userspace.

Skipping items with extent_end <=3D prev_extent_end instead of
extent_end <=3D range_start avoids calling fiemap_process_hole() with
start > end.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-work-fiema=
p-kbuf-v1-0-f7b64765130b@kernel.org?part=3D1
