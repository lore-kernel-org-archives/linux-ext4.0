Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798884812;
	b=Sf4A847K8NTh/xkYzofxCE+iE/xgGpwshjFiskVISc3+hyZQPIpd0crHSkJY4Oex1Gji
	 nTLmEFqQtw4obcbTqDHr8gc4smGjH1Z1lZ4Vlakg37QwsX/40T1GGGRHQUjTEFifSpmtL
	 UF0rVIH7TS8XtOqh9Z1HfnfeJJjj+gVSxGtKRZOrUpBoYbcqMFphcC9cYCR5SUlEWs9YT
	 QsOEDpeo5v1HUDgocuWkBvg0GJEQfyK+OCgXdzZW2Ylb1ZvQTvdhOB+RYEMohY7/e3DoS
	 UMwltrl7MH658F0Bmo5T2HaqBnVIgViYLqb1bDWAXonXBFYZ9pUr2u/++DLGqObAMig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798884812;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iMQSuC+srLIKsyOnjIxpQzy76rw2qUSAFZUPbr/U/uE=;
	b=1H2AQsaHgzl4eT8mEeg7rn/r5ebm1yeTCIUkvQIBGCpnUx5rUccQN20D9Q0ScHB2IPGo
	 21Lefdt4pNoNEGfxEl5LmEC9bjMB2tcGJhRO5wofxUIo6MchntBL0MyJdWaaUbQS56Uoi
	 WY/GY3L4xopFeUAXIQe0hgTjfKMgKJb6/Z8RyHA9Tko8hSmSgSSRM6voz3KIYHJi/73Jh
	 TIEEbGlcu7oZtq6KPIKeOmbnwgYm4bbzmj+oNzM1rXFU8iLo1Q5ckaj+WXwtkmxUL8KDo
	 yRg/qsxfAOfgS1B48yZA68/vE5sxvd7mN4vSTzZ8R3Cxoh/3jhT/o2CbOpS68XZVtvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MietCQ3s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28AAD606A31F
	for <linux-ext4@vger.kernel.org>; Sat,  2 Jan 2027 10:13:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MietCQ3s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 188E31F000C4;
	Sat,  2 Jan 2027 10:13:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798884811;
	bh=iMQSuC+srLIKsyOnjIxpQzy76rw2qUSAFZUPbr/U/uE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MietCQ3sYPu0Bq2o9nQKREneyF6PIeGZ1eymyqDrc/aj0R2C9+ha684xk3y6Magmr
	 pB6DIIKVxXNKU53ZP8auHBBx9Zp8ZGgLa8hRLZzhQ54oFAqrR0OTVSNoOpGr+ihNLv
	 R3eyvgyNM/C2lF4BpzE2KWmBkXbLiOLZFks6JYMXID/d34Tsiwt6zT0AyL49saNyEJ
	 sAbF1KhPdjzyDi2LtajmA6CoPZ0h/ZnKFg2dTMPpwP0GGdFA4L3sM1rmF2EySeAtwQ
	 vWYkbKQa1OnY/x0dAJ4eoUUtv6Q6A5opYsubO0b0+8MLwOaDKprc0IafisezUyMxHs
	 6Q4nh3czZoqZg==
Message-ID: <sashiko-outbox-295302@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mm/khugepaged: fix bufferless folio left behind on
 collapse rollback
Reply-To: sashiko-reviews@lists.linux.dev
To: Jelasin <captainai@foxmail.com>, "David Hildenbrand" <david@kernel.org>, "Zi
 Yan" <ziy@nvidia.com>, linux-mm@kvack.org
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Nico
 Pache" <nico.pache@linux.dev>, "Dev Jain" <dev.jain@arm.com>, "Barry Song" <baohua@kernel.org>, "Lance
 Yang" <lance.yang@linux.dev>, "Usama Arif" <usama.arif@linux.dev>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Jan Kara" <jack@suse.cz>, linux-ext4@vger.kernel.org, "Pedro
 Falcato" <pfalcato@suse.de>, tytso@mit.edu
In-Reply-To: <tencent_B0B9599744017303A1706652EA3613ED6709@qq.com>
References: <tencent_E69EE4DA422DCF54D489253ACCCEB3EE880A@qq.com>
 <sashiko-outbox-293872@kernel.org>
 <tencent_B0B9599744017303A1706652EA3613ED6709@qq.com>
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
Date: Sat, 02 Jan 2027 10:13:30 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mm: collapse_file() misses dirty re-check after post-release
  refcount check
- [Medium] mm: collapse_file() doubles mapping xa_lock_irq cycles per
  private folio
- [Low] mm: collapse_file() omits PG_private_2 refcount in pre-release
  check
--

commit 0c550430cd8690269109f78ac63effe008613618
Author: Jelasin <captainai@foxmail.com>

mm/khugepaged: fix bufferless folio left behind on collapse rollback

