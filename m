Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438354;
	b=HYGnp1SieC7SclVgl/QMnbOHLYuy/KOWYLp/F4H/1xThS64/2VMdHS9KBmd6VADpuWOB
	 V5geWIlfc3Kq2z1zYDJSbte7yQrKx57iUZ+wJnIIvPnxClfUT0GZjdoEpCXQiiDxNI9td
	 IelwSi2+ioe2V8xGsNkg/fofZsVm1D6B3kSW9Gb9h08x0qcDufetL3xS5Cj3LxhnOEBUv
	 T7dy8/2gfmjZvH4mN9wYH7+vMsS4bdEl/uRfjY1/lIB9QCBw4NeZX2aFhRu1lLCjvkmDl
	 /7Cd3F/vUheHOoca/4r1H9QpC4+5xHXYT9PjKHLpx7YMGcvkufUXaP/5H4WKkpL42Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438354;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=j4sBzd55HOAf1gGI4+0HW1tPh4v3Hkn8fl+IDE1e0CQ=;
	b=XoinqkKpqQpjcaEL0KpwEO/VufMPmeej7jtw7tuN5KGXw2xtyApRT9E0rAvS12CsDw9K
	 GYOHJLbMm8ZGtpI06YCqAvTO0Li6dsCoXidMItxzEXJt2Z4/U2yGxVFz1wQUQb/EOTuZL
	 dezSzck1Q1UUGc3lOyG6zTYMfTK4XIJSyBxluQMbLEVoA/OdkRa09HoFklpxkgJ8VYHFo
	 ztWNbhtLdMg3qB5JDsWE02NcgaiG3r956JzkPfYbqp+Q5ABebn3mgYTQSebLJpLtt7wJJ
	 GkIQGhkNTxEad7l5ZN0J4t5i1BMIELZc2svt9OQts2hzkMd2QUYQXTeTYNeUPopYUfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ExPSPgp8;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="Z/RSTEXt";
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ExPSPgp8;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="Z/RSTEXt";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD04606A31D;
	Wed, 16 Dec 2026 16:25:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FD04606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ExPSPgp8;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Z/RSTEXt;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ExPSPgp8;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Z/RSTEXt
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id AB1EF1F822;
	Wed, 16 Dec 2026 16:25:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797438351; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=j4sBzd55HOAf1gGI4+0HW1tPh4v3Hkn8fl+IDE1e0CQ=;
	b=ExPSPgp87Zfia79Ecftvs+HmR73Ii5dvazhq/3ulUYK2YVXPdjWy8Vd0Njv2o73ORFpbL2
	r332Nd/iXx92hsc2zM+Du2T9rtoOl/xlWcYbW9Vhenmo0ZfGKn/q79EYXlUrKSrmQPpYz7
	Qg0/pIiWkgSnfoonDx2GpuoxbS3C1MM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797438351;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=j4sBzd55HOAf1gGI4+0HW1tPh4v3Hkn8fl+IDE1e0CQ=;
	b=Z/RSTEXtf+f6zBKwBFDvQLqofBIa2KrNiLED5BFL70hdRYz6xI3v3ViBqDqUdAZZgzcGZx
	QIP8cFaZCbN3hMAA==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797438351; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=j4sBzd55HOAf1gGI4+0HW1tPh4v3Hkn8fl+IDE1e0CQ=;
	b=ExPSPgp87Zfia79Ecftvs+HmR73Ii5dvazhq/3ulUYK2YVXPdjWy8Vd0Njv2o73ORFpbL2
	r332Nd/iXx92hsc2zM+Du2T9rtoOl/xlWcYbW9Vhenmo0ZfGKn/q79EYXlUrKSrmQPpYz7
	Qg0/pIiWkgSnfoonDx2GpuoxbS3C1MM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797438351;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=j4sBzd55HOAf1gGI4+0HW1tPh4v3Hkn8fl+IDE1e0CQ=;
	b=Z/RSTEXtf+f6zBKwBFDvQLqofBIa2KrNiLED5BFL70hdRYz6xI3v3ViBqDqUdAZZgzcGZx
	QIP8cFaZCbN3hMAA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 9181113505;
	Wed, 16 Dec 2026 16:25:51 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Af0CIY+7ImslHgAAD6G6ig
	(envelope-from <jack@suse.cz>); Wed, 16 Dec 2026 16:25:51 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 3772A13D9F0; Wed, 16 Dec 2026 17:25:51 +0100 (CET)
