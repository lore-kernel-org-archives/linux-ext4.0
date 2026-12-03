Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292073;
	b=SuN4N/LSqiD3L11lkXdtdc7YVZB5wPdIxBQLxCGKHJuY7mceLq3xb7oEEydHSn1M0OIM
	 A9NuwL/azgoSj2E3Jmabu3C5Z5Ouhctxpg05k1W6eYm2fk07Jy31AKEQqlLtqp5M112UD
	 q5aPjL+bgP9tggwa4adN6yrYz21PqOjJya32JD7KiLakt4J1htz2euPDEnDs1eDHEZLeF
	 kQzcrnYbv+IeOz6LwmYAOIUpqkcVqoOWwv3bjRplizSVX3RfB6rmn1lnFHzYyVbVjP1Ne
	 AFGL44pMJNBz/VzI0KKHPqRW0XtNVWhZkOBEPJAjUTTX766MMLHwbxNzz6hhISd/IVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292073;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3K/x1O/Z4YTvk/POjoqNiV/OW+mmfpaz2r5b4rd7HY0=;
	b=dfypDKmVCB4w31UI+J3tpLOCaz3C3hIWciUqWoRK23gcnrvbX89DTanLdaGOITbn8hd+
	 Tv8OWl/HeP6qI18tFOYZ7i/6wU++B8k3XgqKsenFrzPOJvwO7Gb5kmd0wLEALHohodePW
	 OQjfWTcVEvdZLlXkz1ZkqFJfz2RinFSs1ioZyW9GnTSONMI89/sv+Y69HFX9cpFIknUZQ
	 9r33iWup6O6HHWdW0mlE3BDH7Nwdr+NHTIAbAfwb8zgjsmzS1NdR94ajEb9/ziLfNBbfT
	 llbxwt85HHhuIR4aOqCWmaZtPoJvOzFOdfgHGhoYfMyjqMJxpZVO9/OKXH588W9ORag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RYQ5J1DU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2085A606A322;
	Thu,  3 Dec 2026 10:01:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RYQ5J1DU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52EDE1F000C1;
	Thu,  3 Dec 2026 10:01:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796292073;
	bh=3K/x1O/Z4YTvk/POjoqNiV/OW+mmfpaz2r5b4rd7HY0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RYQ5J1DUaclp6aN+3mr7ddBcR9e2ktrnE0ZbCg8kMICLl5cOnjDZjznljT5UgEphr
	 sAXlCSFIzv6O4c0StBLM7/GbbDgdZlFsL1jk20hp3MggGn/XStQHgE7Xg4++MjuZ0n
	 ACvHxiVRGG0Jna/YtTI3Gch0trHtknOwUmb7ndETQnlTbQ04S2+z6Q4zetZvFX+Aq4
	 9aaJo0RW94klMBF3d5qWSJkHLGK0gmEfd4/kHG8BShmkxuN+qyPiIrFiXuWEBD41qy
	 QYPyx6OChXbcBRPff5WwNjKa/22W1XXyJB+Zb702grGjHRX1FlmRxTMH9jknYNQhEn
	 R4o8+y8eZ7zbg==
Date: Thu, 3 Dec 2026 11:01:08 +0100
From: Andrey Albershteyn <aalbersh@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Andrey Albershteyn via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>, 
	linux-ext4 <linux-ext4@vger.kernel.org>, Eric Biggers <ebiggers@kernel.org>, 
	Christoph Hellwig <hch@lst.de>, Carlos Maiolino <cem@kernel.org>, 
	fsverity <fsverity@lists.linux.dev>, david@fromorbit.com, Christian Brauner <brauner@kernel.org>, 
	"Darrick J. Wong" <djwong@kernel.org>, dsterba@suse.cz, tytso@mit.edu
Subject: Re: [f2fs-dev] [PATCH v20 23/23] xfs: enable ro-compat fs-verity flag
Message-ID: <axE4jOJwUJY5qJfA@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
References: <20261202165653.767961-1-aalbersh@kernel.org>
 <20261202165653.767961-24-aalbersh@kernel.org>
 <sashiko-outbox-246316@kernel.org>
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
In-Reply-To: <sashiko-outbox-246316@kernel.org>

