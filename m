Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797910646;
	b=PRjZUUbQXJEvbcpbK9573Qg80ffjvi4X2SLkW3OPBuvNauBhPqrwkIXmLZuUqdP7l1/a
	 TIUMtH24MISKw6WCAazqOXg58KxswHgoWJcbQpCF1VrjwQLJkOOXf5g4+AJgP9PwQBJx2
	 5L+estMCQzdF2NWmKfNl5MoRE6xvCrisQO7t9kAXRbucA5UzzNqikV5Jm4KyUHzJcgjSJ
	 ACV5E2p7kZ8MFkhI0HVJij9lkBDTVsqj+3MgzvRmhTr9y5HinhkLlujgL9xl/tyVcugJS
	 qGLTUMFbxTM9A689wCFCKQSSby2R/U1XEbWPXAw8HS+RNzlprkEDUZ00Aj5Isx2EzPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797910646;
	h=DMARC-Filter:DKIM-Signature:Date:Message-Id:Cc:Mime-Version:Subject:
	 X-Original-From:X-Lms-Return-Path:To:From:Content-Transfer-Encoding:
	 Content-Type;
	bh=ebyLK1fEYuBx70soU8AAqTOHdwA1trQ7MKXjJxviKqg=;
	b=l4MGa1B5OUmI6fyNDKSfPFXBsuLfppdcNKIVHB+5W/GJvWB7vgWDH/MbE636IbzGiqLZ
	 vQ9VDRmmjEnIFlC9+UPOim9VnV7ZnHwW+hYAEI+Vlk8w3gg6ByOkttYBSrvilBopQ1cRm
	 q0zfk1r9T49moD1jlfLGj7oXcNVdhSNFBzA+Qpmb2+dugyMM3P/MTxM0PCi/vNUHwUnwU
	 +JyPJNUTMSMU9KHNOl+I+g5ztRYoQ1dJjc9dyJ+eUTOFLbDs87JoXsuB0r4kRdyPzpwy9
	 Kf9+zRTVNbMHsH9Kqjy65qiTOAezmzibIzr3Y5Gf0etZp072KDqAL2N4kFirJRsk9dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=LuCkD+Dh;
	arc=none smtp.remote-ip=209.127.230.114
