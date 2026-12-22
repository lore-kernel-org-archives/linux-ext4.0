Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909896;
	b=E1sxwcRVDONv9hiQ0eoZVZheC82i4sRMivncsUTnte1jfxqaWvPYPXWh7ltLElaSYcrv
	 ud7O+Rlm3rZxtgLMetibvbLgEY8R7J+8cTb6BhG0cgWNu5eAK2r+qfHA3sUqyKGSd05H/
	 8uLQCGp8vtc88zczxAwsbTH1WuB6ccfgfXzG7Dy2k4PhMd+DrwMs6Xog4Z+z/ZVNxAcn0
	 OGotlmKjMkWYN4H2EB8H1KSQ1OOeiHrgX5+sdInYjdb8PnxDKyqoDvvQtpAGsRyZYNfym
	 L321B3tUGNtyeXoqJnlmTKlrWZp/EXGH1nwdBekFQL5M+A3XaGpxU4dzaReX8LVVJHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909896;
	h=DMARC-Filter:DKIM-Signature:Content-Type:In-Reply-To:To:Cc:Subject:
	 Date:X-Original-From:From:X-Lms-Return-Path:Content-Transfer-Encoding:
	 Message-Id:Mime-Version:References;
	bh=yWFz5Af29rE6A+9Zw0+nsVXCyPW+fxajWE0sZejt+4I=;
	b=lUkxoWW3wReEwb8lPDgD5u9s1GP2Z+XMaDzfDesc47jf9rGfkbEHV6ZtvE7TPySvLtXj
	 tJxojSVjXxCm4wdHiZcFWoF25u3hVbxmzLs0mB1DTo/IvTH6vhZwLINbExCZs4LwywGbE
	 96DNKvCsN9m+qLk7qkRxEedCgKRkaunhsaP+zPsMCBc1WXTnOVCOdJXi2O1OEQjPaRZH5
	 VJISOxe/EGURd1liZkt6AaCmMVouWSjiGOIzR9bvp6ruSLhAPIgYvM0fJOSRVXZPybcoM
	 escRZK+WqiKOVzXoFAY1zRmzYkwvtfOsTqcEuhqRFC+4vF6GXwP0bW1gD9vEDUA1h0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=FArg09Tj;
	arc=none smtp.remote-ip=209.127.230.113
