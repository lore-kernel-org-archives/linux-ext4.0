Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266880;
	b=LEuf1eKvg+YP5eOMITrLZ7+XHmeQGCRKFgb1nudTAUmFe6dXKsPTMRTXBgqF37cKSQpo
	 c+T1nR/X5jS3zvPpK03QzHltm1tB6AOShlg4YGQd2hJjBqrSbfoIhtaU3HXhClueW7keS
	 3k8M8g91Lm1qElP/L5QdI2vKAPor2zl/ZWufHTPiq+DefNUB3eba6cnpolhNlkecPkeiM
	 868CK78XYwswt3QCyjG11xV5utys8zm4QMkAMJhPsqwCWXp/eah/ZcDTekBA8yraUuDlF
	 viw82Wbd/Q9t8CaUZETAV9ImCV3M9GTnc+APEaD4N/4OG/LIPe7raPK8EWGwCUxLIVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266880;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mggrBGVk1cTtHg8SK9XFEqBco3XU4HODbbowi8QunP0=;
	b=3o+H/xs2Y7cJL5uqzeebO0tsVLOmafMuFNl3bdYUd2oK7cmgWNH43DjQBa23TCttULse
	 kHd8xGWXl2hg2f0vbkAE6Suv5I/zfGxOSZTS+sRG7d/907GKYrtxkFQy+o8LTg5PbCE/d
	 xR1fcBjJ5M0gDYnfliq7Yt58VG3Lp5P2ARiPub9EEMXSpkKoqdCmh/idzyTP+6rI5c38K
	 4tcmcPwLYTLG3uVLgSr8TIzg97At1erTZgMaK1Glo6Dn5WnCsrtppsizzrU2QyVvn6CIC
	 6g9cGy9NSUn+M3YyqgRTCt2fuNQ3klKU3JHPytG+VM2oJ+m3IK9OnPR+ebVzH13Cbdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AtAN0U8f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A094606A33C;
	Mon, 14 Dec 2026 16:48:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AtAN0U8f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 474711F00936;
	Mon, 14 Dec 2026 16:47:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266879;
	bh=mggrBGVk1cTtHg8SK9XFEqBco3XU4HODbbowi8QunP0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AtAN0U8fyP/h0zp8dS107tWxABOYlYn91MjQAz5/oDE8HukGpZwG35WQcFuT4ZB0g
	 lupFYx2yE1ubj5VmOuLQh6nq6gR+OXePFuFRBIIwGMl9grgSdwqcmtFAnKsNekDH3A
	 YCAw0m+xjHeJGv2MqJz2JrJpU+9o2Vl+dw6VtkXLHAn/QSpIQBVmRiUU9P6LKE+aZf
	 5iEUtY7FWpBNhCBWWlAXI/Lsyk6ASRXcx46NrC5PwIyQoEWZMWRz9fGueei+kbxjKf
	 78nPI/lcnN2RJXfAFUyIEkLz6YeLF/OQhRLXENfEck664flovyVGRfAtxe6tRASKUH
	 AkvTGKKPDOhhw==
Message-ID: <sashiko-outbox-269048@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/9] ext4: continue EXT4_IOC_GET_ES_CACHE behind a gap
 in the cache
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>, "Jan Kara" <jack@suse.cz>, "Christoph
 Hellwig" <hch@lst.de>
Cc: "Chris Mason" <mason@kernel.org>, "Josef Bacik" <josef@toxicpanda.com>, linux-ext4@vger.kernel.org, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev, ocfs2-devel@lists.linux.dev, dsterba@suse.cz, tytso@mit.edu, "Mark
 Fasheh" <mark@fasheh.com>, "Joel Becker" <jlbec@evilplan.org>, "Joseph Qi" <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261214-work-fiemap-kbuf-v1-2-f7b64765130b@kernel.org>
References: <20261214-work-fiemap-kbuf-v1-0-f7b64765130b@kernel.org>
 <20261214-work-fiemap-kbuf-v1-2-f7b64765130b@kernel.org>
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
Date: Mon, 14 Dec 2026 16:47:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ext4: TOCTOU race and unbounded retry loop in
  ext4_fill_es_cache_info()
--

commit a777addbfa233841f34555f0d503825178fcbebf
Author: Christian Brauner <brauner@kernel.org>

ext4: continue EXT4_IOC_GET_ES_CACHE behind a gap in the cache

When ext4_fill_es_cache_info() hits an uncached block, this patch searches
for the next cached extent with ext4_es_find_extent_range() and retries the
loop from that extent instead of stopping.

> diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
> index ad0d80e33f609..cf8e2d918b321 100644
> --- a/fs/ext4/extents.c
> +++ b/fs/ext4/extents.c

[ ... ]

> @@ -2231,8 +2236,15 @@ static int ext4_fill_es_cache_info(struct inode *i=
node,
>  	while (block <=3D end) {
>  		next =3D 0;
>  		flags =3D 0;
> -		if (!ext4_es_lookup_extent(inode, block, &next, &es, NULL))
> -			break;
> +		if (!ext4_es_lookup_extent(inode, block, &next, &es, NULL)) {
> +			/* Not cached, continue with the next cached extent. */
> +			ext4_es_find_extent_range(inode, ext4_es_is_cached,
> +						  block, end, &es);
> +			if (!es.es_len)
> +				break;
> +			block =3D es.es_lblk;
> +			continue;
> +		}

[Severity: Medium]
Can splitting the lookup and next-extent search across separate i_es_lock
acquisitions move block backwards or spin without forward progress?

ext4_get_es_cache() calls ext4_fill_es_cache_info() without holding
inode_lock, i_data_sem, or i_es_lock, so i_es_tree can change between calls:

CPU0                                CPU1
ext4_fill_es_cache_info()
  ext4_es_lookup_extent(block)
    /* misses, drops i_es_lock */
                                    write inserts extent covering block
                                      with es_lblk < block
  ext4_es_find_extent_range(block)
    /* returns es with es_lblk < block */
  block =3D es.es_lblk                <-- cursor rewinds
  continue
                                    EXT4_IOC_CLEAR_ES_CACHE clears tree
  ext4_es_lookup_extent(block)      <-- misses again, retries

Because __es_tree_search() returns an extent covering block even when
es_lblk < block, assigning block =3D es.es_lblk can rewind past already
emitted extents or below the requested start block, emitting duplicate or
out-of-range extents if that extent is then split or truncated.

If concurrent eviction or EXT4_IOC_CLEAR_ES_CACHE removes the extent before
the retried lookup, the loop repeats the continue branch without advancing
block, without hitting fi_extents_max, and without cond_resched() or
fatal_signal_pending() checks, risking CPU stalls or softlockups.

Since ext4_fill_es_cache_info() is the only caller that passes a non-NULL
next_lblk to ext4_es_lookup_extent(), performing the lookup-at-or-after-blo=
ck
search and reading rb_next() under a single read_lock(&i_es_lock) avoids the
race, the backward jump, the retry loop, and the ext4_es_is_cached() helper.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-work-fiema=
p-kbuf-v1-0-f7b64765130b@kernel.org?part=3D2
