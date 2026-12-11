Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976766;
	b=qmKNZ2az0ynFN95fk3Dtsxj7Z7s6zv6VEqsQ/7KC7jM1bXnG+QwgvE+1BR8TNsoAt8ru
	 EadrViRqsqXqShIisiVdRYX2W2b0topjrT7UelSuquVSORYxU8v7WToXArbez4SleqZMy
	 HAzCp/OFCBiTsknYcY9CfqbEYp8TzsX96JFgiCUjFkUb/JkySzJuNt2fenIOzfHdROW3J
	 JbsnqaDUiApydTxVNc35FMLm5EjrUV5ijvmO+yKrDjlGEJ8x22BsgIGJXMHZQ3Kwhn9SF
	 AkJqEU1P6lsgappCZuNnOGSS1VpTR+jlq3FTzbqdREgdl5lVDrgkI3zf7nVu79gWmhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976766;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wln5dGgZ5h6nLeNWqH1KklixDPBubwAC/r6/ytSwC7Y=;
	b=McvbpE/qOhue9XE6ZkpnmxkeF/3xNDd1DRLfoR/9qDo7vHO37cgkZjD8wUhzjSZKs1bL
	 x1WsJ3mEHqho4F/qXCGRyONM+K3KBJuYBpqENyMx9ZwUPwX1DJAt9ZIjlY6MnKAye+GGO
	 V+bl0Gqi1LfjN4FXr0/HnnL6Lt/s77jwvA8xPXD/RJGWk73TPon1nS74246HWFpRtNtaX
	 ugGc5k7gCHCxY2e4g8xnx20xLraS4Bhuw7Q/ot+YgUBM8JupKhtP0/zPNAXdByQa+rxAe
	 KxTN64XzbRls21iAgCEQg+coPA5UzRMvPeWsbg9Q2FPeYtv88LPcvJn+fuKVBkUrSUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KN31QmjO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68BB7606A31D
	for <linux-ext4@vger.kernel.org>; Fri, 11 Dec 2026 08:12:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KN31QmjO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 289C91F00A10;
	Fri, 11 Dec 2026 08:12:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796976766;
	bh=wln5dGgZ5h6nLeNWqH1KklixDPBubwAC/r6/ytSwC7Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KN31QmjOZVxih5sacFB4jp/jk6PtduNjoGc/zkQL/jY4ZEDQYBLaHK2+SZHL2Dq9M
	 aENW+NUy+GwfH7HtvZ8l6nUdNeP32XKg23nV0e//x3qX+q+J8Tm99YC3zUlDlu13QM
	 aXQINt1F1nr4HPuSEwa2aUt6vQHGyRaj20LQiHZeh55+M05vGU5mQzvuzQheLkWuOX
	 i0WU5QlI0JEzaeQW3LHbOpk+yHj3US/wsJndEmxBQDm0RVss1uvtb/Fj88BXaXQfjE
	 KKCfzBfVGPKVh+htHl5S9eHK/AITwrbSJknQmFh+BsTVJiJFgQBghok/ozgFGY0grJ
	 5wnaaQfxm3yug==
Message-ID: <sashiko-outbox-262860@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ext4: set DQUOT_NOLIST_DIRTY at mount and remount
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xingyuan Mo" <hdthky0@gmail.com>
Cc: =?utf-8?b?b3BlbiBsaXN0OkVYVDQgRklMRSBTWVNURU0=?= <linux-ext4@vger.kernel.org>, tytso@mit.edu
In-Reply-To: <20261211080303.2732824-1-hdthky0@gmail.com>
References: <20261211080303.2732824-1-hdthky0@gmail.com>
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
Date: Fri, 11 Dec 2026 08:12:45 +0000

> ext4_quota_on() sets or clears the per-superblock DQUOT_NOLIST_DIRTY
> flag from s_qf_names[type] before dquot_quota_on() runs, so a Q_QUOTAON
> that fails afterwards (-EACCES for a directory, -EBUSY for a type that
> is already loaded) still flips the flag. With usrjquota=3D mounted and
> user quota active, root can therefore toggle the flag at will by
> alternating Q_QUOTAON(USRQUOTA) and Q_QUOTAON(GRPQUOTA).
>=20
> The quota core reads that flag without any locking in
> dquot_mark_dquot_dirty() and clear_dquot_dirty(). If the flag changes
> between a dquot's mark and its clear, which are separated by the
> sleeping ext4_journal_start() in ext4_write_dquot(), the clear takes
> the bit-only path and leaves the dquot linked on dqi_dirty_list with
> DQ_MOD_B clear. dquot_writeback_dquots() then spins forever on it, and
> once the dquot drops to refcount 0 and is moved to free_dquots,
> dqcache_shrink_scan() frees it while it is still linked. The next
> [ ... ]
>=20
> Fixes: 91389240a252 ("ext4: Disable dirty list tracking of dquots when jo=
urnalling quotas")
> Cc: stable@vger.kernel.org
> Suggested-by: Jan Kara <jack@suse.cz>
> Signed-off-by: Xingyuan Mo <hdthky0@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211080303.2732=
824-1-hdthky0@gmail.com?part=3D1
