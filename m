Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253540;
	b=xzItO7JtocIx+ambysXVG7bKmT32Vn/Cd3OaA3B6cdKzm6S7Agnex7yLH+eowFRJv0Zg
	 8Ko/0P8gnLHyQJUrBJ3tNJCyJUJC5dFJ6G1PlKA5sZgFsD9ebCHVg/2ngoKe5P88BkpRP
	 9uXBer017GHKFp0HxQLnouYNLhBE37dSmSJvsx5PwRY3oKLXRckWPioRqwcuU/ZAJp26l
	 Neftn5+xhXGmUyEZ9kEbcRUl2R5uAtn0bb3x1jO2iiHiJI+uRSKVO5mUo+J7sMGOCxE/Y
	 YO7BmwQmCy4kGkzFaYFVX/09MUAwLdTwTdr9ca9q0cYA16PUP3wUjjf3oWTm3LqH5SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8zNSww2Jb+a24xn3/fUbVXWtIgZz6NNqwfAvewS2h24=;
	b=MPYdV70BL9fPSBuXhuAgT72qAnOhg67DY+DagNXXUFS/d9xXap4JDTZuAhJC5AF9sTwH
	 +/A8Jt+22THotjr1UZNUH7Zd2M6d72oq3SAkyk4eF8mmbEbkGTdMWUQyBmSFfRaBzANE4
	 GtfMnXF2gX4z58shbVVvl/L22r2md/g5dbqdJuY2BWQtd11JkNEnMJyl9hGnnD10XtQoz
	 IGr5+8NywcESAGQErdFkCYc/Xd3Axvg0Nn5TCIN+erhNVYk2L4bheCwDueViDYm94wcmX
	 1y9r77AncbZJNauj58uhM1DziNMrA01ce4ddOk1iKLmPjmPQsUyV7IUlozJwy4xJN9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b="it1b/yLA";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 115D6606A334
	for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 13:05:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 115D6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=it1b/yLA
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so13584315e9.0
        for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 05:05:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1797253538; x=1797858338; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8zNSww2Jb+a24xn3/fUbVXWtIgZz6NNqwfAvewS2h24=;
        b=it1b/yLASC8YcRcv4vW1/sBC1dIxRWOWkZf/Fpov5GCfWTbCy/WlOsy72w4aN4N7PQ
         ecwI9XY7xmADtRMPC8jgZgnv7eyLgTGWt1xFoZ7Ns4FiVdJepjLat+eisH9+dbtwWvet
         DDg33h+TkJkXVDxfEceUGoRn1NCZbrTCBTjMyqbeP7xZ/A7jm8pGGTJwKTa/5OlWfHkU
         gx3GD6W8L8qzEAS3m4VUikLkRsf6tymLLyRaDBR+EbUq10itvQ1gdofETkj5oNn4pcV8
         CmFIFyAtyNhXB5woNlwR5vrmcz7gdZpHYy6dGrkthPgnDi41nhI6bzhYB5/l/1jrzzB2
         QO5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253538; x=1797858338;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8zNSww2Jb+a24xn3/fUbVXWtIgZz6NNqwfAvewS2h24=;
        b=iBzW1kY0W6wp48OqQNk5Rb0h7bYQ4EcQkG9DD7PtY9/hOpVPERvBQK5CSNhBGIvZde
         CsqlHW5RwhJEkqCDhs88gKCi413jJ6v+7zqav1MPCAsXYrGqiX1OE7Hupro0sYG+T3pR
         VwA0XtSPeBr4Cv5F+PGrF0Z8A5/JqRfOK/XSHzv1GYvO2hxuS5QdsNE9DBpIynJxgfhK
         BfCNlzPs3+0SR+URCAsVwRZxxQ6MKByYBHF8R6EFDM/bMyDzkSjpAUnrKwIcobXuL1az
         oj4OZHkSFHsTum8RmC7IMrPIvNnuUFqCoHkeHW6hcpvxv2TBE41aiJS3a0GREsBXxOTz
         Lghw==
