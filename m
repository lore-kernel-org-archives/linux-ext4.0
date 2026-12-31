Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798714493;
	b=GZyd2q0hotcsl7qrsCKqYBf4GrcHdkWyCKXlhjhyaFxQ+q1uYXmTZloNqAWckPr55iZw
	 imf8bzFumAcztNJgCFqgZwnl2CGUO3AqlE+ikLxoUzxe4EzubHi9SSukRPSchOkHYLBnm
	 1kF/mJ/Xde9Afs0xBGX2UYXwf9A1q2coUoJwrdNAUtAKcGekYe2Ksb0v5pXVaQakG9GRf
	 OIQVwzCmLJGEI0H6M2LWvx2J9PKZNGN0n4aezYeAA7OMJTidarliL2nWFyRAYon+oMpJv
	 AfhvrrmQVPJnPcJmmEQqYNZqez3kIH9xMa/h7qecE4CI8vRUp2D/UfuRnNl2lkv25hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714493;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KaMkHkjq9IIms+9KGnU1Y58CWxWvcHkRqDtBh2IpHa4=;
	b=QoFTnQYF8KQ9gQznzeCtQzAGGysCqfdwtvU/MDhWj6BHjkMr9rkQ7xT0I9vfGOy7co7Q
	 ocq1Je+iZaVcA7cv/lm2xKR1jt1D2Y5FLp/KZGYS2zgoJSF73bZ6s3a/pKhE3lqb51gdB
	 uGlg8Dm7kXWEwVqtbjqYWTNQE1PjnPMKS6GkNc20zcjstm1uQAVptZZtBSM+Lm3Efiac3
	 MwW3Jy3IsSB7aJXNpJiSi2FJkEwHqe6wj4H2VnB881f7GNX7L3d4GogDu9Ahn0MOa+FpU
	 cOdZ3Lznz5g9qQrhMCGiT4KbUkkr2xihBtmtbtrCXxItLhFOV8eZ5UlO5ns+UMFoKDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jCqOWtM2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E38D8606A31F
	for <linux-ext4@vger.kernel.org>; Thu, 31 Dec 2026 10:54:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jCqOWtM2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA2B71F000DA;
	Thu, 31 Dec 2026 10:54:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798714492;
	bh=KaMkHkjq9IIms+9KGnU1Y58CWxWvcHkRqDtBh2IpHa4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jCqOWtM2zKzCNKF8/hb9vRND8XKN/DxTu3rIekKDP/ilyoNBtHs0lk5W0Cfvw99vd
	 nCh+m3jIgN1qSCrqd1qFSVimzuKUBk9DWVEReQVc8oliAWdx4O5/qINTAiDB9V+Jml
	 me+PKcSarYrtGOEOD6j9CkxTZcCPSeOVHgThzZBlIfS/XBV7uIb1q0PiY+URDhk4Of
	 t47PbYBzKzjdDs63gBpPFHVainKirtGZVjkArTAmE8AKbn/jdRz3HAV1ikOSDkQAN0
	 4uI39iWUFkKCZh9n8RNaw3/C4p0IMs0GJtjq5j4b4c3aezTOfKsX+zUdmZwutc4url
	 UpmRb7hWMn+RQ==
Message-ID: <sashiko-outbox-293872@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/khugepaged: fix bufferless folio left behind on
 collapse rollback
Reply-To: sashiko-reviews@lists.linux.dev
To: Jelasin <captainai@foxmail.com>, "David Hildenbrand" <david@kernel.org>, "Zi
 Yan" <ziy@nvidia.com>, linux-mm@kvack.org
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Nico
 Pache" <nico.pache@linux.dev>, "Dev Jain" <dev.jain@arm.com>, "Barry Song" <baohua@kernel.org>, "Lance
 Yang" <lance.yang@linux.dev>, "Usama Arif" <usama.arif@linux.dev>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Jan Kara" <jack@suse.cz>, linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <tencent_E69EE4DA422DCF54D489253ACCCEB3EE880A@qq.com>
References: <tencent_E69EE4DA422DCF54D489253ACCCEB3EE880A@qq.com>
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
Date: Thu, 31 Dec 2026 10:54:51 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] mm/khugepaged: collapse_file() refcount race orphans pinned NFS
  folios
- [Medium] mm/khugepaged: unconditional xa_lock bounce in
  collapse_file()
--

commit c8c688db24c79d6ecdc6416c296b0dc6b8c2c109
Author: Jelasin <captainai@foxmail.com>

mm/khugepaged: fix bufferless folio left behind on collapse rollback

