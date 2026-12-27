Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798359292;
	b=xX2NapBWZwvCGcyJ5U9fY/+IDcejWKkH5HLj1SWq4gxhAWbo29/fO5Cxqm4OEZyL8pxB
	 /4jOnGItJTqz01E7QCY98Ac1lKk9xeB/gS6Dpdsm7TRDuUWgk1wgzRXbxM5UWEU5J1U6T
	 EqxqlL+jH6xt/AwLxWl9o2NeUFf0AP8waCf3rnt85vv7ZG9LHUvCJT0uwZFnUgeWV7RI8
	 Ygly7kC83J7W5XfaK6ivV6xZ1QpgTzARCx01y9Qcp40SMmYcH/h8T0bc/4VbbzzcLeq12
	 uQ7IoghxxWUqumWweFk+8HGzm8MyBbwSRRlOtaFsjYdG8zx0PdwjCNIZuOi8g1MCDew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798359292;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=TRCmtV8XXVpL8o0wU24pi5yL+rr06WUdbw4U7eji4Dc=;
	b=D/8AhkbSPRSBMXqvqrfbGft0kAygEced2X9bZZTWFTr9ET33iOfXwb+1r6Vhd8MqBhRE
	 MTZcccgEBLHQ3yYlvaDQFFw2ElJ4BqweyUsECGt2ISgVs8aF0T5Yupz1Wn0tG3PWn9bKr
	 6UuAeL1qiYV3wu5+VaSHyeFjy/kRWWBnaaPwhBBs75g+/BkBv1tA4r8ZjybdQyhZVGi2v
	 OiYj2FZuc3KNaIB+sH4QJYddTH1IJu/usRKkkbn0EuWh14EpgECAK2sxhQd0NKXcmlTPg
	 A4ekd0cx+f35WoObXsX0NHhHsPAFewjWcrrhn4KTCtb92mTDS/VChwOTLLAMBfm+G9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="GE/GV9zr";
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA4A9606A31A;
	Sun, 27 Dec 2026 08:14:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA4A9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GE/GV9zr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=TR
	CmtV8XXVpL8o0wU24pi5yL+rr06WUdbw4U7eji4Dc=; b=GE/GV9zrTZq/Oyz1DI
	FsBxXjCUBWAyM4q3oNL+tKp013zszGPSi3k73TVw4+jaykvAilmBgyRafL1bXk9v
	26a3T5EGQkVLBcJLsBP5WiWxRQqtyk++mOFOyACSS8oIgbDdh5Lc7F2L/boIjtNF
	SY+o3/OQ+cnETKAJEbdu3EVkA=
Received: from shaos.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgCnFQ_yyDBrZHSPNQ--.59861S2;
	Sun, 27 Dec 2026 16:14:42 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: tytso@mit.edu
Cc: linux-ext4@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ext4: enforce append-only flags on open files and mappings
Date: Sun, 27 Dec 2026 08:14:41 +0000
Message-Id: <20261227081441.3016472-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:PSgvCgCnFQ_yyDBrZHSPNQ--.59861S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGrW8ZrWDZFWkuFW8tw4ruFg_yoWrtw45pr
	93GFyFqF47Was29rZ7K3WUur1jga4xK3y7ZF9xu3WDZr9rtw1ftFW8KFyrCF47tFWfJay2
	qF45AryUWw1jg3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UGoGdUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8hJVY2swyPJnlgAA3G

A writable file description or shared mapping can outlive the setting of
EXT4_APPEND_FL. ext4 write checks reject immutable inodes but do not reject
writes without IOCB_APPEND on append-only inodes. The page-mkwrite and DAX
fault paths also allow a mapping created before the flag was set to modify
existing data.

Reject non-append writes on append-only inodes and reject buffered and DAX
write faults on immutable or append-only files. When either protection flag
is added, drain direct I/O, invalidate existing mappings, and write back
the dirty pages while holding mapping->invalidate_lock through the journal
update. This prevents old writable mappings from writing after the flag
becomes visible and serializes new faults with the flag change.

Keep sb_start_pagefault() before mapping->invalidate_lock in both fault
paths, and check the inode flags after taking the invalidate lock.

Fixes: 02b016ca7f99 ("ext4: enforce the immutable flag on open files")
Cc: stable@vger.kernel.org

Tested: build of fs/ext4/file.o, fs/ext4/inode.o, and fs/ext4/ioctl.o.
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
 fs/ext4/file.c  |    9 ++++++++-
 fs/ext4/inode.c |   10 +++++++---
 fs/ext4/ioctl.c |   15 +++++++++++++--
 3 files changed, 28 insertions(+), 6 deletions(-)

