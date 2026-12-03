Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293306;
	b=pmZOaduqLuB/YWnpWQeESZco6pipheXu2wUgYYkrMO2uk5FRXqZYZEwZffQvAP5t+OWg
	 v9hsYFuMXwt6JvgyNPCcc4PFTL4zYBrdE2Wjo2/AerQKluv+70XpJoKcILCGrbe6kZxS+
	 VV1cBkvS+JPeX9/WJoCQ9bDTdOFjrM/l7qN8ktbIkOH+n7WzMvewx76P5VW0NM54k2Lv8
	 Lys/1zzfhXpjuB8qp7LnONB3eD1i03xB+Ks6GfDId39MgapfPpgjerNV5y+z4mMYHLDQm
	 lBuPpBI648enW1+FxmajJzoQZFmHJxyBBhv+XRrMF8w0NJh3GMp4Ngy1s28r7QTWkkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293306;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=Wm2RMNmO5sQ3AsY79k4N2vro7aIeWTOscEH7zaRxlgA=;
	b=aVDRcGWVPg/P8epYbd39UqeFovYetPSAJuUhlYQLby7j5QqhCD3/4Xs3Hnao7mc4E4kM
	 W312Vh7msCxfarDfi40MIBVthwLYQDkzm9M60ExI9vBrM1ckBnrz7Y2S6AAHllxUzS6LI
	 wa1wneOflW9v4gNSJuq8NeDBAfz4h3yEsZYoPnI9t0PZrRl7pKjNS5p43cfX2FXGLBWeo
	 zkE2zo9Am1l8+fQ8T1SCnOMLXOK8XO66kuwVPETomDGmjWzXNFbi+2AWCU6/GVq/8ro4T
	 3iZYGz0Ix5OqbpgKCn9GrAHnkOfB5azh017pK82JznXxjZ5RBV04SNLX1e+3sImR6mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=oHYjhIye;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="XDfkj3/+";
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=oHYjhIye;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="XDfkj3/+";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A8B2606A32C;
	Thu,  3 Dec 2026 10:21:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A8B2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=oHYjhIye;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=XDfkj3/+;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=oHYjhIye;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=XDfkj3/+
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 77D755BE57;
	Thu,  3 Dec 2026 10:21:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796293304; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Wm2RMNmO5sQ3AsY79k4N2vro7aIeWTOscEH7zaRxlgA=;
	b=oHYjhIyeb3gvOw+t1t05T4SESDo6KAyFE1ZR1P7I73ebchoT2w0uMy7AyTYs/oKANmMkdd
	i/f8iQCfZXR61s5L4Ul4bVh33crE76xH8h3yRV5mxjBr2ilKQG0fmZ/dkRTL6QcbiaO9LP
	88ZCe+E8yjUsmsuvd8ZRkwdF4I5HF3g=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796293304;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Wm2RMNmO5sQ3AsY79k4N2vro7aIeWTOscEH7zaRxlgA=;
	b=XDfkj3/+WSFvO5MRmid4xJEPuco1PKlCsg8jjl+DYw+c4QDISZwZImrz3sp0e9jgo8NjBN
	0q1JxCXPiiUrTPAg==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796293304; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Wm2RMNmO5sQ3AsY79k4N2vro7aIeWTOscEH7zaRxlgA=;
	b=oHYjhIyeb3gvOw+t1t05T4SESDo6KAyFE1ZR1P7I73ebchoT2w0uMy7AyTYs/oKANmMkdd
	i/f8iQCfZXR61s5L4Ul4bVh33crE76xH8h3yRV5mxjBr2ilKQG0fmZ/dkRTL6QcbiaO9LP
	88ZCe+E8yjUsmsuvd8ZRkwdF4I5HF3g=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796293304;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Wm2RMNmO5sQ3AsY79k4N2vro7aIeWTOscEH7zaRxlgA=;
	b=XDfkj3/+WSFvO5MRmid4xJEPuco1PKlCsg8jjl+DYw+c4QDISZwZImrz3sp0e9jgo8NjBN
	0q1JxCXPiiUrTPAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 4E98C134F6;
	Thu,  3 Dec 2026 10:21:44 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 8TUpC7hCEWu6GQAAD6G6ig
	(envelope-from <jack@suse.cz>); Thu, 03 Dec 2026 10:21:44 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 6D0D98D7F0; Thu, 03 Dec 2026 11:21:39 +0100 (CET)
