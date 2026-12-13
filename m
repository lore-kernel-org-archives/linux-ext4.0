Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797140637;
	b=J11grVSkcxaf8N/CfhlwIVuf2m73nttiEAmDBGFHxSJZC0iYCi46SVkF05QHVSPxeL8m
	 fzlpV2IIM5yL4wH3lDij9xJZQuAaPWJCdC4fJ145ehdlGty1bdv88vBqVI0H0wNKtkxBK
	 WvbO0/jM+Eqcdx/vQnLOeDw/JSF4BbD3yesLnskxBNs+8lo7a8Npk0LkHkpjjLRr+CVI7
	 x50vDSfGPWzKU6yWmPIevGLNCq6vAEW2Q+nxm12u2+EFcMMc+1boOO6gNujiwaH0uqFjr
	 O5ZEalSIiKeMi6imqsEUgyvI4mV8EtSQ91KJyMpKPRknBqryBEYOgZePJDi7bjsY/XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797140637;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nsELSQ8aAgiymCaVWPCcHk6wh7jpDBpbZDfE1GM9erk=;
	b=N7zvciZmxWqsgD/JtPseK6kj1FR9p40r9rtdyY7tVZJeoQmY73JUz6W4EPJr+ia0YNTW
	 LeiQbgg37BiHB3NYsx/poAc03fu6ArhVv7/UK/IgROSztptfsCQG462WjoQnQVKCJ7yfB
	 GTjwx5XshYT0mQcSUvqS5cXUt85wE+4AXZeChLzJEYg7sASoa8vQXCISVAah1cRFbKrdQ
	 nqjmEwH4KzXES1ZaCbPC+hLZzaTV1ZE+AXQ9EC8aVLL74qeEh9AqwmpLWFMBS9gsgyBCV
	 X7bmvMOrjGivF3Oj+Gb5xq3XZpHRleG+pgiGq2g2PKqwJ7r8QlK2mBL+WpxAoUxrWRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i8Tg6ryo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E385606A31D
	for <linux-ext4@vger.kernel.org>; Sun, 13 Dec 2026 05:43:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i8Tg6ryo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 009DE1F00936;
	Sun, 13 Dec 2026 05:43:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797140637;
	bh=nsELSQ8aAgiymCaVWPCcHk6wh7jpDBpbZDfE1GM9erk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=i8Tg6ryoPAlTw3LDFAsGoNKnZQ3ZRSvV26qpAZCAywUiitCMRYjqj/ocjOZfu8/0I
	 wENYfKkzOi7Z5RbSaRPrfTxkQ1kg+TbfPONfJRluj9LuuEJbXsEMnMRa8OCh/nDNsl
	 JpNCAz3Bid3gV3FSZuO7oD9AlNKawPh6RWbxAx0qN+LT0Acmt4L855StBA8TNA+ld6
	 XE4zcLSEKJT5zSTDlIpZxwAxPAkjMxhgB+twYmxDgRWiCxQBq3VOEvJorQmkimrT5k
	 rGv+n/ZvtXQzz0WqT+UlBVHq1sLVgpV3RYZiu8QxeZyrmyOyVqj+eVRH6lZkvr3nuM
	 AfQgYgGWYnb2A==
Message-ID: <sashiko-outbox-266324@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 05/15] jbd2: add KUnit test infrastructure and smoke
 tests
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhlb2RvcmUgVHMnbw==?= <tytso@mit.edu>, "Ext4 Developers List" <linux-ext4@vger.kernel.org>
In-Reply-To: <20261213052604.3026989-6-tytso@mit.edu>
References: <20261213052604.3026989-1-tytso@mit.edu>
 <20261213052604.3026989-6-tytso@mit.edu>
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
Date: Sun, 13 Dec 2026 05:43:56 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] jbd2: fx_check_pin_conditions() races with kjournald2 on
  j_checkpoint_mutex
- [Low] jbd2: kunit-gcov target passes nonexistent ext4.info to genhtml
- [Low] jbd2: unsafe reinit_completion() after complete_all() in pause
  gate arming
--

commit 94eabb66768ae121e4163dc64f633a654bc4b1ec
Author: Theodore Ts'o <tytso@mit.edu>

jbd2: add KUnit test infrastructure and smoke tests

This commit adds KUnit build integration, a shared in-memory block-device
test fixture, smoke tests, and a gcov coverage target for fs/jbd2.

> diff --git a/fs/jbd2/Makefile b/fs/jbd2/Makefile
> index 126b4da6c7de8..c8892eec66e2e 100644
> --- a/fs/jbd2/Makefile
> +++ b/fs/jbd2/Makefile

[ ... ]

> +	lcov $(JBD2_LCOV_OPTS) --summary $(JBD2_GCOV_BUILD_ABSPATH)/jbd2.info
> +	genhtml $(JBD2_GENHTML_OPTS) --output-directory $(JBD2_GCOV_BUILD_ABSPA=
TH)/html \
> +		$(JBD2_GCOV_BUILD_ABSPATH)/ext4.info $(JBD2_GCOV_BUILD_ABSPATH)/jbd2.i=
nfo

[Severity: Low]
Does the kunit-gcov target fail here because ext4.info is never generated?

