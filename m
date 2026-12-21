Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822157;
	b=Di64Grzd5/5f34ARE+6NA7XsmaHt06JLslIRGReyoDnup+G/V9labKcx/n+9MAy+knYR
	 LiPaCifuGTRAHn4G6MfN4eD7nR8k9fG3ZcXNgCHrmss4NKAp4TBvVPjR5/bC8e38BNFEU
	 bR7wwnqb9W7TgsMsw79uXlgmT7kCJIg5FxL4YO3L/NsWwNhjUYU1GClfhnCKGjH0FcWk3
	 wFM6+zFLL5xgtJEJ/rlwDxSIqylg4oSUocO8miP2BlDTdEdnVvyTJVqEM+Zg0EN6RbhBK
	 7cQUDLmij/QE2HVGD+3+tNytqMqRO4a5Fgz7u+UINQrdN1WN2hCC5FL1ZKADcBIg6bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822157;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ORtGakXBUFvuWjy4SQcRNNxqLjuFkuSJDPTSInrUP2o=;
	b=ZeyZL8xnzzCdljh78LrFfkI06r5KxGXY2yMOpfpI/digdW8kkDIlG/LuMl/czRB8nTWv
	 d9ENwqLPo0pd7oKbhpqXIAQQkDRj6KCIH/dJMtVZovjyrFTMASyJK02GODXgoDxtD4I4M
	 zAWmCoyfpj8AceT3RjXz8+jYJ72k9yZU3/kUUKnpQWDlVFplKNDTzb3Oz7TR1dcLU+k5e
	 rv6l49x1CWqGafm5iiP1Rm9T5ImmduQpvtMuQCF6r3pjlx9Qv6ttb1RfOM97JjJ4rHPeI
	 EW5K5lWJIs8FpmJcqijBxwAGGZy8MsvHmnOVW+TbMcaBC9FSrh1Z8VY4Xw5JaAq++Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q8OoENf3;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BD10606A332
	for <linux-ext4@vger.kernel.org>; Mon, 21 Dec 2026 03:02:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BD10606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q8OoENf3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797822156; x=1829358156;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=ORtGakXBUFvuWjy4SQcRNNxqLjuFkuSJDPTSInrUP2o=;
  b=Q8OoENf3YMaheQO5MpU+Zug0YULdEuG900Qaytru26rv/4FNdjB4OJfo
   uj7U6gye4kfnq7g5kkPf4yk2bJMQFJiuMnyIRD0PHTTnZTLe1HB1VwDbZ
   NoABkhqxLmWa68XZ+Z9unGeJUwhLtFylFmBQHK1U4VboCIK2guUIK4YDb
   T1ac6Ob52DsfKxAMELWcN9KcImHj/fhMYCj0j7whUfmIdl2svnrXtz0ue
   JPyzxmAEbkeidYDnOHidfhXAzX/AmxzLBqTzMfrRu0oNQLuXC8PHu3aYN
   FhX3LYXRoQ5BqLr6k/MU6Q7VdDsHnakQFGAlYTVOGhM1PmSZad6HlQ9+c
   w==;
X-CSE-ConnectionGUID: pJJI5z26R5Smuh9nTLVLug==
X-CSE-MsgGUID: NvgsxxQaT8iCV/KzBi83Kg==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6779552"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6779552"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 19:02:35 -0800
X-CSE-ConnectionGUID: XDZ3IMUKSQ6j/aDWBP650Q==
X-CSE-MsgGUID: g3Aq3hlOTtCC2bwBZg20zQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="18803734"
Received: from linux-pnp-server-17.sh.intel.com ([10.239.166.49])
  by orviesa001.jf.intel.com with ESMTP; 20 Dec 2026 19:02:16 -0800
From: Pan Deng <pan.deng@intel.com>
To: Theodore Ts'o <tytso@mit.edu>,
	Jan Kara <jack@suse.cz>
Cc: Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	Tim Chen <tim.c.chen@linux.intel.com>,
	Tianyou Li <tianyou.li@intel.com>,
	Wangyang Guo <wangyang.guo@intel.com>,
	Jiebin Sun <jiebin.sun@intel.com>,
	Zhiguo Zhou <zhiguo.zhou@intel.com>,
	Pan Deng <pan.deng@intel.com>,
	linux-ext4@vger.kernel.org
