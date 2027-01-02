Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798913297;
	b=jo0V2InUflpChrEYr8Id7vkk+5xC5LO+oLPIJGDaAGa4jVoN01YY0PHL7PkpyWRZ7qw7
	 45bhkDocQC6NL+Cu8Z7YcJJpNQ9uplmPTadjreObGS6r+WZAJRvnGHhrR5aOjNJGpUC/d
	 oaMe0xJgMemsLD0HexYTNLb1NQK0IFlky4Xnpk/2k/wYla5BmfleRt/IFrCEkZkeY1cj5
	 ArkcLTs2FVaDf4lHq7wtEEVJHY5pWvDELybIQj9QmPgngINZ3zV59BpsVUvE+/EuUMBp4
	 miZaffu4/et5mG/rBsEpdAc2d/2KbvQRp7XfM607hQBeyWPxlvCQMxtA98XfwGZqmnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798913297;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xqieL0YfL4gbv6ppOGbAJHfgPVuzUXXHymBOGLWxmdQ=;
	b=yek/Pr0gP9uOD72JHyNYZZXD4rmKrujolaFxP49b2S+Zz4Scm/qjuBTRUQnQohxGCV4l
	 XjVAVIdWUJ+8DRaofQbyS9dGiyq46RVBT6yrS9nSLZapl0JsoRqP4tV4ZFTQ0MaPymVNG
	 +05Gukld6L50q5N/dPnfzrjn6vnBGjzWT7uFUybxU5FoTSpFyT2YypJUavXKL8/u+lPvG
	 +DUVfyg8AINhxt/9XDFSMKJLXeaYbQHVQP1x9p9WZWzt+Vn8unWEkRz1m8L7ryA47Iu0G
	 JtDz4Q1IwbFtWsa9VEAcuKrRjiJaiJCPTyRKAwIefMiXRGEiswkOcPjdEWPMMcs4ogg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZHoypbWi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10D70606A31F;
	Sat,  2 Jan 2027 18:08:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZHoypbWi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 723D21F000C4;
	Sat,  2 Jan 2027 18:08:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798913296;
	bh=xqieL0YfL4gbv6ppOGbAJHfgPVuzUXXHymBOGLWxmdQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZHoypbWieoPYfYYI1Ft4v4CRcuYNVRwWfISP58g8tK05s9PpzAKolJTsiOdzT9TTF
	 tyl4JukiLBRlujeovNfJ84LqhgMrLcIc2zBNxty9OzYq3xx4MuCwHEyN9RPZ7vc8h7
	 JkYu5E/rPkAZNgKxAh8LXdjZDwQTik7U48SOTZNIKS8dpS0ZUNWYiULkw5tJQgF3cq
	 4GzJUPwM0DrDZ51xfhG9wLi+CiO5m3hy+yHcVF1h9e8KVhki2KaIcdHMpMTeeQkUiW
	 Dp7xSqWGCietpcjNQ3AtrqzLrRJhpJfrxe95yY9D4RKS/Ti0grCcGaxKAj5UY6BuLO
	 7BuTzyjEuQMzA==
Message-ID: <sashiko-outbox-295696@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: Unmap and invalidate DAX mappings on device
 shutdown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gaobin Huang" <huanggaobin23@semi.ac.cn>, linux-ext4@vger.kernel.org
Cc: nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20270102174947.1080625-1-huanggaobin23@semi.ac.cn>
References: <20270102174947.1080625-1-huanggaobin23@semi.ac.cn>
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
Date: Sat, 02 Jan 2027 18:08:16 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] ext4: ext4_dax_unmap_inodes() skips dirty DAX entries on
  shutdown
- [High] ext4: ext4_dax_unmap_inodes() splits and unmaps GUP-pinned DAX
  folios
- [Medium] ext4: ext4_dax_unmap_inodes() races with in-flight
  ext4_dax_writepages()
- [Medium] ext4: AB-BA deadlock calling iput() in
  ext4_dax_unmap_inodes()
- [Medium] ext4: ext4_dax_unmap_inodes() discards private COW pages via
  even_cows=3D1
- [Medium] ext4: missing need_resched() and DAX mount check in
  ext4_dax_unmap_inodes()
- [Low] ext4: redundant double unmap walk per DAX inode in
  ext4_dax_unmap_inodes()
- [Low] ext4: stale error across retries in ext4_dax_huge_fault() on
  shutdown
--

commit 294f495d252b0cf69db1b96d2e3748b0e8cdbd10
Author: Gaobin Huang <huanggaobin23@semi.ac.cn>

ext4: Unmap and invalidate DAX mappings on device shutdown

This commit rejects new DAX page faults after ext4_forced_shutdown() in
ext4_dax_huge_fault() and adds ext4_dax_unmap_inodes() to ext4_shutdown()
to unmap and invalidate live IS_DAX() inodes before the backing device
tears down ZONE_DEVICE vmemmap.

