Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928156;
	b=s5dTYpRxNaa4RtR7I80iNJkzhO7zgW9wEeME18j7y+JwgYUwSDOxqyJDodJxmoy7Ujjm
	 QcoC5ztq1p9N7AfbYf+hjCunh6ElnwOdO8KBVWEzF/V4pbMDvZvXrLbMAoHjSLUNOf7U/
	 c3rMiTNeLj7p91mBoj/2thODW7HWmQU5SwxFIGHrQf6/ub30dE6pWC8cO64XiLpAfnD5B
	 H7rwRlZIA86MRHBbLXnRdV1cBTYz42b5IRg3tyMEq6bsZXqbr45BxRIturczeRXlvCe+6
	 R4ejC+J5NeyRxqBVExqzPCqo1aD/LXCVS+OX4DU/RH6YI0swxC357hg6SLrnkQd9Q3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=++ANKH33o4mXEu/4r9vRkffc/+bl53C0ZjAzKqBFv7I=;
	b=4v3ttuMFHLZp6FtT3hq7PooxxFsR1x5PYrLweM/nMXUqeIj4bvghWJZra1zr5jDmTB0I
	 MYvcG/14vGr9X12uI4szgIjf7DTp+EnKo/P4Ksy6A87hyo9CbS/6yBs1y/4F7pmkbZuGg
	 XPpse5JPGuTBqMCVQWUE/zxF6O/KToxH3JSm4L4oE2fs7fK3zShgGNacCMmXQmAdUAE9h
	 GQuuDiEgVXiI/WCC76Mk8Jbq2/HjfrTumaH45NugY0mtigBcm/hjaV7eewDFjqxPtDJ1r
	 tv+tmAESmziM5rx4Ri2hoqAy/YBj872wxmBrwbay2aJuoQrCnD6V//y0kFzqWAGDPdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b="HKs/cvhE";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18AD0606A333
	for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 08:29:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18AD0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=HKs/cvhE
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ef97ca265dso232148f8f.3
        for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 00:29:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1797928154; x=1798532954; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=++ANKH33o4mXEu/4r9vRkffc/+bl53C0ZjAzKqBFv7I=;
        b=HKs/cvhEUl5QPdA6V7d89MHP7Zi1ULrYhgCwk82Mv8r00k2IbfUYEuGycfrPnY2o7c
         XcoXVOr9paPFPWd04+MFzANfnFR2TdWt7QZK38jqZ32SixsqT/uJK3EQCHwBn1Z85aQp
         OixPdegt4Z3S7KGS3BxzwkMOGytoM4IWypecEKBuMX+8h5Ao1DrXdDHgZe1nZPAxomAa
         UeXvOcIxMETeolFxL3jilaxK1icFEzTRam/U7baukFRwtwTyg2KOFsWiGq2xDflAQLD9
         XjckWbn3ZEc85YdjtnA0CKSaAFdj0vV8ZEtpM0v7j8tMNgfkIyaIg65VU2QV74JXb9DR
         ysVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797928154; x=1798532954;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=++ANKH33o4mXEu/4r9vRkffc/+bl53C0ZjAzKqBFv7I=;
        b=AhgXO7G3j4smRNmJMw9fdxUHzosu2s0KVefNhzLy6+OA+hp9YNosISgEz8FhxumJqQ
         F3MtIuCCJ4zsd4W5TSLLPGWbbjLpc4aZs3WEs3A7hEasjL8I0143f0el80/KD66gJMoz
         4z24yms41qQgMNGXT6rfLqlxGX+xghn82O9DEJ4GlmPuRx+oN6Y+iyBa1UnRynvrgEjR
         H1pHpwp1sAn9nXgtcRFPLdzAi9bMejIaAk17JpGJEu8bLZe9mT5aBWZj56FTZHh/Gt4w
         jh8b/SfCwWaG4GbVhCUO205w8K5phf7GHaJ2qT9mqABN+74NLXQR7xa8FAe4T4N+iopY
         yalw==
X-Forwarded-Encrypted: i=1; AL+hErGhAfKiFL7SbRWq80wTGsg9x5SPlIdc/9irIQQnalTnVgi7cvrZlyThC2J77emX6Rm84BXjhSgZOuBi@vger.kernel.org
X-Gm-Message-State: AB4q+uEepOQZL0Qmk+Zu91OC8mGLj4T6Ya7EymHXh56n3pzavrylW862
	5VJTC+EhKgkrRLFR2zQ64FZGiSAlF+r2qhfGmKbyAfi0nctong31j7MsBW3AbBaMJ3A=
