Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796023930;
	b=2p8a0u8xury0eKLF3AFHIReAIrvf0+g2wd+C9foCXH6ByMesR/O2dgTmS6ss6mgSWq1K
	 DS+Gphwzz2V9rvci1hZh7tigSgwNpaxhPegNLlUG+kcSJuwFKhrbRsoP2/NCNmRBcZk0j
	 F8mK0kYHT2LZbR9LqZQvGKXS4mNgfKBhQcWuApWxrGzts3hCOamHqvj6XoSSmGlQiiSS7
	 T6h8/vs5Y7BGbYYF/vP09gbLoav7Cv/lL3rdVVugsL4FfNCTmTVIsVDjqppiiKJ2jD2OV
	 OD5EwNoIIM1bhsfHtBJWXFFu/WjFx3ZwjIM7gdDlYeisTMuPy+79ivQoiKki/bDt6vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796023930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eVhP3LRqJHhYEsx9ZbvkWC6JNUlGUl5WelJoGcAFuTs=;
	b=3TItbLBt4gVSwPIGet38SX5Db1hgh9hq8vtI1O0mfiX8YuasDYREMkzw5u5bfkwfEv7B
	 kAupJMkDUdepyoONfQ2ZM68UVuqj3MTmbQ4fHVb6NZ5MYokETrr7LEwt0eaZYRdB/oPSO
	 20P1+OxEoz2PnmisqFKzivJrtuLaY3MmXMZAUzDKve204yXgOdQj6nwxLLdWAF53/Cfpj
	 xWFWjonfBMIYqV3iYEsqKNqoOcmMdrqRHfUatinhqebsd1Zp1O6pLYyDy04TbgV15grMP
	 v63A97So0i0KtfQLTDT9vhu5ALU8qifzGuHCNmAz904B5p3Y2Bbs2A+X6OcdNyPt5AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=AP59GxSO;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00A48606A31C
	for <linux-ext4@vger.kernel.org>; Mon, 30 Nov 2026 07:32:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00A48606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=AP59GxSO
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8b6b22be970so3733548b3a.1
        for <linux-ext4@vger.kernel.org>; Sun, 29 Nov 2026 23:32:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796023929; x=1796628729; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eVhP3LRqJHhYEsx9ZbvkWC6JNUlGUl5WelJoGcAFuTs=;
        b=AP59GxSO3Ce6hcUjxhURSbQdu5hv4dD/LhwUhC2nOuG47e9BoMKZlH234JVxwcYZC2
         qd9KcXp6MyFj81Z3BNcUPKobKBMuX/yAbHLCj/TqMGsfMxMO9EMwQCwDd8dwSW/D7TPi
         SmsFPhXwld2v+CPnjAHIdmSrJDlACZeFfMSlQlM88Hyw7ixqYr/FIthKmMauqmexI02l
         /5jQKjoa/+VRQh12KBoGR5KCh/KW6iE/iaea9brWwMuDLHD68jLO0S+qTGgzMqrzNAI1
         Y26sS225WY4OT15GLHCNqdS6oe/nemNqoipQgrv4EZLeH6TzK3bOSfsYzvyN9IlFVaxk
         Edsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796023929; x=1796628729;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eVhP3LRqJHhYEsx9ZbvkWC6JNUlGUl5WelJoGcAFuTs=;
        b=Lx6PtQXGrVeT9kDpFGt8iJOyNMhjlCWwiquLZY1+fAQ7XX+Z5h+aR9meunhJC3PGwr
         uqAaYQY4gM3RUF13NqtmZ4bnyTPiyw+8MJlY35XNz+K74MPIWJf9P1f8YbCd0yGAc2pd
         eNfZ0gNAAGGd8YElPYrrnXKBM5kSrhMbR+HMVn+etEIbTowLoHxsbLH8qp16mzRQtG2D
         1Te8C6N3MgVb4o1YblFkNV6rer7Mk57eT4t6TJ2eeGEKSDuB1odlX+MC+qe1cncfH3LT
         BtHG1B+aAsa7WKefvhoAHxfgs4MPUhF+qcsVObLtl7RLE9oJTphCaq79mkSC1MtU2Wp0
         wmoQ==
