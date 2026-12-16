Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428526;
	b=xmI3g2IiEGfGLJAfkRTVckVuR3uKRIN6QtfrkC2vs29bausD7W+8zF/PGhsqD+oRqeII
	 0ahKP0nKqESqnXeI1XR/qN/4AglECIFE3IGB89mvxf0HbMZdIsC634fYoh8X0+5AMZVa2
	 fBWgo3RzRDFw//GLx1XNpvaMEU4EL7HTCP8EZLbq5V3gvqfjwI1j2D0b3YYPtC70PdsX5
	 8iOZFt+Tec0Hw0Z9Kw2I/yZBIpPISJR2B4qNBDnqo6ZjwXMBIF9165vP/MQduB0fqSoVg
	 tJEU6p16GDNoCiXy1m/rfImWoG+gXNgFNOmKDuRuRsfW8V8MXD/YnPFCJEvaEI6xBww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428526;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=6ivoIfN0TyTyoiu64O1udnQdFVs2ufHAkjCcQxb/VDI=;
	b=bQHsIFu9M+csPR8/s5yTmASxoiATFUaHQj+rAbrV86nxKEGklFVfVo0US5+CfEdNhn9t
	 vOInLH6bqofI4lU74myaxngXDf0q7wyHIPqV3GzADdAtSkHU8OJDQlun/4E7ovrSogS9l
	 hY3ytH6G5JqHuyoyr9+OhxDg1CjFTSrBFbUS67Udrf0Kxh6tAPbKcAnl5SZx1U9kIbSWQ
	 e31q8OIzlv5b/ajSCuoDIQllvVOn71mB8VdXJu5K68lQ3FdL9QfsG4a38Dnf9fBiUbq4v
	 RGAOTOqqMLI0+uhVYw0ARAIN2GTNLlUmRVLrw0+qW2ifY6uASHdDsYvH9UgRc/770sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=dKc8Q28l;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=4mLUhjhW;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=dKc8Q28l;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=4mLUhjhW;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAE05606A31D
	for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 13:42:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAE05606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=dKc8Q28l;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=4mLUhjhW;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=dKc8Q28l;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=4mLUhjhW
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 50E4522098;
	Wed, 16 Dec 2026 13:42:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797428522; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=6ivoIfN0TyTyoiu64O1udnQdFVs2ufHAkjCcQxb/VDI=;
	b=dKc8Q28lM6aKkXf8Sz8ps4BIQjIh4BDVJgfpUfiT1/xjmRbWeDw+saeJ1JtPTMrQwaJ9K7
	j1kpvysxeUCKSIG+LcmaYGsf9pPZKDNONDnpQDXauH0oQFj+iBS2oSUDV2czEyC6++4DBn
	H9WrSznvcgLK3Bh27ri5QZaptBYsfGc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797428522;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=6ivoIfN0TyTyoiu64O1udnQdFVs2ufHAkjCcQxb/VDI=;
	b=4mLUhjhWdPVRly7LQaxiyjMy5FdOLjCueLUCMzEOvgkeF6JRzUAWkHSOz2dlrWGcGwcA1e
	RQx+qQ4FtGgTOEDA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797428522; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=6ivoIfN0TyTyoiu64O1udnQdFVs2ufHAkjCcQxb/VDI=;
	b=dKc8Q28lM6aKkXf8Sz8ps4BIQjIh4BDVJgfpUfiT1/xjmRbWeDw+saeJ1JtPTMrQwaJ9K7
	j1kpvysxeUCKSIG+LcmaYGsf9pPZKDNONDnpQDXauH0oQFj+iBS2oSUDV2czEyC6++4DBn
	H9WrSznvcgLK3Bh27ri5QZaptBYsfGc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797428522;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=6ivoIfN0TyTyoiu64O1udnQdFVs2ufHAkjCcQxb/VDI=;
	b=4mLUhjhWdPVRly7LQaxiyjMy5FdOLjCueLUCMzEOvgkeF6JRzUAWkHSOz2dlrWGcGwcA1e
	RQx+qQ4FtGgTOEDA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 0352A13408;
	Wed, 16 Dec 2026 13:42:02 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id A3paOSmVImtjdAAAD6G6ig
	(envelope-from <jack@suse.cz>); Wed, 16 Dec 2026 13:42:02 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 9598B13D7D5; Wed, 16 Dec 2026 14:42:01 +0100 (CET)
