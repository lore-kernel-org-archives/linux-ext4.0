Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668772;
	b=MCO9cX7mjfBy8lhsU6E7Y/1Ctk1igTY+Dzq20XtTxwz9MOfrNMKAWZc8Dps32Irh5hC8
	 MOnlKhnLpPk+k9lBaKR8bM2kbO0aoDEyxDPdRQJsuzB0jtiPurE6jPeqTizZV1rwF19Oh
	 bcDF+goMEVp/OOw5B2H71vIv5s43xFR/XJyTviFA4QzQS1z883B9o3wiwJNloeqFC52HR
	 NT1jC6wAtULE7gP2gtZV36kZCRS8lMAsmCS7io+RlYbBzHubpFZY/assHqLZDfyObYG2C
	 8jbHUkYIC1pltIqmDWAIRcEwQNw0+U7f8Pf1+Q4soM78TefU8CGRziJFtj3+pErIKIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668772;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=OkOMxAAp9F/meBQzy+RJZUDpPu2XC+emvm8hWc+hArg=;
	b=OehgKQRZFZReQGg5rF7k53AQAc51ljxnCRflOp2fk/aFtLCv3Yg1WAqInxXMkFj4gHFe
	 9A6GiwwvwyxZxzHk0ymGZOhSQ+epXb9xy4KVM1jGDkLzPdZ1kjchPqG8drdjnxQ78x6go
	 KltjLReruRPChIxLD+vvJHMSgSTKbN45n90mFylt+NSSwz1slXV8VZRKZnRWCPD05Vd2Q
	 BYc2Ncg1kkW5WuERGDdzbyFHonD4sWZUjwNocOv88PjgSdFMfply98yiJORBbJaUH92CC
	 TlH0gdZH2/aSdfybCnnpV9xYYiL81HG10+QaEc/gLUxahRm/gNFs7K5rnUYR17i37UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TanLIWnR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18D7D606A33B;
	Mon,  7 Dec 2026 18:39:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TanLIWnR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85FAE1F0093B;
	Mon,  7 Dec 2026 18:39:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796668771;
	bh=OkOMxAAp9F/meBQzy+RJZUDpPu2XC+emvm8hWc+hArg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TanLIWnRHIL/1lNWoXj5+0WtVkVEAWTqi8DIys5IrhJ/cwkR86LQt4N98DnPgL0QC
	 JV84O8fNbTXuXaqNbUDUPGlIJvtfZY745sEBfy8ElQZAiswp3E2EW72wxNtILxN+Rn
	 025EWSgco96GOxIvH1sISs4Xg1G4zG51oMWTQZ3CqCqUrJPYJ+26q3cEprt76vORtr
	 YlT7LQB0KpcYiD6q+vxTzt/2WF/JGzdMQj+TU/9qbCAn3mDquRQn72WjAehTBrV5ul
	 S7uB4BfAWxWzO8jWu1hG+45oluFi8jelvrSpJ/fSIztKzGYYpJ0ogQS7MCxQMgYlVe
	 GVsjHjHVFmO2w==
Message-ID: <sashiko-outbox-254754@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v21 03/23] fs,fsverity: add I_VERITY_BUILDING inode
 state flag
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Albershteyn" <aalbersh@kernel.org>, linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>
Cc: "Christian Brauner" <brauner@kernel.org>, david@fromorbit.com, dsterba@suse.cz, tytso@mit.edu
In-Reply-To: <20261207171031.147822-4-aalbersh@kernel.org>
References: <20261207171031.147822-1-aalbersh@kernel.org>
 <20261207171031.147822-4-aalbersh@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:39:29 +0000
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] tracing: missing TRACE_DEFINE_ENUM() for I_VERITY_BUILDING in
  writeback.h
--

commit f41681a849dd71f970ea26dfc24c2bc818bb8138
Author: Andrey Albershteyn <aalbersh@kernel.org>

fs,fsverity: add I_VERITY_BUILDING inode state flag

This commit adds a VFS inode state flag I_VERITY_BUILDING and sets it in
the generic fs-verity enable path between ->begin_enable_verity() and
->end_enable_verity().  It also adds the fsverity_is_building() helper and
exposes the new flag in the writeback tracepoint state formatter.

> diff --git a/include/trace/events/writeback.h b/include/trace/events/writ=
eback.h
> index 13ee076ccd166..6d0473d0f2701 100644
> --- a/include/trace/events/writeback.h
> +++ b/include/trace/events/writeback.h
> @@ -28,7 +28,8 @@
>  		{I_DONTCACHE,		"I_DONTCACHE"},		\
>  		{I_SYNC_QUEUED,		"I_SYNC_QUEUED"},	\
>  		{I_PINNING_NETFS_WB,	"I_PINNING_NETFS_WB"},	\
> -		{I_LRU_ISOLATING,	"I_LRU_ISOLATING"}	\
> +		{I_LRU_ISOLATING,	"I_LRU_ISOLATING"},	\
> +		{I_VERITY_BUILDING,	"I_VERITY_BUILDING"}	\
>  	)
> =20
>  /* enums need to be exported to user space */

[Severity: Low]
Should I_VERITY_BUILDING also be registered with TRACE_DEFINE_ENUM()?

I_VERITY_BUILDING is an enum constant in enum inode_state_flags_enum rather
than a macro, so TP_printk() stringifies it literally in writeback event
format files.  Without TRACE_DEFINE_ENUM(), userspace parsers such as perf
and trace-cmd cannot resolve its numeric value or decode the flag.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207171031.1478=
22-1-aalbersh@kernel.org?part=3D3