X-Gm-Message-State: APuU4Z8fPnVUZmDFGkoznNiKCdIIHI8miV25HvVecHR55tw5cgmgCovX
	6EjSpNw5Ro0OOhax0n9Jh6hdQ/X0O6gvQIewxXlrSeLhzxd85/S6+TH+rTQg1Yfz2ouEm2HG5+p
	PI4dcwf8=
X-Gm-Gg: AZFdTZcTO1eDw8kxt3tP5baKUOKCW+H5FqP8JtMF1cy6DRN8X1EAgN8iflfk57X6DMs
	lTeD7s/LiP7Cw/qPc5QG1SGuBasQffCP9SQ/y8WEFF9ryvRr5IWAoCPYQkIgtHSvp/F+EM63GOd
	yRPGnYkxwIsHxWQSrnQaa2JLmHv4DHfrHGqtZeQTEScCw65gU156FZLrOd+OolpLnV186CHIVrI
	TAmCWj5qkU7xsZv6QVqLi0EyxSHZmkuFCYVYaU/26nJVidsNQqBGlCOCzU5jFebBgRJssUs3FjG
	vg8IhqYJKPt/+7v1L00eJLZCDTR90hAeqJaLaIZw2+shK7eNHtIfc3MOI1pSUTr0DQbOG9Dvx1t
	rXHdmQHCB2dSlUFqrPJwNrkpPhXPNqU3h4Hjp8Y7+cTFNdPlUhLoIITVsG+NHEIXHsJ3zcWab+j
	VXGuAze52SBS+A7Ag6UBDjcKepSlN6LtIQFLnhL5QtBHOOFNneJ2iWopzZ7lvkHnINQz5KeR8J7
	MFcvNuzsCOFfAWviBWOkn46vYPED9ZWZ2xuXG1vcjwRBg+gLKnKVDBwpJZ3ZhEXTOVUoGENVvvj
	+6ejHKV8aDSWAGK/phdhKR8LzYaNfMKRTew=
X-Received: by 2002:a05:6a00:c08a:10b0:886:3a6c:a9da with SMTP id d2e1a72fcca58-8c91eaeb4b8mr23744596b3a.26.1796023929100;
        Sun, 29 Nov 2026 23:32:09 -0800 (PST)
Received: from localhost ([116.132.239.95])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c8707792e8sm17594032b3a.7.2026.11.29.23.32.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:32:08 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: linux-ext4@vger.kernel.org
Cc: yi.zhang@huawei.com,
	jack@suse.cz,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	riteshh@linux.ibm.com
Subject: [PATCH v4 3/3] ext4: use atomic bitops for io_end flags
Date: Mon, 30 Nov 2026 15:31:39 +0800
Message-Id: <20261130073139.4183184-4-sunjunchao@bytedance.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261130073139.4183184-1-sunjunchao@bytedance.com>
References: <20261130073139.4183184-1-sunjunchao@bytedance.com>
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

Before EXT4_IO_END_FAILED was added, the writeback thread set
EXT4_IO_END_UNWRITTEN and final completion cleared it after the last
io_end reference was dropped. Adding EXT4_IO_END_FAILED introduced a
concurrent writer in failed-bio completion. Successful bio completions
do not update the flags.

An io_end can cover already-mapped folios submitted before a later
unwritten extent is mapped. An earlier bio can fail while writeback
first sets UNWRITTEN. The non-atomic updates can then lose a bit:

  Bio completion                  Writeback thread
  --------------                  ----------------
  read flag = 0
                                  attach reserved handle to io_end
                                  flag |= UNWRITTEN
  write flag = 0 | FAILED
  /* UNWRITTEN is lost */

