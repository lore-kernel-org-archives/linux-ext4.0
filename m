Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739939;
	b=24QVlFuQ76DSilqqRo/Vq95hv1yFfPo75pu0dsPavbXsxaFjxtVdHrKL1ElOAIYDI9Yg
	 XGWoQfdKq22AqELPRdsW+HP/aBJKmb56Obb2TLSw4nYa97PbddvDY3LC5nXKTsRidtYpL
	 A2YvhQdlHD51a4rs3xBbwk8tDtd/Xo1Y49omQbbO7LYQ4eoYIMxfRiEJ/5alqKyd9bJen
	 +7YPICey7z+Z9s0CRymKTFic9MMzBqVV9kPRXEkhq61aYCDXJZIf4fQM5Z8zIeHTLuIrz
	 hh7iSu6K3iYPZlWv6Ln2sg8j95P+ztuuVK1KY+1e7mrhheoOUybzRtAXRs7NJwYj8Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739939;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=cQ7z0cSTp6JCRSvT76JjTGrZuEWZb1FQzv0IiqpHB+k=;
	b=w7Fpvbxi5MvuemnSq7Vt9RIPypSQ1GSnCZTczFWp1lVuQjILnbG/Ctf5SJPgXFvGJkAD
	 pkt2avJni+vBZMRYbzaSx3A3dVtZ/PjQtlBSSsTgDeKH9ygX+dSMI6quq1Bhxzx7Sk4A1
	 lm8vkF14ojLUgwuoSqKdfuO7NXe204H8mXs+DKKPN167ZOEQgeitVm7ypLYYlxsQKrYyn
	 LJ7D2RFF5BoadM+jlMZUHNKiXIgGMmXgy9dM0RTQdHYJ7QsXx6/J1U9HREsNf00UGhLrA
	 n1Eg6CJzAoBeOeRs63XTyt651Bys8tK/mQWXivyPFw5PuIBNRTBv/eoFIz5LIZsKCWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=kFINxsDx;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=sSe8xVVM;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ScZePqVH;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=wq7CVsqo;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A72A7606A32D
	for <linux-ext4@vger.kernel.org>; Tue,  8 Dec 2026 14:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A72A7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=kFINxsDx;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=sSe8xVVM;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ScZePqVH;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=wq7CVsqo
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id DADB721C94;
	Tue,  8 Dec 2026 14:25:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796739937; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cQ7z0cSTp6JCRSvT76JjTGrZuEWZb1FQzv0IiqpHB+k=;
	b=kFINxsDxRnMJB43N2i+Uuex1ZeEG8k3LLFy1GNvSfyK+XqgNQVe4koSrHLzeQ8AyM4Y6FK
	K4pMtPwH12o/WbNf3eg6Iwac252lB90DGumqI69E9W5szw6jRGAL+3b+cTsVk6zajC7Jhk
	agJ6K833VkNG9aJaRN8Q2kqiIjlhdts=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796739937;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cQ7z0cSTp6JCRSvT76JjTGrZuEWZb1FQzv0IiqpHB+k=;
	b=sSe8xVVMmqrGYZ2Nz5NAJTREHIfytJonPli0RaRoEuUGbF6OV0mJNbhAh65qIqwsi5T4ZC
	h8B/VW3685ApwPCw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796739936; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cQ7z0cSTp6JCRSvT76JjTGrZuEWZb1FQzv0IiqpHB+k=;
	b=ScZePqVHi6taqRcPqNI/LVUVNJ7305fd+2zYah+tXe24BW2MoU39EXbYC2/NdMucBpGosp
	OUrPUmA3V2qlatgR4qor4LjKxvNHo+bFESF8kVYmclSen1zAEDmSB9CB8CzWkw7GF9ara+
	qBogUkAOKNEhokFFwr+cCWPmuvFboRM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796739936;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cQ7z0cSTp6JCRSvT76JjTGrZuEWZb1FQzv0IiqpHB+k=;
	b=wq7CVsqoh+OLgYVrU6XuQ8RFAbHE8M4McDO5YgtEf36r4S0m7BYG9cMzsBRYnVuDUVNrJV
	1W0BZATZeBCFnVDg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id B0250134C6;
	Tue,  8 Dec 2026 14:25:36 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id C6P5ImATGGtlIAAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 08 Dec 2026 14:25:36 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 3DB1BC9E17; Tue, 08 Dec 2026 15:25:36 +0100 (CET)
