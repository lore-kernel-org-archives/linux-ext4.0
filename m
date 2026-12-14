Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238853;
	b=luWdsqlAAwZX//RLIwULzuXMGQd70Xzuf2b0YMbSBZTH1cwoA0rei4fcwjJPx2ehCfih
	 X4r1ns5ELakru9yNvE8tW1fhBw+B9ZA7zDmO0EwndDD1dIzK6imUsaoJJyGhx+OqMlp9T
	 A8hAHLNurl0r3CkqsHagy3cv/hOpO+I5N7gd5OO51vWAxZy1TAqh/hj/fP99BIXTBzl4j
	 +Dw01aI42EID0B/J6TQN7wauYFNLO+3m3hMmo0fJg/mR0dhAxzjd8/+dol867NPgfnqg1
	 9vjHmqNE0K7Wke3AAxAiFf7jJ3RH/VrIoMnrFVi3Z8lRpNDwa1yjyBQO6VMdQ3nhsFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238853;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rdq1tbht9E3sjzzgmdUxTplfcVSfk5qZ9LAcriwF25U=;
	b=Vk9yBm4Vw1spqRD1QawoytRsfp6w5q1CNgtyDSnu3ISPiSsvynBUVTJgVaq1QETqxjZM
	 /+nHdHt734oYCkCl8rsFj3qKAtjmjiBk+pNvjUXlsXwXi0vYJCoTjtIPnDKKPTlUGEfD8
	 74SKxnWYJCoPjgyglIvAcQ3sRvkIBHtzjJT34xUoZobYyyHxlVwkZZKzrFX8dVSW7LgCP
	 eWXQYOoVOq+uZfwWGQ9nvs6KPLCA1ySoD9BBS7w0P7QCrMH7dTNP1/AHDALvd9aD0BZDT
	 Zlx7PLXT/l1CvyuyANUfNteRYEzAFjYpo8fi5F3zWY5p9P1s4AMkG3R6qWDSdNiXKHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bZgaximp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 408A9606A338;
	Mon, 14 Dec 2026 09:00:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bZgaximp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CA7B1F00936;
	Mon, 14 Dec 2026 09:00:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797238852;
	bh=rdq1tbht9E3sjzzgmdUxTplfcVSfk5qZ9LAcriwF25U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bZgaximpEk6WgEuz39pBhKLeq0MLRRgk7z0ZsTK7dCxz3ddWy2sHiOZmQKiZF7s8L
	 yCTjrTt14/Ar8efoYARkxAM1JWxJuoiVzSG5UFWs5T9Ho4kZjOxIjMSn+/HFK0aA6i
	 hfubmUul0agN4zXTYEkDUfllvqlyHN6823Mtexv02t4mFY8svoNmRniaxEdF6lUNE1
	 aqwcQYn0mPM7KcIsm7hLR2qRjYQD7Aa2oAhUAowC1E22eZ3j6l2Jvslpjh/gZ8hkYA
	 FGKd1Kp9zHuSbJYA4kd11ZEcmEYI2q8JUnXwMyARttsw6SQ82wdQMmDmLMCU8+/vWL
	 7CfuWDLejjAEg==
Date: Mon, 14 Dec 2026 10:00:47 +0100
From: Andrey Albershteyn <aalbersh@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: sashiko-reviews@lists.linux.dev, 
	linux-ext4 <linux-ext4@vger.kernel.org>, Eric Biggers <ebiggers@kernel.org>, 
	Carlos Maiolino <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>, 
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com, "Darrick J. Wong" <djwong@kernel.org>, 
	dsterba@suse.cz, tytso@mit.edu
Subject: Re: [PATCH v22 22/26] xfs: add fs-verity ioctls
Message-ID: <ax-u5j4Tz3xsrAOX@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
References: <20261211233232.76047-1-aalbersh@kernel.org>
 <20261211233232.76047-23-aalbersh@kernel.org>
 <sashiko-outbox-264766@kernel.org>
 <20261214083226.GC9272@lst.de>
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
In-Reply-To: <20261214083226.GC9272@lst.de>

On 2026-12-14 09:32:26, Christoph Hellwig wrote:
> On Sat, Dec 12, 2026 at 12:16:09AM +0000, sashiko-bot@kernel.org wrote:
> > > +	case FS_IOC_ENABLE_VERITY:
> > > +		if (!xfs_has_verity(mp))
> > > +			return -EOPNOTSUPP;
> > > +		return fsverity_ioctl_enable(filp, arg);
> > 
> > [Severity: Medium]
> > Can exposing FS_IOC_ENABLE_VERITY race with pNFS layout commits and persist
> > a stale desc->data_size on disk?
> > 
> > A pNFS client can hold an active write layout while inode->i_writecount is
> > zero, so deny_write_access() succeeds.  enable_verity() then snapshots
> > inode->i_size into desc->data_size and computes the Merkle tree parameters
> > before locking the inode or calling xfs_fsverity_begin_enable():
> 
> Yes, this probably needs to break layouts.  With the inode locking
> in the core fsverity code this would need a method if we actually
> want to break them, alternatively we could just refuse the fsverity
> enable with an outstanding leases.
> 

I already break layouts in xfs_fsverity_begin_enable() but this
seems to be too late. Although, data_size doesn't seem to be used for
building the tree, so i_size reading in common code could probably
move under the lock which should solve this race.

-- 
- Andrey
