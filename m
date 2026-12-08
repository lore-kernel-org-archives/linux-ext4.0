Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720187;
	b=L5ZeEblS/U4Rk3j2IdFOw7mHKDPLB3BC+XnmveJobhXVeGI5Jqd87Qk2KZB6PEnoEHe0
	 FrhAvO1FsCqTcJeLj5xErYeJitS0tP9MYoCHyUUeETSsAocI5lQfKWbQ1K2ne+x/Iv4WO
	 utyda2+O7rEyinT0sHhcOC1af4eZj08vGPaFms1VYtR6mJVTrm+wx/5g0LG3QWaZUF6zH
	 FmSmx3VlDY5SOVE7WTA7BfK2g/iJE/4AkrUIo9lSQv2zuk4c/ZWdWG/CQmw0FAayn1KCv
	 5EThG3h2/U/L+Fpg8iOCbW459ytds2sAhZP3YGjWb/pb7lH7pePM3o0MuQDcJ5LBgUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720187;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=aWyAI8oxTXyNOFLVk0OTDEH67k5wAnjEq6walWK9zIM=;
	b=E9lB3S5v8XsaSRkXIKL0G1X3wAboqi2taxRG1s+iLIQinVXBgQp3OQbgoZie3geP0Rqc
	 y0oa3ZVYZTiPPSmVCyM13oXSEtWmtpLixv6ih3GgMIOwplyejn5awdIP/5ZjvfeytnurM
	 BakIAQDrDf1tfIyOXnWGf8snPzINwsYYAYUraTvSj7JXl5STq+Ob5utiCZ0PvyXSb3dlV
	 r8m5H3NCJf0TqHRAsps0xIRQ3qxEotwowzO/NVzRLRt+nA0luxOPutRaMINMzLo09fv6+
	 x+Nt0jBO8cEvGbRi4l65l2MwpwFlVu1+m7xaXjexRpvW7TA6qcs5sFhjz+78zoNOD0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99596606A31D
	for <linux-ext4@vger.kernel.org>; Tue,  8 Dec 2026 08:56:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99596606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 24A8468D05; Tue,  8 Dec 2026 09:56:21 +0100 (CET)
Date: Tue, 8 Dec 2026 09:56:20 +0100
From: Christoph Hellwig <hch@lst.de>
To: Andrey Albershteyn <aalbersh@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, sashiko-reviews@lists.linux.dev,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	Eric Biggers <ebiggers@kernel.org>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>,
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com,
	dsterba@suse.cz, tytso@mit.edu
Subject: Re: [PATCH v21 03/23] fs,fsverity: add I_VERITY_BUILDING inode
 state flag
Message-ID: <20261208085620.GA32715@lst.de>
References: <20261207171031.147822-1-aalbersh@kernel.org> <20261207171031.147822-4-aalbersh@kernel.org> <sashiko-outbox-254754@kernel.org> <20261208071850.GA29145@lst.de> <axfDPJkhim0t5mU4@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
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
In-Reply-To: <axfDPJkhim0t5mU4@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Tue, Dec 08, 2026 at 09:52:34AM +0100, Andrey Albershteyn wrote:
> On 2026-12-08 08:18:50, Christoph Hellwig wrote:
> > On Mon, Dec 07, 2026 at 06:39:29PM +0000, sashiko-bot@kernel.org wrote:
> > > [Severity: Low]
> > > Should I_VERITY_BUILDING also be registered with TRACE_DEFINE_ENUM()?
> > > 
> > > I_VERITY_BUILDING is an enum constant in enum inode_state_flags_enum rather
> > > than a macro, so TP_printk() stringifies it literally in writeback event
> > > format files.  Without TRACE_DEFINE_ENUM(), userspace parsers such as perf
> > > and trace-cmd cannot resolve its numeric value or decode the flag.
> > 
> > Yes, it probably should..
> > 
> 
> well, none of these flags is registered, I would prefer not to
> include it

Oh, right.  Let's ignore that for now, and maybe do it as a follow up.

