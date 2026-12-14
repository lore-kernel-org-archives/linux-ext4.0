Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251431;
	b=TWiIKEMGyzpGZbbZWXDwgOw7+AC6ZwJ/VVxIFYG+uE8xESxfMzBbdFH+p2w+vrZTBcEW
	 +l3DlLBjKbtohA9U1Wlu2HGs6+wsugOxcR9Us+g0fCJAuEYct27Bj0Dy6+kiMbiYIYG4o
	 m8ufEFPofTdmt6l44WR/sfLWzGnVQCfYWrysKafIFULttmo9mCPH4wvjgh4DRP3OsWsIv
	 D5NKAFIeP8gPAkcdOQ4mcVO0quKfaIE/roV6MrcR82wHFZ8PwXM/QjOivofZPN4lGqLGV
	 f/u04zrx3cQU6QhsvGwHHmbe/GIyW1zvwWSz6+9OtuBHtI7Ou85Hg2Ss2uT9Y5Y04IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251431;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=g90aHOhqm07MOynqAUtLJH6781qbOdHHaq4+CBgnpn8=;
	b=ShQn598gLMM4YsGVfPuXn+JYDQxmbz9bYgGObPR8Q7J2JkFz0z8zWVy8KraBib4HjvlH
	 Hfn7Ejh9J0FLYW8B8PGjiy9A/HCpRyEKdmXCPawft+obS/qMuNWjWad6+cJeZcvXiLUe7
	 OG/7jJijcSlmA1amY0yBEex9Pb8InhR9TYERkJiaZDJ3WQ5P8K9mXKLwg4v7FI2GAG1VP
	 00cNnKxOp08nSlOiUbkB3WxxZIQ15mtfkanJsqm3V9qiLHhK/naDoWBD4WaMDl71h9imU
	 NigwicCclsRFQJI1PhQKj88q1p4Wukez7FLW4wcS+iQWeplEOLHleulAM4QRUpSYu4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IsYWCAMQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35058606A31D
	for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 12:30:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IsYWCAMQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CB7B1F00936;
	Mon, 14 Dec 2026 12:30:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797251430;
	bh=g90aHOhqm07MOynqAUtLJH6781qbOdHHaq4+CBgnpn8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IsYWCAMQMfMnwDrJcnzCPy8KvHh1SeSRCMW6OBCkoZwsGK9vO3BU1j0HUGNdsZNPd
	 FuJriL/2s0MXWHKjMj3+boTKNa0a7tOdnOioONm+hQ69RvuEHJt2MykEuU2OFfqRJX
	 84+rcefvb47SWv3zWBY6T8n6/2UrtluZLmUGpgTn6t4OqIH71dg4wxRgOWggXq/OGo
	 0Kf0GcFnOfwTizUpQULkkdKixfCa2GwB9VeYRN/QtAVj12n7T71JcRzpdeGxVKfFej
	 i0kFc648tzmALCZWuvY59Zs5tchEj39naH9Hat9aAlLMa+YP8lN4vvVGj7TwOQykhd
	 vMdwmFmV8Nwgg==
Message-ID: <sashiko-outbox-268524@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] ext4: set DQUOT_NOLIST_DIRTY at mount and remount
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xingyuan Mo" <hdthky0@gmail.com>
Cc: =?utf-8?b?b3BlbiBsaXN0OkVYVDQgRklMRSBTWVNURU0=?= <linux-ext4@vger.kernel.org>, tytso@mit.edu
In-Reply-To: <20261214121858.3245940-1-hdthky0@gmail.com>
References: <20261214121858.3245940-1-hdthky0@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 12:30:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ext4: unsynchronized RMW of sb_dqopt(sb)->flags in
  __ext4_remount()
--

commit 3952de5c84156f384a1994edafdba66909256420
Author: Xingyuan Mo <hdthky0@gmail.com>

ext4: set DQUOT_NOLIST_DIRTY at mount and remount

This commit moves the DQUOT_NOLIST_DIRTY flag update out of ext4_quota_on()
into __ext4_fill_super() and __ext4_remount(), setting or clearing it based
on ext4_is_quota_journalled().

> diff --git a/fs/ext4/super.c b/fs/ext4/super.c
> index 880f664d6c04b..0dd8d0be57229 100644
> --- a/fs/ext4/super.c
> +++ b/fs/ext4/super.c

[ ... ]

> @@ -6943,6 +6945,10 @@ static int __ext4_remount(struct fs_context *fc, s=
truct super_block *sb)
>  	}
> =20
>  #ifdef CONFIG_QUOTA
> +	if (ext4_is_quota_journalled(sb))
> +		sb_dqopt(sb)->flags |=3D DQUOT_NOLIST_DIRTY;
> +	else
> +		sb_dqopt(sb)->flags &=3D ~DQUOT_NOLIST_DIRTY;
>  	if (enable_quota) {
>  		if (sb_any_quota_suspended(sb))
>  			dquot_resume(sb, -1);

[Severity: Low]
Can this read-modify-write of sb_dqopt(sb)->flags race with concurrent
readers during a live RW-to-RW remount?

For RW-to-RW remounts, reconfigure_super() holds sb->s_umount but skips
sb_start_ro_state_change(), so normal VFS paths keep running.  When no
quotas are loaded and a remount adds or removes usrjquota=3D/grpjquota=3D, =
this
plain update flips DQUOT_NOLIST_DIRTY concurrently with unlocked plain read=
s:

CPU0                                CPU1
reconfigure_super()
  __ext4_remount()
    sb_dqopt(sb)->flags |=3D          __dquot_initialize()
      DQUOT_NOLIST_DIRTY              sb_has_quota_active()
                                        sb_dqopt(sb)->flags & ...
                                          <-- data race

This causes a KCSAN data race on sb_dqopt(sb)->flags without lost updates
or corruption, since writers hold sb->s_umount and the bit only changes
when no quotas are loaded.  Even with quotas active, every RW-to-RW remount
still performs a plain write while dquot_mark_dquot_dirty() reads flags.

Skipping the update when the bit already matches (or when
sb_any_quota_loaded(sb) is true) and updating flags through a quota helper
using dq_state_lock with WRITE_ONCE()/READ_ONCE() would eliminate the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214121858.3245=
940-1-hdthky0@gmail.com?part=3D1
