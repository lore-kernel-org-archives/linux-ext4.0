Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905567;
	b=X2Hz5OGmk5WBORu444Zem1HkqF458CesvlELc46HPYfE+pxqBq87C9R0KgCglGazHdA+
	 RnSKdRDbyOhToFpyA5T3/1/IMCcv2MpvG6/aYNBfeNqnldtSUnGM8IVB/vZ8C/7hnMJu5
	 pHT3ibdBFLIR9bn7vGRxdqBTRXr9c9bakI4nmrdDZgn6tkwD7ALwb2uafESYy2o5boXHO
	 EJwiU3AZIsNU9265M+kdAAku0F+I3AAqxa722gt7C5fd2/XYk0nRvJcPDvNP4B87nLG9C
	 i5co2JgfJNibkdkP6mLidIkEIZV6HURiNlwfir3qaT9y5VarPLEXPxdYaG8w81CCtlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905567;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CDVx02CqrHluCfICnxTKLEpNvk7XAeRRqXlkAiuduWI=;
	b=Ej5MQ74hJIGmJpsitE3mxnERX2C5REm1rMg5oqQyo5wNUFURIicYq3pjkPSWzEjJP165
	 nJHLdXzHx+sxFA9zsf4cT+cyTl0lq/Qv010qk/hQuPNGP1mjmld4W/wkY90tfF5xrHaFe
	 n9EzLDTmhU3BNFFs/z/BQoADgQ0YEKUfOx3noLI2AFMEF1PciqEt2TAFrr0y4NWQ5xBX1
	 mSOldp3RttOFDv8j6zvzUBzzlTNDbYROZDYCBLc6jU5RQY6eBpwWVDNWqGf4X0+aod9NP
	 Gs65RGm5T38lELd6eD5lwrPBKcvEcVDrRyRWmUopu7FkBxVxQeaRvuzUeYgFqSPylmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q92fZUxD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A4E2606A6B5
	for <linux-ext4@vger.kernel.org>; Thu, 10 Dec 2026 12:26:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q92fZUxD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFFC41F00A1D;
	Thu, 10 Dec 2026 12:26:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905567;
	bh=CDVx02CqrHluCfICnxTKLEpNvk7XAeRRqXlkAiuduWI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q92fZUxD0Y2vggWhuOgC8crK1bQhB1S78ZLeV+B440leyaRFtl3AztFQ+3WcVbnsq
	 Cj4MZVetK5eqi3WcL8NpfD60BlAxkFO9msqTeMBwLdbkRL73BmMrQsoP5X7zSY2Ml/
	 UzSgig050bIUzcka+EQeAvS63EKWa/9JvPb1kXM7wu0hUe+TG9LhN6O42YtPpHK8Bq
	 Cuy/ULupaDYlQaMb5wOtc9TVJ77iS/X/CXbteSMVKxbDmW4+r/G6dHRHrQPeLUWUI6
	 2K3dqo9g0/JUBc8EkxeHoUQCShRqGdOvzedSTdWKjxfdI0epgykQW79kvAmE2xshYG
	 snzVinxgZq3bQ==
Message-ID: <sashiko-outbox-261031@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: reject page_mkwrite() in emergency state
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julian Sun" <sunjunchao@bytedance.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261210121559.1589248-1-sunjunchao@bytedance.com>
References: <20261210121559.1589248-1-sunjunchao@bytedance.com>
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
Date: Thu, 10 Dec 2026 12:26:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ext4: pre-freeze ext4_emergency_state() check TOCTOU in
  ext4_page_mkwrite()
--

commit 9f7738e2881c080f4fc22f9d3ce44e63d382f16e
Author: Julian Sun <sunjunchao@bytedance.com>

ext4: reject page_mkwrite() in emergency state

This commit adds an ext4_emergency_state() check at the start of
ext4_page_mkwrite() so write page faults on existing writable mappings
return VM_FAULT_SIGBUS when the filesystem is in an emergency state.

> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 07a62d8569d31..0069592f75c4d 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -7985,7 +7985,7 @@ vm_fault_t ext4_page_mkwrite(struct vm_fault *vmf)
>  	get_block_t *get_block =3D ext4_get_block;
>  	int retries =3D 0;
> =20
> -	if (unlikely(IS_IMMUTABLE(inode)))
> +	if (unlikely(IS_IMMUTABLE(inode) || ext4_emergency_state(inode->i_sb)))
>  		return VM_FAULT_SIGBUS;
> =20
>  	sb_start_pagefault(inode->i_sb);

[Severity: Medium]
Can a write fault blocked in sb_start_pagefault() bypass this
ext4_emergency_state() check?

ext4_force_shutdown() with EXT4_GOING_FLAGS_DEFAULT freezes
SB_FREEZE_PAGEFAULT across sync_filesystem() before setting
EXT4_FLAGS_SHUTDOWN and thawing:

CPU0                                CPU1
ext4_force_shutdown()
  bdev_freeze()
    freeze_super()
      frozen =3D SB_FREEZE_PAGEFAULT
      sync_filesystem()
                                    ext4_page_mkwrite()
                                      ext4_emergency_state() =3D=3D 0
                                      sb_start_pagefault()  <-- sleeps
  set_bit(EXT4_FLAGS_SHUTDOWN, ...)
  bdev_thaw()
    thaw_super_locked()
      sb_freeze_unlock()
                                      /* wakes up after shutdown */
                                      block_page_mkwrite()  <-- dirties fol=
io

Because the delalloc path via block_page_mkwrite() with
ext4_da_get_block_prep() neither rechecks ext4_emergency_state() nor
starts a journal handle, the awakened fault still reserves delayed blocks
and dirties the folio after the filesystem is shut down.

Checking ext4_emergency_state() after sb_start_pagefault() (and calling
sb_end_pagefault() before returning VM_FAULT_SIGBUS) would close this
window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210121559.1589=
248-1-sunjunchao@bytedance.com?part=3D1
