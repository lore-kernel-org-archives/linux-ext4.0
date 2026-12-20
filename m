Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797758215;
	b=wDTkFjKf4kLHvd9L127Kzj4TZ+WCQY9D09jPT/aVnlu6EZ1G6xYnMRdG7smXO2HNfbX5
	 QqhRa1NxGLP61lBKOwgBgA+jZ6QQ5WvGQ26VskaOsl+KwHQqDZLp+gTdnPFKftS/jmF+O
	 nRJclrb+fIcj7MMsrABAZN7RkvnK/BJhypu7PJrr8zFMj5zFz6fi861MaYM7++un9bknw
	 ziLnR89oX4sR1Sgpr3pOOelCcMRvT98Bw+nEcUCRUpKOM8re2cBaX+mFFicDYzGrAAc8S
	 UkvEfExjYHtCV1HF0z140j3jst5x9kv9/yrbniVLyhrPBVg2Vccbb8AixutbUFhCbow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797758215;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TJDgHmRHHqs/d8tkdfYrllOOAPfd/j7mz27P6q7zg4M=;
	b=YmtftNK15kdIxcIMKg5SgwSFZcr79gNb+dO5H99TpQPnbh6nB/JabfA6bsixad/lYlM8
	 Ptht0uMOXl9k+W2PIJx8i95jLe7Y3ePNpB+PDaaBs7XjsVY68h56ecaxmHpByvNYuXfxf
	 hIBnUwfd5AzeI8pwrufBogayOb23ZJP8oUU4rJQEYqGbKEKVoS7T7rgS4a0VccW/ppAG/
	 HdHz5sqprDRps/KRL+ARkXfli/tm+xHgq3ClvFPN14lXfT4tcIAGH8PQ5ypqE3KTWXYdc
	 ZWVeCoEHpZdaAUkSWqUQNB1Ty+jN5dkMbjWTZlG20EBkTkoDBatJbOe6ji6kjk+Oc0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HCUhjHv5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20B4E606A31A
	for <linux-ext4@vger.kernel.org>; Sun, 20 Dec 2026 09:16:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HCUhjHv5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D72571F000D9;
	Sun, 20 Dec 2026 09:16:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797758215;
	bh=TJDgHmRHHqs/d8tkdfYrllOOAPfd/j7mz27P6q7zg4M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HCUhjHv5944mOoYCfeIOwLbrtoc4r7Xgee1hU3kW5QitqF2GWapCNa3Q+FkXiLGhj
	 UKnZJwep9Wczp7Xeap3hwlKsHs+dfHmlU4LANvFHLIWKp5Rg9/R4ptyjpIxFmUGqsS
	 eE9ThObwhGgbXXdRA+yvJABhGR++nU+OTQdPq9e11sbgbNy7qJzLe5MAz2AWUWRyiD
	 jaaE4M0+0vmfcxgf/xJO5h4HaAsg6+2UzVDaH2sr3E1UzZW/L4UZfLAV7tWQ4NmRRK
	 RdlqDynEs+KtmrR7l5tN6j4d2yx6YtgdwhdPMGpi0Zqy6mWLX0y3Blw9f0VQ5e2FsY
	 xSqZmyTSgOFMw==
Message-ID: <sashiko-outbox-280211@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 13/14] ext4: drop extent status cache when zeroing
 extents
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ojaswin Mujoo" <ojaswin@linux.ibm.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261220-ext4-endio-zero-bug-v3-13-4c55cd5fb5ae@linux.ibm.com>
References: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
 <20261220-ext4-endio-zero-bug-v3-13-4c55cd5fb5ae@linux.ibm.com>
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
Date: Sun, 20 Dec 2026 09:16:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ext4: ext4_split_extent_zeroout() leaves map range cached as
  unwritten
--

commit fb1403a70ca650889255ae29bad59f163cdac259
Author: Ojaswin Mujoo <ojaswin@linux.ibm.com>

ext4: drop extent status cache when zeroing extents

This commit removes zeroed subranges from the extent status tree in
ext4_split_extent_zeroout() after ext4_issue_zeroout() succeeds, so those
ranges are reloaded from the extent tree instead of remaining cached as
unwritten.

> diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
> index b7bdbc9385b52..c53406314275c 100644
> --- a/fs/ext4/extents.c
> +++ b/fs/ext4/extents.c
> @@ -3416,6 +3416,8 @@ static int ext4_split_extent_zeroout(handle_t *hand=
le, struct inode *inode,
>  			if (err)
>  				/* ZEROOUT failed, just return original error */
>  				return err;
> +
> +			ext4_es_remove_extent(inode, lblk, len);
>  		}
> =20
>  		/* zeroout right */
> @@ -3432,6 +3434,8 @@ static int ext4_split_extent_zeroout(handle_t *hand=
le, struct inode *inode,
>  			if (err)
>  				/* ZEROOUT failed, just return original error */
>  				return err;
> +
> +			ext4_es_remove_extent(inode, lblk, len);
>  		}

[Severity: Medium]
Does leaving the map range in the extent status tree here cause a cache
conflict when ext4_ext_mark_initialized() marks the whole extent written?

Under EXT4_GET_BLOCKS_CONVERT, [map->m_lblk, map->m_len) stays cached as
unwritten.  On a depth-0 tree, callers without EXT4_EX_NOCACHE (e.g.
ext4_write_begin()) hit ext4_split_convert_extents() -> ext4_find_extent()
-> ext4_es_cache_extent(), triggering an ES cache conflict warning.

If ext4_ext_dirty() or ext4_find_extent() fails afterwards,
ext4_map_create_blocks() skips ext4_es_insert_extent().  This leaves a
stale unwritten or unreclaimable EXTENT_STATUS_CONVERT_PENDING entry over
a written extent, causing later reads to return zeros.

Dropping the entire [ee_block, ee_len) extent from the extent status tree
instead of only the zeroed subranges would avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-ext4-endio=
-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com?part=3D13
