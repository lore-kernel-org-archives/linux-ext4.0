Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798817868;
	b=yf368qJdJk9LZwZOYrqC6ZQpDWZOeS8ncWQLIqLebX0YMHEfcIEFf8zyG4piKHxLsL9F
	 6thsS7Wh5vrTZi8i8IxvrrIsOi1Wnm4yv3nAhaZQAUPLwmHkok/wH1N4FFgCFCAJ4y5nt
	 ZwevpMFH+mLg0yoTqBsckoyIGiOCQg39xzNJ5RuyEkQjivB1VHvEnwhT8i1/kLQ8xno5z
	 fG3IZ5cm9SFegcnxmIxT1+hVyXkF/X8KjcLoSxEZJdYejHkrVhEJxpXNe+5s+vLmO2IcE
	 v9pBX2JsrBhxyLUw869yy8tJKaC1qJb7a6NsBwZcN3L6sAZI0EHBZUutoUcVVD6yVaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798817868;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZM7+AwVvyIVpQ4BISu5WO+u/5ZLCnHezyxPi6tb8RlY=;
	b=za/eND4TR71S40N+foH3Ir9hspF8CC+fGLlvWHqGnnIz0ipOFeUK9Th5EUsLGPyqxXjm
	 9lz10s7Z0k1qLsP8L1GW31yVZAr9hqlwz6/AdO19oSqqSikw2tm9JwP1z8qNTC1/VC50Y
	 4w/fP1t7y5ULTTWMq9cegeF5g34tfYOGzAhJARvBiNBCCQXnQ9pTuCQ8h6cp+t5Yy8qTW
	 1SdtfjvVvCasR4mSLO2Gus1Nm8eSIXSCna/VYXalAKM1n5tJhwu4oLibEkH5pkcc1BZyY
	 a1lSJEbzYufx/lbmhVoQg3spAnaIVP7/APfnp0stL7vKKt4cmi8sfu5dGxgBrRAtyMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EcXQ1waq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C36AB606A31F
	for <linux-ext4@vger.kernel.org>; Fri,  1 Jan 2027 15:37:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EcXQ1waq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7995D1F000C4;
	Fri,  1 Jan 2027 15:37:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798817868;
	bh=ZM7+AwVvyIVpQ4BISu5WO+u/5ZLCnHezyxPi6tb8RlY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EcXQ1waqHJEyZV+1kxF22xMznOHcejXiTXckbRLp+MSa+grmVOEPCutjsi6G/RotH
	 j9PzzuL0VEFiGRtedBRz7R4UpFaVrOYPNSgGlrsBHKBQWCq6eO9YNlIAspk3t3uUGo
	 5UpyZYgC1p11oNXsS6+5rAv+mL7nu75L7f/XiQwHqvpCtpcVTFwWnHHjyAKdLiVS1y
	 iXT1xlrzOJLdLEBVWjU0Y6iMLJIdKzjATvKU9FzSdRJ5FPxjyE5WPeUHEEyWSi4GgN
	 yxNFPM+CNIXKszDZK0XTDG4S8z6rAho6xbfRb/DtYVjGFKNBnHKalNRVbLek6+DQ6K
	 Hka3xcLPDnTUA==
Message-ID: <sashiko-outbox-294823@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/9] ext4: retry inline data conversion on -EAGAIN
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?UGV0ciBWYW7Em2s=?= <petr.vanek@e2b.dev>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20270101151032.1913906-6-petr.vanek@e2b.dev>
References: <20270101151032.1913906-1-petr.vanek@e2b.dev>
 <20270101151032.1913906-6-petr.vanek@e2b.dev>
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
Date: Fri, 01 Jan 2027 15:37:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ext4: unbounded -EAGAIN retry spinloop in
  ext4_convert_inline_data_to_extent()
--

commit 37d2931abdebbb45fe9e83779fbdc64f90f6702d
Author: Petr Van=C4=9Bk <petr.vanek@e2b.dev>

ext4: retry inline data conversion on -EAGAIN

This commit makes ext4_convert_inline_data_to_extent() jump back to its
retry label when ext4_block_write_begin() returns -EAGAIN due to
insufficient journal credits.

Link: https://lore.kernel.org/linux-ext4/sashiko-outbox-236164@kernel.org/

> diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
> index 6d67fe39ab03e..a9203b521865e 100644
> --- a/fs/ext4/inline.c
> +++ b/fs/ext4/inline.c
> @@ -722,7 +722,8 @@ static int ext4_convert_inline_data_to_extent(struct =
address_space *mapping,
>  			ext4_orphan_del(NULL, inode);
>  	}
> =20
> -	if (ret =3D=3D -ENOSPC && ext4_should_retry_alloc(inode->i_sb, &retries=
))
> +	if (ret =3D=3D -EAGAIN ||
> +	    (ret =3D=3D -ENOSPC && ext4_should_retry_alloc(inode->i_sb, &retrie=
s)))
>  		goto retry;

[Severity: High]
Can this unconditional retry on -EAGAIN turn into a kernel busy-spin
livelock?

needed_blocks is computed once before the retry label while
EXT4_INODE_EXTENTS is still clear, so it is smaller than the extent-tree
credits that ext4_journal_ensure_extent_credits() later requests after
ext4_destroy_inline_data_nolock() sets EXT4_INODE_EXTENTS.

When a write(2) converts an inline-data file while the running
transaction has room in t_outstanding_credits for needed_blocks but not
for the larger extent credits, ext4_journal_start() re-attaches to the
same transaction without waiting or committing.

jbd2_journal_extend() then denies the extension without starting a
commit, so ext4_block_write_begin() returns -EAGAIN.  After the first
iteration dirties iloc.bh (setting jh->b_modified), subsequent retries
consume zero net credits and pin t_outstanding_credits in that window.

With no retry limit or fatal_signal_pending() check, an unprivileged
user can busy-spin in the kernel while holding inode->i_rwsem until the
transaction's commit timer expires (5 seconds by default, or longer with
commit=3DN) or another writer overflows the transaction.

Sizing needed_blocks upfront for post-conversion extent-tree credits
(plus inline teardown) or forcing a transaction commit before retrying
would avoid the livelock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101151032.1913=
906-1-petr.vanek@e2b.dev?part=3D5