Date: Thu, 3 Dec 2026 11:21:39 +0100
From: Jan Kara <jack@suse.cz>
To: Ding Feng <dingf3ng@gmail.com>
Cc: Theodore Ts'o <tytso@mit.edu>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Jan Kara <jack@suse.cz>, Baokun Li <libaokun@linux.alibaba.com>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Zhang Yi <yi.zhang@huawei.com>, linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ext4: apply RLIMIT_FSIZE to FALLOC_FL_INSERT_RANGE
Message-ID: <utowvqymbl3vrnmrgfrluxzd4gvw5q2sxgfl3os5q4lrnbthcw@fhmvsn376pa6>
References: <20261203052448.53714-1-dingf3ng@gmail.com>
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
In-Reply-To: <20261203052448.53714-1-dingf3ng@gmail.com>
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
	FREEMAIL_TO(0.00)[gmail.com];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	MISSING_XM_UA(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[10];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[mit.edu,dilger.ca,suse.cz,linux.alibaba.com,linux.ibm.com,gmail.com,huawei.com,vger.kernel.org];
	RCVD_COUNT_THREE(0.00)[3];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email]
X-Spam-Score: -11.30
X-Spam-Level: 
X-Spam-Flag: NO

On Thu 03-12-26 13:24:48, Ding Feng wrote:
> ext4_insert_range() grows i_size by len but checks the new size only
> against s_maxbytes, so an insert can take a file past the caller's
> RLIMIT_FSIZE. On the same file, ftruncate() and an extending fallocate()
> fail with EFBIG and SIGXFSZ, and XFS refuses the insert.
> 
> With a 4096-byte file and RLIMIT_FSIZE 4096, on v7.4-rc5 (x86_64, QEMU):
> 
>   ext4  FALLOC_FL_INSERT_RANGE(0, 4096)  ->  0, size 8192
>   xfs   FALLOC_FL_INSERT_RANGE(0, 4096)  ->  EFBIG, size 4096
> 
> The same gap in the SMB client was fixed as CVE-2026-98127 ("smb/client:
> validate new EOF for insert range").
> 
> Check the new size with inode_newsize_ok(), which sends SIGXFSZ and
> returns -EFBIG when it exceeds RLIMIT_FSIZE.
> 
> Fixes: 331573febb6a ("ext4: Add support FALLOC_FL_INSERT_RANGE for fallocate")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ding Feng <dingf3ng@gmail.com>

Fix already posted and reviewed here [1].

								Honza

[1] https://lore.kernel.org/all/20261116185810.82581-1-dennylin0707@gmail.com/

> ---
> Reproducer, run as ./insert_range /mnt/ext4/file. With this patch ext4
> gives EFBIG and keeps the size at 4096, like XFS; an insert with no
> limit still succeeds.
> 
> 	/* A 4096-byte file under RLIMIT_FSIZE 4096: FALLOC_FL_INSERT_RANGE of 4096 bytes at 0. */
> 	#define _GNU_SOURCE
> 	#include <fcntl.h>
> 	#include <signal.h>
> 	#include <stdio.h>
> 	#include <string.h>
> 	#include <sys/resource.h>
> 	#include <sys/stat.h>
> 	#include <unistd.h>
> 	
> 	int main(int argc, char **argv)
> 	{
> 		struct rlimit rl = { 4096, RLIM_INFINITY };
> 		char buf[4096];
> 		struct stat st;
> 		int fd;
> 	
> 		fd = open(argc > 1 ? argv[1] : "file", O_CREAT | O_RDWR | O_TRUNC, 0644);
> 		memset(buf, 'a', sizeof(buf));
> 		pwrite(fd, buf, sizeof(buf), 0);
> 		signal(SIGXFSZ, SIG_IGN);
> 		setrlimit(RLIMIT_FSIZE, &rl);
> 		if (fallocate(fd, FALLOC_FL_INSERT_RANGE, 0, 4096))
> 			perror("INSERT_RANGE");
> 		fstat(fd, &st);
> 		printf("%s: size %lld\n", argv[1], (long long)st.st_size);
> 		return 0;
> 	}
> 
>  fs/ext4/extents.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> --- a/fs/ext4/extents.c
> +++ b/fs/ext4/extents.c
> @@ -5875,6 +5875,10 @@ static int ext4_insert_range(struct file
>  	/* Check whether the maximum file size would be exceeded */
>  	if (len > inode->i_sb->s_maxbytes - inode->i_size)
>  		return -EFBIG;
> +	/* The insert grows the file by len, so RLIMIT_FSIZE applies */
> +	ret = inode_newsize_ok(inode, inode->i_size + len);
> +	if (ret)
> +		return ret;
>  
>  	/*
>  	 * Persist the pending zeroed EOF block to ensure i_disksize
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
