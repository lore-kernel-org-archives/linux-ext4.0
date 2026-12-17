Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513685;
	b=bywHZwWoVKvnd1dFUvmpnWkrKJbzERUE6m74sVYtmXn21zK2UmnsKU3WN3EhPRhqXlCo
	 5asdYLvJ/I/Ox9WmgAvFMVgmK9QcY/qen5bpx/umGZwUDXnOX+c/eX3PZodaAuHrc8LaU
	 hv8I7GFojwZNje39SZ9ruG1x/7melVjv2fFtkHqYgquQmgtr4snhEh47lJgEHX024/S2m
	 3GgKDUoDbuAiFxcmYlO/D36h4VGwcEvLEmIGJ3Z0QrOnN3/u+O4kKro77b1IW+ZitpCJL
	 AoBdWSonO6A18MRqBWGOjP/lXqmevU0DAnd/DJW5GQHRXmjRejgTmlpkQNPcOE5bCXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513685;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=efA3S6z0CoKhw0tDQwdx3ugIVxYsq6cu22+BfuBw2lg=;
	b=MWqR/PWaEyKZS4l369N+kEaWbAhXKfOhN2/tByiG2APC9m8Gwh8LQacHlOloo+v+4z5+
	 pVLcfLCXWoBuZkRwRgfQe+PchD7ohJerFSl1wDIHuiqd9IhT8CiAsCusFtvs9ZQU+IKEk
	 pStFdUbBxdqjroqv7CpoAWADt/Z4+ll854p2tx5ewbCzjH2On+R6eG607Bc+g8K1kb+D8
	 vK4x2Dc2PVcd1xXiTKuJpVVlzeAc+Ov3PeRVG7UcyPS+FA5oMNn57wMyw1BfITzE1Tlqb
	 7YUQlnBsP/KI/9YC7AHzhoi3WG5ff9xQAopUykQo5xmK73W/x5mXJOltAIgqG/tZ3Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=E6bb1oGx;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="O/Eplstu";
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=E6bb1oGx;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="O/Eplstu";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13A40606A323
	for <linux-ext4@vger.kernel.org>; Thu, 17 Dec 2026 13:21:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13A40606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=E6bb1oGx;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=O/Eplstu;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=E6bb1oGx;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=O/Eplstu
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 2D11822196;
	Thu, 17 Dec 2026 13:21:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797513683; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=efA3S6z0CoKhw0tDQwdx3ugIVxYsq6cu22+BfuBw2lg=;
	b=E6bb1oGxPbc1AiyiIpSasSmYM1RqxiFK9KFfkkTLTXiceMJE2PUZvBPkUdqn2i/EmxNHPC
	s8/CmYfeaBa/0twNiFM/s4bJNb785G9qzMTiY6cac9BJAnS4ofJnjwC4SL1QqNVzjodSkl
	9P3xFfMXaoCBiNRIbKcaDRdp/9BJdsk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797513683;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=efA3S6z0CoKhw0tDQwdx3ugIVxYsq6cu22+BfuBw2lg=;
	b=O/EplstuUDa+LucRTDT/3QRonI0XyFskDkldWxjPYr3sVmRAVXpkpxZMLVy97GRgXs4QW4
	NCiVB/158bnMHpCQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797513683; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=efA3S6z0CoKhw0tDQwdx3ugIVxYsq6cu22+BfuBw2lg=;
	b=E6bb1oGxPbc1AiyiIpSasSmYM1RqxiFK9KFfkkTLTXiceMJE2PUZvBPkUdqn2i/EmxNHPC
	s8/CmYfeaBa/0twNiFM/s4bJNb785G9qzMTiY6cac9BJAnS4ofJnjwC4SL1QqNVzjodSkl
	9P3xFfMXaoCBiNRIbKcaDRdp/9BJdsk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797513683;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=efA3S6z0CoKhw0tDQwdx3ugIVxYsq6cu22+BfuBw2lg=;
	b=O/EplstuUDa+LucRTDT/3QRonI0XyFskDkldWxjPYr3sVmRAVXpkpxZMLVy97GRgXs4QW4
	NCiVB/158bnMHpCQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E93F513408;
	Thu, 17 Dec 2026 13:21:22 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id wIWLN9LhI2vuVAAAD6G6ig
	(envelope-from <jack@suse.cz>); Thu, 17 Dec 2026 13:21:22 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 4B29118EBD1; Thu, 17 Dec 2026 14:21:22 +0100 (CET)
Date: Thu, 17 Dec 2026 14:21:22 +0100
From: Jan Kara <jack@suse.cz>
To: sashiko-reviews@lists.linux.dev
Cc: Jan Kara <jack@suse.cz>, linux-ext4@vger.kernel.org, tytso@mit.edu
Subject: Re: [PATCH 2/3] ext4: report metadata after the last free extent in
 GETFSMAP
Message-ID: <4xze32nnrbn7jjz4v5gu46gsqrrw4jxyzaunishzlvcnazfdyc@5nkna3xsnl5k>
References: <20261216135637.6455-1-jack@suse.cz>
 <20261216140030.266691-5-jack@suse.cz>
 <sashiko-outbox-273176@kernel.org>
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
In-Reply-To: <sashiko-outbox-273176@kernel.org>
X-Spamd-Result: default: False [-12.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TO_DN_SOME(0.00)[];
	MISSING_XM_UA(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	RCPT_COUNT_THREE(0.00)[4];
	FROM_EQ_ENVFROM(0.00)[];
	URIBL_BLOCKED(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_TLS_LAST(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email]
X-Spam-Score: -12.80
X-Spam-Flag: NO
X-Spam-Level: 

On Wed 16-12-26 14:12:40, sashiko-bot@kernel.org wrote:
> > @@ -618,6 +619,22 @@ static int ext4_getfsmap_datadev(struct super_block *sb,
> >  			goto err;
> >  	}
> >  
> > +	/*
> > +	 * Report remaining fixed metadata in the range. The callbacks above
> > +	 * process only metadata in front of a free extent or overlapping used
> > +	 * blocks at the beginning of a block group.
> > +	 */
> > +	list_for_each_entry(p, &info->gfi_meta_list, fmr_list) {
> > +		if (p->fmr_physical > end_fsb)
> > +			break;
> > +		/* Already reported or before the start of the range? */
> > +		if (ext4_fsmap_next_pblk(p) <= info->gfi_next_fsblk)
> > +			continue;
> > +		error = ext4_getfsmap_helper(sb, info, p);
> > +		if (error)
> > +			goto err;
> > +	}
> 
> [Severity: Medium]
> Can fixed metadata after the last free extent in a block group still be
> missed on multi-group queries?
> 
> When a group ends with fixed metadata after its last free extent, those
> entries stay on info->gfi_meta_list.  If a later queried group starts with
> used blocks containing metadata (such as a backup superblock),
> ext4_getfsmap_meta_helper() is called with fs_start at that later group:

Yeah, there are more cases to fix. I'll send v2.

								Honza
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
