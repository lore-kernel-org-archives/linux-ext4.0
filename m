Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347360;
	b=W3RqyppHbZbdOCrQAAE2T/Cx8WIAPwxtaVwwvIUZx+uOSSfT3YDpWyTsk5FBkn7gbRgo
	 muWVmsh/tDM3Rkv/lhbdgHWsk6btIQdtR8vLrVnywYyvg78p1EUXA8ZjrEnctUnMzvZFS
	 JI+xcG4J2TE88SOBCTZz/14WGN1D/hy9ckLiMalswrnoVhPkr2i5Jcj7fMpZDig0SCk3H
	 wyJAR7TAm5tSCUStwCVwYT0edI4R82qWu3K3r6fhPeOlDMjou+r++aYM4dkr5RNjyPFCL
	 CuKWLfTrvDAhkrq6mpQZk0GANhoKY6SoV8S/p081y0Xf/qQfodS7eWiI2Im9uGEMDnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347360;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:
	 X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=UOKfwFV3pciVqmuezu1FiWNwnd8Uu132C7RVhXyUgrk=;
	b=GFN+tnZMLhOLW3/x/kG3F7yEwX0Zgn8kLEnt095P7h9FgoWpqyJ2L1ohdNzZUzkWXaFw
	 nrreU+UE56fIjSzk/fV2uBlqvoF7GNnpakJS0IugXed3J3Om0FeDseoCTlheWUl7OpY5L
	 OvUDEhK30PzdKYHP+mNQiJeY+xrc28wrMtwuROFwQjTFCHjgnlJmEoDHyH3KOyfJ33TGk
	 e5Q7xCyXe/L9KP4EcQv4LG5BU0Uyh85oX6xyqaSn3ObcrILsJgmHTMlrAcZjPA00kR7Ce
	 v4TEBmUr9Od2MUAwt3rEJ5FRQAhw4y0SYGni2en1OWW9oVhwQs4f3PtgXPliWlcAckQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b="Q1jt/9SD";
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=GF+4uXjW;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=aHqkC8jW;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=gZrcFMgF;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C71606A31D;
	Tue, 15 Dec 2026 15:09:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4C71606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Q1jt/9SD;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=GF+4uXjW;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=aHqkC8jW;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=gZrcFMgF
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 5BAC722801;
	Tue, 15 Dec 2026 15:09:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797347356; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=UOKfwFV3pciVqmuezu1FiWNwnd8Uu132C7RVhXyUgrk=;
	b=Q1jt/9SDP97DWa53MGTq823b0L+PdOK+mKXWA11gb6/nTyDi3wwNFpD0Ak7ytc/3dBupnO
	+fEvpXBmLUc8x3M2j2QS2U+MWQEsehbD0mLDaMMKGqdpT5zbVc8Ffkv5cLSn5PA4Iv+0KN
	uFnPUZO7+/QdwUXo3qSdKkikTYk/Kdw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797347356;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=UOKfwFV3pciVqmuezu1FiWNwnd8Uu132C7RVhXyUgrk=;
	b=GF+4uXjWnG+SN/6DD/QLXWk9qfxKJ1Kpwqa09hWd9yKLozyAmYcBfuTGEpTHYDXcRrF52Q
	w/2xdILtJeGn7xBw==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=aHqkC8jW;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=gZrcFMgF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797347355; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=UOKfwFV3pciVqmuezu1FiWNwnd8Uu132C7RVhXyUgrk=;
	b=aHqkC8jW/bHmrSqLBOu5nDt8mx0SlD4h9wjt8myIJq87Bjev/uP1iU+Cxa0B2uzocGsJEp
	/9JyXkyPtKHF8S2Dhz2+7gxU7Z4ZyWiTOIPedHbrIbO+sN02RGQCkjTjPohx6mqAkV3tyk
	sxU9LYO6/GiNHBGRFcZmvSyeYmo6W04=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797347355;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=UOKfwFV3pciVqmuezu1FiWNwnd8Uu132C7RVhXyUgrk=;
	b=gZrcFMgFVPaoFZt2CUjbp0GNX5ffj71Wg7l2Zbl3X7JlRpfTemMg2d94/5+U7/CMWYrXD5
	7RWhCYM/Q08V74Bg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id D577C1344F;
	Tue, 15 Dec 2026 15:09:14 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id WjXiLxpYIWtLCAAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 15 Dec 2026 15:09:14 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 5C63211EA40; Tue, 15 Dec 2026 16:09:10 +0100 (CET)
Date: Tue, 15 Dec 2026 16:09:10 +0100
From: Jan Kara <jack@suse.cz>
To: Piyus Kedia <piyus@iiitd.ac.in>
Cc: Theodore Ts'o <tytso@mit.edu>, linux-ext4@vger.kernel.org, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Zhang Yi <yi.zhang@huawei.com>, linux-kernel@vger.kernel.org, 
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: Re: [PATCH v3] ext4: check a cached xattr block before comparing it
 for sharing
Message-ID: <nqboxttshsro6gfjaeyawdq53qwfvsxw7ct5enc3zieagjc7un@x43akahan3v3>
References: <20261207135714.2574316-1-piyus@iiitd.ac.in>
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
In-Reply-To: <20261207135714.2574316-1-piyus@iiitd.ac.in>
X-Rspamd-Queue-Id: 5BAC722801
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-11.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	ARC_NA(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	FREEMAIL_CC(0.00)[mit.edu,vger.kernel.org,dilger.ca,linux.alibaba.com,suse.cz,linux.ibm.com,gmail.com,huawei.com,presceralabs.ai];
	DKIM_TRACE(0.00)[suse.cz:+];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[11];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	MISSING_XM_UA(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from]
X-Spam-Level: 
X-Spam-Score: -11.51

On Mon 07-12-26 19:27:14, Piyus Kedia wrote:
> @@ -3196,7 +3198,31 @@ ext4_xattr_block_cache_find(struct inode *inode,
>  						 (unsigned long)ce->e_value);
>  			mb_cache_entry_put(ea_block_cache, ce);
>  			return bh;
> -		} else if (ext4_xattr_cmp(header, BHDR(bh)) == 0) {
> +		}
> +		/*
> +		 * The mbcache entry outlives the buffer: if the buffer was
> +		 * dropped since the block was checked, this is a fresh read
> +		 * that nothing has checked, and ext4_xattr_cmp() trusts the
> +		 * value offsets.
> +		 */
> +		error = ext4_xattr_check_block(inode, bh);
> +		if (error) {
> +			/* Do not offer this block for sharing again. */
> +			clear_bit(MBE_REUSABLE_B, &ce->e_flags);
> +			brelse(bh);
> +			/*
> +			 * The corruption has been reported.  Unless that stopped
> +			 * the filesystem, look on rather than fail: the caller
> +			 * may already have changed its own block in place.
> +			 */
> +			if (ext4_emergency_state(inode->i_sb)) {

I think this is just an overengineering. If the filesystem is corrupted,
returning error to userspace is fine (even though we could avoid it in
principle). We just should not scribble over random memory... So I'm for
using your v2.

								Honza

> +				mb_cache_entry_put(ea_block_cache, ce);
> +				return ERR_PTR(error);
> +			}
> +			ce = mb_cache_entry_find_next(ea_block_cache, ce);
> +			continue;
> +		}
> +		if (ext4_xattr_cmp(header, BHDR(bh)) == 0) {
>  			*pce = ce;
>  			return bh;
>  		}
> -- 
> 2.34.1
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
