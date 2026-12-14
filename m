Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797275258;
	b=U2pShJZRPjmT+0eC9sVU9tnvJn+b0EKTB2UuiHMrrqQdx3n6pv7AVCoqyyVNTgnNCYS6
	 dvJm2d9VZQUVJrsrZZkAFE4NIv2VOheb5SO9+Ch6mIPyv6iOnkjmfHwpDoagomXqmMsL9
	 2Rcx/DoGEZ9+NuDmEircPln460CyOsaSfQnUpzQolN+biyMvomR8FWdtKPi1Oe4sBbqb2
	 xlXStMcRgOPfU7nNTMehIOZBDk3WBEf8KGL3LLvWNviCl7iLFy/vtD1xpT7aURUmJsT/d
	 qOQv4iq+KV5y2zajmPiXsKPvDAv2wtVrGHfHrxcYzmrWWSQseeKmE4Id/lYHVZXt85A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275258;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=sVIVsf5b+QqP9iZVl1gawTR4dKO4D1FljHC9EdVcIbg=;
	b=Rwl67/4aMeoG9bTOVzQras4MKXEs6SfWVP/UBX00jC2XAF6ONAjsdXUmgErl+OeGx4/J
	 0BIO7OJaJWhtfDRJaQM+g1xpx+I72Xr2uV3ufTJkjfQHv6qJdRQUIcSey6vcKx4ElNPyf
	 yM9eu7N4Gowo1Vh+Q1kpV7GtURpF/s25sj1/fqkRY7wywbcJhGBoZX5AhKOAW60iCeU32
	 3xV9hADHgBLxIfPNji4Su7ZqwVyyUG90Ol56VLlgYdqNSDuQBEmTcLhyrkV9a2fLaYgMO
	 1uXZDZVszk393wRKATe5UAT0VPJGqCNVLy9NEBtnDNp7qawC285WLkAR2/3TsgvXTKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RTeLVNJ8;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=R8pKYfjJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B987606A321
	for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 19:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B987606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RTeLVNJ8;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=R8pKYfjJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797275256;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=sVIVsf5b+QqP9iZVl1gawTR4dKO4D1FljHC9EdVcIbg=;
	b=RTeLVNJ8a4woN4kIpKh7BrkAz85j18r5t86hO8Y/Dd/Pfq4iCWoWDCbEBW2Wd1EELpP1BX
	V+/196GAROdX2M1tG/JWbA69Nq89wQTzWqUgXXRWGt9TqDRzrcXQgTBV61YXiKHmdFTM07
	dRixed4nSLP3hEVKQ/jtUFqTU3qSWD8=
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com
 [74.125.224.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-257-tU0JQeDiO5WxlzzGZ8bYxg-1; Mon, 14 Dec 2026 19:07:34 +0000
X-MC-Unique: tU0JQeDiO5WxlzzGZ8bYxg-1
X-Mimecast-MFC-AGG-ID: tU0JQeDiO5WxlzzGZ8bYxg_1797275254
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-67a781c1069so4875d50.1
        for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 11:07:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797275254; cv=none;
        d=google.com; s=arc-20260327;
        b=VyoHWri2nDX7wG7NALTLKwLAWpnJj5xlyWumH7mZ0Z+45KXhQ/HCfLil0YqijGr6FG
         kJXZSILJ9cfz6Jte/C6QJ715RLM2l5lkHoQyQ/6gMXu/EFpK+5UMc2jpbaAAT/zp8IQ8
         haSoUL1QusflPYzL8TQJMScuNWBkauynhN+apot9k/xlAKh4g1iFEZayD1rQBaOqx27T
         sDFW+CwtfzNJsuwjCBe+PWJqypUnUtbBDTRtoo8zkDmW7+fXU0xHsRwAAWEXixEw4YiZ
         +SXnNKIz9UxxLP8qZKo5RvA54CKwlEtOGgNQz9oRn++0SbEloEtUMfqFGDXnUXBNhF5Q
         Im7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=sVIVsf5b+QqP9iZVl1gawTR4dKO4D1FljHC9EdVcIbg=;
        fh=tFyFpAdAr78S8xkI8Fqns8ccgDtFGKPgKJ2k16fzAFU=;
        b=csb6Dw+CPESMJHWbPDSHmDYTbdRzdwTfMSxd2RG73VmjVI/Q3IHXhx3nE7e2tJU4y/
         7VuF4SVTze3LCU01JxkxqmiomBbN7K+5BCEfsKOZhoWzlj5cyvSTeRx2IaYvq8R4V389
         YAbkOfmRe9nMpc5NRhyJWqTAAnMY3ZT6InHnCWz6Ve1QOryHBmqDNqaf8wpZoSdqIKGQ
         ZPGpl4QU+pTR8IY9SJ76HEOEd7JgUAic9jowdZ7LFK0PgKYJoLS3p9BM4/4o0p7oshHF
         dhDj/wKqirZDdZ8OiKn5G+Qsy0MBAflhSTp9tQUU2yZc7+nzBVOsg0KEm8LEtESyxdc5
         6HYA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797275254; x=1797880054; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sVIVsf5b+QqP9iZVl1gawTR4dKO4D1FljHC9EdVcIbg=;
        b=R8pKYfjJDiwP1m5s4yYIH/21Yqow3ZHkJ0Ku7jffj0T87d+8AU0igum3LMdYT9qKw7
         uiVOQD2WgFECS7o/ucKilYZdv3sfGu9ZXxqpbTLQUsThQ0KAgI8eihXxuiTy7YFXZi/l
         EY2tcOkjzX3t/QrbnqFIudSD5NgF+QXAzN0WG6b3fP3ql6Fxsanb/bJir50YSiGh3/mS
         W8yBli8MHd6H1XWD4QlP31lIcPabX1h6+jjVW/cV06UmPPvY3hUtbymcdHLzaeLfMccT
         E2laPcuR6TT2WihDM8jD8VfFuDkt2vIaiL4vP8VESukspiZWUPSy3bpVBlWF60D03b5f
         RYMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275254; x=1797880054;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sVIVsf5b+QqP9iZVl1gawTR4dKO4D1FljHC9EdVcIbg=;
        b=FqUGakHAuCixqINl40Kl/nOaAnk+M/3GdQaylIslZIJeH/gUjpMIPsjLOW163d5hSV
         7m/VUfAyW/VKbsyj5LfPE7XLsN84t8a9vv1FL6Gaa4c87E7PoU0IpJ2tH7r1daCDYts+
         wKpuRtJkWsQ1S9THEBojBQBvXUMCy5muNqiPqku6hZgn9tDklryoZ8NEc9owJ2D4cTR3
         4motAOOtfcPvcKdxktBCdtjCv/hERl5E7JrK9Bux5L/HFBVmaxL2pv9vCeio8bvx8Z8Z
         IfoX4+V1RbRr+IF4OM6kXDs9RrE4bOO9MDC1VM8SkwN+DUrV+5LDsEF0fo42+WF8hsLA
         9Jkg==
X-Forwarded-Encrypted: i=1; AL+hErHipOu2LZ3xUoElPqXWRN2MTztBGLRXpdEubZ+UakqTGHgDOvZFGBhOkXRa8LN8MaG6IZt8AsXuDWyz@vger.kernel.org
X-Gm-Message-State: AB4q+uH/mj5YMwDJ3LRB9FQYY8Dy+GWwGa0RLDb0sCBkTKbqxK3bQJXJ
	WY1XqDshNMwldO5U1WCDiow/JCcIxPew2ymSMQf3TJw1un/i9fQY8xh0bTUqfqrPU4rh3l6dfbS
	z2LLBmvf4deD7AkZhkr1SJEeZq+QjUyzm/sFM3BFUXKwykGdcEN9197OvhIuZhHGfzzw71oOy7F
	db7LoCLndh/7VoLIBARr/t5ffiQ3E90H3KHDvskRh968ilDg==
X-Gm-Gg: AZFdTZfeBCLARwHUMAKuEzyvDw1/ACO8ltNAjVH1aQWNkrQKa7kG8XxPquYZ7fCaHHG
	0l17q2nfr5cUL6CGkhCxYqXUAwIDAZnjljkFRMmVBcguIKopL2vJYXnYs5ooMahS8ZhbGZtBeLj
	+7RVeGTU59/4OUrD4h4oz6n8qGMr+MMEgzOjzqcc/S9TaNQD4fkMfab4SESUdZvhH4SA2X5Y9kB
	xIeLyrdA/4p8uLVenMYDDhK8gLNSBr6tWZZ2ZJSB2zu/Q==
X-Received: by 2002:a05:690e:1907:b0:67d:e499:b287 with SMTP id 956f58d0204a3-68067dc8439mr3393921d50.22.1797275253759;
        Mon, 14 Dec 2026 11:07:33 -0800 (PST)
X-Received: by 2002:a05:690e:1907:b0:67d:e499:b287 with SMTP id
 956f58d0204a3-68067dc8439mr3393910d50.22.1797275253066; Mon, 14 Dec 2026
 11:07:33 -0800 (PST)
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-work-fiemap-kbuf-v1-0-f7b64765130b@kernel.org>
In-Reply-To: <20261214-work-fiemap-kbuf-v1-0-f7b64765130b@kernel.org>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Mon, 14 Dec 2026 20:07:21 +0100
X-Gm-Features: Aa3M54q5pm0-xqBWdvQTfNuQvtbcEH2PmDlPArE2c80WlRFrgq6p8sbD-1Yzu3g
Message-ID: <CAHc6FU75hJ6UpOO5KUmLJpXsNSwiVug5=o9iChpxSsbH=W+6ew@mail.gmail.com>
Subject: Re: [PATCH 0/9] fs: don't copy fiemap extents to userspace under
 filesystem locks
To: Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, Christoph Hellwig <hch@lst.de>, linux-fsdevel@vger.kernel.org, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, linux-btrfs@vger.kernel.org, 
	linux-ext4@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev, 
	ocfs2-devel@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 17:44, Christian Brauner <brauner@kernel.org> wrote:
> FS_IOC_FIEMAP copies every extent to userspace from inside ->fiemap().
> So the copy and with it any page fault on the caller's extent array
> happens under whatever the filesystem holds at that point. For ext4
> that's inode_lock_shared(), for xfs it's the iolock, nilfs2 even holds
> inode_lock(). And ext4, f2fs, nilfs2 and gfs2 support fiemap on
> directories so there it's the i_rwsem of the directory.
>
> We should avoid taking page faults under filesystem locks. A page fault
> can take a very long time. It can wait for reclaim, for a memcg that's
> at its limit, for a FUSE server or for userfaultfd. And everyone who
> needs the lock waits.
>
> And the page fault can end up in the same filesystem again. The extent
> array can be a mapping of the file that is being mapped. We've been
> fixing bugs caused by this in individual filesystems for a while now:
>
> * commit b0ad381fa769 ("btrfs: fix deadlock with fiemap and extent locking")
> * commit 04100f775c2e ("ocfs2: fix recursive semaphore deadlock in fiemap call")
> * commit e411d74cc5ba ("gfs2: fiemap page fault fix")
>
> That's three different workarounds for the same bug in three
> filesystems and none of them helps anyone else. The gfs2 one doesn't
> even help gfs2 with the directory case because it faults the array in
> with i_rwsem held. Everyone else is still exposed and the next
> filesystem that takes a new lock in ->fiemap() will run into the same
> problem.
>
> So let's fix this in the VFS for all filesystems.

Thanks, this is a much appreciated improvement.


> fiemap_fill_next_extent() stores the extents in a kernel buffer and we
> copy them to userspace after ->fiemap() returned when the filesystem
> doesn't hold any locks anymore. The buffer is a single page, same as the
> buffer btrfs uses. I'm not allocating anything based on fm_extent_count.
> Userspace can ask for 76 million extents.
>
> If the caller's array has room for more extents than fit into the page
> and the filesystem stopped because the page was full we call ->fiemap()
> again for the range behind the last extent. That is what userspace has
> to do anyway when its array is too small. filefrag, xfs_io and e4defrag
> all do it and btrfs and cifs already do it internally. A request that
> only counts extents doesn't need a buffer and nothing changes for it.
>
> Unfortunately two filesystems get continuing behind the last extent
> wrong today:
>
> * btrfs reports the same extents again if the range starts in the
>   middle of a prealloc extent or a hole that has delalloc ranges in it.
>   That's already a bug without this series. filefrag gets duplicates
>   and never gets past that extent. And btrfs does the same to itself
>   when it restarts after it flushed its own buffer. With 100 delalloc
>   ranges in a prealloc extent a single fiemap call returns 100000
>   extents of which 99872 are duplicates and a request that only counts
>   extents spins in the kernel until writeback got rid of the delalloc
>   ranges.
>
> * EXT4_IOC_GET_ES_CACHE reports nothing if it starts in a gap of the
>   extent status cache.
>
> What changes for userspace:
>
> * A caller with a large array could rely on most filesystems mapping
>   all extents without dropping i_rwsem. Now it's dropped after each
>   page of extents, i.e., after 73 extents with 4k pages. So the file can
>   change in between just like it can between two calls. I don't think
>   that's a problem. It was never a snapshot as neither writeback nor
>   mmap writes care about i_rwsem and all the tools I looked at have to
>   continue across calls anyway.
>
> * If the extent array is bad we only notice after a page of extents has
>   been mapped. It's still -EFAULT.
>
> * btrfs reports a prealloc extent from the start of the range if the
>   range starts in the middle of it. That's what ext4 and xfs do for all
>   extents.
>
> I've compared the fiemap output of v7.4-rc1 and this series for files
> and directories on ext4, ext2, xfs, btrfs, f2fs, nilfs2, gfs2, ocfs2,
> ntfs3 and overlayfs from the same images. It's identical apart from the
> things above. The fstests fiemap group gives the same results on ext4,
> xfs, btrfs and f2fs. And there's a selftest.
>
> Mapping a file with 100000 extents is about 6% faster on ext4 and about
> 12% faster on xfs because we do one copy_to_user() per page of extents
> instead of one per extent. btrfs is unchanged.
>
> The workarounds in btrfs, ocfs2 and gfs2 are removed in this series.
>
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
> ---
> Christian Brauner (9):
>       btrfs: don't report ranges in front of the fiemap range
>       ext4: continue EXT4_IOC_GET_ES_CACHE behind a gap in the cache
>       fs: add vfs_fiemap()
>       ext4: use vfs_fiemap() for EXT4_IOC_GET_ES_CACHE
>       fs: copy fiemap extents to userspace after ->fiemap() returned
>       gfs2: don't handle page faults in gfs2_fiemap()
>       ocfs2: don't drop ip_alloc_sem in ocfs2_fiemap()
>       btrfs: remove the fiemap extent buffer
>       selftests/filesystems: add fiemap tests
>
>  Documentation/filesystems/fiemap.rst              |  17 +-
>  fs/btrfs/fiemap.c                                 | 165 ++----------
>  fs/ext4/extents.c                                 |  16 +-
>  fs/ext4/ioctl.c                                   |  29 +--
>  fs/gfs2/inode.c                                   |  16 --
>  fs/ioctl.c                                        | 163 +++++++++---
>  fs/ocfs2/extent_map.c                             |   6 -
>  include/linux/fiemap.h                            |   8 +-
>  tools/testing/selftests/filesystems/.gitignore    |   1 +
>  tools/testing/selftests/filesystems/Makefile      |   2 +-
>  tools/testing/selftests/filesystems/fiemap_test.c | 297 ++++++++++++++++++++++
>  11 files changed, 489 insertions(+), 231 deletions(-)
> ---
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> change-id: 20261214-work-fiemap-kbuf-9bc1be299b5f

Andreas
