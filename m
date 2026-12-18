Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592057;
	b=ij1YJxu/5SVecK5hE1MRHCEbrwZB9Vr9PvD03Mwxr6CvNkkYEa7qhmpquHZdkCuIlMeV
	 uAJTrmTsl6jczLY30n6nnqB1KfMvAiAmbVO9pz6thbpBBlagCLmzHpwYoYydYx+SBpXFs
	 8sms/NdyEtWUhBG3hTz5P3Sv4cstg59MRvUwnLGJI/PzulFL5XvwlhmTmiCFxpREriqe0
	 mu3zmkyUg7T5hoM6kFY8GY8SzgNKtg/uywZbFkHKqO59Fg9yCHsJMGSe1P4N0gH8y5vwH
	 6DNNS4SPlIp4sCJXH8FalN+wVMyWW3stzPL2V8/xs74VIXlwsSBP1RUADyLjxcaZnzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592057;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:
	 X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=7vFEOGZlRs1QYSO19/xBRNzCLvOt59FnVxssBi/xdOo=;
	b=lrnssAomyZkbHDS7Idmg1IMLxWUzVUbcmNHQVTpQJ2/zsddl1qBQPA4ypaliHaBkK//U
	 rPYJj8uf5Bv4oqPw5lxD+JXIizeE/SGZkRO4tF/5+2ookH4nE7zCxGq9mgj35QUZ55vg+
	 kl1HDyJUOYAQcky1Ur8dmzVM7+iZ/P5/Md+3+BrQ89yy4d3kFH7wUQGanxHyp4kDSQmv7
	 Tari8hbR950MsDI4hoMC0GyBbs/hQhUZlXygGYSW4HrDJOnJaY+ImC7jtB06o+/Z+DkIf
	 ieaI6/xVflUooVY0Gc2fUAvb0/KiXspeikIkXbOTxhYrmfevTl0TN3k8LG2tdDfVSjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=qRf1vcZt;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="0f6LGM/g";
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=qRf1vcZt;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="0f6LGM/g";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BA49606A32D;
	Fri, 18 Dec 2026 11:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BA49606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=qRf1vcZt;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=0f6LGM/g;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=qRf1vcZt;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=0f6LGM/g
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 85EB82237F;
	Fri, 18 Dec 2026 11:07:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797592053; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=7vFEOGZlRs1QYSO19/xBRNzCLvOt59FnVxssBi/xdOo=;
	b=qRf1vcZt1b4mc2MQj0Sbsc11I9ldsFYcqzAPAnF2+L6qrygcd8tEbe9FwtFNQYFrCR2iYk
	kVnDpOYoPgKmPM+jfo5o5purL0Szg1abnjZ1Kij3jJzlI1W/R4HulwA9x+NDbw3oa3bCR/
	Ok+QZvh35Ur0X63VVYVxhlO0EDmF7Fg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797592053;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=7vFEOGZlRs1QYSO19/xBRNzCLvOt59FnVxssBi/xdOo=;
	b=0f6LGM/gO1kf/z3VDmlFAezcPfgY7lTM/Q5WeVQ3rHMLzEiSIOCTuPMZvlsGtfKy90Q+bD
	3MtLMFQ6G6uaFhBw==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=qRf1vcZt;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b="0f6LGM/g"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797592053; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=7vFEOGZlRs1QYSO19/xBRNzCLvOt59FnVxssBi/xdOo=;
	b=qRf1vcZt1b4mc2MQj0Sbsc11I9ldsFYcqzAPAnF2+L6qrygcd8tEbe9FwtFNQYFrCR2iYk
	kVnDpOYoPgKmPM+jfo5o5purL0Szg1abnjZ1Kij3jJzlI1W/R4HulwA9x+NDbw3oa3bCR/
	Ok+QZvh35Ur0X63VVYVxhlO0EDmF7Fg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797592053;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=7vFEOGZlRs1QYSO19/xBRNzCLvOt59FnVxssBi/xdOo=;
	b=0f6LGM/gO1kf/z3VDmlFAezcPfgY7lTM/Q5WeVQ3rHMLzEiSIOCTuPMZvlsGtfKy90Q+bD
	3MtLMFQ6G6uaFhBw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 4C4B6134F4;
	Fri, 18 Dec 2026 11:07:33 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id e0BnDvUTJWtrMwAAD6G6ig
	(envelope-from <jack@suse.cz>); Fri, 18 Dec 2026 11:07:33 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id D180C192233; Fri, 18 Dec 2026 12:07:24 +0100 (CET)
