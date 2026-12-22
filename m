Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797911653;
	b=hzlUhhELN5wLm/SEgaBcAlzm5Fw8nYLR+tPBWX6lcrOFjvaQMtEFR2ke+2PG3D91b643
	 kwhngclTnP5sswJqhwx24Vj/35aMszs5K1i5l8XQq5oGZ9IsnS5JqqZ6KG4g9GJgMHZnS
	 5HNDZtlKxRzyzXOcNAXVpSJdwjsQED+1VR4kvlOEu9HZDYQr9Panqwk2JrIqodRxLfhK1
	 UxnfEmjyAcmRRK6KH1t6M+8xjFBA/FNMY/+820QxtIQUDoKQ0wYajohpQDwXxbRLXYJWl
	 pOGXGQDH3X7NV8eh+iXmYbU4DYOI6tSdu2YjqTBY9L6I5rSixIeRiINJoTta1lrCBVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911653;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dlMMiLNhER38N5VVdafWv5WZblg2/mQiiCufko+zkpM=;
	b=R5UqmNhtxZ00weXPtP7flKTNf3qlocVla+EZ6tHF+GTFKyL9TfuY5ruRrvc8pSwyApD2
	 klBrc1wq7SWCEvYiqdhl3tsp5XXLY2Byu2rq9krdfHl3A8+HelStRrfCvKbuHyYbwr1h/
	 /+318v+2/CGLXZwmJ2ZvknWeDOUI2Twwp22YBtvkWVXg6H3dc0DZ05BvTGwNOC95eV4NR
	 pOnJU0MukcYMdjTCr76v1K1NIDTSQ/F1yyL4by3lgQbEiFbo1W2eNAPBc5ygrQ3AUQGGy
	 +CnT02pyzgzQuIVPgPbSe702AljTQwgITM71wANQbUmqP3wPupIzZoTsCGsxHmmRbCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O+U7b1Nx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1347C606A31A
	for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 03:54:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O+U7b1Nx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B30BC1F000D9;
	Tue, 22 Dec 2026 03:54:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797911652;
	bh=dlMMiLNhER38N5VVdafWv5WZblg2/mQiiCufko+zkpM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O+U7b1Nx33IwDn3dbcMaQSDBEHrP7yiRh783mrozEOS5VpGA91Eir++kp22uPshDS
	 OWNsJ1gltOMSYR3KiVLoLL6iz1DXVHCdVuvUuBnsrysB7MO0OIZcmVkEDkJYpudkOM
	 G7plOMaWwgv5YpmpyhlBBUrlyr7hqaZb61o4Dm5SwiMkzjb1Zh+tsoCKKNMUSIPLRQ
	 Xn2n0+I0mlyyEW4qy5gioVYfRn8jqPX3W4l40s5HEeKEmse66L0gTHWQaEZBitlagv
	 uaJnG/qlq2vE1PQvUv+vZH8iqoHksLRjyRrXe1FagwTc244j6KQ0iiftENOqtG59LB
	 vMMz/a2yFy4Bw==
Message-ID: <sashiko-outbox-283730@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/4] jbd2, ext4: track fast commit ineligibility on
 jbd2 transactions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xing Ma" <maxing.lan@bytedance.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261222113706.1478467-4-maxing.lan@bytedance.com>
References: <20261222113706.1478467-1-maxing.lan@bytedance.com>
 <20261222113706.1478467-4-maxing.lan@bytedance.com>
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
Date: Tue, 22 Dec 2026 03:54:12 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ext4: O(N) staging scan and redundant i_fc_lock in
  ext4_fc_cleanup()
- [Medium] jbd2: exclusive j_state_lock write_lock in
  jbd2_fc_mark_ineligible()
--

commit c365dda01cc503a73a00df36587c8b14529cdadc
Author: Xing Ma <maxing.lan@bytedance.com>

jbd2, ext4: track fast commit ineligibility on jbd2 transactions

This commit moves fast commit ineligibility tracking from ext4's superblock
flags onto jbd2's transaction_t and handles, filters stale staging queue
entries during full-commit cleanup, and marks linked-inode eviction ineligi=
ble
under s_fc_lock.

[ ... ]

> diff --git a/fs/ext4/fast_commit.c b/fs/ext4/fast_commit.c
> index 83d53b871e6db..bf2d1b07b03a9 100644
> --- a/fs/ext4/fast_commit.c
> +++ b/fs/ext4/fast_commit.c

[ ... ]