Date: Wed, 16 Dec 2026 14:42:01 +0100
From: Jan Kara <jack@suse.cz>
To: Jyun-An Chen <jun930436@gmail.com>
Cc: Theodore Ts'o <tytso@mit.edu>, linux-ext4@vger.kernel.org, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Jan Kara <jack@suse.cz>, Baokun Li <libaokun@linux.alibaba.com>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, Ritesh Harjani <ritesh.list@gmail.com>, 
	Zhang Yi <yi.zhang@huawei.com>
Subject: Re: [PATCH] ext4: stop walking the whole fsmap meta_list for every
 extent
Message-ID: <iaevxsl2xmju3c4qxv23uc3tk7ajijqazt3wvxfwtb32hsrpme@gtj7we5e6jxn>
References: <20261204132915.73095-1-jun930436@gmail.com>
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
In-Reply-To: <20261204132915.73095-1-jun930436@gmail.com>
X-Spam-Flag: NO
X-Spam-Score: -11.30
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
	RCPT_COUNT_SEVEN(0.00)[9];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[mit.edu,vger.kernel.org,dilger.ca,suse.cz,linux.alibaba.com,linux.ibm.com,gmail.com,huawei.com];
	RCVD_COUNT_THREE(0.00)[3];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Level: 

On Fri 04-12-26 21:29:15, Jyun-An Chen wrote:
> ext4_getfsmap_datadev_helper() is called once per free extent and
> ext4_getfsmap_meta_helper() once per block group that starts with used
> blocks.  Both walk the entire remaining gfi_meta_list on every call,
> although the list is sorted by fmr_physical (list_sort() in
> ext4_getfsmap_find_fixed_metadata(), and entries are only ever removed
> afterwards).  A GETFSMAP query therefore costs
> O(free extents * fixed metadata extents).
> 
> For example, a 4 TiB filesystem (default mkfs, flex_bg=16) has 6210
> merged fixed metadata extents; with 200k free-space fragments near the
> start of the device, a single GETFSMAP call returns 408k records.
> GETFSMAP needs no privileges.
> 
> Stop each walk at the first extent that starts beyond both the current
> range (fsb for the free-extent case, fs_end for the metadata case) and
> gfi_next_fsblk.  Because the list is sorted, no later extent can satisfy
> either branch, and since neither branch runs again, gfi_next_fsblk and
> the local fsb cannot change for the rest of the walk.  The output is
> therefore unchanged.
> 
> Time for one GETFSMAP call returning all records, measured in QEMU
> (TCG, arm64) with and without this patch:
> 
>   image                                   before     after
>   4 TiB, 200k free fragments near start   92.7 s     3.6 s
>   1 TiB, 200k free fragments near start    3.6 s     0.94 s
>   4 TiB, mostly allocated (meta_helper)   17.2 s    13.0 s
> 
> Assisted-by: Claude Code:claude-opus-5-5
> Signed-off-by: Jyun-An Chen <jun930436@gmail.com>

Thanks for the patch! It looks good but I think it can be simplified and
while poking at this AI found some other smaller issues around this so I'll
send your simplified patch along with them.

								Honza

> ---
>  fs/ext4/fsmap.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/fs/ext4/fsmap.c b/fs/ext4/fsmap.c
> index f41c2298d196..914661240177 100644
> --- a/fs/ext4/fsmap.c
> +++ b/fs/ext4/fsmap.c
> @@ -208,6 +208,9 @@ static int ext4_getfsmap_meta_helper(struct super_block *sb,
>  	 * partially/fully overlap with the query range
>  	 */
>  	list_for_each_entry_safe(p, tmp, &info->gfi_meta_list, fmr_list) {
> +		if (p->fmr_physical > fs_end &&
> +		    p->fmr_physical > info->gfi_next_fsblk)
> +			break;
>  		if (p->fmr_physical + p->fmr_length <= info->gfi_next_fsblk) {
>  			list_del(&p->fmr_list);
>  			kfree(p);
> @@ -278,6 +281,9 @@ static int ext4_getfsmap_datadev_helper(struct super_block *sb,
>  
>  	/* Merge in any relevant extents from the meta_list */
>  	list_for_each_entry_safe(p, tmp, &info->gfi_meta_list, fmr_list) {
> +		if (p->fmr_physical >= fsb &&
> +		    p->fmr_physical > info->gfi_next_fsblk)
> +			break;
>  		if (p->fmr_physical + p->fmr_length <= info->gfi_next_fsblk) {
>  			list_del(&p->fmr_list);
>  			kfree(p);
> 
> base-commit: aceadbccd428fb8e6593b27a3091d961f80225d1
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
