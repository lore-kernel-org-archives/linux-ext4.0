Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798152778;
	b=WeQF6QTj6l+Kr1Q/hquj8DBpTWn269OFa92uUJ22CtGQ+OPJ6CHo0q1w7+Fyw+r+PIZh
	 d6ZsLq3rAYnGNll61LwlxQi/mzpAcngUZp1+r9HGSoMqhnzHnXLtWAJC+QJcL3d0Bg89r
	 S589G8G1/vgajmdeNBOOpey3O6eE9bLlTmc7/YEgEFA0OPmLSAKL+kS6dXgsqZjUxo0D2
	 OaWcmfS9ZZw1E4YGZdB8TEFnRNJ1nY8FmM5lsi/lfx3chQmMIU0Ar7xNAjs72hzmadj5I
	 lAe+oODYqCJMoSAp5cMYMf91c0ir0hkRR4FGn0eQcXAvn655dnOOadxC/NTDS2Bzh7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798152778;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GrZSNKgIxsCgsSHblViPONgUAiCXYQUs6YPj/tsyIIo=;
	b=dc7p0VfPFgpEFihc64QN2eHbGCwS5duPN7djDHNaE9zyCd0BNHSG4gX7qdqCZSMSlu1i
	 PPilvjjMFxauoyp7AVESQzjbiF5aUpswvc5t28Ii8PwnwdEq7L1vxQ+GORW4sRYxG3EPZ
	 g35KjzhjWznzusoSxGabXj52VZNfF+5nLizrsdfh+CnlvfQeioRQgYhVD1XLlR/eJAVjZ
	 0FJd2rRN/mY8CvnNyOXUqTNHhQFHjYbHF4R/9FQ/j7FQQZFP4ymx1MQL9tSoxjt0eUcPD
	 n6nE6B9wVbVnNPWVqTHOno8b7KGunhZ1P26lgKRWeEqy7cBh82x7jq0t/wCzYSs/R5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JfA3ThWg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4713606A333
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 22:52:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JfA3ThWg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F387B1F000DA;
	Thu, 24 Dec 2026 22:52:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798152778;
	bh=GrZSNKgIxsCgsSHblViPONgUAiCXYQUs6YPj/tsyIIo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JfA3ThWgIcz1+rjyPuHIluvcGgurC9UpL2iqsHn3vGrmXfhpBrN1pA9FV2fRsbwvO
	 mq/w7HE5Fwimddfqle+QEfS1kiBpMsR4lccmtQKoMURGLhekZMgA7Flq56J/xUAXpz
	 32rLKunjTkCf5yGq9+ckM6UKTGIm7Fclw6WGQOVsQEOYEjGdJ0O4Tkfrvx9pe4S02g
	 nqMpm79rTfUqbcogy9opx3six5tQn1UKjwEnY9cRgjtukpTvDx/FGDa/IukUrB2i9w
	 eeunJPq2pCFdU/J2VjrV8luLqC/Chq5kIkym0ENs3UQk8JtKwsuJsz/P/4EMAvNJSG
	 MQnUG76T7VJgQ==
Message-ID: <sashiko-outbox-287731@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 04/10] nilfs2: reject directory growth beyond max
 file size
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nikolai Dokutovich" <ndokutovich@gmail.com>, jack@suse.cz, konishi.ryusuke@gmail.com, brauner@kernel.org, viro@zeniv.linux.org.uk, willy@infradead.org
Cc: linux-ext4@vger.kernel.org, linux-mm@kvack.org, tytso@mit.edu
In-Reply-To: <20261223225121.304-5-ndokutovich@gmail.com>
References: <20261223225121.304-1-ndokutovich@gmail.com>
 <20261223225121.304-5-ndokutovich@gmail.com>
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
Date: Thu, 24 Dec 2026 22:52:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] nilfs2: nilfs_add_link() caches folio at ULONG_MAX before
  s_maxbytes check
--

commit 23e3551ccc013236238c4dc90f2473ce96914e0f
Author: Nikolai Dokutovich <ndokutovich@gmail.com>

nilfs2: reject directory growth beyond max file size

This commit adds an s_maxbytes check in nilfs_add_link() before appending
a new directory chunk at dir_end, returning -ENOSPC when growth would
exceed the maximum file size.

> diff --git a/fs/nilfs2/dir.c b/fs/nilfs2/dir.c
> index 30e2ffc13a33c..cfb51aeed3e47 100644
> --- a/fs/nilfs2/dir.c
> +++ b/fs/nilfs2/dir.c
> @@ -509,6 +509,10 @@ int nilfs_add_link(struct dentry *dentry, struct ino=
de *inode)
>  		kaddr +=3D folio_size(folio) - reclen;
>  		while ((char *)de <=3D kaddr) {
>  			if ((char *)de =3D=3D dir_end) {
> +				if (dir->i_size > dir->i_sb->s_maxbytes - chunk_size) {
> +					err =3D -ENOSPC;
> +					goto out_unlock;
> +				}
>  				/* We hit i_size */
>  				name_len =3D 0;
>  				rec_len =3D chunk_size;

[Severity: Medium]
Can nilfs_add_link() still cache a folio at index ULONG_MAX before
reaching this s_maxbytes check?

On 32-bit kernels at MAX_LFS_FILESIZE (npages =3D=3D ULONG_MAX), once all
existing pages are full, the loop calls nilfs_get_folio(dir, ULONG_MAX,
&folio) before checking s_maxbytes.  The out_unlock path returns -ENOSPC
but leaves that folio installed in dir->i_mapping at index ULONG_MAX.

During nilfs_evict_inode() -> truncate_inode_pages_final(),
truncate_inode_pages_range(mapping, 0, -1) finds the folio at ULONG_MAX
and calls truncate_inode_partial_folio(), which wraps
folio_next_index(folio) to 0 and sets end to 0.

truncate_inode_pages_range() then returns early on "if (start >=3D end)"
without running pass 2, so any locked or writeback folio skipped in pass 1
remains in inode->i_data and triggers BUG_ON(inode->i_data.nrpages) in
clear_inode().

Checking s_maxbytes before calling nilfs_get_folio() when n =3D=3D npages
(while keeping the dir_end check for sub-page chunks in the last page)
would avoid caching an out-of-range folio.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223225121.304-=
1-ndokutovich@gmail.com?part=3D4