> diff --git a/fs/ext4/file.c b/fs/ext4/file.c
> index cfb22d0d57289..df9c348eb76fb 100644
> --- a/fs/ext4/file.c
> +++ b/fs/ext4/file.c
> @@ -864,7 +864,11 @@ static vm_fault_t ext4_dax_huge_fault(struct vm_faul=
t *vmf, unsigned int order)
>  	} else {
>  		filemap_invalidate_lock_shared(mapping);
>  	}
> -	result =3D dax_iomap_fault(vmf, order, &pfn, &error, ext4_iomap_next);
> +	if (unlikely(ext4_forced_shutdown(sb)))
> +		result =3D VM_FAULT_SIGBUS;
> +	else
> +		result =3D dax_iomap_fault(vmf, order, &pfn, &error,
> +					 ext4_iomap_next);
>  	if (write) {
>  		ext4_journal_stop(handle);

[Severity: Low]
Can error remain -ENOSPC from a previous retry iteration when the shutdown
branch is taken?

error is initialized once before the retry label in ext4_dax_huge_fault()
and is not cleared on retry.  If an earlier order-0 VM_SHARED write fault
hit -ENOSPC and EXT4_FLAGS_SHUTDOWN is set after ext4_journal_start_sb()
succeeds on the retry, the shutdown branch sets result =3D VM_FAULT_SIGBUS
without clearing error.

The retry check then sees (result & VM_FAULT_ERROR) && error =3D=3D -ENOSPC
and spuriously calls ext4_should_retry_alloc(), which can run
jbd2_journal_force_commit_nested() while holding
filemap_invalidate_lock_shared() or increment s_sra_exceeded_retry_limit.
Resetting error =3D 0 after the retry label avoids this.

> diff --git a/fs/ext4/super.c b/fs/ext4/super.c
> index 880f664d6c04b..527095aedffab 100644
> --- a/fs/ext4/super.c
> +++ b/fs/ext4/super.c
> @@ -1558,9 +1558,51 @@ static void ext4_destroy_inode(struct inode *inode)
>  			 inode->i_ino, EXT4_I(inode));
>  }
> =20
> +#ifdef CONFIG_FS_DAX
> +static void ext4_dax_unmap_inodes(struct super_block *sb)
> +{
> +	struct inode *inode, *toput_inode =3D NULL;
> +
> +	if (!EXT4_SB(sb)->s_daxdev)
> +		return;
> +
> +	spin_lock(&sb->s_inode_list_lock);
> +	list_for_each_entry(inode, &sb->s_inodes, i_sb_list) {
> +		struct address_space *mapping =3D inode->i_mapping;
> +
> +		spin_lock(&inode->i_lock);
> +		if ((inode_state_read(inode) &
> +		     (I_FREEING | I_WILL_FREE | I_NEW)) ||
> +		    !IS_DAX(inode) ||
> +		    (!mapping_mapped(mapping) && mapping_empty(mapping))) {
> +			spin_unlock(&inode->i_lock);
> +			continue;
> +		}

[Severity: Medium]
Can this loop hold sb->s_inode_list_lock across an unbounded number of
skipped inodes without yielding?

When many open non-DAX or unmapped inodes remain on sb->s_inodes (which
evict_inodes() skips), the continue path never checks need_resched() to
drop the spinlock and call cond_resched() as drop_pagecache_sb() does,
risking softlockups and blocking concurrent inode_sb_list_del() callers.

In addition, ext4_alloc_sbi() populates s_daxdev even for dax=3Dnever or
non-PAGE_SIZE blocksize mounts where no inode can have S_DAX.  Guarding
on !test_bit(EXT4_FLAGS_BDEV_IS_DAX, &sbi->s_ext4_flags) ||
test_opt2(sb, DAX_NEVER) avoids scanning non-DAX mounts.

> +		__iget(inode);
> +		spin_unlock(&inode->i_lock);
> +		spin_unlock(&sb->s_inode_list_lock);
> +
> +		filemap_invalidate_lock(mapping);
> +		unmap_mapping_range(mapping, 0, 0, 1);

[Severity: Medium]
Does passing even_cows=3D1 here discard private anonymous COW pages in
MAP_PRIVATE mappings?

Private COW pages created by copy_cow_page_dax() are anonymous System RAM
pages that do not reference the DAX device or ZONE_DEVICE vmemmap.
Passing even_cows=3D0 still unmaps all non-anonymous FS-DAX PTEs and PMDs
while preserving private COW data instead of throwing it away and causing
SIGBUS on the next access.

> +		invalidate_inode_pages2(mapping);
> +		filemap_invalidate_unlock(mapping);

[Severity: High]
Does invalidate_inode_pages2() leave dirty DAX xarray entries behind in
mapping->i_pages?

invalidate_inode_pages2_range() calls dax_invalidate_mapping_entry_sync()
(__dax_invalidate_entry() with trunc=3Dfalse), which skips any entry marked
PAGECACHE_TAG_DIRTY or PAGECACHE_TAG_TOWRITE and returns -EBUSY.  On
surprise removal (where fs_bdev_mark_dead() skips sync_filesystem()), or
on non-surprise removal after an emergency state (where
ext4_dax_writepages() returns early), those dirty entries stay in
mapping->i_pages when memunmap_pages() tears down the vmemmap.

When the file is later closed or unmounted, ext4_evict_inode() ->
dax_break_layout_final() dereferences the stale PFNs in the unmapped
vmemmap (causing a kernel Oops) or corrupts live buddy-allocator folio
metadata if the range was re-onlined via dax_kmem.  Truncation-mode DAX
deletion (such as dax_delete_mapping_range() or dax_break_layout_final())
is needed to unconditionally remove dirty entries.

[Severity: High]
Can invalidate_inode_pages2() split compound DAX folios and return to
memunmap_pages() while GUP or DMA pins are still active?

A user with read access to a DAX file can pin clean mapped DAX pages via
vmsplice() (which uses get_user_pages_fast() without FOLL_LONGTERM) or
O_DIRECT.  Without checking dax_layout_busy_page_range() or waiting for
pins to drain, invalidate_inode_pages2() -> dax_folio_put() ->
dax_folio_reset_order() splits pinned compound PMD folios while
folio_ref_count() > 0, firing WARN_ON_ONCE and causing tail-page refcount
underflow when unpinned.

Because MEMORY_DEVICE_FS_DAX GUP pins do not hold pgmap->ref,
memunmap_pages() then tears down the ZONE_DEVICE vmemmap immediately.
Later pipe_read() or pipe release accesses the dangling struct page
pointers, causing a vmemmap use-after-free Oops or disclosing re-onlined
System RAM if dax_kmem reused the range.

[Severity: Medium]
Can ext4_dax_unmap_inodes() race with an in-flight ext4_dax_writepages()
and allow memunmap_pages() to unmap the vmemmap underneath dax_flush()?

ext4_dax_writepages() checks ext4_emergency_state() before acquiring
ext4_writepages_down_read(), does not take filemap_invalidate_lock(), and
dax_writeback_mapping_range() / dax_flush() never hold dax_read_lock(),
so kill_dax() does not wait for it:

CPU0                              CPU1
                                  fsync() -> ext4_dax_writepages()
                                    ext4_emergency_state() =3D=3D 0
                                    ext4_writepages_down_read(sb)
                                    dax_writeback_mapping_range()
pmem_release_disk()
  del_gendisk() -> ext4_shutdown()
    ext4_force_shutdown()
    ext4_dax_unmap_inodes()
  memunmap_pages()
                                      dax_writeback_one()
                                        dax_flush(..., pfn_to_page(...))
                                          <-- use-after-free

Rechecking ext4_emergency_state() inside ext4_writepages_down_read() and
draining writepages via ext4_writepages_down_write(sb) in
ext4_dax_unmap_inodes() (together with unconditionally removing DAX
entries) closes this race.

[Severity: Low]
Does calling unmap_mapping_range() right before invalidate_inode_pages2()
perform two full VMA and page-table walks per mapped DAX inode?

For a DAX mapping with xarray entries, invalidate_inode_pages2_range()
already calls unmap_mapping_pages() at the end of the function.  Because
unmap_mapping_range() leaves VMAs attached to mapping->i_mmap and does not
reclaim PTE page-table pages, mapping_mapped(mapping) stays true and the
second pass re-walks all VMAs, repeats mmu_notifier invalidations, and
scans the cleared PTE tables under super_lock_shared(sb).

> +
> +		iput(toput_inode);
> +		toput_inode =3D inode;
> +		cond_resched();
> +		spin_lock(&sb->s_inode_list_lock);
> +	}
> +	spin_unlock(&sb->s_inode_list_lock);
> +	iput(toput_inode);

[Severity: Medium]
Can calling iput(toput_inode) here cause an ABBA deadlock with
thaw_super() on a frozen filesystem?

fs_bdev_mark_dead() holds super_lock_shared(sb) (s_umount) across
ext4_shutdown().  If the last external reference to an open unlinked DAX
inode (i_nlink =3D=3D 0) is dropped while ext4_dax_unmap_inodes() holds
toput_inode (for example when the process exits on SIGBUS), iput() enters
ext4_evict_inode(), which calls sb_start_intwrite() before checking
ext4_forced_shutdown(sb):

CPU0                              CPU1
----                              ----
lock(&sb->s_umount)
                                  (SB_FREEZE_FS held by freeze_super)
lock(SB_FREEZE_FS)
                                  lock(&sb->s_umount)

 *** DEADLOCK ***

CPU0: fs_bdev_mark_dead() -> ext4_shutdown() -> ext4_dax_unmap_inodes() ->
      iput() -> ext4_evict_inode() -> sb_start_intwrite()
CPU1: thaw_super() -> super_lock_excl()

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102174947.1080=
625-1-huanggaobin23@semi.ac.cn?part=3D1
