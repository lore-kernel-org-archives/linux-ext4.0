Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426532;
	b=QNaoh0OuHb9VTyfBPHLK/FdS2VGWRfWWeUJ7eXkmmiyBEHhkx2FuEBWq43EDhzgo3RXU
	 uWQAfwf7FPlc43hTx1Si27/eiRH25Ym4AgNb1gvemFnnw9NEGFEPfBTk1t4q16p/6bLfw
	 eWIBTOL+owFGbHTxmBYemyg1rpbpOE22lDjfSgfQ58tJYI38r2FjOoJvaBomyivSreT9O
	 L7qh/q3v7EwFxrthuIMKHdT0f63qtWCpTpds6jOwmqadqCEepAlgDr8Bhq2/EtA4f/RCh
	 Cylaf2JmWqYKrxJiCcQjIzcMp/Ib9pv+cySK9wkh7DYDiTb7LhA9dM2odNdyH6/EWrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426532;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=M//Dna/BvznXAspPOR159XX5BYrJgQz9QT/jCO596gk=;
	b=AsuumB4UfXVVRtn3aBajruMSw82pMSsJwn+93P8ezomP/Q2P+qG8GviCIzjrOWkt1IAK
	 wijbMfZzqVMVGew1d6ykjVGh8K6xBwLKkmThVPqttS1u37vobE8/FuzVGSoAYp3CsEEAT
	 jsGbe9jR6+QUZ0rBbrcT3KTWO315apF52m4eRV8D6SfxfQz2nyiOgeQFrraDuMx4gXjLh
	 Yaf8VCm1ZZqp4uXxSpBWIlmUP5S1iwH/uwmDnLQQxAdN16Nd7DSVu8pEzELHbeRPsScOa
	 fyJiSIsvhwRk+I5VzxzAanNGnVDdoAFW0duajrE/7LWTVdzOYT+Flju0zwtGX0cll2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="syHs/q9X";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEF08606A31F;
	Mon, 28 Dec 2026 02:55:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=syHs/q9X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E8351F000D9;
	Mon, 28 Dec 2026 02:55:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798426532;
	bh=M//Dna/BvznXAspPOR159XX5BYrJgQz9QT/jCO596gk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=syHs/q9X1U5NF7uhlQ2LVHT7TNEv41k2fJLiNtzRoGlWHUGYz1bQb+1FwFljs/knO
	 PBqLZnkrzfOGB6EvGp8P9DvDG3LU/0lj1kXY6nH9z0dI5VQ70VrEpOhSPfRXI2xe5A
	 FbiM73jdh2wm7ZJ2pLkkF+17b7fddFfgC2/GLW6I=
Date: Sun, 27 Dec 2026 18:55:31 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Jan Kara <jack@suse.cz>
Cc: Joseph Qi <joseph.qi@linux.alibaba.com>, Theodore Ts'o <tytso@mit.edu>,
 Heming Zhao <heming.zhao@suse.com>, Mark Fasheh <mark@fasheh.com>, Joel
 Becker <jlbec@evilplan.org>, linux-ext4@vger.kernel.org,
 ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org, Kun Hu
 <huk23@m.fudan.edu.cn>, stable@vger.kernel.org
Subject: Re: [PATCH] jbd2: guard j_sb_buffer in
 jbd2_journal_update_sb_errno()
Message-Id: <20261227185531.db33e70d36d8ff4c246c144f@linux-foundation.org>
In-Reply-To: <a7iwna3c5e55ym45huocja3ppkirkxb7norybk2uhloak7mxyd@l3e4353savv5>
References: <20261219024256.504843-1-joseph.qi@linux.alibaba.com>
	<a7iwna3c5e55ym45huocja3ppkirkxb7norybk2uhloak7mxyd@l3e4353savv5>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 21 Dec 2026 15:13:18 +0100 Jan Kara <jack@suse.cz> wrote:

> > Return early from jbd2_journal_update_sb_errno() when j_sb_buffer is NULL;
> > there is no superblock buffer to update in that case.  This also covers the
> > ext4 caller.
> > 
> > Reported-by: Kun Hu <huk23@m.fudan.edu.cn>
> > Link: https://lore.kernel.org/ocfs2-devel/0FA09DCE-DC1E-4E56-A460-4E540C82A3AE@m.fudan.edu.cn/
> > Fixes: f6f50e28f0cb ("jbd2: Fail to load a journal if it is too short")
> > Cc: <stable@vger.kernel.org>
> > Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
> 
> This is OK as a quick fix for stable so feel free to add:
> 
> Reviewed-by: Jan Kara <jack@suse.cz>

Thanks.  I believed Sashiko and switched the Fixes: to

Fixes: 62ec1707cb07 ("jbd2: replace journal state flag by checking errseq")