On 2026-12-02 17:17:35, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] xfs: XFS_SB_FEAT_RO_COMPAT_VERITY enabled when CONFIG_FS_VERITY
>   is unset
> - [Medium] xfs: missing XFS_SICK_INO_FSVERITY clearing in xchk_inode()
>   and repair
> --
> 
> commit 5ecf493df61beb05b9242fc3c51aecbbc49d52d6
> Author: Andrey Albershteyn <aalbersh@kernel.org>
> 
> xfs: enable ro-compat fs-verity flag
> 
> This commit adds XFS_SB_FEAT_RO_COMPAT_VERITY to XFS_SB_FEAT_RO_COMPAT_ALL
> so that filesystems with the fs-verity ro-compat feature flag can be
> mounted read-write.
> 
> > diff --git a/fs/xfs/libxfs/xfs_format.h b/fs/xfs/libxfs/xfs_format.h
> > index 2cb375bdbd76b..16d6e8931df06 100644
> > --- a/fs/xfs/libxfs/xfs_format.h
> > +++ b/fs/xfs/libxfs/xfs_format.h
> > @@ -378,8 +378,9 @@ xfs_sb_has_compat_feature(
> >  #define XFS_SB_FEAT_RO_COMPAT_ALL \
> >  		(XFS_SB_FEAT_RO_COMPAT_FINOBT | \
> >  		 XFS_SB_FEAT_RO_COMPAT_RMAPBT | \
> > -		 XFS_SB_FEAT_RO_COMPAT_REFLINK| \
> > -		 XFS_SB_FEAT_RO_COMPAT_INOBTCNT)
> > +		 XFS_SB_FEAT_RO_COMPAT_REFLINK | \
> > +		 XFS_SB_FEAT_RO_COMPAT_INOBTCNT | \
> > +		 XFS_SB_FEAT_RO_COMPAT_VERITY)
> >  #define XFS_SB_FEAT_RO_COMPAT_UNKNOWN	~XFS_SB_FEAT_RO_COMPAT_ALL
> >  static inline bool
> >  xfs_sb_has_ro_compat_feature(
> 
> [Severity: High]
> As reported by Christoph Hellwig on v18 [1], should
> XFS_SB_FEAT_RO_COMPAT_VERITY be excluded from XFS_SB_FEAT_RO_COMPAT_ALL when
> CONFIG_FS_VERITY is disabled?
> 
> Allowing read-write mounts on a !CONFIG_FS_VERITY kernel lets online scrub
> and repair run with fsverity_active() stubbed out to false, and
> xrep_dinode_flags() skips clearing XFS_DIFLAG2_VERITY on realtime or zoned
> inodes because of its IS_ENABLED(CONFIG_FS_VERITY) guard:
> 
> fs/xfs/scrub/inode_repair.c:xrep_dinode_flags() {
> 	...
> 	if (IS_ENABLED(CONFIG_FS_VERITY) &&
> 	    (flags & XFS_DIFLAG_REALTIME) && (flags2 & XFS_DIFLAG2_VERITY) &&
> 	    (xfs_has_zoned(mp) || mp->m_sb.sb_rextsize > 1)) {
> 		flags2 &= ~XFS_DIFLAG2_VERITY;
> 		if (xfs_has_verity(mp) && S_ISREG(mode))
> 			ri->zap_verity = true;
> 	}
> 	...
> }
> 
> Because xfs_dinode_verify() rejects that flag combination whenever
> xfs_has_verity(mp) is true, xrep_dinode_core() logs and commits an inode
> buffer that trips the write verifier and shuts down the filesystem.

Right, I wanted to still leave it mountable RW as these fsverity
inodes will not be possible to open, but sashiko correct here that
it will not work with xfs_repair.

I will make it RO without CONFIG_FS_VERITY.

-- 
- Andrey
