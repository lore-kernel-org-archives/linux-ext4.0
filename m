Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909863;
	b=br+iemTfcx4tCDMciN9qD4F0NZ+7wkhfWhSnJUzeaep9RAbVLxIRLI5ntKYfHUJPAKVd
	 xJQ6vBZcvwTIGZGgtoPsp73hwqtOVDXCLRgFOR81jp0UBlLvltOpyrbGKXpH3U/pQvDPu
	 9nU9OUMZETfAxgjxXjD6Q5h/n3Q/pItTGt5CqSV2Tt/eVG/qbZcUf0oupNDOg4Eh+GabI
	 ZavJMlQ/zrsJzFFgBM5LBdnktjYyn0kdodQtsfB+nwVPu5MIaNQcbpuH4v5TmMEZ27HKu
	 /GnEOT4jzRIRFVwto2TGmzx3LP4asQREZoYwuoS1BRqsp3g/IM5/+R63cbh3pr7XUhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909863;
	h=DMARC-Filter:DKIM-Signature:To:Message-Id:Content-Transfer-Encoding:
	 X-Original-From:X-Lms-Return-Path:Mime-Version:Content-Type:Cc:From:
	 Subject:Date;
	bh=/k2amT5XcKgp3kCXS2u98VdqKC/+mmLgst9p8sgblUE=;
	b=PA1YZfjeJc1iF4IaBF0CBDuHV9RYCWbxcqT2jwEfT2fnWvz9vuPCx5yFdATn+e2xvxD5
	 +YGTh9JpH3wQJ1pTMyRsP3ftQQ5PAMpmfS5TcKJzqQ1dTB2itgdqYzhghRYzSIvVlxjDI
	 4J97Sr0MCJ90cVaS2/ntkg7Xl6u/fTHjqreSdp+f3VjM87cLPxtAfhzxwxRygaK9ntNaI
	 cs25Pk+ds2HiSBi+4pWwXkzJNYYkOhF+TS9Tc/bh+34Szywh+cTvJfqDjFbiAdE1nSI4T
	 tNCRQIZncghGAItfXSZ8E9T6FsUw7823JVK8JBCR8CfQdtwP27mm0uPixNMfSBZW1sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=mXRtzPkW;
	arc=none smtp.remote-ip=209.127.230.114
Received: from va-1-114.ptr.blmpb.com (va-1-114.ptr.blmpb.com [209.127.230.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6460606A33B
	for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 03:24:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6460606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=mXRtzPkW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797909857; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=/k2amT5XcKgp3kCXS2u98VdqKC/+mmLgst9p8sgblUE=;
 b=mXRtzPkW/5BLaraxem2tI35wU48wyJ7UcQIBot2xz70xa8ISKx8mF2c2Ty1rNtZ0+wKCtq
 dgL1w0on54JBQMYBPha0I5B2k5h33auoh3g9h6oRQHEbunL3j1EOz2X7ga0q/vSH4S2HBc
 FgzoV81sIdFYf9S2H5SWSkMgTN8T7e8vhxibiZXrj/hNxC9Cum4QPCN4Jtg2+mqi6I0sJG
 4tIGctis8oESLBR8u2mFj21uYqQLEIzzYPEur1H27z6+j67+VMGMmgJGe8avg27OAT6hMa
 dMeLDuxr74LIRpIET33Wf3Jg+1yiyTUmqBB/07AlEjDhlC4KF2AJ8psEkkcifg==
To: "Theodore Ts'o" <tytso@mit.edu>, "Jan Kara" <jack@suse.cz>
Message-Id: <20261222112403.1344614-1-maxing.lan@bytedance.com>
Content-Transfer-Encoding: 7bit
X-Original-From: Xing Ma <maxing.lan@bytedance.com>
X-Lms-Return-Path: <lba+26b29ed5f+b6e164+vger.kernel.org+maxing.lan@bytedance.com>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Cc: "Zhang Yi" <yi.zhang@huawei.com>, 
	"Baokun Li" <libaokun@linux.alibaba.com>, 
	"Ojaswin Mujoo" <ojaswin@linux.ibm.com>, 
	"Ritesh Harjani" <ritesh.list@gmail.com>, <linux-ext4@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>
From: "Xing Ma" <maxing.lan@bytedance.com>
Subject: [PATCH 0/3] ext4, jbd2: fix O_SYNC fallocate commit and error handling
Date: Tue, 22 Dec 2026 11:24:03 +0800

This series fixes three related durability and error-propagation bugs on
synchronous ext4_fallocate() paths (O_SYNC, O_DSYNC, and IS_SYNC):

1. ext4_zero_range() (unaligned path), ext4_punch_hole(),
   ext4_collapse_range(), and ext4_insert_range() all call
   ext4_handle_sync(handle) on synchronous files, then ignore the return
   value of ext4_journal_stop(handle), silently dropping synchronous
   journal commit failures and handle errors.

2. jbd2_complete_transaction() returns 0 without checking
   is_journal_aborted() once the target tid is neither running nor
   committing.  If a committing transaction fails with an I/O error and
   finishes phase 7 before a caller enters jbd2_complete_transaction(),
   it returns 0 instead of -EIO despite the aborted journal.

3. Block-aligned ext4_zero_range() (covering both FALLOC_FL_ZERO_RANGE
   and FALLOC_FL_WRITE_ZEROES) takes an early return without waiting for
   the transaction commit or issuing a data-device flush barrier on
   external journals, leaving extent conversions, i_size updates, and
   direct zeroout writes uncommitted/unflushed when fallocate() returns.

Patch 1 propagates ext4_journal_stop() errors in the four ext4 fallocate
helpers.  Patch 2 makes jbd2_complete_transaction() return -EIO on an
aborted journal when tid is neither running nor committing.  Patch 3
records EXT4_I(inode)->i_sync_tid under inode_lock() and
filemap_invalidate_lock() on the aligned ext4_zero_range() path, then
waits via jbd2_complete_transaction() and conditionally issues a
data-device flush via blkdev_issue_flush() in ext4_fallocate() after
releasing both locks.

All three patches have been verified in KVM (CONFIG_PROVE_LOCKING=y,
0 lockdep warnings) with dm-flakey drop_writes/error_writes, scsi_debug
external-journal block_rq_issue tracing, FIEMAP/e2fsck -fn checks, and
ext4 KUnit tests.  The series is based on tytso/ext4.git dev
(aceadbccd428) and also applies cleanly on torvalds/linux.git master.

Xing Ma (3):
  ext4: propagate ext4_journal_stop() errors in fallocate helpers
  jbd2: return -EIO from jbd2_complete_transaction() on aborted journal
  ext4: commit transaction on block-aligned O_SYNC ext4_zero_range()

 fs/ext4/extents.c | 43 ++++++++++++++++++++++++++++++++++---------
 fs/ext4/inode.c   |  6 ++++--
 fs/jbd2/journal.c | 21 ++++++++++-----------
 3 files changed, 48 insertions(+), 22 deletions(-)

base-commit: aceadbccd428fb8e6593b27a3091d961f80225d1
-- 
2.39.5
