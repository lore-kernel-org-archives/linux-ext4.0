Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056740;
	b=QR6E0zj051ktYocyzyvcPKVm3OxP99OkHXVgRi25iOMicr4Xa6ftyE7dchChqJ3WS8iM
	 hih7jx42fiKEsa5R5xVuX670e5AG5isFzfwngE8xu7fIAOGQYhmPB/0s5JrQQGE8K8q/c
	 wLs111A67i4gpyd4i+ydz0/iRvTH1KXR1MCjQsUIHmi6XsMCPe5nKtZ8O+iK9PGBTKoqA
	 zKw0sIREMWcnhYvYMmyWPqOZkxFdTbr9z/2Oddsh5OdQ83EMUS9j6g3/o1OBmsJy5eMCP
	 1GxVPADXo0aPrU0ONYgPibXZYRDH56fpkP7V2XOsrNxIq7Q2fTRhHHpi9RJJpcXYw/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056740;
	h=DMARC-Filter:DKIM-Signature:X-Lms-Return-Path:
	 Content-Transfer-Encoding:X-Mailer:To:From:Subject:Mime-Version:
	 In-Reply-To:Content-Type:Cc:Message-Id:References:X-Original-From:
	 Date;
	bh=W/S2f6MNQWGe8DNWl/kzozt6FAl6Xfe8Nm8at2U4ta0=;
	b=RTtglXPJ4vndXeBxnMj4uoxDRV2JII/SgvTrI7cPsKF3dEo2sfL5UV5rBzJFEuMeZMGj
	 //W9jOEwYfkq81pa7EebYIk3mSDkZa2/xRP6k/dF8BxIPKR6f3p2ypq5KbG9ehFaPm1yY
	 pbwTOFQiKdCVlGAD8TGIunav0ChjZRGP92Tr4+76q+VEoDvK16FF344rFSV8bD/IX1CU1
	 LA/lnQxKDdeH7Z6JRqu2m1KZjR+FAYahoRbBZN2zZ4jU+SrF2oDqRv/hxsWzQ99nSOj8C
	 oFzTqzqidTYomsfT6H+cTRflj7QsfyAM3fIpNJ5G6M5tI8WW2aj4yVz3mEUFJTqvYPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=U43r6NH5;
	arc=none smtp.remote-ip=209.127.231.115
