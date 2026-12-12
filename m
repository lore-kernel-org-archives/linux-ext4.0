Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797068597;
	b=t3a2walizQSyiQI4roMnHAAL5IiKqdIfFasAhc43MTTZUlz093f9xl36PegPlfowHmHo
	 D43Z7Q6t7KFQIH3wYlI1mMhlumvyMZZVliGQTC3/nfUpdPk/TmbjEZMQwwce+iOwFpLj5
	 k+aYjJtAqadSdRqcj/o9ZxUdloEkiM6HdFjAyprfO3c1r9hU/eJFyLvGZJWoqXD5mp7wG
	 yajIqn0ea7KhYHbAAtTu+jgwqxhi2hfHuuhbfe8d3KROFHv8jCj5jmmyqTnyQTq8tl3OR
	 5XvX+hlQzM+nvO6+TZDGprQkV7byLXjQfQaLpWvR/wqgbGCL6zQEpNinIG9+JBiMXXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797068597;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=+kabxGrJE+yQeYi60oFh3lWSY9GAup9dL7v+zSksBtE=;
	b=J1NCeRpe785+8pRRWLCGrMOUMa52ToxTnqboHABjcbihpdO8n2HmkXIMKonkIVcqJEEE
	 xlbs2wNA6Wxp8lpCUNDCysVyImgW4bzbbTaWxnwGH/4eiQPVJWYcvgPtJ1HJRYr2/6CMd
	 yu2pbQ+Q2jpGfPYwxe4W0TETvnTd9F8/INSskUZKzKXscVTK9tvc5UF5m8nVvp20mFmN9
	 kb6d5KVUSl37/Iu2kMrd3hl2r+81JRNxGt5Ydc6ait1wbuKorGWeWh54GEpJZhGsHothp
	 OQTLOc3VSGwCiiSPhCCjm97u7AoTwt/IDfRIQuNn7nsuvvE5kQSpDEoQjMfea074NuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SQM3jeDd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7786606A325;
	Sat, 12 Dec 2026 09:43:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SQM3jeDd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797068597;
	b=zc/YwlpqAEKa7rkRdq0zgcD7c6VLs7yQZ36kDdqe7UiBY9sFI+vr8/e0T2sE0Yfq0Avm
	 PbAQ77VOA5HsThe/yFSWjyLcjoVt0UDBEXjD/JbRvNixSS55HjlqzTBT7DRNJz86hwPQW
	 TdoOrhtlQqQfBXZa4nGyGSKFbu7ch4KPJCo9ZZ52QTrNI+o8/p9RLjAb/dAeu8dYzX2zS
	 l3f4gAblrvcZ2DHQGwJnjft7Zz1W7hw4Vo+h9nQOf5jS5gFUpz4GFi/scKwl5tpNi/Dws
	 5zb3sBpLHw7o3hiM8ptMw69Ml5opcoQoVB1jFx+A6fuCSLTgrKfc0bBtgVAAgdBc3nw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797068597;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=+kabxGrJE+yQeYi60oFh3lWSY9GAup9dL7v+zSksBtE=;
	b=OaAKtDZhbXmNPvCHE6Zi0K1FfczwMHuL78pQ7V/aJ4fyMIJTmD9D5zp1Sx/epOTNHxl9
	 s7DHhvVIrVxVAEtLoratbHtBQ5TPMDCHnWe7scuywiYwPiFWWnZQyCTfz+DNNwtDL0lp+
	 yWCT/msE2CXZMPnr+muwN+52IjsZo1EerbMKsgOt96mqjJNL6r69nHS57gX2zhyZUE9iQ
	 UmnySaXfGVWXCjgBjruljVrLW+r2dWkBRObdPVAcghJ5vIt9TrzOpLftRpk0243xCamC8
	 Hn3tOylB+c+zFUe5A6VOqlPDyBZ+PIii3qjLdAvtixIZBypGfHqfJga0tuVyeb4guCw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A24C41F00936;
	Sat, 12 Dec 2026 09:43:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797068597;
	bh=+kabxGrJE+yQeYi60oFh3lWSY9GAup9dL7v+zSksBtE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=SQM3jeDdZtrEcIG4xZMVmXInxRY14KTy8mrFhl4w5kUO9UwlHVZWJhUACkN1Whb5E
	 Kt/c/4vy+e+Pb7x38mQwdzbVc92X6N6k1YofzbzoCLDN2wXe4YmRwFMRngc/aTzv2B
	 J8ePdHdkRp68AqRca9cKsLq1gO/sChA8Gort8gzsjIC3YllUpHD0XAwFb+uibvKZge
	 qtna5K69hMEqChoZ9I6U0Hx7t0vlmeqBKOsutZmWFBvs79UqlzWWXZ1BuPdQ4OEH2A
	 uxlo9QrJUdE2us+21QuFq9DMAdmDHfcSZcmw/+DksGQiG8SV6cdcWlk0cKO6ZyRyRU
	 ZY0Dn6liZkqlw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 37D5752D93;
	Sat, 12 Dec 2026 09:43:16 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Sat, 12 Dec 2026 09:19:42 +0000