Subject: [PATCH 1/2] jbd2: reorder transaction_t fields to reduce false sharing
Date: Mon, 21 Dec 2026 11:02:31 +0800
Message-ID: <20261221030232.2031714-2-pan.deng@intel.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261221030232.2031714-1-pan.deng@intel.com>
References: <20261221030232.2031714-1-pan.deng@intel.com>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

start_this_handle() and stop_this_handle() update t_updates and
t_outstanding_credits of the running transaction for every handle. The
two counters share a cache line with each other, with t_handle_count,
which start_this_handle() also updates, and with t_expires, which
jbd2_journal_stop() reads. When many tasks write to the filesystem in
parallel on a high core count system, this cache line is highly
contended.

Move t_updates and t_outstanding_credits to the end of transaction_t
and align each of them to a cacheline boundary on SMP builds, so that
they no longer share a cache line with each other or with other fields.
On x86-64 this grows transaction_t from 192 to 320 bytes, which does
not matter as only a few transactions exist at a time.

Also move t_expires up next to t_state. It is set once when the
transaction is created, and jbd2_journal_stop() reads it for every
handle, so it should not share a cache line with t_handle_count. Next
to t_state it is on the first cache line, together with t_journal,
t_tid and t_state, which handle start and stop read anyway.

UnixBench fsbuffer on ext4 improves by ~5.4% (median of 20 runs on each
kernel, with no overlap between the two sets) on a two-socket system
with 192 cores / 384 threads, on Linux 7.4-rc5. In five-run perf c2c
measurements, the average latency of Remote HITM loads on the cache
lines of transaction_t dropped by ~64%.

Signed-off-by: Pan Deng <pan.deng@intel.com>
---
 include/linux/jbd2.h | 40 ++++++++++++++++++++--------------------
 1 file changed, 20 insertions(+), 20 deletions(-)

diff --git a/include/linux/jbd2.h b/include/linux/jbd2.h
index 69f12366a09a..489b522ad384 100644
--- a/include/linux/jbd2.h
+++ b/include/linux/jbd2.h
@@ -597,6 +597,12 @@ struct transaction_s
 		T_FINISHED
 	}			t_state;
 
+	/*
+	 * When will the transaction expire (become due for commit), in jiffies?
+	 * [no locking]
+	 */
+	unsigned long		t_expires;
+
 	/*
 	 * Where in the log does this transaction's commit start? [no locking]
 	 */
@@ -671,20 +677,6 @@ struct transaction_s
 	 */
 	struct transaction_chp_stats_s t_chp_stats;
 
-	/*
-	 * Number of outstanding updates running on this transaction
-	 * [none]
-	 */
-	atomic_t		t_updates;
-
-	/*
-	 * Number of blocks reserved for this transaction in the journal.
-	 * This is including all credits reserved when starting transaction
-	 * handles as well as all journal descriptor blocks needed for this
-	 * transaction. [none]
-	 */
-	atomic_t		t_outstanding_credits;
-
 	/*
 	 * Number of revoke records for this transaction added by already
 	 * stopped handles. [none]
@@ -702,12 +694,6 @@ struct transaction_s
 	 */
 	transaction_t		*t_cpnext, *t_cpprev;
 
-	/*
-	 * When will the transaction expire (become due for commit), in jiffies?
-	 * [no locking]
-	 */
-	unsigned long		t_expires;
-
 	/*
 	 * When this transaction started, in nanoseconds [no locking]
 	 */
@@ -721,6 +707,20 @@ struct transaction_s
 
 	/* Disk flush needs to be sent to fs partition [no locking] */
 	int			t_need_data_flush;
+
+	/*
+	 * Number of outstanding updates running on this transaction
+	 * [none]
+	 */
+	atomic_t		t_updates ____cacheline_aligned_in_smp;
+
+	/*
+	 * Number of blocks reserved for this transaction in the journal.
+	 * This is including all credits reserved when starting transaction
+	 * handles as well as all journal descriptor blocks needed for this
+	 * transaction. [none]
+	 */
+	atomic_t		t_outstanding_credits ____cacheline_aligned_in_smp;
 };
 
 struct transaction_run_stats_s {
-- 
2.43.0