Received: from va-1-113.ptr.blmpb.com (va-1-113.ptr.blmpb.com [209.127.230.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D5C6606A333
	for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 03:24:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D5C6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=FArg09Tj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797909892; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=yWFz5Af29rE6A+9Zw0+nsVXCyPW+fxajWE0sZejt+4I=;
 b=FArg09TjKaEMjB17oYDLu1LDj4CDHLkupb+PEzhX004uAJLx0cTDDeuweadw1OrKJZqqgH
 NJjpY9W100vKj+1cwFcxwuyOmOhGF+47DlJQQiz+bB+ZOThYL6hZBYE5XfS9Yk3LVHAUub
 +3bTRiPDac0FqtLoDfN0OwktOanLfyhco1YfoQw39PuVA5iebi0MxEEjTgv6rv5z9/YlNR
 Zu57e2YU6w6zLaOows+nQ9BLNv0YEm/6UJ+4ACFNLFWIBhvXjmgQkQ2diwhyXMCJ2AV6OP
 u/YJCXbQpblKXO+4UzU6EO1fdw2eYvdwV3n/SpG7O/eqlvQRzL7DfkeSwQRzfw==
Content-Type: text/plain; charset=UTF-8
In-Reply-To: <20261222112403.1344614-1-maxing.lan@bytedance.com>
To: "Theodore Ts'o" <tytso@mit.edu>, "Jan Kara" <jack@suse.cz>
Cc: "Zhang Yi" <yi.zhang@huawei.com>, 
	"Baokun Li" <libaokun@linux.alibaba.com>, 
	"Ojaswin Mujoo" <ojaswin@linux.ibm.com>, 
	"Ritesh Harjani" <ritesh.list@gmail.com>, <linux-ext4@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: [PATCH 3/3] ext4: commit transaction on block-aligned O_SYNC ext4_zero_range()
Date: Tue, 22 Dec 2026 11:24:06 +0800
X-Original-From: Xing Ma <maxing.lan@bytedance.com>
From: "Xing Ma" <maxing.lan@bytedance.com>
X-Lms-Return-Path: <lba+26b29ed82+917a5d+vger.kernel.org+maxing.lan@bytedance.com>
Content-Transfer-Encoding: 7bit
Message-Id: <20261222112403.1344614-4-maxing.lan@bytedance.com>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261222112403.1344614-1-maxing.lan@bytedance.com>

Commit c174e6d6979a ("ext4: fix transaction issues for ext4_fallocate
and ext_zero_range") added an early return in ext4_zero_range() when
neither end of the range has a partial block, because
ext4_alloc_file_blocks() already updates i_size, i_disksize, and
i_sync_tid.  While that change added jbd2_complete_transaction() for
O_SYNC in ext4_fallocate() (later converted to ext4_fc_commit()), it
omitted waiting for transaction commit on the aligned early-return path
of ext4_zero_range().

As a result, on journaled ext4 filesystems, block-aligned
FALLOC_FL_ZERO_RANGE and FALLOC_FL_WRITE_ZEROES calls on synchronous
files return success while extent conversions and i_size updates remain
uncommitted in the journal, and direct zeroout writes on external
journals lack a data-device flush barrier.

Record EXT4_I(inode)->i_sync_tid in ext4_zero_range() under
inode_lock() and filemap_invalidate_lock() when ret == 0 and O_SYNC
(which includes O_DSYNC) or IS_SYNC(inode) is set on a journaled
filesystem, then wait for completion in ext4_fallocate() after
releasing both locks (matching ext4_sync_file()'s unlocked commit
context).  Check jbd2_trans_will_send_data_barrier(journal, sync_tid)
when JBD2_BARRIER is set before calling
jbd2_complete_transaction(journal, sync_tid), and issue
blkdev_issue_flush(inode->i_sb->s_bdev) if needs_barrier is set and the
commit succeeded (skipping the device flush when commit already failed
with an error).  This avoids an extra flush in the common
internal-journal running-transaction case while ensuring direct
data-device writes (ext4_iomap_sync_zeroed_eof(),
ext4_split_extent_zeroout(), and FALLOC_FL_WRITE_ZEROES) are flushed on
external journals before fallocate() returns.

Use jbd2_complete_transaction() rather than ext4_fc_commit(): in
addition to matching the full-commit semantics of the unaligned
ext4_zero_range() path, ext4_fc_commit() can currently return 0
(EXT4_FC_STATUS_SKIPPED) if a concurrent fast commit advances
s_fc_subtid while this inode's update is still in FC_Q_STAGING (or
after a concurrent aborted full commit advances j_commit_sequence),
which would also invalidate jbd2_trans_will_send_data_barrier().
Aborted journals return -EIO via the preceding
jbd2_complete_transaction() fix.

Note for stable backports: external-journal data-device flushing via
jbd2_trans_will_send_data_barrier() relies on commit aac45075f6d7
("jbd2: add a missing data flush during file and fs synchronization"),
commit b8e62a68c59f ("jbd2: check return value of blkdev_issue_flush()
when committing"), and (for journal_async_commit) commit 9e3cb03d3933
("jbd2: check return value of blkdev_issue_flush() for async commits").
Pre-existing nojournal O_SYNC durability across ext4_fallocate()
(matching ext4_do_fallocate()), unaligned external-journal
direct-zeroout flushing, and mid-block old-EOF writeback under
nobuffered_iomap (shared with ext4_do_fallocate(), including
data=ordered with data_err=ignore) are outside the scope of this
change.

Verified in KVM (CONFIG_PROVE_LOCKING=y, 0 lockdep warnings):
- On scsi_debug (lbpws=1, write-back cache) with an external journal
  and block:block_rq_issue tracing during aligned O_SYNC
  FALLOC_FL_WRITE_ZEROES on an existing written 8192B file: unpatched
  issues WZS on the data device with no data-device flush and no
  journal commit; patched issues WZS on the data device, then FF
  (FLUSH) on the data device (via jbd2_trans_will_send_data_barrier()
  setting t_need_data_flush on the running transaction), then journal
  metadata/commit writes and flushes on the external journal before
  fallocate() returns.  When sync_tid has already passed
  T_COMMIT_DFLUSH, the post-commit blkdev_issue_flush() fallback
  ensures the data device is flushed before fallocate() returns.
- With dm-flakey drop_writes enabled after fallocate() returns,
  followed by unmount, reload without drop_writes, and remount (testing
  post-return metadata commit persistence across simulated crash),
  across data=ordered (^fast_commit and +fast_commit), data=journal,
  and external-journal data=ordered mounts:
  - In-place aligned O_SYNC ZERO_RANGE (0..8192 on an 8192B file):
    unpatched reverts all 8192 bytes; patched preserves st_size=8192
    and 8192 zeroed bytes.
  - EOF-extending aligned O_SYNC ZERO_RANGE (0..16384 on an 8192B file,
    isolated mount): unpatched reverts st_size to 8192 with 8192 old
    non-zero bytes; patched preserves st_size=16384 and 16384 zero
    bytes.
  - KEEP_SIZE aligned O_SYNC ZERO_RANGE (0..16384 on an 8192B file):
    patched preserves st_size=8192, 8192 zeroed bytes within EOF, and
    the 8192..16384 FIEMAP_EXTENT_UNWRITTEN extent beyond EOF (verified
    via FS_IOC_FIEMAP).
  - O_DSYNC, IS_SYNC (chattr +S), unaligned, and partial-block cases
    all pass byte-level readback and e2fsck -fn clean after remount.
- With dm-flakey error_writes enabled before block-aligned O_SYNC
  ZERO_RANGE, unpatched returns 0 whereas patched returns -EIO across
  both ^fast_commit and +fast_commit mounts.

Fixes: c174e6d6979a ("ext4: fix transaction issues for ext4_fallocate and ext_zero_range")
Cc: stable@vger.kernel.org
Signed-off-by: Xing Ma <maxing.lan@bytedance.com>
---
 fs/ext4/extents.c | 25 ++++++++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
index 4a4c95602b6b..de3c647c700a 100644
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -4840,7 +4840,8 @@ static int ext4_collapse_range(struct file *file, loff_t offset, loff_t len);
 static int ext4_insert_range(struct file *file, loff_t offset, loff_t len);
 
 static long ext4_zero_range(struct file *file, loff_t offset,
-			    loff_t len, int mode)
+			    loff_t len, int mode, tid_t *sync_tid,
+			    bool *need_sync)
 {
 	struct inode *inode = file_inode(file);
 	handle_t *handle = NULL;
@@ -4931,8 +4932,14 @@ static long ext4_zero_range(struct file *file, loff_t offset,
 	}
 
 	/* Finish zeroing out if it doesn't contain partial block */
-	if (IS_ALIGNED(offset | end, blocksize))
+	if (IS_ALIGNED(offset | end, blocksize)) {
+		if (!ret && ((file->f_flags & O_SYNC) || IS_SYNC(inode)) &&
+		    EXT4_JOURNAL(inode)) {
+			*sync_tid = EXT4_I(inode)->i_sync_tid;
+			*need_sync = true;
+		}
 		return ret;
+	}
 
 	/*
 	 * In FALLOC_FL_WRITE_ZEROES mode, edges that have been partially
@@ -5035,6 +5042,8 @@ long ext4_fallocate(struct file *file, int mode, loff_t offset, loff_t len)
 {
 	struct inode *inode = file_inode(file);
 	struct address_space *mapping = file->f_mapping;
+	bool need_sync = false;
+	tid_t sync_tid = 0;
 	int ret;
 
 	/*
@@ -5100,7 +5109,8 @@ long ext4_fallocate(struct file *file, int mode, loff_t offset, loff_t len)
 		break;
 	case FALLOC_FL_ZERO_RANGE:
 	case FALLOC_FL_WRITE_ZEROES:
-		ret = ext4_zero_range(file, offset, len, mode);
+		ret = ext4_zero_range(file, offset, len, mode,
+				      &sync_tid, &need_sync);
 		break;
 	default:
 		ret = -EOPNOTSUPP;
@@ -5110,6 +5120,15 @@ long ext4_fallocate(struct file *file, int mode, loff_t offset, loff_t len)
 	filemap_invalidate_unlock(mapping);
 out_inode_lock:
 	inode_unlock(inode);
+	if (!ret && need_sync) {
+		journal_t *journal = EXT4_JOURNAL(inode);
+		bool needs_barrier = (journal->j_flags & JBD2_BARRIER) &&
+			!jbd2_trans_will_send_data_barrier(journal, sync_tid);
+
+		ret = jbd2_complete_transaction(journal, sync_tid);
+		if (!ret && needs_barrier)
+			ret = blkdev_issue_flush(inode->i_sb->s_bdev);
+	}
 	return ret;
 }
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_fallocate);
-- 
2.39.5