X-Forwarded-Encrypted: i=1; AL+hErHhvi6u/rSnCTA7VJyjT5YIiWbhJTKczkcome4dasg/umVqE3KWHpbAJ7SNOdCmFz/O2kkb1Jg5LgBJ@vger.kernel.org
X-Gm-Message-State: APuU4Z8TVWlhXfbH1kSO41WV+GzIZMVLhUrp9B9+UOlfYA9N3Q6UIb5T
	DH9rE9Cz9Pu+mMCr3t3Cptrrjkch/jYWcCP1prcyTo4MYuOnDsgUyUWCvy6qG7aOJ8U=
X-Gm-Gg: AZFdTZfyNGbC61y0oxtY6u5bLNbrWP7Uh9WgydFMSvYtCHKPal4IN57uQIqnpY2wGu+
	L2pJftmDMU8f3pRZf+xxGSjYCktXBYbqbX/IrfJ8Arbv1vvnpCQjwE/p8QZV0WqTL57IILJwmB/
	dIy8gd98rDSqAJ4itsieFBKfxmgHTLhxFPuXeaoyqtUsO0Mt76QmFhZtX0RrrZzOTT0UKWoYaRU
	PUO7CZTCOE9hSpG8VntfkrpOWtP/l70PpCd5w12od2q0Dl9P3NWh9bM3TJ04dIDT4yE9Pl3xq3t
	c3L2h0tQe32ykAKmqdmqVsvuv8iEIQYWlRnLX+EkFdjj3NmI0pJbJdbLWG3a5kYhDjr+hYfWdjw
	LE1LgmlZ8PBccVLXoLBSgfFpjMa4lrpAHRgnAvOxvHzNVB9MxDLEPa9sILGhrkdtCjqhb995x6J
	WoZcV751HyNhJdVSHDHdnLAP+clhCAncto7cy8Y205B7pc8UNBYxtT7TbuWH/C9LthsDLqtGLch
	Xq7Qlr4r9mxw6cnct3dzV+b2JBHSXmCX14unRYt/VrP3gpitOTOt3+4MXXpwkrrIRmOd213lB6W
	Jnd8lAMwlqtJ+nah6JY2YmG4
X-Received: by 2002:a05:600c:8717:b0:4bb:741d:ea0 with SMTP id 5b1f17b1804b1-4bc368a2601mr100019515e9.17.1797253537975;
        Mon, 14 Dec 2026 05:05:37 -0800 (PST)