> @@ -1763,19 +1791,56 @@ static void ext4_fc_cleanup(journal_t *journal, i=
nt full, tid_t tid)
>  		kmem_cache_free(ext4_fc_dentry_cachep, fc_dentry);
>  	}
> =20
> +	if (full) {
> +		struct ext4_fc_dentry_update *tmp_dentry;
> +		struct ext4_inode_info *tmp_ei;

[ ... ]

> +		list_for_each_entry_safe(fc_dentry, tmp_dentry,
> +					 &sbi->s_fc_dentry_q[FC_Q_STAGING],
> +					 fcd_list) {
> +			if (!tid_geq(tid, fc_dentry->fcd_tid))
> +				continue;
> +			list_del_init(&fc_dentry->fcd_list);
> +			list_del_init(&fc_dentry->fcd_dilist);
> +			release_dentry_name_snapshot(&fc_dentry->fcd_name);
> +			kmem_cache_free(ext4_fc_dentry_cachep, fc_dentry);
> +		}
> +		list_for_each_entry_safe(ei, tmp_ei, &sbi->s_fc_q[FC_Q_STAGING],
> +					 i_fc_list) {
> +			bool drop;
> +
> +			spin_lock(&ei->i_fc_lock);
> +			/* i_sync_tid only advances monotonically; see above. */
> +			drop =3D tid_geq(tid, data_race(READ_ONCE(ei->i_sync_tid)));
> +			if (drop)
> +				ext4_fc_reset_inode(&ei->vfs_inode);
> +			spin_unlock(&ei->i_fc_lock);
> +			if (drop)
> +				list_del_init(&ei->i_fc_list);
> +		}
> +		sbi->s_fc_bytes =3D 0;
> +	}

[Severity: Medium]
Can these two staging-queue loops do unnecessary work and add lock contenti=
on
under s_fc_lock during every full commit?

__track_dentry_update() appends to s_fc_dentry_q[FC_Q_STAGING] under an act=
ive
handle, and tid + 1 handles only start after jbd2_journal_wait_updates()
drains tid.  Using continue instead of break therefore walks every tid + 1
dentry update accumulated during the full commit under the global s_fc_lock.

The s_fc_q[FC_Q_STAGING] loop also rescans newer-transaction inodes just
requeued from FC_Q_MAIN and unconditionally takes ei->i_fc_lock on each one.
Filtering s_fc_q[FC_Q_STAGING] before requeuing FC_Q_MAIN inodes and checki=
ng
ei->i_sync_tid locklessly first would avoid contending with tid + 1 writers.

[ ... ]

> diff --git a/fs/jbd2/journal.c b/fs/jbd2/journal.c
> index 6220a9afff7fb..868f0b8f9a439 100644
> --- a/fs/jbd2/journal.c
> +++ b/fs/jbd2/journal.c
> @@ -792,6 +792,55 @@ void jbd2_fc_clear_commit_ongoing(journal_t *journal=
, int full)
>  }
>  EXPORT_SYMBOL(jbd2_fc_clear_commit_ongoing);
> =20
> +void jbd2_fc_mark_ineligible(journal_t *journal, handle_t *handle)
> +{

[ ... ]

> +	write_lock(&journal->j_state_lock);
> +	if (journal->j_running_transaction)
> +		WRITE_ONCE(journal->j_running_transaction->t_fc_ineligible,
> +			   true);
> +	else
> +		WRITE_ONCE(journal->j_flags,
> +			   journal->j_flags |
> +			   JBD2_FAST_COMMIT_INELIGIBLE_NEXT);
> +	write_unlock(&journal->j_state_lock);
> +}

[Severity: Medium]
Does taking exclusive write_lock(&journal->j_state_lock) here stall concurr=
ent
handle starts during inode reclaim bursts?

Linked-inode eviction now calls __ext4_fc_del() -> ext4_fc_mark_ineligible()
with a NULL handle under s_fc_lock for every evicted inode with pending
i_fc_list or i_fc_dilist state.  Each call blocks new read_lock() handle
starts in start_this_handle() across CPUs even when t_fc_ineligible is set.

Because t_fc_ineligible is a monotonic latch and start_this_handle() already
sets it under read_lock(&journal->j_state_lock), taking read_lock() first a=
nd
falling back to write_lock() only when !j_running_transaction and
JBD2_FAST_COMMIT_INELIGIBLE_NEXT is unset would avoid the contention.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222113706.1478=
467-1-maxing.lan@bytedance.com?part=3D3
