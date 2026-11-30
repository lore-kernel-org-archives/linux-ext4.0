Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056728;
	b=skYRWZtydXvJ1MAnffH+KvuWqucbGOUsBkbkp2oA4vk2t7fACY/NAE/3VgpqwD7JW5m5
	 SoH+enAjGkQ1E4EUoskX+/hYWjXmdYyGOrXbR1eFUaTdGiPaOC+O6O2/MVzd9/vGs6Bks
	 +ETNeiP8IuBcsiq8/rPh6JfWDW4PtSpYp226sjQaOMGKgOR8aEyywxLohTWBrorxwJkRM
	 6wvgnbBhf9ezIGBm0CrpRD4+mN9HABPZ3U75FX+WdO8Sn9AmiJP5DM0IorPImRmbwMBxq
	 WKXgRhwLYEPxbURcNv9KKec7AKcV1jFFwwIo885LTqzYvNefg+qBV089L9lG+DrE5Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056728;
	h=DMARC-Filter:DKIM-Signature:X-Original-From:X-Lms-Return-Path:Cc:
	 Date:Mime-Version:Subject:Message-Id:To:Content-Type:From:X-Mailer:
	 Content-Transfer-Encoding;
	bh=IFKkJT15Dw8mUNkVx/FKPW+CRA5ogH5GQxHPEgOuS94=;
	b=43MMAt5SHzgN0w6J5GzOLip8ceMQLEjsSegCHx+Ln7fjBUbwMyN4AZqmLzhTMgJTvzrF
	 4gT5C/6OdHLowd4NQZhOigM7pb1B3cTy+9TxyK4VicwyzogWuo8YC1dmC7CsXHWdZLXRJ
	 e2j9I0b6Fmdw9fRSpfQFYp1xTY3i7ZHKVfNCjip5KPGkccMhdiqwCHHqVomGPLuUfv2g0
	 D/J7mDDdBgYIixgKGbspwt0FPRtscCMNX183Xgenja4k2zVr8r1goiEGbno3E8EW3GXlv
	 +fnl623yO9iuRdO+wMhoErR+OcoSWApYr0qDF2vyf/setLKO4pVtS9SbmBRAyVm0vRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=NyA3nV5+;
	arc=none smtp.remote-ip=209.127.231.112
Received: from va-2-112.ptr.blmpb.com (va-2-112.ptr.blmpb.com [209.127.231.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC30D606A32A
	for <linux-ext4@vger.kernel.org>; Mon, 30 Nov 2026 16:38:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC30D606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=NyA3nV5+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796056721; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=IFKkJT15Dw8mUNkVx/FKPW+CRA5ogH5GQxHPEgOuS94=;
 b=NyA3nV5+tPeAab97VZM3/ISnOTQPRHxQJA30vY1acko0ro0Duil0ESSJ6pN2xeJT+NmLDq
 HBDVtSQbj6OFM9kIIMZVm/SWdb+aw3q8Id42jwJ6gN8R+TGj5WGSoD67paY8Z9B4PBYgDA
 NTTtCyWaiRDnp60eEizmGh4Efmh5LIJsboVhTHCS+u7KHWJOvo4FyYDfuYWYgDheLzXP9f
 GQnkskLlCnOHzMiqlCYArv2r9CnsJTn+QsVBo31ECY2csSPaDk+aa0dQk1WUaZlkv8aqpz
 x/fn8SYvVKOo7kct8AKgonHnnHiATai2LN0x9be6VeMIKRgCtXq2W8j8LTKy6g==
X-Original-From: Xing Ma <maxing.lan@bytedance.com>
X-Lms-Return-Path: <lba+26b0da690+9b4cac+vger.kernel.org+maxing.lan@bytedance.com>
Cc: "Theodore Ts'o" <tytso@mit.edu>, 
	"Andreas Dilger" <adilger.kernel@dilger.ca>, "Jan Kara" <jack@suse.cz>, 
	"Baokun Li" <libaokun@linux.alibaba.com>, 
	"Ojaswin Mujoo" <ojaswin@linux.ibm.com>, 
	"Ritesh Harjani" <ritesh.list@gmail.com>, 
	"Zhang Yi" <yi.zhang@huawei.com>, 
	"Harshad Shirwadkar" <harshadshirwadkar@gmail.com>, 
	"Xin Yin" <yinxin.x@bytedance.com>, "Xing Ma" <maxing.lan@bytedance.com>
Date: Tue,  1 Dec 2026 00:38:16 +0800
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Subject: [PATCH 0/3] ext4: fix concurrent fast commit durability and tracking races
Message-Id: <20261130163819.13819-1-maxing.lan@bytedance.com>
To: <linux-ext4@vger.kernel.org>
Content-Type: text/plain; charset=UTF-8
From: "Xing Ma" <maxing.lan@bytedance.com>
X-Mailer: git-send-email 2.54.0
Content-Transfer-Encoding: 7bit

Under concurrent writers and fsync() workloads (reproducible with
xfstests generic/455 and MKFS_OPTIONS="-O fast_commit"), ext4 fast
commit has three concurrency races that lose fsync()'d updates or leave
extents inconsistent after crash recovery:

1. ext4_fc_commit() skips committing when an already-ongoing fast
   commit increments s_fc_subtid, even though the waiting caller's
   updates were queued on FC_Q_STAGING or marked EXT4_STATE_FC_REQUEUE
   and were not included in that commit.

2. __jbd2_fc_end_commit() and jbd2_journal_commit_transaction() invoke
   ext4_fc_cleanup() before clearing JBD2_FAST_COMMIT_ONGOING /
   JBD2_FULL_COMMIT_ONGOING, letting concurrent updates land on
   FC_Q_STAGING after cleanup drains it and remain stranded during the
   next fast commit.

3. ext4_fc_track_{inode,range,create,link,unlink}() skip tracking
   whenever EXT4_MF_FC_INELIGIBLE is set without comparing
   handle->h_transaction->t_tid against s_fc_ineligible_tid, dropping
   tracking for transaction T + 1 while transaction T finishes its full
   commit; ext4_fc_cleanup() also cleared EXT4_MF_FC_INELIGIBLE when
   full == 0.

Testing on tytso/ext4.git dev (aceadbccd428f):
- xfstests generic/455 (-O fast_commit): 7/26 FAIL (~27%) before;
  48/48 PASS after (96/96 PASS combined with the companion orphan and
  truncate fast commit fixes).
- KUnit ext4_fast_commit_test: 11/11 PASS, 0 lockdep warnings.

Xing Ma (3):
  ext4: do not skip fast commit for updates queued during ongoing commit
  ext4: splice stranded fast commit staging queues before starting
    commit
  ext4: keep tracking newer transactions while older tid is
    fc-ineligible

 fs/ext4/fast_commit.c | 74 +++++++++++++++++++++++++++++++++++--------
 1 file changed, 61 insertions(+), 13 deletions(-)

base-commit: aceadbccd428fb8e6593b27a3091d961f80225d1
-- 
2.39.5