The recipe only produces $(JBD2_GCOV_BUILD_ABSPATH)/jbd2.info, so passing
$(JBD2_GCOV_BUILD_ABSPATH)/ext4.info causes genhtml to fail before writing
the coverage report.

> diff --git a/fs/jbd2/jbd2-test-lib.c b/fs/jbd2/jbd2-test-lib.c
> new file mode 100644
> index 0000000000000..88ce14a16e55d
> --- /dev/null
> +++ b/fs/jbd2/jbd2-test-lib.c

[ ... ]

> +void jbd2_test_gate_arm(struct jbd2_test_disk *d, enum jbd2_io_op op,
> +			bool match_blk, u64 blk, blk_opf_t req_flags_mask)
> +{
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&d->io_lock, flags);
> +	reinit_completion(&d->gate.hit);
> +	reinit_completion(&d->gate.release);

[Severity: Low]
Can reinit_completion() here race with a thread still paused in
jbd2_test_submit_bio()?

complete_all() requires all waiters to have woken and exited before
reinitializing the completion, but jbd2_test_gate_release() does not wait
for the paused thread to leave wait_for_completion_timeout().  If a test
continues past a timed-out KUNIT_EXPECT check and re-arms the gate while
the prior thread is still between unlocking d->io_lock and sleeping:

CPU0 (test thread)                CPU1 (paused thread)
                                  jbd2_test_submit_bio()
                                    check_gate_locked() -> true
                                    spin_unlock_irqrestore(&d->io_lock)
jbd2_test_gate_wait_hit() -> 0
jbd2_test_gate_release()
  complete_all(&d->gate.release)
jbd2_test_gate_arm()
  reinit_completion(&gate.hit)
  reinit_completion(&gate.release)
                                    complete(&gate.hit) <-- spurious wakeup
                                    wait_for_completion_timeout(
                                      &gate.release, ...) <-- 5s timeout

This is a data race on completion->done and can cause the prior thread to
miss the release, hit the 5-second timeout, and set gate.timed_out, which
permanently pins the fixture and module during teardown.  The same race
exists between jbd2_test_cb_gate_arm() and cb_gate_maybe_pause().

Tracking active waiters and waiting for them to drain before calling
reinit_completion() would avoid the race.

[ ... ]

> +	if (mutex_is_locked(&j->j_checkpoint_mutex)) {
> +		*reason =3D "j_checkpoint_mutex still locked";
> +		return true;
> +	}
> +
> +	return false;
> +}

[ ... ]

> +	/* Step 3 & 4: check pin conditions; abort (if safe) and retry once. */
> +	if (fx_check_pin_conditions(fx, &pin_reason)) {
> +		KUNIT_FAIL(fx->test, "jbd2 teardown pin condition: %s",
> +			   pin_reason);
> +		if (fx->journal_alive && fx->journal &&
> +		    fx->journal->j_sb_buffer)
> +			jbd2_journal_abort(fx->journal, -EIO);
> +		fx_try_join_workers(fx, 2 * HZ);
> +		if (fx_check_pin_conditions(fx, &pin_reason)) {
> +			fx->pinned =3D true;
> +			fx->j_disk->pinned =3D true;
> +			fx->fs_disk->pinned =3D true;
> +			if (fx->anon_sb)
> +				fx->anon_sb->pinned =3D true;
> +			__module_get(THIS_MODULE);
> +			return;
> +		}
> +	}

[Severity: Medium]
Can fx_check_pin_conditions() falsely trigger on j_checkpoint_mutex while
kjournald2 is still running?

jbd2_test_fx_cleanup() checks mutex_is_locked(&j->j_checkpoint_mutex)
before jbd2_journal_destroy() stops kjournald2.  When a test returns into
teardown right after starting an asynchronous commit (for example via
jbd2_journal_abort() on a freshly loaded JBD2_FLUSHED journal), kjournald2
legitimately locks j_checkpoint_mutex in jbd2_journal_commit_transaction():

CPU0 (KUnit teardown)             CPU1 (kjournald2)
                                  jbd2_journal_commit_transaction()
                                    if (j_flags & JBD2_FLUSHED)
                                      mutex_lock_io(&j_checkpoint_mutex)
jbd2_test_fx_cleanup()
  fx_check_pin_conditions()
    mutex_is_locked(
      &j_checkpoint_mutex)  <-- false positive
  KUNIT_FAIL(...)
  jbd2_journal_abort(...)
  fx_try_join_workers()  (no workers)
  fx_check_pin_conditions()  <-- still locked
  __module_get(THIS_MODULE)  <-- permanent pin & leak
                                      jbd2_journal_update_sb_log_tail()
                                      mutex_unlock(&j_checkpoint_mutex)

With no unjoined workers, fx_try_join_workers() returns immediately, so the
second check still sees the mutex held.  This causes spurious KUNIT_FAIL
failures, leaks the test gendisks and fixture, and permanently pins
jbd2-test.ko via __module_get(THIS_MODULE).

Waiting for any in-flight commit to finish before checking
j_checkpoint_mutex (or verifying the mutex owner is not kjournald2) would
avoid the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213052604.3026=
989-1-tytso@mit.edu?part=3D5
