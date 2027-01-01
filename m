Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798816255;
	b=evTZw+MPNQ26owDx8duzbGm202/GWUNKZERquJ2cEtj8uA42Enn+ifpToOR1CysSlCCo
	 db+AfMc57YN1mhi0DW2eWH0K1qieG1lKSr0O0aAF9E0L8uqhAnbfcm7br2XXINfZW3rH0
	 o2Zti9hwZPa5sy8Mh/cPqFONJa607i4Vo9bIPFQkfqzOsv31sP3PjLqhPYJMuglixLDUm
	 2OR2M/Q5dnYJr6ruiM7N42U9GMfoC9SwDzQgkW10LUx8gKMwHd7fofnDY+cuAdxC5JTZz
	 UxUMbe2mx4Wqt3ILYsqLZjTEHD2ZMPVuBz8w03hvZAVBO4RcJorEoPcMOg3Ts23w9Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798816255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=LLUpqN9SjYqBmJ5H7ybQR88ew92Hewiw4BiWkPQDgw4=;
	b=rSa4oba6MBBEHWmluYYXHxtcob6DtXfviclr9A+tKfd5uABwTeSdyVJ9iwB9c1HjAX0g
	 SvKb1cMQDK6pPvEi7xkfgvR9DCJtGflzVOqa7/ki51Co/gdYn6FQYy3bu/6+XKCIRRtB4
	 xMBzU1yrtNT2lv0FoksaAMcikx6bv95fJvrFD2+glDnak3sqbAkfp9ZMh42/NhEyyUVdM
	 OP/7JB2iJtX9pki17XSoyOOD12k7QaB2zN39dXwZy2Kytqq7sqyR7idvEHpDrVLif3k2M
	 csOTTJZBP5FDcdFepk5G8vRfQ/b4lfx8EwX/EVJY717/LLf5EsHqj13GIw0z8fZCGOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=CHuC4Ync;
	arc=none smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4094606A685
	for <linux-ext4@vger.kernel.org>; Fri,  1 Jan 2027 15:10:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4094606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=CHuC4Ync
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3c3a4fd22deso68287621fa.3
        for <linux-ext4@vger.kernel.org>; Fri, 01 Jan 2027 07:10:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1798816253; x=1799421053; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LLUpqN9SjYqBmJ5H7ybQR88ew92Hewiw4BiWkPQDgw4=;
        b=CHuC4YncMH4RY8+yFoZc5s7GtC7g3pWM74uhuvnVegVRaC5SfFXVlDxTdZzhS7P2lr
         qE0o5kN3W3WxLUvrSbo4qRwE+wPnUhjdzdfyrMQZczT02jZjZuPj7mi7xb/WPb7OW/WF
         /Qs9A99zQxIjCnPu4gAQr4u+AX2xngSlO5NL3zg0c2EBoYnWWfjKzK2pSznL26RuMfVf
         LpEL3uG87iW7Q4X7g8YSmsu8taG1wEnPsRnrX2LHm1jijLtnWKaJQT5DXMFKBDYTUIIy
         dMhhXjpD1f/36zzPzf6QcTOFi05AyGf32WwyGVZr72q6/0cLOhs0ypZj4vSy/Wl0ohs1
         GcSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798816253; x=1799421053;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LLUpqN9SjYqBmJ5H7ybQR88ew92Hewiw4BiWkPQDgw4=;
        b=eUoVG/vmdk97z6kl/5y/3+CtPx7lTtWRRApip51FzJhoOBJaRqPleEqiJZfgmCwlur
         B1Y+Tl5SZvA/v4ITG6+CzhNtFMZBBIujbZ/SUy1Yop58/OTyEwXXeBeM3YZy+gpZxbD7
         9wgSNMZ614UDuYG89nPbYWgfDGeas162AIpsdzoh5BLTDOGqePNJrzm3uIIhhhU4/4GV
         +ULgQKKZeaZhg/A6NFS26+p/GFIo6ByOy88+CkjfnUQLfEdUTwyszi8G47FGT/qR4btn
         Jh97Sax1tx6C3LOGKtHEv8diWcTKJdqjzCfAMKKD954uLoJsmgrmZtZPpMwWsEYvWrhB
         aFwg==
X-Forwarded-Encrypted: i=1; AL+hErFYB0mIUjdi8hFL747bzbkj1bIoSvuPBgPmHcSlHp5ib/fgDqsyWFMLy/bGTeg4D3T6/Kv548jhLAsO@vger.kernel.org
X-Gm-Message-State: AB4q+uEciwBq5FZshH3iALdfYOdq8zXKWaKmCv+PHELwhSU6RBG7e9y/
	0PmNWj4zb1DgMGIc47+F+r2Ft6r/fi2r3SjsaUO4FjSO/kuiGvpetpQH2y8H1wjv2B8=