Date: Wed, 16 Dec 2026 17:25:51 +0100
From: Jan Kara <jack@suse.cz>
To: Theodore Tso <tytso@mit.edu>
Cc: Jan Kara <jack@suse.cz>, Lingxing Guo <lingxing.guo@linux.dev>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Zhang Yi <yi.zhang@huawei.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	Harshad Shirwadkar <harshadshirwadkar@gmail.com>, linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v5] ext4: reject fast commits for non-extent inodes
Message-ID: <kc56qvbeywk3o36co6yvggfk4337ivhzhckxrccc7ekgoivwlq@5hcekv3qzvac>
References: <20261209070814.4177524-1-lingxing.guo@linux.dev>
 <20261210085302.1836366-1-lingxing.guo@linux.dev>
 <zkfiit5inyyizso5pxrqalxzwb5r6nzjtmbgn7fg2jxizm7sia@ksidh4dnzpkn>
 <ayIt9YfJQh8igazl@mit.edu>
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
In-Reply-To: <ayIt9YfJQh8igazl@mit.edu>
X-Spamd-Result: default: False [-11.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_TLS_LAST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCPT_COUNT_TWELVE(0.00)[16];
	RCVD_COUNT_THREE(0.00)[3];
	ARC_NA(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	FREEMAIL_CC(0.00)[suse.cz,linux.dev,dilger.ca,linux.alibaba.com,linux.ibm.com,gmail.com,huawei.com,goodmis.org,kernel.org,efficios.com,vger.kernel.org];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	TAGGED_RCPT(0.00)[];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email]
X-Spam-Score: -11.30
X-Spam-Flag: NO
X-Spam-Level: 

On Wed 16-12-26 01:45:40, Theodore Tso wrote:
> On Tue, Dec 15, 2026 at 03:00:52PM -0500, Jan Kara wrote:
> > > Add the NON_EXTENT reason and report the missing counters in the fast
> > > commit statistics tracepoint. Extend KUnit coverage for directory
> > > formats, create-only updates, whiteouts and ineligible TID tracking.
> > 
> > Adding tests is good but:
> > 1) The functionality that's easy to test from shell / with xfs_io etc.
> > should go to fstests.
> > 
> > 2) Tests should be a separate commit not to clutter this patch with kernel
> > functional changes.
> 
> So there are tradeoffs here.  KUnit tests are much faster to run that
> xfstests --- it's one of the reasons why for things which can be
> tested easily using unit tests.  Even if your LLM (with the
> appropriate agentic skills / instructions) can automatically build
> S390 kernels and run them under qemu to catch big-endian bugs, or run
> kvm-xfstests[1], it's *slow* compared to KUnit tests.  (And the AI
> Slop patches coming from security labs don't seem to care about
> correctness or verification.  Sigh...)
> 
> [1] https://github.com/tytso/teds-kernel-skills/blob/main/skills/kvm-xfstests/SKILL.md

Yeah, I understand your reasons, they are valid, but it's not only that
fstests are easier to review but also they are easier to generalize for
other filesystems / other filesystem configurations. As you say it's a
tradeoff...

> It is true that the KUnit tests are are much harder to review.  The
> way I've been dealing with it is a do first pass I filter out the test
> code, using a script like mbox_filterdiff.py (see attached).  One of
> the reasons why I've been keeping the fix+test in the same patch is
> makes it easier to cherry pick or reorder patches, and it also reduces
> the sheer *number* of commits.
> 
> For example, in the course of generating KUnit tests for jbd2, the
> incidental bugs found while the LLM wrote the KUnit tests, resulted 30
> bug fix commits, and then when I ran that 30 patch series against
> Sashiko, it found another 11 pre-existing issues which I also fixed
> up, for a total of 41 bug fix commits to jbd2.  So the bug fixes found
> in the course of agentically creating the KUnit test was nearly 3
> times as many as the commits for the needed to implment the KUnit
> tests.
> 
> I'm still in the process of validating those bug fixes commits and
> deduping them against the patches that have come in recently, and I'll
> look at trying to split up the bug fixes themes which can go in
> separate a few patch series.  But doubling the number of patches (and
> hence e-mails to linux-ext4) isn't necessarily a feature...

I'm not convinced doubling the number of patches is really a problem (at
least it's less annoying for me than having to filter patches through a
complex script ;) and the separation of tests also has the advantage that
one can just quickly skim through test patches whereas I pay much more
attention to kernel code changes. But I guess preferences can differ.

								Honza
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
