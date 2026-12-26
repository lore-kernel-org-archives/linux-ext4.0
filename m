Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798275966;
	b=bonTVwyDgbnfNnWwD/K/f1Ijh5SGdg4MwOMR2u4+437MNN5S9FCT5ZgJHVGTaak3KZSO
	 a3b5MPl1YD0eDW3ICjHW1MA4jDLB/lRkQx+vUfx/rrXCwF4NuSw/E8xdk6iEYcSNOeK0Z
	 TeHxBAH9Tr4f3hNaM80vkIGMaIBIGDOLQm8EyBUjvUxyx1vjZNElE/dP2YY9oiRvLGadv
	 7qjxHjqMOYJl82UhVgMNAFG69Ax42xdKKa597exfkGboO8nraIcnSolZgrHTy6PpUf2Gi
	 6a2a/V9Pa5BPap9S3Q71H96liOLY+3GqkDMZDIslMIXBlvwc2dtu1EvZpD1cORTzj5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798275966;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=k6ngKwihY1Nrp1QfteEr0LZ+iqR9zOxl565AUoYWVCU=;
	b=sZmSOGhA/XbMPHuuLDWSrpizEh5XO9/nf9Iosn+VRl9ejGqRN5KTlD7aWKS7xPMQbam4
	 TI89CYXa8EEiHTWTev8y539RxG74U96BhWoVAn47VfwSOSLgcE8hrzFwkw5sBl+HJIEuH
	 NeiFrvWSHVTOO+Yidct/kKRMTvGnfhuLbI/znr7nVqijJAqUkyOv+YXOdYzM1Rw7N8lCp
	 ZVUxPlYvuASeKJAwMEPXFEDsau9MEG/Sn2cFcOVs/HUnMIysKXo7LkukHZrFAV+yoFK2P
	 37cZD8YhdtFgreDE5QxoqWcXTQvjTNs+6tYEhp5l5CNV6EJQbzN2w3omVPhX57jUEOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RydykuvX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3ADF606A31A
	for <linux-ext4@vger.kernel.org>; Sat, 26 Dec 2026 09:06:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RydykuvX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54E171F000D9;
	Sat, 26 Dec 2026 09:06:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798275966;
	bh=k6ngKwihY1Nrp1QfteEr0LZ+iqR9zOxl565AUoYWVCU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RydykuvX1omKITYMf887WN0PcMnliNsr0DFMMvAAoWPrKySAcMRJos4BgPwcSTOtc
	 T58IP45sWMELGEF46qbxigqFanVBnjtMNaMojAuTLSTQrDmvOxIHqjcieEXUw/5SUa
	 9et7ND0SiKz+Z8CFC3W8WKckaT7GIHhzzI5Cza0HhsMcgz+qddmNwdLutdqDFCaWso
	 4M+MbZDibMETMpvhEfdbqlNZdxQcFLpdloVU6p+0+3cb9uoEBrxwjMXQP8JxDMU2IF
	 6WBKi3i1q9ZprshkaWSWY2qZnPLhTJmgevC52Dt93D6U2B8Y26Mc8CaNV1WZcqim69
	 vhEojHSrAG05w==
Message-ID: <sashiko-outbox-288776@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: fix fast-commit range tracking for hole punches
Reply-To: sashiko-reviews@lists.linux.dev
To: "Y.f Chu" <yifeichu24@gmail.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261226085140.2926933-1-yifeichu24@gmail.com>
References: <20261226085140.2926933-1-yifeichu24@gmail.com>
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
Date: Sat, 26 Dec 2026 09:06:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ext4: ext4_punch_hole() passes inverted range to
  ext4_fc_track_range()
--

commit f90974de64a6fc001673a5dea633b7e4b32b4cbd
Author: Y.f Chu <yifeichu24@gmail.com>

ext4: fix fast-commit range tracking for hole punches

This patch changes ext4_punch_hole() to pass (end - 1) >> inode->i_blkbits
instead of end_lblk as the end block to ext4_fc_track_range().

> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 07a62d8569d31..35d961f057471 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -5451,7 +5451,8 @@ int ext4_punch_hole(struct file *file, loff_t offse=
t, loff_t length)
>  				      EXTENT_STATUS_HOLE, 0);
>  		up_write(&EXT4_I(inode)->i_data_sem);
>  	}
> -	ext4_fc_track_range(handle, inode, start_lblk, end_lblk);
> +	ext4_fc_track_range(handle, inode, start_lblk,
> +			    (end - 1) >> inode->i_blkbits);

[Severity: Medium]
Can this pass an inverted range (start > end) to ext4_fc_track_range()?

start_lblk is computed with EXT4_B_TO_LBLK(), which rounds an unaligned
offset up to block B + 1, while (end - 1) >> inode->i_blkbits rounds down
to block B.  For an unaligned punch to the end of block B (such as a punch
to i_size where end is rounded up to blocksize), end_lblk <=3D start_lblk.

That skips extent removal, yet ext4_fc_track_range() is still called with
(B + 1, B), whereas before this patch it was called with (B + 1, B + 1).
When no range is tracked yet, __track_range() wraps i_fc_lblk_len to 0, so
the partially zeroed block is not tracked as the commit message claims.

If another range is already tracked on the inode in the same transaction,
__track_range() widens it across all untouched blocks in between.  During
commit, ext4_fc_snapshot_inode_data() then emits redundant TLVs or aborts
with -EAGAIN/-E2BIG and falls back to a full jbd2 commit.

Moving ext4_fc_track_range(handle, inode, start_lblk, end_lblk - 1) inside
if (end_lblk > start_lblk) tracks only the removed extents and guarantees
start_lblk <=3D end_lblk - 1 < EXT_MAX_BLOCKS.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226085140.2926=
933-1-yifeichu24@gmail.com?part=3D1