Received: from fedora ([2001:1ae9:6617:a200:4752:c78a:bea5:1bc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd819962f1sm74423195e9.4.2026.12.14.05.05.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:05:37 -0800 (PST)
From: =?UTF-8?q?Petr=20Van=C4=9Bk?= <petr.vanek@e2b.dev>
To: Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>
Cc: Deepanshu Kartikey <kartikey406@gmail.com>,
	Arbab Haider <arbabhaider649@gmail.com>,
	Qing Zhang <diasyzhangqing@gmail.com>,
	linux-ext4@vger.kernel.org,
	=?UTF-8?q?Petr=20Van=C4=9Bk?= <petr.vanek@e2b.dev>,
	stable@vger.kernel.org
Subject: [PATCH v2 5/8] ext4: convert regular file inline data through the page cache
Date: Mon, 14 Dec 2026 14:05:23 +0100
Message-ID: <20261214130526.1892040-6-petr.vanek@e2b.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214130526.1892040-1-petr.vanek@e2b.dev>
References: <20261214130526.1892040-1-petr.vanek@e2b.dev>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ext4_convert_inline_data() moves a regular file's inline data to a new
block by journalling a block device buffer for that block as metadata.
The file's later writes reach the same block through the page cache,
and when the journal checkpoints the stale buffer, it overwrites them.

Since commit ed9356a30e59 ("ext4: convert inline data to extents when
truncate exceeds inline size"), every truncate that grows an inline
file takes this path, so an ordinary sequence loses data:

  mkfs.ext4 -O inline_data /dev/vda
  mount /dev/vda /mnt
  xfs_io -f -c "pwrite -S 0x61 0 42" /mnt/f
  sync; echo 3 > /proc/sys/vm/drop_caches
  xfs_io -c "truncate 0" -c "truncate 77" -c "pwrite -S 0x62 0 77" /mnt/f
  sync; echo 3 > /proc/sys/vm/drop_caches
  od -c /mnt/f    # 77 zero bytes instead of 77 'b'

fallocate, page_mkwrite and fs-verity lose data the same way.

Convert regular files with ext4_convert_inline_data_to_extent(), as a
buffered write does: the data goes to folio 0 and reaches the disk by
writeback, and only metadata goes through the journal.  Directories
keep the old path, since their blocks are metadata.  The helper needs
three changes for its new callers:

 - Don't truncate on error.  ext4_truncate_failed_write() takes
   invalidate_lock, which page_mkwrite already holds, and since the
   inline data is restored on failure, there is nothing to remove.
   The orphan handling only protected the truncate.

 - Map a written extent even with dioread_nolock.  The old path
   journalled the data so that it survived a crash before writeback.
   The helper does not use delayed allocation: it allocates block 0 in
   the transaction that drops the inline data, and a written extent
   puts the block on the ordered list, so in data=ordered mode the
   commit writes the data first.  data=writeback gives no such
   guarantee, as for any other allocation in that mode.

 - In data=journal mode, journal the folio's buffer, since there is no
   write_end to do it.

Fixes: ed9356a30e59 ("ext4: convert inline data to extents when truncate exceeds inline size")
Cc: stable@vger.kernel.org
Signed-off-by: Petr Vaněk <petr.vanek@e2b.dev>
---
 fs/ext4/inline.c | 37 ++++++++++++++++++++-----------------
 1 file changed, 20 insertions(+), 17 deletions(-)

diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
index 7a0a18efb753..66dd74eed5b9 100644
--- a/fs/ext4/inline.c
+++ b/fs/ext4/inline.c
@@ -661,12 +661,11 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
 	if (ret)
 		goto out;
 
-	if (ext4_should_dioread_nolock(inode)) {
-		ret = ext4_block_write_begin(handle, folio, from, to,
-					     ext4_get_block_unwritten);
-	} else
-		ret = ext4_block_write_begin(handle, folio, from, to,
-					     ext4_get_block);
+	/*
+	 * A written extent goes on the ordered list, so in data=ordered mode
+	 * the commit that drops the inline data writes block 0 first.
+	 */
+	ret = ext4_block_write_begin(handle, folio, from, to, ext4_get_block);
 	/*
 	 * Block 0 is not mapped, so put the inline data back: a retry would
 	 * find nothing to convert, and the data would survive only in the
@@ -686,20 +685,10 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
 		folio_unlock(folio);
 		folio_put(folio);
 		folio = NULL;
-		ext4_orphan_add(handle, inode);
 		ext4_write_unlock_xattr(inode, &no_expand);
 		sem_held = 0;
 		ext4_journal_stop(handle);
 		handle = NULL;
-		ext4_truncate_failed_write(inode);
-		/*
-		 * If truncate failed early the inode might
-		 * still be on the orphan list; we need to
-		 * make sure the inode is removed from the
-		 * orphan list in that case.
-		 */
-		if (inode->i_nlink)
-			ext4_orphan_del(NULL, inode);
 		kfree(buf);
 		buf = NULL;
 	}
@@ -708,8 +697,14 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
 	    (ret == -ENOSPC && ext4_should_retry_alloc(inode->i_sb, &retries)))
 		goto retry;
 
-	if (folio)
+	if (folio && ext4_should_journal_data(inode)) {
+		/* There is no write_end to journal the buffer, so do it here. */
+		folio_mark_dirty(folio);
+		ret = ext4_handle_dirty_metadata(handle, NULL,
+						 folio_buffers(folio));
+	} else if (folio) {
 		block_commit_write(folio, from, to);
+	}
 out:
 	if (folio) {
 		folio_unlock(folio);
@@ -2048,6 +2043,14 @@ int ext4_convert_inline_data(struct inode *inode)
 			return 0;
 	}
 
+	/*
+	 * A regular file's data block is written through the page cache.
+	 * Converting it as metadata would leave a journalled copy that a
+	 * checkpoint writes over the file's later writes.
+	 */
+	if (S_ISREG(inode->i_mode))
+		return ext4_convert_inline_data_to_extent(inode->i_mapping, inode);
+
 	needed_blocks = ext4_chunk_trans_extent(inode, 1);
 
 	iloc.bh = NULL;
-- 
2.56.1

