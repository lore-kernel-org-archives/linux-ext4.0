Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581560;
	b=xQTkTeYtqBOeCUpxwCl577I3vTKHAylydsVLINRE4rJgLKWzKAiz1UPjvJyTdLUfDpzg
	 lyvI81vPhhINd6TAQH3LQOVFWgMg7NVJaEF8+dULYLWRea+iTDP7gN2WG990Bx3FfuqpF
	 8b1PQ0dpB7zWLp2ToScw91Ph6C0wMbUFeGONWqiMO4SkSdWX5O8JGQyK+sPl1VC30aXSm
	 8sj0SeCh661UGJoBiuvo9gUwI+rWP4hmzO9tutxDAXBZz8aaP64DZNAPSR0la+ps9NCAa
	 NtNySR7yRqWiVVyutarykoR4nEYclEMwIu6OL+gX40qFZvfOi8LDrjnDMdr9NyOOMcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581560;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=A0wooD4939+FQY62sJYThBzGfVl261i0Skvvp7Iv1sY=;
	b=az++KyVeeQvZkMqklD/4+tqhlVKYgwakvFhtPlrKbHNiAkcSyTm2n7RDUK5iBzXBs1nS
	 VYitsBZqxdtdf3+oQWFCEdsY2s2q2gLjdDud6RqTnIR7ZBC/j6VziIthxUug4lJ9EB+i3
	 /WjQb+SXC2Jg3tFwsIKf8ugXyLwnhhAg2hZXqNWbvPq+43rRmbVjO5A84Qc9/XN6WLkJY
	 1sbzXPUNX1SFJ0hM+SV/933xKuFNKPt9DBiTa0Lxcpxl2reRhNGpbwUXiq8bPPbjWdCwC
	 KKK2hpFgGCF4DjesBKsVFmlbv2Wt7k6/DTAsUPWAOyyESBSShn0IMUCTO5BXr+Bm36w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=osQ+gz3z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3BA0606A32D
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 08:12:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=osQ+gz3z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19B351F000D9;
	Fri, 18 Dec 2026 08:12:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797581560;
	bh=A0wooD4939+FQY62sJYThBzGfVl261i0Skvvp7Iv1sY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=osQ+gz3zdVLTfmlfLPrlTUOB2BGwUkrcf3Vn4g5fAsTHjvH4nvk0xlka54/8usF/V
	 f+djmUMzppL/c7YhXA3C1/Q5QdKFtSYpSv0wk/Dpqnqua5O+328Bhl1ElFM5hE3yWQ
	 LGTjpVtP1FrVB72E0k2knPeE0LBvxMJf5pyUq5A6xedoN9gwkzd8VfbPteqckJ16JR
	 yxSTymdSI8vGKkj85Q6Jtv6O+0StJfwXwpjHW7yIRx+9t9l5Mc6EKP3Hhon2kkiydc
	 QQhOkHGIJmomShTJRgCs1DqzDhPAjSyaMNdyzhhHM+mwUDiox5ngeij88wsvqmnDRF
	 wPP90IfLXMIIQ==
Message-ID: <sashiko-outbox-276972@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] ext4, jbd2: avoid fast commit deadlock with
 jbd2_journal_lock_updates()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julian Sun" <sunjunchao@bytedance.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261218080001.2350423-3-sunjunchao@bytedance.com>
References: <20261218080001.2350423-1-sunjunchao@bytedance.com>
 <20261218080001.2350423-3-sunjunchao@bytedance.com>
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
Date: Fri, 18 Dec 2026 08:12:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ext4, jbd2: Fixes trailer cites 857d32f26181 instead of
  2729cfdcfa1c
--

commit 77270e95acc14dfe9c558b367cbfad60143724c0
Author: Julian Sun <sunjunchao@bytedance.com>

