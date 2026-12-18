Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591278;
	b=JQLj6ihh7Y+rsJe+7bsX/NpX6hVOT9TDWCBM818OllFm6zphuxyqUIkK5Pi3M0H9ZeWY
	 imoLmX2NFepcyQTGAw/08VgOFeUM7fDEzMWcjw2Uau/uj4uCkG8WHbZYT+A9k4Rj/eb81
	 p077jeSGHMTkMRvV0rqFT56zFmM2MnAW79t4EGmRc4LIRtVGAFDABodIozjh/kMMjHWoE
	 2Mf8LQIyRFySm5PZ6sw0HPLWrE3JmIsmi5/lPUkjXXPrc5juBTzgoYHmi35inxWlEPgUI
	 sEE6CSsh5CI7Wp44UPW+kKx+VmgAPomGWlnV29VF/fW0S07KCWpzuDBkBGJtdCzw+mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591278;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=a1V8IQaWYXcBGgz8Pzfg6th1QR/dUqIdZiRpGcBR79I=;
	b=jmOmgahPkbMaeatc/wn+i3Nr2f3Iy0fMlf0PNq28xv0MlwoL2jvomacKb85YPzUwC3AA
	 B64y+D4atKZ7/wnXKQewnxEtxWrSVDuKFu4UKBEj9bhFlcT3o9F7H7MjpNL9xreyyt5YX
	 hrxX+HUGR6ERy1KHy3mK+7ovjvBD2+6r+CJj+EG1UCFRCqbT0e4cquXn4cyNU0OhSgCIW
	 crmQlc24Q9QBCG2IbWr/Kz5CTzHBMXOnw4Chv5y+T+0RCEhflLuNlM6Z+FtgjnUwNwcPy
	 Y0RM6bJWu2xXET0K9enPF6tvmyGrgKaIgLwm8On0OpPyNImlpu2xs9XSgmwmL6biUHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AVPAY9hQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5142606A32D;
	Fri, 18 Dec 2026 10:54:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AVPAY9hQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B34991F000D9;
	Fri, 18 Dec 2026 10:54:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797591278;
	bh=a1V8IQaWYXcBGgz8Pzfg6th1QR/dUqIdZiRpGcBR79I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AVPAY9hQfT0WemW9qQN76PJBzpsUc1THt2ES7ff1OX53Zi5ZG3CI2EwtSJc8DKVRH
	 UJj6agnTM6jLYgb+z/OAcKGzV4U8hm6htkxhC/SRPTPH1Gfk2vQcCzI528AcIKLNAS
	 xSNOreMo9uggj4563AMOMcMOctnoQWyoWYh4BAGjLtiK8cbK2B0cFdWPo1DPnHCTnV
	 HkiftmdwIlL2lKDuG34i+gSB9FPstj8gsABS6dYqfefzaka3Vvb46984iJ0U67j1/M
	 Tq/RWJqCYkQd2oH5fghWM62I3aSBhuNznOSLJS0L2BUJtMYceUWJQ/j11ar75nU2FO
	 g9oBxQ8CeaBTQ==
Message-ID: <sashiko-outbox-277370@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/11] nilfs2: report the direct I/O alignment
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chung-Wei Lan" <zwwe1f@gmail.com>
Cc: exfat@lists.linux.dev, linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261218101202.241119-10-zwwe1f@gmail.com>
References: <20261218101202.241119-1-zwwe1f@gmail.com>
 <20261218101202.241119-10-zwwe1f@gmail.com>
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
Date: Fri, 18 Dec 2026 10:54:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] nilfs2: nilfs_getattr() reports STATX_DIOALIGN despite no DIO
  write support
--

commit 47ba9c86112adeeecc804aae75598c78cb1fb50e
Author: Chung-Wei Lan <zwwe1f@gmail.com>

nilfs2: report the direct I/O alignment

This commit adds a nilfs_getattr() callback for regular files that calls
generic_fill_statx_dioalign() to populate STATX_DIOALIGN attributes.

> diff --git a/fs/nilfs2/file.c b/fs/nilfs2/file.c
> index d1bf52b003497..9baad1b8654f2 100644
> --- a/fs/nilfs2/file.c
> +++ b/fs/nilfs2/file.c
> @@ -190,8 +190,20 @@ const struct file_operations nilfs_file_operations =
=3D {
>  	.setlease	=3D generic_setlease,
>  };
> =20
> +static int nilfs_getattr(const struct mnt_idmap *idmap,
> +			 const struct path *path, struct kstat *stat,
> +			 u32 request_mask, unsigned int query_flags)
> +{
> +	struct inode *inode =3D d_inode(path->dentry);
> +
> +	generic_fillattr(idmap, request_mask, inode, stat);
> +	generic_fill_statx_dioalign(inode, stat, request_mask);

[Severity: Medium]
Should nilfs_getattr() advertise non-zero STATX_DIOALIGN values when
nilfs_file_write_iter() unconditionally strips IOCB_DIRECT and falls back
to buffered writes?

STATX_DIOALIGN represents direct I/O support for both reads and writes;
when a filesystem supports direct reads but forces buffered writes, as in
f2fs_getattr(), it reports zeroed alignment fields instead.

Advertising non-zero alignment misleads userspace callers and causes nfsd
(nfsd_file_get_dio_attrs() -> nfsd_write_dio_iters_init()) to split
unaligned writes into separate buffered and IOCB_DIRECT segments that
nilfs2 then executes as buffered writes anyway.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218101202.2411=
19-1-zwwe1f@gmail.com?part=3D9
