Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818057;
	b=44XtgfGqS9mR5cr0YQkCEaSz2uuiZyJPby60LatMqaYT9v3vv1VfeLBuk/lsy67/dsb0
	 28GG8NEcaNDmbczFghcjPg67lG2tNKsclPCNUk5mtVMoI2obcykeCrBEXaCTvu5FOzRIQ
	 ZSMYU4wwiO1SzCBn0FLKuzYrw3h8LlhK/L8HiGz0g38RYVc+6E0pBa+tbkEJWm5s/v0Tu
	 tS6/INctEcnhuUTbrWeogHDS+qDS4nQ9xY9liAktK2Hy0LCS36Eiz4lDQVJrRCj5878Ye
	 SaDMXGZS+RM0o3aKQz9dWP1Ib15KbtToT72ZUZMWK8nPjSfnca6t0asA0mtnUqAajDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818057;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zFzn/pvT9jxWCwb/qdSwhWTlF84zOQzXz7gzwSrYiF4=;
	b=11gcgkYjjIrC4Gyrpf5r71gYeixfJLVzkS35mrswByqh50Bn9O+LBWdAY1HSyoiQdtF7
	 oOUBDGpVWran5x09DYfmi0HStHpzot7IwSabDV578Tj1oO1CC4OOnz1/R2WTRecuIyf+s
	 8ArAlRYgNQ6+sYW9BtyyBmlbb7IgyzkSZo/uqu5/dlemycVGREfzqxUIA78/tkltTL77Y
	 KA4KeeHsi8WBiexWOjXnsN/AM+INTqIbZJcN7qUwvqaZ8YPOT59sWL6oDXmUmTVZa8bJl
	 WD0t4Hynt42k0PIE84858HVEDKRQb+kvN4PehVswOGkExdgWu0SIY/CfTuUKSngprFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=THXPtXxj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0A31606A31F
	for <linux-ext4@vger.kernel.org>; Fri,  1 Jan 2027 15:40:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=THXPtXxj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D1FC1F000CA;
	Fri,  1 Jan 2027 15:40:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798818056;
	bh=zFzn/pvT9jxWCwb/qdSwhWTlF84zOQzXz7gzwSrYiF4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=THXPtXxjIjSYk44PVz12xTSjszbVIYG1yFFS7Z6/C8ADwGf+OFNUoPiyUvY0w3Y+h
	 XbhsvL5F6blN+nGGLjnsijf08qu8295FE7dVWee5KFgfb3y/KCe1AC1DlmfnK/3yle
	 fPfJomRSg4+e4JZV6zt03558EbsTp433/cQgKQdCF5AVj60fVxFe47HYnPzD5aeO7b
	 lAQEXBwqb4frvvq49jVzVQ4Z45nTFEXwb8C8MZnZDdI0pTBSGnGBHppkB1S8XC5Gku
	 zew1y5yjbrl1RCl+G3v6ILAOFq3HAyaPEDBy6Z2t2mDW4yD6p4Zrcbve0FsbNau+/c
	 QHbVHAlslZ8cg==
Message-ID: <sashiko-outbox-294826@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/9] ext4: wait for a running conversion in
 ext4_convert_inline_data()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?UGV0ciBWYW7Em2s=?= <petr.vanek@e2b.dev>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20270101151032.1913906-4-petr.vanek@e2b.dev>
References: <20270101151032.1913906-1-petr.vanek@e2b.dev>
 <20270101151032.1913906-4-petr.vanek@e2b.dev>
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
Date: Fri, 01 Jan 2027 15:40:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ext4: EXT4_STATE_INLINE_CONVERTING stranded set after inline
  removal
--

commit 4c5d3e66cbaecf2ab2159e79fa2988ccd969f4d6
Author: Petr Van=C4=9Bk <petr.vanek@e2b.dev>

ext4: wait for a running conversion in ext4_convert_inline_data()

This commit adds EXT4_STATE_INLINE_CONVERTING and ext4_has_inline_data_wait=
()
so concurrent ext4_convert_inline_data() callers wait on xattr_sem instead =
of
returning early while a failing conversion may still restore inline data.

> diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
> index 360c06441c8f1..9ea12485d52b1 100644
> --- a/fs/ext4/inline.c
> +++ b/fs/ext4/inline.c
> @@ -585,6 +585,28 @@ int ext4_readpage_inline(struct inode *inode, struct=
 folio *folio)
>  	return ret >=3D 0 ? 0 : ret;
>  }
> =20
> +/*
> + * Like ext4_has_inline_data(), but if a conversion has dropped the inli=
ne data
> + * and may still restore it, wait for the outcome.
> + */
> +static bool ext4_has_inline_data_wait(struct inode *inode)
> +{
> +	bool ret;
> +
> +	if (ext4_has_inline_data(inode))
> +		return true;
> +
> +	/* Pairs with the barrier after setting EXT4_STATE_INLINE_CONVERTING. */
> +	smp_rmb();
> +	if (!ext4_test_inode_state(inode, EXT4_STATE_INLINE_CONVERTING))
> +		return false;
> +
> +	down_read(&EXT4_I(inode)->xattr_sem);
> +	ret =3D ext4_has_inline_data(inode);
> +	up_read(&EXT4_I(inode)->xattr_sem);
> +	return ret;
> +}

[Severity: Medium]
Can EXT4_STATE_INLINE_CONVERTING remain stranded set after the inline data
is permanently removed?

If a conversion fails (for example due to -ENOSPC) and leaves the bit set, a
later delayed-allocation conversion removes the inline data via
ext4_destroy_inline_data() without clearing it.  The bit is also stranded if
ext4_restore_inline_data() or ext4_mark_iloc_dirty() fails.

Once that happens, ext4_has_inline_data_wait() takes and drops xattr_sem on
every subsequent ext4_page_mkwrite() fault for the rest of the inode's
in-cache lifetime instead of returning locklessly.

Clearing EXT4_STATE_INLINE_CONVERTING in ext4_destroy_inline_data(), or when
ext4_has_inline_data_wait() confirms under xattr_sem that inline data is
gone, would avoid stranding the flag.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101151032.1913=
906-1-petr.vanek@e2b.dev?part=3D3