> ext4, jbd2: avoid fast commit deadlock with jbd2_journal_lock_updates()
>
> On an ext4 filesystem with fast_commit enabled, running fast commit (e.g.
> fsync() or O_SYNC fallocate()) together with operations that flush the
> journal under jbd2_journal_lock_updates() (e.g. EXT4_IOC_GROUP_EXTEND,
> EXT4_IOC_RESIZE_FS, ext4_freeze(), remount, or EXT4_IOC_CHECKPOINT) can
> hang the filesystem permanently.
>
> This happens because of a three-way deadlock between
> JBD2_FAST_COMMIT_ONGOING (FC_ONGOING below), journal->j_blocked, and
> kjournald2:
>
>   Task A (fast commit)     Task B (resize/flush)    kjournald2
>   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D     =3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D    =3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D
>   jbd2_fc_begin_commit()
>     set FC_ONGOING
>   ext4_fc_flush_data()
>                            jbd2_journal_lock_updates()
>                              j_blocked =3D true
>                            jbd2_journal_flush()
>                              start commit --------> commit_transaction()
>                              jbd2_log_wait_commit()   wait on j_fc_wait
>                              (waits for kjournald2)   (waits for A to
>                                                        clear FC_ONGOING)
>   jbd2_journal_lock_updates()
>     wait on !j_blocked
>     (waits for B to
>      unlock updates)
>
> To break the deadlock, share __jbd2_journal_lock_updates() between
> jbd2_journal_lock_updates() and a new jbd2_journal_trylock_updates()
> that returns -EAGAIN if j_blocked is already set, and use it in Step 4
> of ext4_fc_perform_commit(). On -EAGAIN, ext4_fc_commit() takes its
> existing fallback path to a full commit.
>
> Fast commit is a best-effort optimization that can always fall back to a
> full commit when a journal barrier is active. Letting fast commit back off
> keeps jbd2_journal_lock_updates() free of fast-commit dependencies for
> all other callers (including ocfs2). By contrast, making
> jbd2_journal_lock_updates() wait for ongoing fast commits would add a new
> lock dependency under outer locks like s_writepages_rwsem (e.g.
> ext4_change_inode_journal_flag()) and could starve barrier callers under
> heavy fsync() load.
>
> Also return -EAGAIN from jbd2_fc_begin_commit() when j_blocked is set so
> fast commit backs off early under an external barrier. Checking j_blocked
> after ongoing commits still lets concurrent fsync() callers wait on
> j_fc_wait during an active fast commit's own barrier. In
> ext4_fc_commit(), count -EAGAIN as EXT4_FC_STATUS_INELIGIBLE instead of
> EXT4_FC_STATUS_FAILED.
>
> Verified with concurrent fast commit writers against EXT4_IOC_CHECKPOINT,
> online resize2fs, and fsfreeze in KVM; the hang no longer reproduces.
>
> Reported-by: syzbot+4ee057e61dec17f56dd3@syzkaller.appspotmail.com
> Closes: https://lore.kernel.org/linux-ext4/6b158edb.fe9f304b.d2479.0118.G=
AE@google.com/
> Fixes: 857d32f26181 ("ext4: rework fast commit commit path")
> Cc: stable@vger.kernel.org
> Signed-off-by: Julian Sun <sunjunchao@bytedance.com>

[Severity: Low]
Should the Fixes tag cite commit 2729cfdcfa1c ("ext4: use
ext4_journal_start/stop for fast commit transactions") instead of
857d32f26181 ("ext4: rework fast commit commit path")?

Commit 857d32f26181 ("ext4: rework fast commit commit path") only moved
jbd2_journal_lock_updates() from jbd2_fc_begin_commit() into
ext4_fc_perform_commit().  The deadlock between JBD2_FAST_COMMIT_ONGOING,
a journal update barrier, and kjournald2 was already present since
2729cfdcfa1c ("ext4: use ext4_journal_start/stop for fast commit
transactions"), which first called jbd2_journal_lock_updates() right after
setting JBD2_FAST_COMMIT_ONGOING in jbd2_fc_begin_commit().

With Cc: stable@vger.kernel.org, citing the newer commit may cause stable
automation to skip affected LTS branches (6.1.y, 6.6.y, and 6.12.y).

  Fixes: 2729cfdcfa1c ("ext4: use ext4_journal_start/stop for fast commit t=
ransactions")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218080001.2350=
423-1-sunjunchao@bytedance.com?part=3D2
