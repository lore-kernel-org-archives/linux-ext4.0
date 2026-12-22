Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797911526;
	b=wqQ01WlBYqIqSch+64OvrNNQr3v7SEzS4CwbhbVh5Zy/9WmrkFMqtFRLKtyp6OSPBPlr
	 eNKOi5CdDUc5eqTi9bYum8MbvuVR+9MHBKsjntc4EnjH3y9Y7VflZniWkR/H7wjyu5kMG
	 0Kc+HJnIaDIBQCMbH0CQUBrWwhYZ2+cLc2cgNcdKseM5iVT7Oo4Y9zdKHWjJUrSNjepdk
	 KQImQCF+KW4hdCFC3kkcYpqQzY6HuuwMXilM0OBPTXYOae0HimuPiU0gAixF/EdpcW6Kq
	 YAOZmBQhuGRXhFrXUk3khDM10IBf2LqD5lWXLDM3S49aWCw138Kl862G2HhuaKi67aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911526;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5kgPCg7QX83axoEBGM+OqDmhgTS1TC5m+R3kKmOsD1M=;
	b=ROw18nAD0C/84dvLcvzXnava7FpbLsrDb2K0fIh1WmqZ956kvB1igGsgjXgc39y1l9/u
	 Qp1lHG8Sv7esvu+aqEe84zNdODp+7kyDh5vGzyB9ZW+j0wK1UjEexTxzXNKEHi6sc2K2N
	 Xr+l3plUET6ee1Kd6NAKRGk9eklLT1ksPVGapIbHjAo265+ZvFl2W3mrj92ffnPqh69pe
	 BTZ1wVpc6KbSSCc1HrlWJyZ6lCG1UdJhKh8mQjSlElxh5YtsBrzeQ15ZR+BTHrOPIR9Vz
	 shS2N9v7LDKjY9BrwDlPgab6fclWX8o4Qyjs06po5HO0of4MRJtuDG7lEn48BTPAxVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="IRA/s1ly";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD30606A31A
	for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 03:52:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRA/s1ly
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50D271F000D9;
	Tue, 22 Dec 2026 03:52:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797911526;
	bh=5kgPCg7QX83axoEBGM+OqDmhgTS1TC5m+R3kKmOsD1M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IRA/s1ly/zeeaSwcE2+mmKx3wj9dWbPZ3UYhGokasGhPy7Pb6Dr/hOfdR42PNXjap
	 jVpK4aBjuQKDMKhVUj2mG/dsZmJkE08yUj7a2gjGh3Oc+9xpqck9B+yUYnIES0Wj7D
	 rsq/p8469VXkDituKUJ5qhF96zGkA+P8YOqM+pXdJxX03iKhwW3UMgndnwXr3nUDrL
	 z7Pat79jYhxtYZ9XzxDFI9jsllvtgRphGS0U3RpuAPc48T9zPqTWoaQk13VboNlQQ1
	 efWpNlUwV+7GJI71mR3Fsk+6e1faRHKUT0MTaT+O7V4t4zSwZeE8Dx5QJD2Ulu2Vd9
	 crqwdXgJbugSQ==
Message-ID: <sashiko-outbox-283727@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/4] jbd2, ext4: track fast commit tids to preserve
 staging updates
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xing Ma" <maxing.lan@bytedance.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261222113706.1478467-3-maxing.lan@bytedance.com>
References: <20261222113706.1478467-1-maxing.lan@bytedance.com>
 <20261222113706.1478467-3-maxing.lan@bytedance.com>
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
Date: Tue, 22 Dec 2026 03:52:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] jbd2: write_lock thundering herd on j_fc_wait wakeup in
  jbd2_fc_begin_commit()
--

commit d99b768b85da5ac51720b223125dc9c73d9ce295
Author: Xing Ma <maxing.lan@bytedance.com>

jbd2, ext4: track fast commit tids to preserve staging updates

This commit replaces ext4's s_fc_subtid counter with monotonic 64-bit
j_fc_running_tid and j_fc_committed_tid counters in jbd2 and loops in
jbd2_fc_begin_commit() until the sampled batch is committed or a new fast
commit is started.  It also wakes j_fc_wait on journal abort and propagates
-EIO across the fast commit paths.

> diff --git a/fs/jbd2/journal.c b/fs/jbd2/journal.c
> index 26dd55c243042..6220a9afff7fb 100644
> --- a/fs/jbd2/journal.c
> +++ b/fs/jbd2/journal.c

[ ... ]

> @@ -715,34 +736,30 @@ int jbd2_fc_begin_commit(journal_t *journal, tid_t =
tid)
>  		return -EINVAL;
> =20
>  	write_lock(&journal->j_state_lock);
> -	if (tid_geq(journal->j_commit_sequence, tid)) {
> -		write_unlock(&journal->j_state_lock);
> -		return -EALREADY;
> -	}
> -
> -	/*
> -	 * The log was emptied and the superblock on disk says so, which makes
> -	 * recovery skip the fast commit area as well. Only a full commit
> -	 * records the log tail again.
> -	 */
> -	if (journal->j_flags & JBD2_FLUSHED) {
> -		write_unlock(&journal->j_state_lock);
> -		return -EINVAL;
> -	}
> -
> -	if (journal->j_flags & JBD2_FULL_COMMIT_ONGOING ||
> -	    (journal->j_flags & JBD2_FAST_COMMIT_ONGOING)) {
> -		DEFINE_WAIT(wait);
> +	fc_tid =3D journal->j_fc_running_tid;
> +	while (1) {
> +		ret =3D jbd2_fc_check_state(journal, tid, fc_tid);
> +		if (ret) {
> +			write_unlock(&journal->j_state_lock);
> +			return ret;
> +		}
> +		if (journal->j_flags &
> +		    (JBD2_FULL_COMMIT_ONGOING | JBD2_FAST_COMMIT_ONGOING)) {
> +			DEFINE_WAIT(wait);
> =20
> -		prepare_to_wait(&journal->j_fc_wait, &wait,
> -				TASK_UNINTERRUPTIBLE);
> -		write_unlock(&journal->j_state_lock);
> -		schedule();
> -		finish_wait(&journal->j_fc_wait, &wait);
> -		return -EALREADY;
> +			prepare_to_wait(&journal->j_fc_wait, &wait,
> +					TASK_UNINTERRUPTIBLE);
> +			write_unlock(&journal->j_state_lock);
> +			schedule();
> +			finish_wait(&journal->j_fc_wait, &wait);
> +			write_lock(&journal->j_state_lock);
> +			continue;
> +		}
> +		break;
>  	}

[Severity: Medium]
Can re-acquiring write_lock(&journal->j_state_lock) on every j_fc_wait wake=
up
cause a writer convoy that stalls concurrent start_this_handle() callers?

Waiters register non-exclusively via prepare_to_wait(), so wake_up() in
__jbd2_fc_end_commit() wakes all of them at once.  One waiter starts the ne=
xt
fast commit while the rest serialize on write_lock() just to sleep again, t=
hen
serialize a second time on the next wakeup only to return -EALREADY.

Previously, woken waiters returned -EALREADY without retaking j_state_lock =
and
checked s_fc_subtid locklessly.  Because queued writers set _QW_WAITING on
j_state_lock, this regression stalls read_lock(&journal->j_state_lock) in
start_this_handle() across all CPUs until the writer convoy drains.

Re-checking jbd2_fc_check_state() and re-queueing under read_lock() after
wakeup, and taking write_lock() only when starting a fast commit, would avo=
id
the unnecessary exclusive lock acquisitions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222113706.1478=
467-1-maxing.lan@bytedance.com?part=3D2
