Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590007;
	b=3C6YkU+S35bNGhChXFFBsP5QSEUWzzJdZmvoJs5OpXEHOQgt88N3vpukcwcalNiWN1ye
	 OncFRVuCHHN2Gi31wWF10Q3Hra6BKiv5fKgRYnsHYQznXrIbqg7oxQw8gHrVFZGcXREO7
	 bMqbe76zRXHqNCglL3gchMwd6Ky2IQiKpZlNolCHSYIF8KlohLRyRuAybDZm5wPoPCTRP
	 fTBnPKmMnmwGuFlANE66Rt5cRPDmgVtaHNWqHvo7e330T+NVgk9xxUe8qaGYqos5cLJK+
	 qqZN5dPNA87ZJFK7VxsjhC2rA164gGS/tyIJSutnb1Q7SbgPbXzELcZfyU27BV8MICQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590007;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:
	 X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=qda6i1OjzZ/Daa8PlaUq29vOGdsGilP9FQ7idRPDB7M=;
	b=B2eq6gPDzxZReLTvEdzHkApGETixVO21qkEJfo7xFrqAkiOHySzWuCJn5FJRP2R+VZn+
	 X6jaVGNnPhYPTRgrBszvwZuP7pg9QOHecnFQ9CkH589OqBl3HQHdZLbO0OmxM4jxYRJky
	 9HJQdC1Ws5JTX7zsCDI2nAJJb229OuIbAPYPw9/iK9QBCl3q+sZN4dfnZ0UPhFpUQizQ1
	 oJ29T225h/vy1BpTekt6gPoURILZjRmGl8HpnNxOfXy+QL5RLQ5GA+S1XTojnBRTSJbX8
	 yuGAZ/Uxe9WbXMSnnHGEkOwvwqJ0TyveU3zLRKHHU1iKbHe6DHyJcHLEOZAbuDSCYUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=V2Cj4Ohx;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=IfPiEB19;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=V2Cj4Ohx;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=IfPiEB19;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8623F606A32E;
	Fri, 18 Dec 2026 10:33:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8623F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=V2Cj4Ohx;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=IfPiEB19;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=V2Cj4Ohx;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=IfPiEB19
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 77DD21F8C5;
	Fri, 18 Dec 2026 10:33:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797590004; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qda6i1OjzZ/Daa8PlaUq29vOGdsGilP9FQ7idRPDB7M=;
	b=V2Cj4OhxD0RaPLYZill8xpTqHRSg4sNiJHrSJDcxQP4ynPRV5dq/ZRYi1n+gJqBqoWoQQk
	BKx8FMuIMd0UVxBB285xwOb7QGpOFX702I9VIJ4G9DnTiQVzQ07pREJ1AFOKhYHxC2j3J/
	jZKq3nC10kIW9v+DmYBMetvKZKPJlzg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797590004;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qda6i1OjzZ/Daa8PlaUq29vOGdsGilP9FQ7idRPDB7M=;
	b=IfPiEB19c498X+MPuT1sOUg2eATHmv0bs2XcJwGCwRFuA5Nt5TQCTl90asjNK7I7SRSe8q
	sIOY3/VbEF8ipdAA==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=V2Cj4Ohx;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=IfPiEB19
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797590004; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qda6i1OjzZ/Daa8PlaUq29vOGdsGilP9FQ7idRPDB7M=;
	b=V2Cj4OhxD0RaPLYZill8xpTqHRSg4sNiJHrSJDcxQP4ynPRV5dq/ZRYi1n+gJqBqoWoQQk
	BKx8FMuIMd0UVxBB285xwOb7QGpOFX702I9VIJ4G9DnTiQVzQ07pREJ1AFOKhYHxC2j3J/
	jZKq3nC10kIW9v+DmYBMetvKZKPJlzg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797590004;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qda6i1OjzZ/Daa8PlaUq29vOGdsGilP9FQ7idRPDB7M=;
	b=IfPiEB19c498X+MPuT1sOUg2eATHmv0bs2XcJwGCwRFuA5Nt5TQCTl90asjNK7I7SRSe8q
	sIOY3/VbEF8ipdAA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 630BC134F4;
	Fri, 18 Dec 2026 10:33:24 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 6/pxFvQLJWu7EQAAD6G6ig
	(envelope-from <jack@suse.cz>); Fri, 18 Dec 2026 10:33:24 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id F368F19221E; Fri, 18 Dec 2026 11:33:15 +0100 (CET)
