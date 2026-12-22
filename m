Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965127;
	b=PYMq3qVRcF/WVhGLtfuzDErUWzI6cyNV1HdQjXVuiRI3uNXSJRiJXVGZ8/C8+dnBnE0c
	 PRi7rl2RSiXKZe2ipOxWil45UriiPqcGeGV9ThZ7CIv6U3Rfy3BpestuvFNvPdSNsTMdw
	 +Fp09pNKhPK4fZdBv4tsaWMMT+CTt29sYWC249E52OvZfTM9pqL+YN2C5OrPDyeBijavb
	 kbdb/vHxFR8K3Ef4/asypzQ6VKkU3i6wO+NfgO6POdG4D/JsMGfpmD6jQEPSEqpEdk5UC
	 0nLVJ++kEqP3EoF37puqxc5RFT8rKc44Xtwh9dMmK48ukx5KahToDkC5SG2HHb1uZPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965127;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YOgvVEmpBKtb6G8s93oa/CuufezQ2danmbJS7R5X8YE=;
	b=D4oeV9wr2POLtHtOEuClVPtHp1i9i3RLmRsl+kw4Xg7la5RfZMfi5P96Kp8gA/rtoXYo
	 0uXAGsfd4T9aZ0T4JFQfYHy8BXTMcfCmDiDlnXSHzqvmJpr0kiOA2zSl8pNGpTDtbJYYA
	 wMWzQCkoZ7kXsLeua8Zp+oSUBtK1UWq0kZLrmJHwcXOIkF2WP3PXagjpRujsH4KFOviHQ
	 bTUDrCeTIoGH3vVQAFguHSbVfGEz3V9BfGGKWZhZPVR3RBnYl9Po4g2twUYu0/8TCzQ2l
	 M/muFM7KGMP2PjRmBYd1Cy3zoD+xS1AQD4iJDm0ay7Bu/F+Mk/fk9iy48GUtYF89p8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HQE03Rd/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F11E606A31A
	for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 18:45:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HQE03Rd/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE0711F000D9;
	Tue, 22 Dec 2026 18:45:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797965127;
	bh=YOgvVEmpBKtb6G8s93oa/CuufezQ2danmbJS7R5X8YE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HQE03Rd/G3xNQ2JXKhNQTOfKEEXWt185O5/52mYOFuRSG34u/aAtXcEP6tHq8gV26
	 isqURKRW0+B0gcXwEw2L8FF6nLqWBIOQD4uXq3Cdp40Byo9RovP87oTyNfBHb6dkR9
	 nina+GPywrSG+xo+l+2CbmMOmX1u88S2lW6Uc1WGJwAhhFoIbzLolYNhLK8URZowqS
	 12kfKmtv9mIJVhp1j5LLKnBpPbBcVF/7EIdyAkvh1Z1hi9N/8NJ1vIOipEq/CU1MOF
	 Cag2EiOFf21WwoXrrAAATAUt5rYDF4ZdSMSTVVQhY0o2pj3vPJ8OdNvILRwAWhnGda
	 7iB1vAJNTdZMg==
Message-ID: <sashiko-outbox-284842@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: destroy percpu counters after their last user on
 failed mount
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiayi Zhang" <zhangjiayi1014@gmail.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261222183423.701621-1-zhangjiayi1014@gmail.com>
References: <20261222183423.701621-1-zhangjiayi1014@gmail.com>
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
Date: Tue, 22 Dec 2026 18:45:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ext4: flush_work() runs before ext4_stop_mmpd() on failed
  mount
--

commit cf4ab4342ae6949ee9a29125567f74bea93986cd
Author: Jiayi Zhang <zhangjiayi1014@gmail.com>

ext4: destroy percpu counters after their last user on failed mount

This commit moves ext4_percpu_param_destroy() in __ext4_fill_super() from
failed_mount5 to failed_mount3, after flush_work(&sbi->s_sb_upd_work) and
ext4_stop_mmpd().

> diff --git a/fs/ext4/super.c b/fs/ext4/super.c
> index 880f664d6c04b..a91734d0879cc 100644
> --- a/fs/ext4/super.c
> +++ b/fs/ext4/super.c

[ ... ]

> @@ -5912,6 +5911,12 @@ failed_mount8: __maybe_unused
>  	flush_work(&sbi->s_sb_upd_work);
>  	ext4_stop_mmpd(sbi);
>  	timer_delete_sync(&sbi->s_err_report);
> +	/*
> +	 * Destroy percpu counters only after s_sb_upd_work is flushed and
> +	 * kmmpd is stopped, since both can call ext4_update_super() and
> +	 * access s_freeclusters_counter / s_freeinodes_counter.
> +	 */
> +	ext4_percpu_param_destroy(sbi);

[Severity: Medium]
Can kmmpd still queue s_sb_upd_work after flush_work() returns?

With a journal and errors=3Dcontinue, kmmpd can hit an MMP I/O error and ca=
ll
ext4_error_err() -> ext4_handle_error().  Nothing synchronizes the
EXT4_MF_JOURNAL_DESTROY check with schedule_work(), so kmmpd can pass the
check before ext4_journal_destroy() and queue the work after flush_work():

mount                             kmmpd / kworker
-----                             ---------------
                                  kmmpd: ext4_error_err()
                                    ext4_handle_error()
                                      test !EXT4_MF_JOURNAL_DESTROY
ext4_journal_destroy()
  set EXT4_MF_JOURNAL_DESTROY
  flush_work(&sbi->s_sb_upd_work)
flush_work(&sbi->s_sb_upd_work)
ext4_stop_mmpd(sbi)
                                      schedule_work(&sbi->s_sb_upd_work)
                                      /* kmmpd exits */
ext4_percpu_param_destroy(sbi)
ext4_free_sbi(sbi)
                                  kworker: update_super_work()
                                    ext4_update_super()  <-- use-after-free

Because update_super_work() can then run concurrently with or after
ext4_percpu_param_destroy() and ext4_free_sbi(), it can still hit a NULL
pointer dereference in __percpu_counter_sum() or a use-after-free on sbi.

Stopping kmmpd before ext4_journal_destroy() would prevent kmmpd from
queueing s_sb_upd_work after the flush.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222183423.7016=
21-1-zhangjiayi1014@gmail.com?part=3D1
