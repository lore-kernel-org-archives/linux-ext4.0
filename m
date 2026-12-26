Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798275626;
	b=GaPjNRD9J3+/HSysWSQqB6br6JswQT8PjhsxZvoxJ0mSuXVQSUueB/pCjtJNoSHRaCwk
	 TfS0CsCdIaf7qO74nmsTHh4fkxjWqyl/lwSzxqluT8B4MJ1ykvJouA/QomjR+h0R6lDzm
	 +e/vonwHly+5eAn7czVATPIQDJYsd/jRF+h71PkrFNwZbk/+0OOgU0GZDazn/9mFQZRV4
	 wP+stCu3QqJlxW55pPm7rC8mY2Tx3NVEccYPqx44QnaL/oFPM7t9nuQFcaeM2Hr9jpszm
	 ck8fof3ltPSHf9aSyP6eKOYALYe5IphQYUb1E+YixdSPe/K19749FZcy8pApYB8aEiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798275626;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=euseWOTuNwO2VGyRvHrjF2nXMkimphVhG2d3Lw6sbnc=;
	b=claqdy6A5h53xk9y25xzOvrMooOkIea41K2OmjRjqsh1OsXULlBp7ehH3JJET6HguKO6
	 E7oAyaRL05U2THnIpjm8hWz8OwEY5xTZOFUH0rwcy63Rr2JxNF6hQyq09IRExsvQ9Wz00
	 RheQyH2GyRi8qylICndonCl9JDNNTk0qR/JgHbYULb4uWSPDsRF+oQ0Nu+TGVlPYzsJqT
	 +5n9Y7tc6LovNTXaYlXxk97D9u4GdYvCitlBDMcl0Y5z3vujbBFATGuoEM46/mDlYt/jk
	 XZGOniMnX6XKP3aSbIWOZCmjujJBM5/5xjyNK0slTr8BsasTq3JFqoRXpIXqA0tTtYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kmoHEzWO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B065606A320
	for <linux-ext4@vger.kernel.org>; Sat, 26 Dec 2026 09:00:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kmoHEzWO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63D5B1F000D9;
	Sat, 26 Dec 2026 09:00:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798275625;
	bh=euseWOTuNwO2VGyRvHrjF2nXMkimphVhG2d3Lw6sbnc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kmoHEzWOSDLT8eiNsZ9mRwY5nrhrOgl+kFOnAdwsPiWD7pc5peqpGmpEOfSOudz7I
	 owk6nTAotMnKgKNAvDa/wbtCmkdeP9nZfFFrGiq2nwXngLc+Au+0uf5Ga6I+RnMuO6
	 fCNkRGpWGHhBpAcK4Eb65y6mvbcj1xaTZOtWRufS0k1fde06lJq+JhRM9czR35lVHF
	 A5i4mX9R62IjOkB7B+C1QgQhhKXd9z+idvuXcfagU5jrEstVYfaJWhEH+kkF/aVkQf
	 nA7sqmRnmNrIun1nISk2FyNBaO013NeuDAhChcb0q5Gsc4xtrJw9OQnwjmsU/dQX9B
	 GlZ8tO/aIY1ig==
Message-ID: <sashiko-outbox-288774@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: fix use-after-free in ES shrinker info
Reply-To: sashiko-reviews@lists.linux.dev
To: "Y.f Chu" <yifeichu24@gmail.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261226085123.2926933-1-yifeichu24@gmail.com>
References: <20261226085123.2926933-1-yifeichu24@gmail.com>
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
Date: Sat, 26 Dec 2026 09:00:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ext4: O(N) per-inode read_trylock() inside s_es_lock in
  es_shrinker_info
--

commit 2b08a26764851240e793890a1d65602b154be5da
Author: Y.f Chu <yifeichu24@gmail.com>

ext4: fix use-after-free in ES shrinker info

This commit changes ext4_seq_es_shrinker_info_show() to snapshot the inode
number and extent status counters under s_es_lock and i_es_lock instead of
retaining an inode pointer past s_es_lock.

> diff --git a/fs/ext4/extents_status.c b/fs/ext4/extents_status.c
> index b7fb8502f9d46..bb5b1a5f1342c 100644
> --- a/fs/ext4/extents_status.c
> +++ b/fs/ext4/extents_status.c

[ ... ]

> @@ -1824,10 +1827,15 @@ int ext4_seq_es_shrinker_info_show(struct seq_fil=
e *seq, void *v)
>  	spin_lock(&sbi->s_es_lock);
>  	list_for_each_entry(ei, &sbi->s_es_list, i_es_list) {
>  		inode_cnt++;
> -		if (max && max->i_es_all_nr < ei->i_es_all_nr)
> -			max =3D ei;
> -		else if (!max)
> -			max =3D ei;
> +		if (!read_trylock(&ei->i_es_lock))
> +			continue;
> +		if (!max_found || max_all_nr < ei->i_es_all_nr) {
> +			max_ino =3D ei->vfs_inode.i_ino;
> +			max_all_nr =3D ei->i_es_all_nr;
> +			max_shk_nr =3D ei->i_es_shk_nr;
> +			max_found =3D true;
> +		}
> +		read_unlock(&ei->i_es_lock);
>  	}
>  	spin_unlock(&sbi->s_es_lock);

[Severity: Medium]
Does taking read_trylock(&ei->i_es_lock) and read_unlock(&ei->i_es_lock) on
every inode in sbi->s_es_list unnecessarily amplify sbi->s_es_lock hold tim=
es
and cacheline contention?

Previously this walk only did shared read-only loads, whereas now every read
of the world-readable es_shrinker_info proc file executes two atomic
operations per listed inode while holding the global sbi->s_es_lock spinloc=
k.

On large systems this extends sbi->s_es_lock stalls for ext4_es_list_add(),
ext4_es_list_del(), and __es_shrink(), and bounces i_es_lock cachelines
against hot paths such as ext4_es_lookup_extent().

Because sbi->s_es_lock already keeps listed inodes from being evicted and
freed, pre-checking READ_ONCE(ei->i_es_all_nr) > max_all_nr before calling
read_trylock(&ei->i_es_lock) (or sampling the counters with READ_ONCE())
would avoid the per-inode atomic operations on non-maximum entries.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226085123.2926=
933-1-yifeichu24@gmail.com?part=3D1
