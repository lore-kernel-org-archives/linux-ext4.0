Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=18.9.28.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522346;
	b=ySKix2nzKzkpF9z1YqTCGqPe5BOX4Nu+tVakT/FDeqxar4gzAczwGvO+5GBaojkhmc/7
	 zZXlxpdC9zSox5pmjIQlwxlCoN8RTMdQxxHno11gb6C9Pq+QWU47uGmfh8VFpOzvJcDUM
	 6vuN8I2J8lQHmCj9nh1VoUlMuHUHmuQ9gJ0OgHf2oBNxM3VXVmkxcney4zN7RcZOG9OWB
	 Vf0+4TZZa7/8rNMPwg3IZNQlY1k9en6xhOozThIbuqc7lYuKj8alV/1TlpT6b/AXM9OMl
	 7eRmHK2/rLLKKTpumSPsaaHxAlD7CldyaVgyzGELoh4HW61EGvNbk0xCK1gtrXuM5zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522346;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=94m0ViLjCBS/PkoEjgiSrgvTRrTgDZWi/eQOt6OezwA=;
	b=Ow6IV5EQBR6YwzT8UjfCko/T+PGP0A3ZWXjc3ZGMCCbR3682njEv4bkciVuD8AOMc3Pi
	 BmwByMMIofNqibTMpQ9grvr6aevD8I7pOd3ZONqkiH5GYu23lygm/YHm2b93+HY3GVmWt
	 Xs7rNlpeojd50ux427NWLbLXVeEPylxBzhUVYcoBCiwp8YXuw8N4Zgr6aj3lcoZ9sBiXp
	 ACW2/WDj1GGn/IR6n5L4+h0S4+G6pSpPuhmKkeyyPh6rlhGfjuSV0vZD9Q2OfGoQmHHCU
	 oOknoPHDWTmxftRGyG4ufplys/UH+Ni/Eo3YrSyiayw7WZcTtDT7kB/R5UNDr3DaUvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mit.edu;
	spf=pass smtp.mailfrom=mit.edu;
	dkim=pass header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=fOEWPb5W;
	arc=none smtp.remote-ip=18.9.28.11
Received: from outgoing.mit.edu (outgoing-auth-1.mit.edu [18.9.28.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66B0E606A31D
	for <linux-ext4@vger.kernel.org>; Thu, 17 Dec 2026 15:45:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66B0E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=fOEWPb5W
Received: from macsyma.thunk.org (pool-173-48-116-190.bstnma.fios.verizon.net [173.48.116.190])
	(authenticated bits=0)
        (User authenticated as tytso@ATHENA.MIT.EDU)
	by outgoing.mit.edu (8.14.7/8.12.4) with ESMTP id 6BHFjMr7020577
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 10:45:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mit.edu; s=outgoing;
	t=1797522327; bh=94m0ViLjCBS/PkoEjgiSrgvTRrTgDZWi/eQOt6OezwA=;
	h=Date:From:Subject:Message-ID:MIME-Version:Content-Type;
	b=fOEWPb5WpYk3PKR/GjjbkDiO4TN1/P+7NWVXvoOMCOsM4KFvxrd6aEazITDZW2yVd
	 N25ByxSBknu59u881skwVB7YnOBhWoKSIRP7XP77+OHVXIKTxW5RGyEdsDWg6kTdbX
	 2WAjVu6YUESj/ocdOpp2q/4AoT3TLB9uFZY1kUFusCJGR5Be20LS/lQkN7G2sh1BQT
	 kBKV82ywP4Fp0JPe33uSSXLRKbZjw8iLRxnSjaSxcCoj+IJcf2ZkGRVj2ILUPK+Pb5
	 4+aeDr+BFP536bpDpKDb9EO0WtvELF3tEFfdne6/0l54ppGxp24kO4SM6Umos4QSnE
	 EWFvUzaG64URQ==
Received: by macsyma.thunk.org (Postfix, from userid 15806)
	id 6E1E92D7B9C1; Thu, 17 Dec 2026 10:44:22 -0500 (EST)
Date: Thu, 17 Dec 2026 10:44:22 -0500
From: "Theodore Tso" <tytso@mit.edu>
To: syzbot <syzbot+c9c72dac0af06fc4c94e@syzkaller.appspotmail.com>
Cc: jack@suse.cz, linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org,
        rkun422@gmail.com, syzkaller-upstream-moderation@googlegroups.com
Subject: Re: [moderation] WARNING: proc registration bug in
 jbd2_journal_destroy
Message-ID: <ayQC0ug7jnsMpB-S@mit.edu>
References: <6a6f4b62.13bfb6d0.1ecdd5.0270.GAE@google.com>
 <6b22be40.7c3e3350.2473ef.0000.GAE@google.com>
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
In-Reply-To: <6b22be40.7c3e3350.2473ef.0000.GAE@google.com>

On Wed, Dec 16, 2026 at 08:37:20AM -0500, syzbot wrote:
> Sending this report to the next reporting stage.

Um, this single line isn't particularly useful e-mail message.

I *assume* from the subject matter that this is referring to this
syzkaller report:

https://syzkaller.appspot.com/bug?extid=e413bb4c3ce26b8a056d

And it appears that there is reliable reproducer where a crafted file
system could trigger a warning:

https://syzkaller.appspot.com/ai_job?id=f27e9311-e123-47d6-8671-2b79ace11290

Cool.  Any reason why this should be considered urgent?

							- Ted