Subject: [PATCH 6.12.y] ext4: use fsdata to track inline data write state
 and fix race
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-ext4inl-612-v1-1-c55d228e6886@certik.com>
X-B4-Tracking: v=1; b=H4sIAK0RHWsC/02NywrCMBBFf6XM2tRm0Cj+irjIY7QjJZFMlErpv
 5voxuU53McCQplJ4NQtkOnFwilW0JsO/GjjjRSHyoADGo0aFc1lx3FSlVQ4GI97Og4maKiNR6Y
 rz9+1M5heY/+Gy8/L093JlzbVks4KKZdt9GNTQjGUlCbV/PbvAtb1A9bqTkmjAAAA
X-Change-ID: 20261212-ext4inl-612-d76c25e806d1
To: stable@vger.kernel.org
Cc: Aditya Prakash Srivastava <aditya.ansh182@gmail.com>, 
 Theodore Ts'o <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>, 
 linux-ext4@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797067181; l=7655;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=651E6pBAlMlDXNBNRVb4h62DP5PEGHLJcSBQus38VDc=;
 b=cszOZ9rdRar5yUeKRLCwJ4jeiSvy1GzfXM3xI++bfxLH8Uo+TZwj3Xxfp3sHxjZBccwVUaARA
 6qLv6++Rd5MD50YzwhJFyJhdaDD8WulBgssJGO1hKF5V6NeUwkU1174
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Aditya Prakash Srivastava <aditya.ansh182@gmail.com>

commit 7edbb323bab2b2a609016014caafdb651c898249 upstream.

Instead of checking the live inode state (ext4_has_inline_data(inode)
and ext4_test_inode_state(inode, EXT4_STATE_MAY_INLINE_DATA)) in the
write_end handlers, use the fsdata parameter of the address space
operations to explicitly pass down the state in which write_begin
prepared the write.

A concurrent thread (such as ext4_page_mkwrite()) can convert the
inline data to an extent between write_begin and write_end. If this
happens, the write_end handlers would previously miss the inline
write_end path and fall through to extent-based write_end logic.
However, since block buffers were never allocated in write_begin,
this resulted in NULL pointer dereferences or data loss because
folio_buffers(folio) was NULL.

Define EXT4_WRITE_DATA_INLINE (4) as a bit flag (Bit 2), treating
fsdata as bitwise flags rather than mutually exclusive enums to keep
states of the write path independent. Communicate this state via
fsdata:
1) ext4_write_begin() and ext4_da_write_begin() set the
   EXT4_WRITE_DATA_INLINE bit in *fsdata via bitwise OR when an inline
   write is successfully prepared.
2) On entry, ext4_write_begin() clears the EXT4_WRITE_DATA_INLINE bit
   to safely handle VFS retries (where generic_perform_write() bypasses
   the fsdata initialization on its retry jump).
3) The write_end handlers perform a bitwise AND to check if the
   EXT4_WRITE_DATA_INLINE bit is set and invoke the inline write_end
   helper accordingly.

Furthermore, during a buffered write, ext4_write_inline_data_end()
acquires the xattr lock after preparing the write. If a concurrent
page fault (ext4_page_mkwrite()) converts the inline data to an extent
after the write_end handlers check the state but before
ext4_write_inline_data_end() acquires the xattr write lock, the
subsequent check will trigger a kernel panic via
BUG_ON(!ext4_has_inline_data(inode)).

To keep git history working and bisectability clean, replace the
BUG_ON check in ext4_write_inline_data_end() with a graceful error-
handling retry path in this same commit. If the inline data is cleared
after locking the xattr, we safely release all resources (releasing
iloc.bh, unlocking/putting the folio, stopping the active journal
transaction handle) and return 0 (VFS retry) to let the generic write
path retry the operation safely.

Reported-by: syzbot+0c89d865531d053abb2d@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=0c89d865531d053abb2d
Fixes: 3fdcfb668fd7 ("ext4: add journalled write support for inline data")
Suggested-by: Jan Kara <jack@suse.cz>
Signed-off-by: Aditya Prakash Srivastava <aditya.ansh182@gmail.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/20260703045414.1768-1-aditya.ansh182@gmail.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
Applies to 6.12.y with context differences only.

Tested on v6.12.121: allmodconfig W=1 builds of fs/ext4/inline.o and
fs/ext4/inode.o, base vs patched, no new warnings. Both kernels boot
under QEMU/KVM, mount an ext4 image with inline_data, and write and
read back a small file. The race with ext4_page_mkwrite() itself was
not reproduced.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.
---
 fs/ext4/ext4.h   |  1 +
 fs/ext4/inline.c | 14 +++++++++++++-
 fs/ext4/inode.c  | 24 +++++++++++++-----------
 3 files changed, 27 insertions(+), 12 deletions(-)

diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
index e61d5b514e8a1..2296534d5e3de 100644
--- a/fs/ext4/ext4.h
+++ b/fs/ext4/ext4.h
@@ -2980,6 +2980,7 @@ int do_journal_get_write_access(handle_t *handle, struct inode *inode,
 				struct buffer_head *bh);
 #define FALL_BACK_TO_NONDELALLOC 1
 #define CONVERT_INLINE_DATA	 2
+#define EXT4_WRITE_DATA_INLINE	 4
 
 typedef enum {
 	EXT4_IGET_NORMAL =	0,
diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
index cc6f79a4af8a6..e9adb7b6a5e82 100644
--- a/fs/ext4/inline.c
+++ b/fs/ext4/inline.c
@@ -794,7 +794,19 @@ int ext4_write_inline_data_end(struct inode *inode, loff_t pos, unsigned len,
 			goto out;
 		}
 		ext4_write_lock_xattr(inode, &no_expand);
-		BUG_ON(!ext4_has_inline_data(inode));
+		/*
+		 * We could have raced with ext4_page_mkwrite() converting
+		 * the inode and clearing the inline data flag, so we just
+		 * release resources and retry the whole write.
+		 */
+		if (unlikely(!ext4_has_inline_data(inode))) {
+			ext4_write_unlock_xattr(inode, &no_expand);
+			brelse(iloc.bh);
+			folio_unlock(folio);
+			folio_put(folio);
+			ext4_journal_stop(handle);
+			return 0;
+		}
 
 		/*
 		 * ei->i_inline_off may have changed since
diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 5d64c221ca5dd..e8d112c85feb1 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -1155,6 +1155,8 @@ static int ext4_write_begin(struct file *file, struct address_space *mapping,
 	if (unlikely(ext4_forced_shutdown(inode->i_sb)))
 		return -EIO;
 
+	*fsdata = (void *)((unsigned long)*fsdata & ~EXT4_WRITE_DATA_INLINE);
+
 	trace_ext4_write_begin(inode, pos, len);
 	/*
 	 * Reserve one block more for addition to orphan list in case
@@ -1170,8 +1172,10 @@ static int ext4_write_begin(struct file *file, struct address_space *mapping,
 						    foliop);
 		if (ret < 0)
 			return ret;
-		if (ret == 1)
+		if (ret == 1) {
+			*fsdata = (void *)((unsigned long)*fsdata | EXT4_WRITE_DATA_INLINE);
 			return 0;
+		}
 	}
 
 	/*
@@ -1300,8 +1304,7 @@ static int ext4_write_end(struct file *file,
 
 	trace_ext4_write_end(inode, pos, len, copied);
 
-	if (ext4_has_inline_data(inode) &&
-	    ext4_test_inode_state(inode, EXT4_STATE_MAY_INLINE_DATA))
+	if ((unsigned long)fsdata & EXT4_WRITE_DATA_INLINE)
 		return ext4_write_inline_data_end(inode, pos, len, copied,
 						  folio);
 
@@ -1411,8 +1414,7 @@ static int ext4_journalled_write_end(struct file *file,
 
 	BUG_ON(!ext4_handle_valid(handle));
 
-	if (ext4_has_inline_data(inode) &&
-	    ext4_test_inode_state(inode, EXT4_STATE_MAY_INLINE_DATA))
+	if ((unsigned long)fsdata & EXT4_WRITE_DATA_INLINE)
 		return ext4_write_inline_data_end(inode, pos, len, copied,
 						  folio);
 
@@ -2950,8 +2952,10 @@ static int ext4_da_write_begin(struct file *file, struct address_space *mapping,
 						      foliop, fsdata);
 		if (ret < 0)
 			return ret;
-		if (ret == 1)
+		if (ret == 1) {
+			*fsdata = (void *)((unsigned long)*fsdata | EXT4_WRITE_DATA_INLINE);
 			return 0;
+		}
 	}
 
 retry:
@@ -3083,17 +3087,15 @@ static int ext4_da_write_end(struct file *file,
 			     struct folio *folio, void *fsdata)
 {
 	struct inode *inode = mapping->host;
-	int write_mode = (int)(unsigned long)fsdata;
+	unsigned long write_mode = (unsigned long)fsdata;
 
-	if (write_mode == FALL_BACK_TO_NONDELALLOC)
+	if (write_mode & FALL_BACK_TO_NONDELALLOC)
 		return ext4_write_end(file, mapping, pos,
 				      len, copied, folio, fsdata);
 
 	trace_ext4_da_write_end(inode, pos, len, copied);
 
-	if (write_mode != CONVERT_INLINE_DATA &&
-	    ext4_test_inode_state(inode, EXT4_STATE_MAY_INLINE_DATA) &&
-	    ext4_has_inline_data(inode))
+	if (write_mode & EXT4_WRITE_DATA_INLINE)
 		return ext4_write_inline_data_end(inode, pos, len, copied,
 						  folio);
 

---
base-commit: 9d1a0a88d90ae4f45ec1a123b0a20ffd35ae54e4
change-id: 20261212-ext4inl-612-d76c25e806d1

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