This commit moves the filemap_release_folio() call in collapse_file()
after try_to_unmap() and the folio refcount check, and adds
folio_has_attached_private(folio) to the expected reference count.

> diff --git a/mm/khugepaged.c b/mm/khugepaged.c
> index 964f78c3856ba..a3a2ecdba0eaa 100644
> --- a/mm/khugepaged.c
> +++ b/mm/khugepaged.c

[ ... ]

> @@ -2431,13 +2425,17 @@ static enum scan_result collapse_file(struct mm_s=
truct *mm, unsigned long addr,
>  		 *  - we hold a pin on it;
>  		 *  - nr_pages reference from page cache;
>  		 *  - one from lru_isolate_folio;
> +		 * In addition, private data attached to the folio (e.g.,
> +		 * buffer_heads) holds one reference.
>  		 * If those are the only references, then any new usage
>  		 * of the folio will have to fetch it from the page
>  		 * cache. That requires locking the folio to handle
>  		 * truncate, so any new usage will be blocked until we
>  		 * unlock folio after collapse/during rollback.
>  		 */
> -		if (folio_ref_count(folio) !=3D 2 + folio_nr_pages(folio)) {
> +		if (folio_ref_count(folio) !=3D
> +		    2 + folio_nr_pages(folio) +
> +		    folio_has_attached_private(folio)) {

[Severity: High]
Can this refcount check race with asynchronous private-data detachment on
NFS and miss a live GUP pin?

NFS enables PMD-order large folios via mapping_set_large_folios(), so
regular NFS files enter collapse_file().  After an unstable NFS write
completes, the folio is clean and not under writeback, while folio->private
still holds an uncommitted nfs_page with a folio reference.

Unlike buffer-head filesystems, nfs_commit_release_pages() clears
folio->private and drops its folio ref without folio_lock() or
mapping->i_pages.xa_lock.  Since folio_ref_count() and
folio_has_attached_private() are unordered, a commit can mask a GUP pin:

CPU0                                    CPU1
collapse_file()                         nfs_commit_release_pages()
  folio_has_attached_private() -> 1
                                          nfs_inode_remove_request()
                                            folio->private =3D NULL
                                          nfs_unlock_and_release_request()
                                            ...
                                            nfs_clear_request()
                                              folio_put(folio)
  folio_ref_count() -> 2 + nr + 1  <-- masks GUP pin
  filemap_release_folio() -> true

Because collapse_file() does not recheck folio_ref_count(folio) =3D=3D
2 + folio_nr_pages(folio) after filemap_release_folio() succeeds, the
pinned folio is replaced in mapping->i_pages and orphaned with
folio->mapping =3D NULL, losing writes made through the GUP pin.

Even without a GUP pin, nfs_release_folio() returns true as soon as
folio->private is cleared, before nfs_clear_request() drops its ref.
Re-verifying folio_ref_count(folio) =3D=3D 2 + folio_nr_pages(folio) and
!folio_has_attached_private(folio) after release would close this race.

[ ... ]

> @@ -2465,6 +2463,23 @@ static enum scan_result collapse_file(struct mm_st=
ruct *mm, unsigned long addr,
>  			goto out_unlock;
>  		}
> =20
> +		/*
> +		 * Release filesystem private data (e.g., buffer_heads) only
> +		 * after verifying that the folio is unmapped and has no
> +		 * unexpected references. filemap_release_folio() may drop
> +		 * buffer_heads and clear the folio dirty bit, which is not
> +		 * reversible; doing that before try_to_unmap() and the
> +		 * refcount check can leave a bufferless folio in the page
> +		 * cache if we later have to roll back.
> +		 */
> +		xas_unlock_irq(&xas);
> +		if (!filemap_release_folio(folio, GFP_KERNEL)) {
> +			result =3D SCAN_PAGE_HAS_PRIVATE;
> +			folio_putback_lru(folio);
> +			goto out_unlock;
> +		}
> +		xas_lock_irq(&xas);

[Severity: Medium]
Does this unconditionally bounce mapping->i_pages.xa_lock on every folio
even when filemap_release_folio() is a no-op?

When !folio_needs_release(folio) (all shmem collapses and file folios
without private data or AS_RELEASE_ALWAYS), filemap_release_folio() is a
no-op.  This doubles the per-folio IRQ-disabling xa_lock cycles in
collapse_file() and adds a redundant relock on the final loop iteration.

Guarding the unlock, filemap_release_folio(), and relock with
if (folio_needs_release(folio)) avoids the extra lock contention during
madvise(MADV_COLLAPSE) and khugepaged scans.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_E69EE4DA422=
DCF54D489253ACCCEB3EE880A@qq.com?part=3D1