Received: from va-1-114.ptr.blmpb.com (va-1-114.ptr.blmpb.com [209.127.230.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FCD7606A31A
	for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 03:37:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FCD7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=LuCkD+Dh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797910640; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=ebyLK1fEYuBx70soU8AAqTOHdwA1trQ7MKXjJxviKqg=;
 b=LuCkD+Dhqbrd5lDVUOInvz4RZMYWBI99FS8FU45JkzI4PE06WM7X3CpKP7MJSFD859r2A6
 zC5N+Chu7IaS17FkQpEE1OuPbZ4YPBcsAnGo0lWjPpDZ7+9AgR7Fgsr/M8oiPrk0Tfcf8D
 jGX4OXRtGnmyNzEOZP8VkbGmVp/YbDNYiubtLOCvzGxOBKHVICjfH+liXyMnBvGIWDibdq
 NbFTcnHwFUr8F6RRudFlaS4SQkEcXsqBuWfqSOzlP2zwy484/oCOaSw5lYqpUfzRWlLiP0
 l5Xxt97mphD79s4jJeAc2oQr6p09nmI/OttKIJ9uhsut+A+5nzzAW6mf+ccuEQ==
Date: Tue, 22 Dec 2026 11:37:06 +0800
Message-Id: <20261222113706.1478467-1-maxing.lan@bytedance.com>
Cc: "Zhang Yi" <yi.zhang@huawei.com>, 
	"Baokun Li" <libaokun@linux.alibaba.com>, 
	"Ojaswin Mujoo" <ojaswin@linux.ibm.com>, 
	"Ritesh Harjani" <ritesh.list@gmail.com>, <linux-ext4@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Subject: [PATCH v4 0/4] jbd2, ext4: fix fast commit tracking and eligibility races
X-Original-From: Xing Ma <maxing.lan@bytedance.com>
X-Lms-Return-Path: <lba+26b29f06f+bfb078+vger.kernel.org+maxing.lan@bytedance.com>
To: "Theodore Ts'o" <tytso@mit.edu>, "Jan Kara" <jack@suse.cz>
From: "Xing Ma" <maxing.lan@bytedance.com>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=UTF-8

This series fixes three concurrency bugs in the jbd2/ext4 fast commit
tracking and admission paths and adds KUnit coverage for them:

1. Clearing ongoing commit flags while holding s_fc_lock (Patch 1):
   ext4_fc_cleanup() previously drained FC_Q_STAGING and released
   s_fc_lock before jbd2 cleared JBD2_FAST_COMMIT_ONGOING /
   JBD2_FULL_COMMIT_ONGOING, allowing concurrent writers to queue new
   updates onto FC_Q_STAGING after the splice and strand them across
   subsequent fast commits.

2. Tracking fast commit batch tids in jbd2 (Patch 2):
   Waiters blocked in jbd2_fc_begin_commit() on an ongoing fast commit
   previously returned -EALREADY as soon as that commit finished, even
   though their own updates may have landed on FC_Q_STAGING and were not
   included in that commit.  Track monotonic u64 j_fc_running_tid and
   j_fc_committed_tid counters in jbd2 so waiters only return -EALREADY
   once a full commit covers their target tid or a newer fast commit
   batch has completed.

3. Moving fast commit ineligibility onto jbd2 transactions (Patch 3):
   Storing ineligibility on the superblock allowed an ineligible
   committing transaction to suppress tracking for a newer transaction,
   and allowed cleanup to clear the flag before a fallback full commit
   completed.  Move ineligibility to transaction_t->t_fc_ineligible
   (with handle propagation via h_fc_ineligible across restarts and
   reserved-handle attachment), drop stale staging entries covered by a
   full commit, recheck eligibility under s_fc_lock during snapshot, and
   mark resize/migrate/xattr handles before mutations or credit
   extensions can restart them.

4. KUnit coverage (Patch 4):
   Add KUnit tests covering ongoing-flag cleanup and staging drain in
   ext4_fc_cleanup(), concurrent leader/waiter follow-up commits with
   TLV/CRC validation, 64-bit counter progression, journal abort wakeup,
   reserved-handle ineligibility propagation, mixed-queue CREAT
   fallback, stale staging cleanup, and linked-inode eviction.

Changes in v4:
- Patch 1: Removed the ext4_fc_clear_commit_ongoing() KUnit static-stub
  wrapper, its declaration in fs/ext4/ext4.h, and its
  EXPORT_SYMBOL_FOR_EXT4_TEST() export; ext4_fc_cleanup() now calls
  jbd2_fc_clear_commit_ongoing() directly under s_fc_lock with zero
  test-only wrapper in production code.
- Patch 4: Removed stub_fc_clear_commit_ongoing() and its static-stub
  counters; verified ongoing-flag clearing and staging drain directly
  via observable post-cleanup state (jbd2_fc_commit_ongoing(), empty
  FC_Q_STAGING, and subsequent tracking landing on FC_Q_MAIN) and
  tracked cleanup invocations via atomic_t fc_cleanup_calls in the
  existing j_fc_cleanup_callback test wrapper.

Changes in v3:
- Addressed Jan Kara's review feedback across Patches 1-3:
  * Clear ongoing flags inside ext4_fc_cleanup() while holding s_fc_lock
    via jbd2_fc_clear_commit_ongoing(), handling fallback and journal
    abort safely without leaving stuck flags.
  * Track monotonic u64 j_fc_running_tid / j_fc_committed_tid in jbd2
    with single-lock entry sampling in jbd2_fc_begin_commit() and remove
    the ext4-side s_fc_subtid retry loop.
  * Move fast commit ineligibility onto jbd2's transaction_t (never
    cleared during a transaction's lifetime) with h_fc_ineligible
    propagation, JBD2_FAST_COMMIT_INELIGIBLE_NEXT for handleless/detached
    callers, fcd_tid/i_sync_tid stale staging filtering on full commit,
    and early handle marking in xattr/migrate/resize.
- Added dedicated KUnit race coverage in Patch 4.
- Standalone minimal backports for stable trees can be provided on
  request if preferred over backporting the jbd2 refactor.

Testing:
- checkpatch.pl --strict: 0 errors, 0 warnings, 0 checks on all 4 patches.
- Build matrix on base aceadbccd428f (tytso/ext4.git dev): gcc-14 W=1
  (KUNIT=n/y), per-commit bisect W=1 KUNIT=n (4/4), allmodconfig W=1,
  LLVM=1 W=1, sparse C=2 __CHECK_ENDIAN__, ARCH=arm64 W=1, and
  coccicheck (fs/ext4 and fs/jbd2: 0 new warnings).
- UML PROVE_LOCKING KUnit: all ext4_* suites pass (562/562) and 20/20
  iterations of ext4_fast_commit_test (11/11) pass; negative check
  confirmed test_fc_cleanup_and_stats fails without Patch 1's cleanup
  call.
- KVM (KASAN + PROVE_LOCKING): ext4_fast_commit_test (11/11), functional
  fast/nodelalloc/nofast + fsck (3/3), xfstests generic/001 013 023 455
  (4/4), fc_info telemetry checks, and xattr + ea_inode functional and
  unchanged re-set tests all pass with zero KASAN or lockdep
  diagnostics.

Xing Ma (4):
  jbd2, ext4: clear ongoing flags while holding s_fc_lock
  jbd2, ext4: track fast commit tids to preserve staging updates
  jbd2, ext4: track fast commit ineligibility on jbd2 transactions
  ext4: add KUnit coverage for fast commit tracking races

 fs/ext4/ext4.h              |    9 +-
 fs/ext4/fast_commit-test.c  | 1001 +++++++++++++++++++++++++++++++----
 fs/ext4/fast_commit.c       |  237 ++++++---
 fs/ext4/fast_commit.h       |    3 +-
 fs/ext4/inode.c             |    5 +-
 fs/ext4/ioctl.c             |   15 +-
 fs/ext4/migrate.c           |    1 +
 fs/ext4/namei.c             |    4 +-
 fs/ext4/resize.c            |    5 +
 fs/ext4/super.c             |   15 +-
 fs/ext4/xattr.c             |   48 +-
 fs/jbd2/commit.c            |   13 +-
 fs/jbd2/journal.c           |  217 ++++++--
 fs/jbd2/transaction.c       |   10 +
 include/linux/jbd2.h        |   72 ++-
 include/trace/events/ext4.h |   10 +-
 16 files changed, 1389 insertions(+), 276 deletions(-)


base-commit: aceadbccd428fb8e6593b27a3091d961f80225d1
-- 
2.39.5