Date: Fri, 18 Dec 2026 11:33:15 +0100
From: Jan Kara <jack@suse.cz>
To: Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, Christoph Hellwig <hch@lst.de>, 
	linux-fsdevel@vger.kernel.org, Chris Mason <mason@kernel.org>, 
	Josef Bacik <josef@toxicpanda.com>, linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
	Alexander Viro <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev, ocfs2-devel@lists.linux.dev
Subject: Re: [PATCH v2 08/12] fs: copy fiemap extents to userspace after
 ->fiemap() returned
Message-ID: <dwylul64gsdu55mpweaolkidldbqfcg5un5gaptjgzcs2yyujx@i4smzw44taqr>
References: <20261217-work-fiemap-kbuf-v2-0-2ee947d01c84@kernel.org>
 <20261217-work-fiemap-kbuf-v2-8-2ee947d01c84@kernel.org>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217-work-fiemap-kbuf-v2-8-2ee947d01c84@kernel.org>
X-Rspamd-Queue-Id: 77DD21F8C5
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-13.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	MISSING_XM_UA(0.00)[];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_SEVEN(0.00)[11];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_TLS_LAST(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+]
X-Spam-Level: 
X-Spam-Score: -13.01

On Thu 17-12-26 11:12:42, Christian Brauner wrote:
> FS_IOC_FIEMAP passes the caller's extent array down to the filesystem
> and fiemap_fill_next_extent() copies each extent to userspace from
> within ->fiemap(). So the copy happens with whatever locks the
> filesystem holds at that point. ext4 holds inode_lock_shared(), xfs
> holds the iolock and nilfs2 holds inode_lock(). And ext4, f2fs, nilfs2
> and gfs2 take i_rwsem for fiemap on directories as well.
> 
> A page fault on the extent array holds that lock for as long as the
> fault takes. With userfaultfd a fiemap on an ext4 directory blocks every
> create in that directory until the fault is resolved. And once a create
> is waiting every lookup of an uncached name blocks as well:
> 
>   handle_userfault
>   __handle_mm_fault
>   handle_mm_fault
>   do_user_addr_fault
>   exc_page_fault
>   asm_exc_page_fault
>   _copy_to_user
>   fiemap_fill_next_extent
>   iomap_fiemap
>   ext4_fiemap
>   do_vfs_ioctl
>   __x64_sys_ioctl
> 
> The extent array can also be a mapping of the file that is being
> mapped. btrfs, ocfs2 and gfs2 all ran into deadlocks that way and each
> of them has its own workaround. btrfs collects the extents in a buffer
> first, ocfs2 drops ip_alloc_sem around the copy and gfs2 disables page
> faults and retries.
> 
> Fix this in the VFS for all filesystems. Let fiemap_fill_next_extent()
> store the extents in a kernel buffer and copy them to userspace after
> ->fiemap() returned and the filesystem dropped its locks. xfs has done
> the same thing for GETFSMAP since commit 8ffa90e1145c ("xfs: fix
> deadlock and streamline xfs_getfsmap performance"). The buffer is 4k
> which is 73 extents. We don't use a page as that would mean a 64k
> allocation for each call with 64k pages.
> 
> If the caller's array has room for more extents than fit into the buffer
> and the filesystem stopped because the buffer was full we call
> ->fiemap() again for the range after the last extent. Userspace has to
> do the same when its array is too small and btrfs and cifs already do it
> internally. So filesystems have to deal with that anyway.
> FIEMAP_FLAG_SYNC and FIEMAP_FLAG_CACHE are only passed to the first
> call. A request that only counts extents doesn't need a buffer and
> nothing changes for it.
> 
> Note that so far a caller with a large array could rely on most
> filesystems mapping all extents without dropping i_rwsem. Now it is
> dropped after every 73 extents so the file can change in between. But
> that's no different from two calls from userspace.
> 
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

Looks ok. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  Documentation/filesystems/fiemap.rst |  23 +++++--
>  fs/ioctl.c                           | 129 ++++++++++++++++++++++++++++-------
>  include/linux/fiemap.h               |   4 +-
>  3 files changed, 126 insertions(+), 30 deletions(-)
> 
> diff --git a/Documentation/filesystems/fiemap.rst b/Documentation/filesystems/fiemap.rst
> index 23b3ed229e49..77ee03ca5693 100644
> --- a/Documentation/filesystems/fiemap.rst
> +++ b/Documentation/filesystems/fiemap.rst
> @@ -192,12 +192,12 @@ fiemap_prep() helper::
>    int fiemap_prep(struct inode *inode, struct fiemap_extent_info *fieinfo,
>  		  u64 start, u64 *len, u32 supported_flags);
>  
> -The struct fieinfo should be passed in as received from ioctl_fiemap(). The
> +The struct fieinfo should be passed in as received from fiemap_ioctl(). The
>  set of fiemap flags which the fs understands should be passed via fs_flags. If
>  fiemap_prep finds invalid user flags, it will place the bad values in
>  fieinfo->fi_flags and return -EBADR. If the file system gets -EBADR, from
>  fiemap_prep(), it should immediately exit, returning that error back to
> -ioctl_fiemap().  Additionally the range is validate against the supported
> +fiemap_ioctl().  Additionally the range is validate against the supported
>  maximum file size.
>  
>  
> @@ -205,7 +205,7 @@ For each extent in the request range, the file system should call
>  the helper function, fiemap_fill_next_extent()::
>  
>    int fiemap_fill_next_extent(struct fiemap_extent_info *info, u64 logical,
> -			      u64 phys, u64 len, u32 flags, u32 dev);
> +			      u64 phys, u64 len, u32 flags);
>  
>  fiemap_fill_next_extent() will use the passed values to populate the
>  next free extent in the fm_extents array. 'General' extent flags will
> @@ -213,5 +213,18 @@ automatically be set from specific flags on behalf of the calling file
>  system so that the userspace API is not broken.
>  
>  fiemap_fill_next_extent() returns 0 on success, and 1 when the
> -user-supplied fm_extents array is full. If an error is encountered
> -while copying the extent to user memory, -EFAULT will be returned.
> +extent array is full or the extent was marked with FIEMAP_EXTENT_LAST.
> +An extent can't be changed anymore once it was passed to
> +fiemap_fill_next_extent().
> +
> +The extents aren't written to user memory while ->fiemap runs. They are
> +collected in a 4k kernel buffer and copied to the user-supplied
> +fm_extents array after ->fiemap returned so a page fault in that array
> +never happens with the file system's locks held. If the user-supplied
> +array is larger than the kernel buffer and ->fiemap filled the kernel
> +buffer ->fiemap is called again for the range after the last extent it
> +reported. This continues until the array is full, ->fiemap returned an
> +error or reported an extent with FIEMAP_EXTENT_LAST, or the end of the
> +last extent is outside of the requested range or at or past the maximum
> +file size. FIEMAP_FLAG_SYNC and FIEMAP_FLAG_CACHE are only passed to
> +the first call.
> diff --git a/fs/ioctl.c b/fs/ioctl.c
> index 036801b57e49..a374fd54326b 100644
> --- a/fs/ioctl.c
> +++ b/fs/ioctl.c
> @@ -23,6 +23,7 @@
>  #include <linux/mount.h>
>  #include <linux/fscrypt.h>
>  #include <linux/fileattr.h>
> +#include <linux/sizes.h>
>  
>  #include "internal.h"
>  
> @@ -31,6 +32,9 @@
>  /* So that the fiemap access checks can't overflow on 32 bit machines. */
>  #define FIEMAP_MAX_EXTENTS	(UINT_MAX / sizeof(struct fiemap_extent))
>  
> +/* We collect extents in a 4k buffer and then copy them to userspace. */
> +#define FIEMAP_BATCH_EXTENTS	(SZ_4K / sizeof(struct fiemap_extent))
> +
>  /**
>   * vfs_ioctl - call filesystem specific ioctl methods
>   * @filp:	open file to invoke ioctl method on
> @@ -103,17 +107,18 @@ static int ioctl_fibmap(struct file *filp, int __user *p)
>   * @flags:	FIEMAP_EXTENT flags that describe this extent
>   *
>   * Called from file system ->fiemap callback. Will populate extent
> - * info as passed in via arguments and copy to user memory. On
> - * success, extent count on fieinfo is incremented.
> + * info as passed in via arguments and store it in the extent array of
> + * @fieinfo. The extent count on fieinfo is incremented. The extent can't
> + * be changed anymore once it has been passed in. It is copied to user
> + * memory after ->fiemap returned.
>   *
> - * Returns 0 on success, -errno on error, 1 if this was the last
> - * extent that will fit in user array.
> + * Returns 0 on success, 1 if the extent array is full or the extent was
> + * marked with FIEMAP_EXTENT_LAST.
>   */
>  int fiemap_fill_next_extent(struct fiemap_extent_info *fieinfo, u64 logical,
>  			    u64 phys, u64 len, u32 flags)
>  {
> -	struct fiemap_extent extent;
> -	struct fiemap_extent __user *dest = fieinfo->fi_extents_start;
> +	struct fiemap_extent *extent;
>  
>  	/* only count the extents */
>  	if (fieinfo->fi_extents_max == 0) {
> @@ -135,17 +140,13 @@ int fiemap_fill_next_extent(struct fiemap_extent_info *fieinfo, u64 logical,
>  	if (flags & SET_NOT_ALIGNED_FLAGS)
>  		flags |= FIEMAP_EXTENT_NOT_ALIGNED;
>  
> -	memset(&extent, 0, sizeof(extent));
> -	extent.fe_logical = logical;
> -	extent.fe_physical = phys;
> -	extent.fe_length = len;
> -	extent.fe_flags = flags;
> -
> -	dest += fieinfo->fi_extents_mapped;
> -	if (copy_to_user(dest, &extent, sizeof(extent)))
> -		return -EFAULT;
> +	extent = &fieinfo->fi_extents_start[fieinfo->fi_extents_mapped++];
> +	memset(extent, 0, sizeof(*extent));
> +	extent->fe_logical = logical;
> +	extent->fe_physical = phys;
> +	extent->fe_length = len;
> +	extent->fe_flags = flags;
>  
> -	fieinfo->fi_extents_mapped++;
>  	if (fieinfo->fi_extents_mapped == fieinfo->fi_extents_max)
>  		return 1;
>  	return (flags & FIEMAP_EXTENT_LAST) ? 1 : 0;
> @@ -197,6 +198,36 @@ int fiemap_prep(struct inode *inode, struct fiemap_extent_info *fieinfo,
>  }
>  EXPORT_SYMBOL(fiemap_prep);
>  
> +/* Check whether ->fiemap() filled the buffer and where to continue. */
> +static bool fiemap_next_range(const struct inode *inode,
> +			      const struct fiemap_extent_info *fieinfo,
> +			      u64 *start, u64 *len)
> +{
> +	const struct fiemap_extent *last;
> +	u64 next;
> +
> +	if (fieinfo->fi_extents_mapped < fieinfo->fi_extents_max)
> +		return false;
> +
> +	last = &fieinfo->fi_extents_start[fieinfo->fi_extents_mapped - 1];
> +	if (last->fe_flags & FIEMAP_EXTENT_LAST)
> +		return false;
> +
> +	if (check_add_overflow(last->fe_logical, last->fe_length, &next))
> +		return false;
> +
> +	if (next <= *start || next - *start >= *len)
> +		return false;
> +
> +	/* fiemap_prep() would fail a request that starts here. */
> +	if (next >= inode->i_sb->s_maxbytes)
> +		return false;
> +
> +	*len -= next - *start;
> +	*start = next;
> +	return true;
> +}
> +
>  /**
>   * fiemap_ioctl - handle a fiemap request from userspace
>   * @inode:	Inode to operate on
> @@ -206,6 +237,12 @@ EXPORT_SYMBOL(fiemap_prep);
>   * Read the request from @ufiemap, have @fiemap_fn map the extents and
>   * write the result back to @ufiemap. @fiemap_fn is called like ->fiemap().
>   *
> + * The extents are collected in a kernel buffer and copied to userspace
> + * after @fiemap_fn returned so a page fault in the caller's extent array
> + * can't happen with the filesystem's locks held. If the caller's extent
> + * array is larger than the kernel buffer @fiemap_fn is called again for
> + * the range after the last extent it mapped.
> + *
>   * Return: 0 on success, or a negative error on failure.
>   */
>  int fiemap_ioctl(struct inode *inode, struct fiemap __user *ufiemap,
> @@ -213,8 +250,11 @@ int fiemap_ioctl(struct inode *inode, struct fiemap __user *ufiemap,
>  				  struct fiemap_extent_info *fieinfo,
>  				  u64 start, u64 len))
>  {
> -	struct fiemap fiemap;
> +	struct fiemap_extent *extents __free(kfree) = NULL;
>  	struct fiemap_extent_info fieinfo = { 0, };
> +	struct fiemap fiemap;
> +	unsigned int flags, left;
> +	u64 start, len;
>  	int error;
>  
>  	if (copy_from_user(&fiemap, ufiemap, sizeof(fiemap)))
> @@ -223,14 +263,57 @@ int fiemap_ioctl(struct inode *inode, struct fiemap __user *ufiemap,
>  	if (fiemap.fm_extent_count > FIEMAP_MAX_EXTENTS)
>  		return -EINVAL;
>  
> -	fieinfo.fi_flags = fiemap.fm_flags;
> -	fieinfo.fi_extents_max = fiemap.fm_extent_count;
> -	fieinfo.fi_extents_start = ufiemap->fm_extents;
> +	if (fiemap.fm_extent_count) {
> +		extents = kmalloc_objs(struct fiemap_extent,
> +				       FIEMAP_BATCH_EXTENTS);
> +		if (!extents)
> +			return -ENOMEM;
> +	}
>  
> -	error = fiemap_fn(inode, &fieinfo, fiemap.fm_start, fiemap.fm_length);
> +	start = fiemap.fm_start;
> +	len = fiemap.fm_length;
> +	flags = fiemap.fm_flags;
> +	left = fiemap.fm_extent_count;
> +	fiemap.fm_mapped_extents = 0;
> +	fieinfo.fi_extents_start = extents;
> +
> +	for (;;) {
> +		fieinfo.fi_flags = flags;
> +		fieinfo.fi_extents_mapped = 0;
> +		fieinfo.fi_extents_max = min_t(unsigned int, left,
> +					       FIEMAP_BATCH_EXTENTS);
> +
> +		error = fiemap_fn(inode, &fieinfo, start, len);
> +
> +		/* Only report the flags of the first call. */
> +		if (!fiemap.fm_mapped_extents)
> +			fiemap.fm_flags = fieinfo.fi_flags;
> +
> +		/* Only count the extents. */
> +		if (!extents) {
> +			fiemap.fm_mapped_extents = fieinfo.fi_extents_mapped;
> +			break;
> +		}
> +
> +		if (copy_to_user(&ufiemap->fm_extents[fiemap.fm_mapped_extents],
> +				 extents, array_size(fieinfo.fi_extents_mapped,
> +						     sizeof(*extents)))) {
> +			error = -EFAULT;
> +			break;
> +		}
> +		fiemap.fm_mapped_extents += fieinfo.fi_extents_mapped;
> +		left -= fieinfo.fi_extents_mapped;
> +
> +		if (error || !left)
> +			break;
> +
> +		if (!fiemap_next_range(inode, &fieinfo, &start, &len))
> +			break;
> +
> +		/* Don't sync or cache the extents again. */
> +		flags &= ~(FIEMAP_FLAG_SYNC | FIEMAP_FLAG_CACHE);
> +	}
>  
> -	fiemap.fm_flags = fieinfo.fi_flags;
> -	fiemap.fm_mapped_extents = fieinfo.fi_extents_mapped;
>  	if (copy_to_user(ufiemap, &fiemap, sizeof(fiemap)))
>  		error = -EFAULT;
>  
> diff --git a/include/linux/fiemap.h b/include/linux/fiemap.h
> index 7c19d09e953b..b9044bd47a39 100644
> --- a/include/linux/fiemap.h
> +++ b/include/linux/fiemap.h
> @@ -10,13 +10,13 @@
>   * @fi_flags:		Flags as passed from user
>   * @fi_extents_mapped:	Number of mapped extents
>   * @fi_extents_max:	Size of fiemap_extent array
> - * @fi_extents_start:	Start of fiemap_extent array
> + * @fi_extents_start:	Start of fiemap_extent array, a kernel buffer
>   */
>  struct fiemap_extent_info {
>  	unsigned int fi_flags;
>  	unsigned int fi_extents_mapped;
>  	unsigned int fi_extents_max;
> -	struct fiemap_extent __user *fi_extents_start;
> +	struct fiemap_extent *fi_extents_start;
>  };
>  
>  int fiemap_prep(struct inode *inode, struct fiemap_extent_info *fieinfo,
> 
> -- 
> 2.53.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