diff --git a/fs/ext4/file.c b/fs/ext4/file.c
index 1957311b5eb50..2745d935eb4ad 100644
--- a/fs/ext4/file.c
+++ b/fs/ext4/file.c
@@ -314,6 +314,8 @@ static ssize_t ext4_generic_write_checks(struct kiocb *iocb,
 
 	if (unlikely(IS_IMMUTABLE(inode)))
 		return -EPERM;
+	if (unlikely(IS_APPEND(inode) && !(iocb->ki_flags & IOCB_APPEND)))
+		return -EPERM;
 
 	ret = generic_write_checks(iocb, from);
 	if (ret <= 0)
@@ -882,8 +884,13 @@ static vm_fault_t ext4_dax_huge_fault(struct vm_fault *vmf, unsigned int order)
 
 	if (write) {
 		sb_start_pagefault(sb);
-		file_update_time(vmf->vma->vm_file);
 		filemap_invalidate_lock_shared(mapping);
+		if (unlikely(IS_IMMUTABLE(inode) || IS_APPEND(inode))) {
+			filemap_invalidate_unlock_shared(mapping);
+			sb_end_pagefault(sb);
+			return VM_FAULT_SIGBUS;
+		}
+		file_update_time(vmf->vma->vm_file);
 retry:
 		handle = ext4_journal_start_sb(sb, EXT4_HT_WRITE_PAGE,
 					       EXT4_DATA_TRANS_BLOCKS(sb));
diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index e15b4b001e57d..f3856eaa15b71 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -7984,13 +7984,17 @@ vm_fault_t ext4_page_mkwrite(struct vm_fault *vmf)
 	get_block_t *get_block = ext4_get_block;
 	int retries = 0;
 
-	if (unlikely(IS_IMMUTABLE(inode)))
+	if (unlikely(IS_IMMUTABLE(inode) || IS_APPEND(inode)))
 		return VM_FAULT_SIGBUS;
 
 	sb_start_pagefault(inode->i_sb);
-	file_update_time(vma->vm_file);
-
 	filemap_invalidate_lock_shared(mapping);
+	if (unlikely(IS_IMMUTABLE(inode) || IS_APPEND(inode))) {
+		filemap_invalidate_unlock_shared(mapping);
+		sb_end_pagefault(inode->i_sb);
+		return VM_FAULT_SIGBUS;
+	}
+	file_update_time(vma->vm_file);
 
 	err = ext4_convert_inline_data(inode);
 	if (err)
diff --git a/fs/ext4/ioctl.c b/fs/ext4/ioctl.c
index d60a48bf77070..39c4b6f8af420 100644
--- a/fs/ext4/ioctl.c
+++ b/fs/ext4/ioctl.c
@@ -604,6 +604,7 @@ static int ext4_ioctl_setflags(struct inode *inode,
 	int err = -EPERM, migrate = 0;
 	struct ext4_iloc iloc;
 	unsigned int oldflags, mask, i;
+	bool lock_mapping = false;
 	struct super_block *sb = inode->i_sb;
 
 	/* Is it quota file? Do not allow user to mess with it */
@@ -651,9 +652,13 @@ static int ext4_ioctl_setflags(struct inode *inode,
 	 * subsequent attempt to write to the file (particularly mmap pages)
 	 * will come through the filesystem and fail.
 	 */
-	if (S_ISREG(inode->i_mode) && !IS_IMMUTABLE(inode) &&
-	    (flags & EXT4_IMMUTABLE_FL)) {
+	if (S_ISREG(inode->i_mode) &&
+	    ((flags & (EXT4_IMMUTABLE_FL | EXT4_APPEND_FL)) &
+	     ~(oldflags & (EXT4_IMMUTABLE_FL | EXT4_APPEND_FL)))) {
 		inode_dio_wait(inode);
+		filemap_invalidate_lock(inode->i_mapping);
+		lock_mapping = true;
+		unmap_mapping_range(inode->i_mapping, 0, 0, 0);
 		err = filemap_write_and_wait(inode->i_mapping);
 		if (err)
 			goto flags_out;
@@ -692,6 +697,10 @@ static int ext4_ioctl_setflags(struct inode *inode,
 	err = ext4_mark_iloc_dirty(handle, inode, &iloc);
 flags_err:
 	ext4_journal_stop(handle);
+	if (lock_mapping) {
+		filemap_invalidate_unlock(inode->i_mapping);
+		lock_mapping = false;
+	}
 	if (err)
 		goto flags_out;
 
@@ -718,6 +727,8 @@ static int ext4_ioctl_setflags(struct inode *inode,
 	}
 
 flags_out:
+	if (lock_mapping)
+		filemap_invalidate_unlock(inode->i_mapping);
 	return err;
 }
 

