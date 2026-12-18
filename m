Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589724;
	b=kM1VDby/S8uIJbBWfAdz06PtrwVjJoJ88q6Im6F72f7pLB90TtugVBxJZOOfohXv0z6e
	 oK3swAC/iEX1EQAStEPz5Km6wvtsUIShG0Ig1WWRmsHAWgMKuVwZ20nK8dc77F+1W4Yi2
	 RZY9QKBW1q1n2xjNfjwpRNZNVPo3A4uNAS3TSpwHXZSxOMuweZKaXNt+F2puj1n6wsnRl
	 hvQ4JhXCDBHkELuzdjEZXPrnYXlYUQW/KiCX1T+eQZ25T65rxaYZRBuufU3qLsamD17qx
	 Fpb2pAg8TAguAxDokFjc8QmNDdlyevnIZeCOIpde7ApuIvIn2c4G9vwTlXYWy6IGbHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589724;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uE9TYCf7MY0/5++i2GHh3KIQ96fzzNYzO+dpzCdsT1M=;
	b=eghmqx9N2ZbNWasBnltRI8WEt+zreEwuawN4Vw0AYQsoCK/Dut5fL88PTrxgw34N0i+3
	 nXZlh3xZDCzke7Aui9FJ+tB8g1dsrYLGVW9e0KMasCnb2TN/vpb1xlF75W9ZgEwOBkj9h
	 MJP/bp7NkKg+DA0TiGRXV2rQq9AqyW2eH2QikXPV5lSRkZp0wSrJu8+WPpZ2wJgIKBMvK
	 0+yKMZ8FfWbk/2ZFbRENciLxc/iMkiKAw7bhqazSoH7d4k9489Mlh/CVPGiysksH/N5e5
	 BlhqHhYljR2RdIjNIpPaRZKbEeW+MfBWbLH1Iybw/sqEcvWSl7DJS33kTg8TJQvOafw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mz2WHF7H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90D9C606A32D;
	Fri, 18 Dec 2026 10:28:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mz2WHF7H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 132531F000D9;
	Fri, 18 Dec 2026 10:28:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797589724;
	bh=uE9TYCf7MY0/5++i2GHh3KIQ96fzzNYzO+dpzCdsT1M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mz2WHF7H+S9MuJ2IWwmO3jXxK1JlrX1f5OjT/5jiLHjzv0KQXTf7U4vJ8EHj/q8zt
	 rZ59LvgUZvOqFoYCtLP3uIH/d+vJ280su1GRA+orth+svFjGE41k3ao0mHFt7aSVv2
	 m20yCrbJvgiKK6xeQtUiJdGFi+BaVnyx1fq1khDRC8AwjVVwDKsEXCyGlvMYLlF3Sn
	 bp1XEHy5x4Yks5/wQ9b14Vr1ACXsVU7ohNJOTP6jdW7QU/y7hzOYDTMeSEsTDN51yg
	 gbkTlVA7MsPvpkzdsEHqAXzy2t62xjlPUFkWmbJNfoNh8j7rfnOl2lBToyv7At/vzp
	 U324ve4O10g3A==
Message-ID: <sashiko-outbox-277314@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 02/11] affs: report the direct I/O alignment
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chung-Wei Lan" <zwwe1f@gmail.com>
Cc: exfat@lists.linux.dev, linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261218101202.241119-3-zwwe1f@gmail.com>
References: <20261218101202.241119-1-zwwe1f@gmail.com>
 <20261218101202.241119-3-zwwe1f@gmail.com>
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
Date: Fri, 18 Dec 2026 10:28:43 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] affs: affs_getattr() omits STATX_DIOALIGN on OFS regular
  files
- [Medium] affs: affs_getattr() checks unlocked sbi->s_flags instead of
  direct_IO
--

commit aab77e51d68f003d40b5dd36e235c8267716de1e
Author: Chung-Wei Lan <zwwe1f@gmail.com>

affs: report the direct I/O alignment

This commit adds an affs_getattr() callback for regular files to report
direct I/O alignment via generic_fill_statx_dioalign() on FFS mounts.

> diff --git a/fs/affs/file.c b/fs/affs/file.c
> index 23e088a7ed4fb..0774cf7401f91 100644
> --- a/fs/affs/file.c
> +++ b/fs/affs/file.c
> @@ -1012,6 +1012,20 @@ const struct file_operations affs_file_operations =
=3D {
>  	.setlease	=3D generic_setlease,
>  };
> =20
> +static int affs_getattr(const struct mnt_idmap *idmap, const struct path=
 *path,
> +			struct kstat *stat, u32 request_mask,
> +			unsigned int query_flags)
> +{
> +	struct inode *inode =3D d_inode(path->dentry);
> +
> +	generic_fillattr(idmap, request_mask, inode, stat);
> +	/* OFS has no ->direct_IO, only FFS can do direct I/O */
> +	if (!affs_test_opt(AFFS_SB(inode->i_sb)->s_flags, SF_OFS))
> +		generic_fill_statx_dioalign(inode, stat, request_mask);

[Severity: Medium]
Should affs_getattr() still set STATX_DIOALIGN in stat->result_mask on
OFS regular files when requested?

Under the STATX_DIOALIGN contract, a filesystem that supports it
reports unsupported direct I/O on a regular file by setting
STATX_DIOALIGN in stat->result_mask with dio_mem_align and
dio_offset_align left as 0.

Skipping generic_fill_statx_dioalign() without setting STATX_DIOALIGN
leaves userspace unable to distinguish an OFS file without direct I/O
from a filesystem that does not implement STATX_DIOALIGN at all.

[Severity: Medium]
Can checking SF_OFS in sbi->s_flags instead of
inode->i_mapping->a_ops->direct_IO falsely report direct I/O alignment
after a remount?

On remount, affs_reconfigure() sets sbi->s_flags =3D ctx->mount_flags
with SF_OFS cleared, while cached OFS inodes keep affs_aops_ofs
(direct_IO =3D=3D NULL).  affs_getattr() then reports nonzero alignment
even though do_dentry_open() still rejects O_DIRECT with -EINVAL.

Also, vfs_getattr_nosec() calls affs_getattr() without sb->s_umount, so
reading sbi->s_flags races with affs_reconfigure().  Checking
inode->i_mapping->a_ops->direct_IO matches do_dentry_open() and avoids
both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218101202.2411=
19-1-zwwe1f@gmail.com?part=3D2