X-Gm-Gg: AZFdTZdA7b8clyICItYpIt1/Je9u1Csy/VfAWeyTfoZrtdYrClSw9TDYLjSL8jO5UO8
	xR9jKhtHOht8glfTtfdxYzucpGAwX75r7uBRFG3OVyW8Dr3Rj9cM7aMKt5p2rDepMPF4P59AzxK
	juKXTgxKvWNqaQanQCO01f8+9w5fvQX35J41N3gxODD+1js4Uoe3v5ewq0te+jAF6E1xi4rInIr
	S7iHgNA7x7WSu1IoKHT40+M0YmOdnwOaQEOHSgRbucaeFLsdcBwSvh1WqgjJvSgsMXYZaHSaRAS
	GvVZVJjUhuvy3tPcwMpxElPiRCPJLoLiXKqN+RaNstdyxSu6AF2tb90GMJID3nBXFGTHBkFbWXe
	Ri3gUphJIXZScGYl3lxZvuCaUfr0j3sHHuwNqpmzhwL0ISGeBR8snrqbUqBOTBt7rHLtEa7fQFi
	iAB3WEwv60EuOT9p1QP1llGgA5DlgdnsB6b4Mv4SuuMH4pzBQwqKLYmN9SHej+EJS2UKKWKrVkH
	bHdQxjqYqEeu9Z+pjszjtad63pMJNHoz9i654gVIaqHA9irHA2z3u9C+6PhQJq0qp8HIDvBtbaT
	HhBuuyNn6M4mk7GGr4VCZPP0CK1bvaV3uJXasqEaogQkcT7EwAw51Savbxd+6z6jGJVLcg==
X-Received: by 2002:a05:6000:4509:b0:4ef:9d48:1166 with SMTP id ffacd0b85a97d-4effb7b649emr1534849f8f.6.1797928154470;
        Tue, 22 Dec 2026 00:29:14 -0800 (PST)
Received: from fedora.sphynx-tuna.ts.net ([2a02:8308:397:e200:f9e9:8bad:f8cc:87a3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm23186865f8f.57.2026.12.22.00.29.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:29:14 -0800 (PST)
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
	Lingxing Guo <lingxing.guo@linux.dev>,
	linux-ext4@vger.kernel.org,
	=?UTF-8?q?Petr=20Van=C4=9Bk?= <petr.vanek@e2b.dev>,
	stable@vger.kernel.org
Subject: [PATCH v3 5/8] ext4: convert regular file inline data through the page cache
Date: Tue, 22 Dec 2026 09:28:54 +0100
Message-ID: <20261222082857.734341-6-petr.vanek@e2b.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222082857.734341-1-petr.vanek@e2b.dev>
References: <20261222082857.734341-1-petr.vanek@e2b.dev>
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

 - In data=journal mode, journal the folio's buffer, since there is no
   write_end to do it.

 - Give an empty file no block.  A file truncated to 0 keeps its inline
   data, and while i_size stays 0, as after fallocate(KEEP_SIZE),
   writeback never writes block 0, so it would expose stale data.

With dioread_nolock the helper maps an unwritten extent, so a crash
after the conversion commits and before writeback leaves the file
reading zeros instead of its old data.  A buffered write that converts
inline data already has the same window.

Fixes: ed9356a30e59 ("ext4: convert inline data to extents when truncate exceeds inline size")
Cc: stable@vger.kernel.org
Signed-off-by: Petr Vaněk <petr.vanek@e2b.dev>
---
 fs/ext4/inline.c | 30 +++++++++++++++++++-----------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
index e722a8add029..bb6c75ec963e 100644
--- a/fs/ext4/inline.c
+++ b/fs/ext4/inline.c
@@ -651,6 +651,10 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
 	if (ret)
 		goto out;
 
+	/* An empty file has nothing to copy, so it gets no block. */
+	if (!i_size_read(inode))
+		goto out;
+
 	if (ext4_should_dioread_nolock(inode)) {
 		ret = ext4_block_write_begin(handle, folio, from, to,
 					     ext4_get_block_unwritten);
@@ -680,28 +684,24 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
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
 	}
 
 	if (ret == -EAGAIN ||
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
@@ -2039,6 +2039,14 @@ int ext4_convert_inline_data(struct inode *inode)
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