Received: from va-2-115.ptr.blmpb.com (va-2-115.ptr.blmpb.com [209.127.231.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A352606A31C
	for <linux-ext4@vger.kernel.org>; Mon, 30 Nov 2026 16:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A352606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=U43r6NH5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796056735; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=W/S2f6MNQWGe8DNWl/kzozt6FAl6Xfe8Nm8at2U4ta0=;
 b=U43r6NH5cF6ZnyF3H4LlR39C/CaeWfmr50lNDLKvpKKdgzthcJT8V4PL83XxBgBYCLwuQ8
 ol/ULSknHSjNErdR8Pu6XO6R97tMIrGYn57RawaYqogBgfhoy1xtFAF+bnZusfUN5Vn3JW
 IUyEjIOtU5SyN2F3G7v7u8Q5IzP2GkApprmiqraDEYivMPtm9rUlYvUzwHg00ZoGsfNgHr
 y2BPmrSK9dzy3cdGLJQLkaHGNCsswPHWA/YW3W9S54UR+RpRQJdN/r09x4F+TOK9kBvDCr
 pawxleIEnh15ywDHUAR296YiObVb/pslvL8bZ0fVqS0PNFj0Bpvt7Umh/vfU7w==
X-Lms-Return-Path: <lba+26b0da69d+13e229+vger.kernel.org+maxing.lan@bytedance.com>
Content-Transfer-Encoding: 7bit
X-Mailer: git-send-email 2.54.0
To: <linux-ext4@vger.kernel.org>
From: "Xing Ma" <maxing.lan@bytedance.com>
Subject: [PATCH 1/3] ext4: do not skip fast commit for updates queued during ongoing commit
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
In-Reply-To: <20261130163819.13819-1-maxing.lan@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Cc: "Theodore Ts'o" <tytso@mit.edu>, 
	"Andreas Dilger" <adilger.kernel@dilger.ca>, "Jan Kara" <jack@suse.cz>, 
	"Baokun Li" <libaokun@linux.alibaba.com>, 
	"Ojaswin Mujoo" <ojaswin@linux.ibm.com>, 
	"Ritesh Harjani" <ritesh.list@gmail.com>, 
	"Zhang Yi" <yi.zhang@huawei.com>, 
	"Harshad Shirwadkar" <harshadshirwadkar@gmail.com>, 
	"Xin Yin" <yinxin.x@bytedance.com>, "Xing Ma" <maxing.lan@bytedance.com>, 
	<stable@vger.kernel.org>
Message-Id: <20261130163819.13819-2-maxing.lan@bytedance.com>
References: <20261130163819.13819-1-maxing.lan@bytedance.com>
X-Original-From: Xing Ma <maxing.lan@bytedance.com>
Date: Tue,  1 Dec 2026 00:38:17 +0800

When ext4_fc_commit() waits on an already-ongoing fast commit (T1) and
jbd2_fc_begin_commit() returns -EALREADY, it currently skips restarting
whenever sbi->s_fc_subtid has incremented past the value read at entry.

However, once T1 sets JBD2_FAST_COMMIT_ONGOING, any concurrent update
made by another thread (T2) is placed on FC_Q_STAGING or marked
EXT4_STATE_FC_REQUEUE and will NOT be written by T1.  When T2 then
calls fsync() while T1 is still running:

  1. T2 reads s_fc_subtid == N and waits in jbd2_fc_begin_commit().
  2. T1 finishes committing its own earlier snapshot, increments
     s_fc_subtid to N + 1, moves T2's updates from FC_Q_STAGING to
     FC_Q_MAIN in ext4_fc_cleanup(), and wakes T2.
  3. T2 sees s_fc_subtid (N + 1) > subtid (N), skips committing
     (EXT4_FC_STATUS_SKIPPED), and returns 0 from fsync().

T2's fsync() thus returns success even though its updates are still
uncommitted in memory, causing silent data loss or stale file size
after a crash.  This is readily reproduced by concurrent fsx writers
in xfstests generic/455 with -O fast_commit.

Sample s_fc_subtid and JBD2_FAST_COMMIT_ONGOING under j_state_lock at
entry to ext4_fc_commit().  If a fast commit is already ongoing,
require target_subtid = s_fc_subtid + 2 (a subsequent fast commit
started after the ongoing one finishes) or a full commit of commit_tid
before skipping.

Fixes: aa75f4d3daae ("ext4: main fast-commit commit path")
Cc: stable@vger.kernel.org
Signed-off-by: Xing Ma <maxing.lan@bytedance.com>
---
 fs/ext4/fast_commit.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/fs/ext4/fast_commit.c b/fs/ext4/fast_commit.c
index 9beb423b208f8..03ab9b8a2d983 100644
--- a/fs/ext4/fast_commit.c
+++ b/fs/ext4/fast_commit.c
@@ -1588,7 +1588,7 @@ int ext4_fc_commit(journal_t *journal, tid_t commit_tid)
 	struct super_block *sb = journal->j_private;
 	struct ext4_sb_info *sbi = EXT4_SB(sb);
 	int nblks = 0, ret, bsize = journal->j_blocksize;
-	int subtid = atomic_read(&sbi->s_fc_subtid);
+	int target_subtid;
 	int status = EXT4_FC_STATUS_OK, fc_bufs_before = 0;
 	ktime_t start_time, commit_time;
 	int old_ioprio, journal_ioprio;
@@ -1601,11 +1601,24 @@ int ext4_fc_commit(journal_t *journal, tid_t commit_tid)
 	start_time = ktime_get();
 	old_ioprio = get_current_ioprio();
 
+	/*
+	 * If a fast commit is already ongoing when we enter ext4_fc_commit(),
+	 * updates made by this caller may have been queued on FC_Q_STAGING or
+	 * marked EXT4_STATE_FC_REQUEUE and will not be included in that
+	 * ongoing fast commit. Require a subsequent fast commit (or a full
+	 * commit of commit_tid) before skipping.
+	 */
+	read_lock(&journal->j_state_lock);
+	target_subtid = atomic_read(&sbi->s_fc_subtid) + 1;
+	if (journal->j_flags & JBD2_FAST_COMMIT_ONGOING)
+		target_subtid++;
+	read_unlock(&journal->j_state_lock);
+
 restart_fc:
 	ret = jbd2_fc_begin_commit(journal, commit_tid);
 	if (ret == -EALREADY) {
 		/* There was an ongoing commit, check if we need to restart */
-		if (atomic_read(&sbi->s_fc_subtid) <= subtid &&
+		if ((int)(atomic_read(&sbi->s_fc_subtid) - target_subtid) < 0 &&
 		    tid_gt(commit_tid, journal->j_commit_sequence))
 			goto restart_fc;
 		ext4_fc_update_stats(sb, EXT4_FC_STATUS_SKIPPED, 0, 0,
-- 
2.39.5
