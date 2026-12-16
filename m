Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435535;
	b=NfGs9UWCXIHydG6E2EyocUFOE7z5XjESOr6NIZ/9aWR3ScIc5QjxEFl2BsbYF3Lmh0PP
	 TqZOicwU2drZ5H20SzDndoOu5oGrbVukNivvTiFQCD8Hq92EiUSpFrHhvKNK6pNbAa6fs
	 /1EZ7WyG4+CyBewcVlNKCgzpE055t667m+CRDx4dEOXAoQKbbkaXeUgu3J5IvPra3d6qH
	 hvRC6WwHQwD62/HK2DwKMrOuVNn68s9cOr3CKsUO9H+qP8fVnojDKWrNdZfxfD02eShTq
	 LjGJYavSPaYvwownT2A4VLe/L5SMT3LgqypDtE8wrh/HZ17awydZoWMW+UAIYP7hFRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435535;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Scanned-By;
	bh=4epeED+FTya3qcs3NtVghLyst+nlghe9WNh9vHSiOQs=;
	b=o5yQpAocPhehTTPTYdF3sMjvHJkMrM/PqXHMsId3RxsTh01cc6g7nWgeTeRT1Heub7lB
	 bCrgPgF42PgxhPdcFk6Y65S2AyT6HHo+iR1250iIT3eFFuFH28zZs/6e3n1HWkF3/RjkK
	 DnQvxEDgyzIr4TJ/WWJaZyg+Z7bCIg7eZstQMlAlQS1HlQF/ORQkqKgk4n0/PQXmw6Me7
	 xkH/6+PjdgZIV7kXOth4vQKhr8OHrRoYSG3jwcwi6qPfRQxGLwyjc7ci8RR8KcdrkUiJN
	 9GtB+a7Un+CB/8BjmecHHc0F8vdWjpqF2rLOzQtkJC7CVrT2MODiAzrUh9ArXXyBaTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HpmcB8yC;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55B69606A326
	for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 15:38:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55B69606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HpmcB8yC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797435534;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=4epeED+FTya3qcs3NtVghLyst+nlghe9WNh9vHSiOQs=;
	b=HpmcB8yCUWBws5Kr9zHrvAm3A6feoe0ZXBOLyR9NQFG+NJ/T1Deex9akRVqv8S26WVJnhS
	H3kxzIiahPXyu9bCoE7KPtOhGsoA6t4Qie7jlUshAhO9Aei7pxxSriYzsjLF5sF8Dn0PqC
	XdOvRMEGco8S9rrzZrm8Prr65eeoGaY=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-609-LxzFvPrjNx-JWjOAkvrEng-1; Wed,
 16 Dec 2026 15:38:48 +0000
X-MC-Unique: LxzFvPrjNx-JWjOAkvrEng-1
X-Mimecast-MFC-AGG-ID: LxzFvPrjNx-JWjOAkvrEng_1797435526
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 5460E180035F;
	Wed, 16 Dec 2026 15:38:45 +0000 (UTC)
Received: from bfoster (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 2F8C41956086;
	Wed, 16 Dec 2026 15:38:40 +0000 (UTC)
Date: Wed, 16 Dec 2026 10:38:38 -0500
From: Brian Foster <bfoster@redhat.com>
To: Zhang Yi <yi.zhang@huaweicloud.com>
Cc: linux-ext4@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org,
	agruenba@redhat.com, tytso@mit.edu, adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com, jack@suse.cz, ojaswin@linux.ibm.com,
	ritesh.list@gmail.com, hch@infradead.org, brauner@kernel.org,
	yi.zhang@huawei.com, yizhang089@gmail.com, chengzhihao1@huawei.com,
	yangerkun@huawei.com, yukuai@fnnas.com
Subject: Re: [PATCH 1/3] iomap: materialize ifs when partially invalidating a
 dirty folio
Message-ID: <ayKwfpyMcsDNTVHx@bfoster>
References: <20261216103911.3301249-1-yi.zhang@huaweicloud.com>
 <20261216103911.3301249-2-yi.zhang@huaweicloud.com>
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
In-Reply-To: <20261216103911.3301249-2-yi.zhang@huaweicloud.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

On Wed, Dec 16, 2026 at 06:39:09PM +0800, Zhang Yi wrote:
> From: Zhang Yi <yi.zhang@huawei.com>
> 
> A folio dirtied by a buffered write that covered the whole folio may
> have no iomap_folio_state (ifs) attached. Partially invalidating such a
> folio, for example when punching a hole, cannot clear the dirty bits of
> the invalidated blocks because iomap_clear_range_dirty() has no
> per-block state to update.
> 
> When the folio is written back afterwards, iomap_writeback_folio()
> allocates an ifs and marks the whole folio dirty, so it submits
> writeback for the blocks that the punch hole is about to free. If the
> I/O completes after those blocks have been freed and reallocated, it
> silently corrupts the data of another file. Most filesystems drain
> writeback before punching a hole to avoid this race. ext4 originally
> did not do so, but adopted the same approach as a temporary measure in
> commit 3c612a5720942 ("ext4: drain writeback before removing extents on
> the iomap path") when converting its I/O path to iomap.
> 
> Materialize the ifs in iomap_invalidate_folio() before clearing the
> range, preparing for ext4 to drop the writeback drain in
> ext4_punch_hole().
> 
> Co-developed-by: Andreas Gruenbacher <agruenba@redhat.com>
> Signed-off-by: Andreas Gruenbacher <agruenba@redhat.com>
> Signed-off-by: Zhang Yi <yi.zhang@huawei.com>
> ---

Personally I'm not sure we should try as hard as Sashiko suggests to
avoid the ifs alloc, so FWIW:

Reviewed-by: Brian Foster <bfoster@redhat.com>

>  fs/iomap/buffered-io.c | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
> index 5d789655b8600..883b2afda1247 100644
> --- a/fs/iomap/buffered-io.c
> +++ b/fs/iomap/buffered-io.c
> @@ -830,8 +830,9 @@ EXPORT_SYMBOL_GPL(iomap_release_folio);
>  
>  void iomap_invalidate_folio(struct folio *folio, size_t offset, size_t len)
>  {
> -	trace_iomap_invalidate_folio(folio->mapping->host,
> -					folio_pos(folio) + offset, len);
> +	struct inode *inode = folio->mapping->host;
> +
> +	trace_iomap_invalidate_folio(inode, folio_pos(folio) + offset, len);
>  
>  	/*
>  	 * If we're invalidating the entire folio, clear the dirty state
> @@ -842,6 +843,8 @@ void iomap_invalidate_folio(struct folio *folio, size_t offset, size_t len)
>  		folio_cancel_dirty(folio);
>  		ifs_free(folio);
>  	} else {
> +		if (folio_test_dirty(folio))
> +			ifs_alloc(inode, folio, 0);
>  		iomap_clear_range_dirty(folio, offset, len);
>  	}
>  }
> -- 
> 2.52.0
> 
> 