This commit moves filemap_release_folio() in collapse_file() after
try_to_unmap(), the refcount check, and the dirty check so that
buffer_heads are not stripped from folios that are later rolled back.  It
also guards the release call with folio_needs_release() and re-checks the
folio refcount and private state afterward.

> diff --git a/mm/khugepaged.c b/mm/khugepaged.c
> index 964f78c3856ba..e65ed47550e53 100644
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
>  			result =3D SCAN_PAGE_COUNT;
>  			xas_unlock_irq(&xas);
>  			folio_putback_lru(folio);

[Severity: Low]
Does this refcount check reject folios with PG_private_2 set?

folio_start_private_2() takes an extra reference on the folio (used by NFS
fscache copy-to-cache), which folio_has_attached_private() does not account
for.  Previously, filemap_release_folio() ran first and waited for
PG_private_2 via folio_wait_private_2(), whereas now these folios fail with
SCAN_PAGE_COUNT before reaching filemap_release_folio().

The post-release check below also tests folio_has_attached_private()
instead of folio_has_private().

[ ... ]

> @@ -2465,6 +2463,47 @@ static enum scan_result collapse_file(struct mm_st=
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
> +		 *
> +		 * Avoid bouncing xa_lock when there is nothing to release
> +		 * (e.g., shmem folios and file folios without private data).
> +		 */
> +		if (folio_needs_release(folio)) {
> +			xas_unlock_irq(&xas);
> +			if (!filemap_release_folio(folio, GFP_KERNEL)) {
> +				result =3D SCAN_PAGE_HAS_PRIVATE;
> +				folio_putback_lru(folio);
> +				goto out_unlock;
> +			}
> +			xas_lock_irq(&xas);
> +		}

[Severity: Medium]
Does this double mapping->i_pages.xa_lock acquisitions for every folio
that needs release?

No XArray update happens between try_to_unmap() and
filemap_release_folio(), lockless filemap_get_entry() lookups do not
serialize on xa_lock, and holding the folio lock already prevents removal
from the XArray.  Acquiring xas_lock_irq() right after try_to_unmap() and
then dropping and reacquiring it here doubles IRQ-disabling xa_lock cycles
from 512 to 1024 per 2 MiB collapse on ext4 buffer_head folios and
AS_RELEASE_ALWAYS mappings.

Acquiring xas_lock_irq() once after the folio_needs_release() block would
avoid the extra lock bounce and simplify the pre-release error paths.

> +		/*
> +		 * Private data can be detached asynchronously without the
> +		 * folio lock (e.g., by NFS commit completion), so the
> +		 * private-data reference accounted for above may have gone
> +		 * away before filemap_release_folio() ran. If that masked an
> +		 * extra reference (e.g., a GUP pin), collapsing the folio
> +		 * would orphan the pinned folio. Re-check after private data
> +		 * has been released (or was detached asynchronously) that no
> +		 * private data is still attached and only the expected base
> +		 * references remain.
> +		 */
> +		if (folio_has_attached_private(folio) ||
> +		    folio_ref_count(folio) !=3D 2 + folio_nr_pages(folio)) {
> +			result =3D SCAN_PAGE_COUNT;
> +			xas_unlock_irq(&xas);
> +			folio_putback_lru(folio);
> +			goto out_unlock;
> +		}

[Severity: Medium]
Can a folio become dirty during the filemap_release_folio() window and then
be collapsed into a clean new_folio?

On a writable NFS file with fscache, nfs_fscache_init_inode() sets
AS_RELEASE_ALWAYS so folio_needs_release() remains true even after
folio->private is asynchronously detached.  On a large folio where
folio_has_pincount() is true, a FOLL_PIN holder (such as
netfs_rreq_assess_dio()) adds +1 to folio_ref_count() and marks the folio
dirty via set_page_dirty() without holding the folio lock:

CPU0 (collapse_file)      CPU1 (NFS commit)       CPU2 (GUP writer)
folio_has_attached_private()
  -> true
                          nfs_inode_remove_request()
                            folio->private =3D NULL
                            folio_put()
folio_ref_count()
  (masks GUP +1 ref)
folio_test_dirty() -> false
xas_unlock_irq()
filemap_release_folio()
                                                  set_page_dirty()
                                                    __folio_mark_dirty()
                                                  unpin_user_page()
xas_lock_irq()
folio_ref_count() =3D=3D base
list_add_tail(&pagelist)  <-- dirty folio collapsed into clean new_folio

Because folio_test_dirty() is not re-checked after the post-release
refcount check, the dirty folio is copied into a clean new_folio and freed
while still marked dirty, losing the write and leaking NR_FILE_DIRTY and
WB_RECLAIMABLE accounting.

Re-checking !is_shmem && (folio_test_dirty(folio) ||
folio_test_writeback(folio)) after the post-release refcount check would
close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_B0B95997440=
17303A1706652EA3613ED6709@qq.com?part=3D1
