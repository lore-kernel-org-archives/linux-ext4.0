Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798360038;
	b=vuMAl+4MEaBkgZiuXL5VsGXCKCignnZlRpg2GT86r8u6O+fUhRR9Hmgq8xOcL0urLNuZ
	 ojhrTZLiri+Mj9o+I7fRuzxDPXVfSVUlbEfJI+gJT6OPDJG1K6BGwwCfedzYnhG2VVUoz
	 gYqoMQwV174xkkQdfW56NMzlqSpeqm+H3l7EUX5UYBTaO+zgDHMj5wF9Z8nZQEkXHZhJi
	 yN1/3FEVBCa412pZp38pwYw+POKkGJi4Hulv3rnQN17QJIwSQfclgpa5iEUu3Vob9dyMi
	 /T2MKRLRNErdSZO2xhUezhOK1tS4SlbbLaaYR7dsbzceZCRa0EK4VHaq0Tzo84811tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798360038;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UiM9f+X1ev6wdbBQv23tM8w79WoLi4CQ5PZMR1BuCCg=;
	b=UwZfvv3cRNPq2/52xVezUN4U7+R5bQeTUo9RkbxMcB3LOxCtTKCTSe6QGhiQlEhDEVJs
	 8jL2nnrsjeHQVwo0af1eFboBZ/ibNAM1w+pnd0d0wTZmgCMRagbOxOWBQX0kNLMjCCrVW
	 zSpXVGFkWQqiliBsZKiz3gBjcvIlNHcpEz2IaaKIhleu38CFTJjgRIl6k4dN8wRTVgb4M
	 kcaiQTLEsXCtHcLrP/Q8g90ezClfJaz6qlItUPGiw6+tZlBrmjN26bTD3I/ZkkGLfJ8O3
	 kFZMvRMsWu0i5Mjvn4JlsSwFdwqyCeOXmmZUd7V1Dh2VGV7T8mfnJfqrvozUCh5jUfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fdYa5zQ0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC553606A31A
	for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 08:27:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fdYa5zQ0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 719D91F000D9;
	Sun, 27 Dec 2026 08:27:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798360038;
	bh=UiM9f+X1ev6wdbBQv23tM8w79WoLi4CQ5PZMR1BuCCg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fdYa5zQ0uF3uJvx7p3N0CsU63k8QtPS9ojpCsT9BpgZgtOyFbIT7Cg6gqheN55gri
	 qQsQWeh4vIJtRUBGuZUvszjW4AYKkyGACki5d0mO7+GgIjotlKO6KvPHjF2N6v6LAC
	 jvPqJNmFE0yYcy0+3wE5NOPCcqPfzyyIV2rcOhJOZzd+W354D4F68t/P88fzSyp8Bp
	 m8RcPU51ABqpemGtLZfk42ctgrho05WQc77zR7f+++8A1XZSZl4f/jkZm/TQ68a0Po
	 519Ygt2Jfqbjpacr/gBsls5uHxRNKiP74FCukiB0cLmvwDs4ULtbbxaBFth3uj+UuW
	 3KaMVpVuCZq9Q==
Message-ID: <sashiko-outbox-289480@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: reject inode creation exceeding journal credit
 limit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261227081438.3016431-1-shawnq1@163.com>
References: <20261227081438.3016431-1-shawnq1@163.com>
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
Date: Sun, 27 Dec 2026 08:27:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ext4: __ext4_new_inode() -ENOSPC preflight triggers futile
  alloc retries
--

commit 9ca9017929ecd6a265a37d67ee6b6fa0d71ed1f3
Author: Shawn Shao <shawnq1@163.com>

ext4: reject inode creation exceeding journal credit limit

This commit adds jbd2_journal_check_start() to check journal credit limits
before starting a handle and calls it from __ext4_new_inode() so oversized
inode-creation requests return -ENOSPC without triggering a JBD2 warning or
ext4_std_error().

> diff --git a/fs/ext4/ialloc.c b/fs/ext4/ialloc.c
> index 3f24063d50e80..0d8e93993cb67 100644
> --- a/fs/ext4/ialloc.c
> +++ b/fs/ext4/ialloc.c
> @@ -1084,6 +1084,15 @@ struct inode *__ext4_new_inode(const struct mnt_id=
map *idmap,
>  			goto out;
>  		}
>  		nblocks +=3D ret2;
> +		if (!(sbi->s_mount_state & EXT4_FC_REPLAY)) {
> +			err =3D ext4_journal_check_start(sb);
> +			if (err)
> +				goto out;
> +			err =3D jbd2_journal_check_start(sbi->s_journal, nblocks, 0,
> +						       ext4_trans_default_revoke_credits(sb));
> +			if (err)
> +				goto out;
> +		}

[Severity: Medium]
Does returning -ENOSPC here cause callers like ext4_mkdir() to run futile
allocation retries through ext4_should_retry_alloc()?

Because the filesystem stays healthy, callers of
ext4_new_inode_start_handle() in fs/ext4/namei.c treat -ENOSPC as transient
space exhaustion and call ext4_should_retry_alloc().  Since
jbd2_max_user_trans_buffers() is fixed for the mount, retrying cannot help.

On a filesystem with free clusters, each failing syscall then runs three
extra passes, forcing up to three synchronous journal commits via
jbd2_journal_force_commit_nested() when s_mb_free_pending is non-zero and
falsely incrementing s_sra_exceeded_retry_limit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227081438.3016=
431-1-shawnq1@163.com?part=3D1