Date: Fri, 18 Dec 2026 12:07:24 +0100
From: Jan Kara <jack@suse.cz>
To: Lingxing Guo <lingxing.guo@linux.dev>
Cc: Jan Kara <jack@suse.cz>, Theodore Ts'o <tytso@mit.edu>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Zhang Yi <yi.zhang@huawei.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	Harshad Shirwadkar <harshadshirwadkar@gmail.com>, linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v5] ext4: reject fast commits for non-extent inodes
Message-ID: <fifhfmligomy5aaqb7bh26jmxma2v5wfnqx4pbygzzis5c3gtj@5eoqyfkvziiq>
References: <20261209070814.4177524-1-lingxing.guo@linux.dev>
 <20261210085302.1836366-1-lingxing.guo@linux.dev>
 <zkfiit5inyyizso5pxrqalxzwb5r6nzjtmbgn7fg2jxizm7sia@ksidh4dnzpkn>
 <179748683266.1226721.93140235968984963@linux.dev>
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
In-Reply-To: <179748683266.1226721.93140235968984963@linux.dev>
X-Rspamd-Queue-Id: 85EB82237F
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
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_COUNT_THREE(0.00)[3];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_TWELVE(0.00)[16];
	RCVD_TLS_LAST(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	TAGGED_RCPT(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	MISSING_XM_UA(0.00)[];
	FREEMAIL_CC(0.00)[suse.cz,mit.edu,dilger.ca,linux.alibaba.com,linux.ibm.com,gmail.com,huawei.com,goodmis.org,kernel.org,efficios.com,vger.kernel.org];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:email]
X-Spam-Level: 
X-Spam-Score: -11.51

On Thu 17-12-26 05:58:28, Lingxing Guo wrote:
> Hi Jan,
> 
> Thanks for the review.
> 
> I agree that ext4_fc_replay_add_range() should check EXT4_INODE_EXTENTS
> and return an error if the inode doesn't use extents. I'll add that
> check and explain the restriction in the commit message. I'll also
> look at ext4_fc_replay_del_range(), which calls ext4_ext_remove_space().
> 
> For the helper, how about ext4_fc_inode_format_supported()? We also
> use it for inode and create tracking.
> 
> > Why is indirect block based inode making fs fastcommit ineligible here?
> 
> Even if the block mappings haven't changed, replaying an INODE record
> can reach ext4_find_extent() without an ADD_RANGE record.
> 
> If ext4_iget() finds the existing inode, ext4_fc_replay_inode() calls
> ext4_ext_clear_bb(). Later it calls ext4_ext_replay_set_iblocks() for
> non-inline inodes. Both paths skip inline data but assume the remaining
> inodes use extents.
> 
> That's why I'd keep the check in ext4_fc_track_inode() for indirect
> files. I'll make this explicit in the commit message.
> 
> > Why indirect block based directories make fs ineligible as well?
> 
> You're right that we don't track directory block allocations directly.
> The case I had in mind is a newly created inline directory on a
> filesystem without extents. It can be queued for CREAT while still
> inline, then switch to indirect blocks before we take the snapshot.
> 
> ext4_fc_commit_dentry_updates() writes an INODE record before the CREAT
> record, even if the directory isn't on the regular inode queue. So the
> format check at create time alone doesn't cover that conversion.
> 
> I agree that forcing a full commit for every indirect directory update
> seems too broad. One option is to keep the directory early returns in
> ext4_fc_track_inode() and ext4_fc_track_range() and check the directory
> format in ext4_fc_snapshot_inode(). That also covers create-only inodes
> while journal updates are locked. We could then fall back to a full
> commit if the directory being snapshotted has switched to indirect
> blocks.
> 
> Would that be a reasonable place to handle the conversion?

After some more thought, the places where you decided to mark fs as
ineligible are ok. Thanks for explanation! Please just rename the
ext4_fc_is_non_extent_inode() function and I think the patch is good.

								Honza

-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