X-Gm-Gg: AZFdTZffLdBZ9JaPtD49ScWw3mze8arlBLqrjyzyR6yvFoolGAE4lnEe22urhDZ85OR
	2LexlgjS8B5z5Q5DCAyVdV5P9U61sp6hWpHtlnXZdDf19M41OSgjGtpFs7IX/NCfjCaOGi+Fcxe
	45LxiVAacxPNyTUWacHwk+nMsT5WxJsp6o1S+C4RNqx2oJCbgohO/bzmgiFchRRVM9edVYKBosM
	yo95PxX6ZORkn1tCi3wSkKnDmOX8X+YeBzIJs2L6JqlLXCdZ/gL243uPTVDmPFDWChFqp6Q8dAa
	ewmK/9UWAgaJQFMX+Cma/8469SYA+H+ciojeyc6VeM/kPb9XfOyhHwJZzkRqPZDOyLwoDlV0R+f
	stkLPQCXqNjWPEEJT4fiMrM+KRZoA7F8XQD+6W8LmOFA29KklJubhN9kLizJFBBvgSU4hw7VsRW
	CT6PC7VksJ5Zb+w2b20OR9KWiq751algcLx904dQWDmG2fr0lDlQLYY4cIl6aNZZvF6fnO2LkuC
	KzUAp9M0mTG5ehiziPyeSrUShdvYDshLJQfgaTzCUaCmVPb4vaVFVz2nWTSg466vGC/kNJIc01H
	yZAOwv3DbuK0SVJxlPf4NhLS0Vw3S0rf2bFCWSBpXzLTZMVD2Dn11n++D6Yc6HzKcj4Dz2e5VcD
	pe9BEBw==
X-Received: by 2002:a05:6512:158b:b0:5c1:57c4:a756 with SMTP id 2adb3069b0e04-5c5a3ae5954mr6110323e87.9.1798816252923;
        Fri, 01 Jan 2027 07:10:52 -0800 (PST)
Received: from fedora.sphynx-tuna.ts.net (nat-86g.starnet.cz. [109.164.54.86])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c78d485f23sm78842e87.8.2027.01.01.07.10.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:10:52 -0800 (PST)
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
Subject: [PATCH v4 6/9] ext4: convert regular file inline data through the page cache
Date: Fri,  1 Jan 2027 16:10:29 +0100
Message-ID: <20270101151032.1913906-7-petr.vanek@e2b.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101151032.1913906-1-petr.vanek@e2b.dev>
References: <20270101151032.1913906-1-petr.vanek@e2b.dev>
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
fallocate and page_mkwrite already did so before that commit.

The conversion code comes from the commit in the Fixes tag, but there
fallocate still rejected inline files before reaching it.  Since
commit 8bad6fc813a3 ("ext4: add punching hole support for
non-extent-mapped files") it converts them and loses data.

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

ext4_convert_inline_data_nolock() now converts only directories, which
page_mkwrite never sees, so it no longer needs to set
EXT4_STATE_INLINE_CONVERTING.

With dioread_nolock the helper maps an unwritten extent, so a crash
after the conversion commits and before writeback leaves the file
reading zeros instead of its old data.  A buffered write that converts
inline data already has the same window.

Fixes: 0c8d414f163f ("ext4: let fallocate handle inline data correctly")
Cc: stable@vger.kernel.org
Signed-off-by: Petr Vaněk <petr.vanek@e2b.dev>
---
Changes in v4:
  - Change the Fixes tag from ed9356a30e59 to 0c8d414f163f.  Sashiko
    pointed out that fallocate and page_mkwrite lost data before
    ed9356a30e59, which only made truncate take the same path.
    0c8d414f163f added the conversion code that this patch stops using
    for regular files.  Data loss through fallocate starts with
    8bad6fc813a3, but that commit only made the faulty code reachable:
    swapping the same two checks on top of f08225d176a5, the direct child
    of 0c8d414f163f, loses data too.
  - Don't set EXT4_STATE_INLINE_CONVERTING (new in patch 3) in
    ext4_convert_inline_data_nolock(), which now converts only
    directories.

 fs/ext4/inline.c | 36 +++++++++++++++++++-----------------
 1 file changed, 19 insertions(+), 17 deletions(-)

diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
index a9203b521865e..5ac72937cf009 100644
--- a/fs/ext4/inline.c
+++ b/fs/ext4/inline.c
@@ -677,6 +677,10 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
 	if (ret)
 		goto out;
 
+	/* An empty file has nothing to copy, so it gets no block. */
+	if (!i_size_read(inode))
+		goto out;
+
 	if (ext4_should_dioread_nolock(inode)) {
 		ret = ext4_block_write_begin(handle, folio, from, to,
 					     ext4_get_block_unwritten);
@@ -706,28 +710,24 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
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
 	if (!ret)
 		ext4_clear_inode_state(inode, EXT4_STATE_INLINE_CONVERTING);
@@ -1198,10 +1198,6 @@ static int ext4_convert_inline_data_nolock(handle_t *handle,
 			goto out;
 	}
 
-	/* The inline data may be restored until the conversion succeeds. */
-	ext4_set_inode_state(inode, EXT4_STATE_INLINE_CONVERTING);
-	/* Pairs with the barrier in ext4_has_inline_data_wait(). */
-	smp_mb__after_atomic();
 	error = ext4_destroy_inline_data_nolock(handle, inode);
 	if (error)
 		goto out;
@@ -1256,8 +1252,6 @@ static int ext4_convert_inline_data_nolock(handle_t *handle,
 out_restore:
 	if (error)
 		ext4_restore_inline_data(handle, inode, iloc, buf, inline_size);
-	else
-		ext4_clear_inode_state(inode, EXT4_STATE_INLINE_CONVERTING);
 
 out:
 	brelse(data_bh);
@@ -2073,6 +2067,14 @@ int ext4_convert_inline_data(struct inode *inode)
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