With data_err=ignore, losing UNWRITTEN makes
ext4_io_end_defer_completion() return false. When the io_end reference
count reaches zero, ext4_end_io_end() and its reserved-handle cleanup
are therefore skipped.
ext4_release_io_end() only warns about the remaining handle before
freeing io_end. The leaked reservation keeps j_reserved_credits nonzero,
so jbd2_journal_lock_updates() can wait indefinitely.

The reverse interleaving can lose FAILED and skip a requested journal
abort.

Use atomic bit operations to fix the race.

Fixes: e856f93e0fb2 ("ext4: do not convert the unwritten extents if data writeback fails")
Cc: stable@vger.kernel.org
Reviewed-by: Zhang Yi <yi.zhang@huaweicloud.com>
Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
---
 fs/ext4/ext4.h    | 16 ++++++----------
 fs/ext4/page-io.c | 20 +++++++++++---------
 2 files changed, 17 insertions(+), 19 deletions(-)

diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
index bf0325ecbec7..8469c4b11648 100644
--- a/fs/ext4/ext4.h
+++ b/fs/ext4/ext4.h
@@ -272,12 +272,10 @@ struct ext4_system_blocks {
 };
 
 /*
- * Flags for ext4_io_end->flags
+ * Bit numbers for ext4_io_end->flag
  */