Date: Tue, 8 Dec 2026 15:25:36 +0100
From: Jan Kara <jack@suse.cz>
To: Shawn Shao <shawnq1@163.com>
Cc: tytso@mit.edu, Andreas Dilger <adilger.kernel@dilger.ca>, 
	Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
	Ritesh Harjani <ritesh.list@gmail.com>, Zhang Yi <yi.zhang@huawei.com>, linux-ext4@vger.kernel.org, 
	Amir Goldstein <amir73il@gmail.com>
Subject: Re: [PATCH] ext4: check fsnotify permissions before MOVE_EXT
Message-ID: <n5vxpaetifskamdsacgvg6kxjeo4fmpshquil4cebbdwc6ueru@5nlt7hweuo34>
References: <20261204140055.832696-1-shawnq1@163.com>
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
In-Reply-To: <20261204140055.832696-1-shawnq1@163.com>
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-11.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	TAGGED_RCPT(0.00)[];
	ARC_NA(0.00)[];
	FREEMAIL_TO(0.00)[163.com];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	MISSING_XM_UA(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[10];
	FREEMAIL_ENVRCPT(0.00)[163.com,gmail.com];
	TO_DN_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[mit.edu,dilger.ca,linux.alibaba.com,suse.cz,linux.ibm.com,gmail.com,huawei.com,vger.kernel.org];
	RCVD_COUNT_THREE(0.00)[3];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email]
X-Spam-Score: -11.30

On Fri 04-12-26 14:00:54, Shawn Shao wrote:
> The EXT4_IOC_MOVE_EXT ioctl manipulates file extents directly without
> running the permission hooks used by regular reads and writes. Check
> read permission on the source and write permission on the donor before
> moving extents.
> 
> Built and tested on x86-64 QEMU against the base revision.
> 
> Fixes: f156524e5d72 ("fsnotify: introduce pre-content permission events")
> Signed-off-by: Shawn Shao <shawnq1@163.com>

I guess this is motivated by some AI analysis, not a real usecase? You are
walking into a shady territory of filesystem specific ioctls manipulating
files where what constitutes a change worthy fsnotify event is a bit
unclear :). In this particular case the *content* of the file shouldn't
change after the ioctl, only the underlying storage blocks are changing. As
such I'd consider this a filesystem internal bussiness and *not* worth a
notification event. Added Amir to CC just in case he has a different
opinion.

								Honza

> ---
> Additional test information:
> HEAD commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
> git tree: 194227446ae61b4971eea1b7bed06856fe3cc477
> source version: Linux 7.4.0-rc4
> compiler: gcc 11.4.0, GNU ld 2.38
> A reproducer and positive/control logs are available privately to maintainers.
> 
>  fs/ext4/ioctl.c | 9 +++++++++
>  1 file changed, 9 insertions(+)
> 
> diff --git a/fs/ext4/ioctl.c b/fs/ext4/ioctl.c
> index 83630cd40712c..be272853d1fa7 100644
> --- a/fs/ext4/ioctl.c
> +++ b/fs/ext4/ioctl.c
> @@ -9,6 +9,7 @@
>   */
>  
>  #include <linux/fs.h>
> +#include <linux/fsnotify.h>
>  #include <linux/capability.h>
>  #include <linux/time.h>
>  #include <linux/compat.h>
> @@ -1687,6 +1688,14 @@ static long __ext4_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
>  		if (file_inode(filp)->i_sb != file_inode(fd_file(donor))->i_sb)
>  			return -EXDEV;
>  
> +		/* Extent movement reads the source and overwrites the donor. */
> +		err = fsnotify_file_perm(filp, MAY_READ);
> +		if (err)
> +			return err;
> +		err = fsnotify_file_perm(fd_file(donor), MAY_WRITE);
> +		if (err)
> +			return err;
> +
>  		err = mnt_want_write_file(filp);
>  		if (err)
>  			return err;
> -- 
> 2.34.1
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