-#define EXT4_IO_END_UNWRITTEN	0x0001
-#define EXT4_IO_END_FAILED	0x0002
-
-#define EXT4_IO_END_DEFER_COMPLETION (EXT4_IO_END_UNWRITTEN | EXT4_IO_END_FAILED)
+#define EXT4_IO_END_UNWRITTEN	0
+#define EXT4_IO_END_FAILED	1
 
 struct ext4_io_end_vec {
 	struct list_head list;		/* list of io_end_vec */
@@ -296,7 +294,7 @@ typedef struct ext4_io_end {
 	struct inode		*inode;		/* file being written to */
 	struct bio		*bio;		/* Linked list of completed
 						 * bios covering the extent */
-	unsigned int		flag;		/* unwritten or not */
+	unsigned long		flag;		/* EXT4_IO_END_* bits */
 	refcount_t		count;		/* reference counter */
 	struct list_head	list_vec;	/* list of ext4_io_end_vec */
 } ext4_io_end_t;
@@ -4096,14 +4094,12 @@ extern int ext4_resize_end(struct super_block *sb, bool update_backups);
 
 static inline void ext4_set_io_unwritten_flag(struct ext4_io_end *io_end)
 {
-	if (!(io_end->flag & EXT4_IO_END_UNWRITTEN))
-		io_end->flag |= EXT4_IO_END_UNWRITTEN;
+	set_bit(EXT4_IO_END_UNWRITTEN, &io_end->flag);
 }
 
 static inline void ext4_clear_io_unwritten_flag(ext4_io_end_t *io_end)
 {
-	if (io_end->flag & EXT4_IO_END_UNWRITTEN)
-		io_end->flag &= ~EXT4_IO_END_UNWRITTEN;
+	clear_bit(EXT4_IO_END_UNWRITTEN, &io_end->flag);
 }
 
 DECLARE_IOMAP_ITER_NEXT(ext4_iomap_next);
diff --git a/fs/ext4/page-io.c b/fs/ext4/page-io.c
index 734d856a6d47..437f28c56b72 100644
--- a/fs/ext4/page-io.c
+++ b/fs/ext4/page-io.c
@@ -146,7 +146,7 @@ static void ext4_release_io_end(ext4_io_end_t *io_end)
 	struct bio *bio, *next_bio;
 
 	BUG_ON(!list_empty(&io_end->list));
-	BUG_ON(io_end->flag & EXT4_IO_END_UNWRITTEN);
+	BUG_ON(test_bit(EXT4_IO_END_UNWRITTEN, &io_end->flag));
 	WARN_ON(io_end->handle);
 
 	for (bio = io_end->bio; bio; bio = next_bio) {
@@ -183,7 +183,7 @@ static int ext4_end_io_end(ext4_io_end_t *io_end)
 	 * or stale data may be exposed.
 	 */
 	io_end->handle = NULL;  /* Following call will use up the handle */
-	if (unlikely(io_end->flag & EXT4_IO_END_FAILED)) {
+	if (unlikely(test_bit(EXT4_IO_END_FAILED, &io_end->flag))) {
 		ret = -EIO;
 		if (handle)
 			jbd2_journal_free_reserved(handle);
@@ -194,7 +194,7 @@ static int ext4_end_io_end(ext4_io_end_t *io_end)
 		ret = ext4_convert_unwritten_io_end_vec(handle, io_end);
 	}
 	if (ret < 0 && !ext4_emergency_state(sb) &&
-	    io_end->flag & EXT4_IO_END_UNWRITTEN) {
+	    test_bit(EXT4_IO_END_UNWRITTEN, &io_end->flag)) {
 		ext4_msg(sb, KERN_EMERG,
 			 "failed to convert unwritten extents to written "
 			 "extents -- potential data loss!  "
@@ -231,11 +231,11 @@ static void dump_completed_IO(struct inode *inode, struct list_head *head)
 
 static bool ext4_io_end_defer_completion(ext4_io_end_t *io_end)
 {
-	if (io_end->flag & EXT4_IO_END_UNWRITTEN &&
+	if (test_bit(EXT4_IO_END_UNWRITTEN, &io_end->flag) &&
 	    !list_empty(&io_end->list_vec))
 		return true;
 	if (test_opt(io_end->inode->i_sb, DATA_ERR_ABORT) &&
-	    io_end->flag & EXT4_IO_END_FAILED &&
+	    test_bit(EXT4_IO_END_FAILED, &io_end->flag) &&
 	    !ext4_emergency_state(io_end->inode->i_sb))
 		return true;
 	return false;
@@ -250,8 +250,9 @@ static void ext4_add_complete_io(ext4_io_end_t *io_end)
 	unsigned long flags;
 
 	/* Only reserved conversions or pending IO errors will enter here. */
-	WARN_ON(!(io_end->flag & EXT4_IO_END_DEFER_COMPLETION));
-	WARN_ON(io_end->flag & EXT4_IO_END_UNWRITTEN &&
+	WARN_ON(!test_bit(EXT4_IO_END_UNWRITTEN, &io_end->flag) &&
+		!test_bit(EXT4_IO_END_FAILED, &io_end->flag));
+	WARN_ON(test_bit(EXT4_IO_END_UNWRITTEN, &io_end->flag) &&
 		!io_end->handle && sbi->s_journal);
 	WARN_ON(!io_end->bio);
 
@@ -279,7 +280,8 @@ static int ext4_do_flush_completed_IO(struct inode *inode,
 
 	while (!list_empty(&unwritten)) {
 		io_end = list_entry(unwritten.next, ext4_io_end_t, list);
-		BUG_ON(!(io_end->flag & EXT4_IO_END_DEFER_COMPLETION));
+		BUG_ON(!test_bit(EXT4_IO_END_UNWRITTEN, &io_end->flag) &&
+		       !test_bit(EXT4_IO_END_FAILED, &io_end->flag));
 		list_del_init(&io_end->list);
 
 		err = ext4_end_io_end(io_end);
@@ -365,7 +367,7 @@ static void ext4_end_bio(struct bio *bio)
 			     bio->bi_status, inode->i_ino,
 			     (unsigned long long)
 			     bi_sector >> (inode->i_blkbits - 9));
-		io_end->flag |= EXT4_IO_END_FAILED;
+		set_bit(EXT4_IO_END_FAILED, &io_end->flag);
 		mapping_set_error(inode->i_mapping,
 				blk_status_to_errno(bio->bi_status));
 	}
-- 
2.39.5
