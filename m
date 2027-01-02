Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798912219;
	b=niKPv4Tuf7a64rM5IdpxsHKXroqj0winBkrUaJtu871GI3lB0I9MdErs2LyXeQJ4M/n7
	 QO/yjugnzmpS7plOzvNzMpkNhmJx3ahan4NMTTXBf/CCwKiR68MgtmwNwUsE+Sn7SFIrX
	 tYSUviGH8CFX7mPmv7Dub7oxeaqR/RZGZAg2OpU52GgDgY9DXdebTW/48BxkTuHgwwMoX
	 6KKoM3AlIhMAG4TBlzgEsgYeg6v06CZElgxaxJ9nZyEQnKo8Hru1+8AWX6IAC7J5ui+AY
	 HoZSqOH/KA+JtgNoZKa1xMC1aH0JsMLQclCX4LjOhjjAmh5zSRGdlNovX3JvFKOwhjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798912219;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=VGKbtBz330voXWXTpEDlGJgp6zXFcwnPiP1JPUC/yfg=;
	b=oHh84EX+8JqcN5UGdX4qJbcsWvVaEkjPRHfv+8he/xY/CsTtAbDfH/ufrKG8CPpCIb4g
	 YQghLOhwpZmFwV9CURUd8ydJdA1Tnf8zI1luEWoBqFRk6VLMtrqrIyqanMR9iES5o4EOB
	 /9iB2HBclJWCIl3ajsYpLxW7RL+BGrXvQVyRIrm4JSnNRL26YBoVpJi7pCi/20BybIa4m
	 TnUDYLQyrYalv6+wV/tdxcx3tFnRL1m+Iqr+PS3Ws7pD7MyBsegJ5IZsH+cHwJebZDjMe
	 KDeMkGr90mdw/OU9Ojjjnx19j/Xk61L0mxI+tGU2YwDVa9Kp+PycirVkwsphyL+gFCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=semi.ac.cn;
	spf=pass smtp.mailfrom=semi.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E85F606A31F;
	Sat,  2 Jan 2027 17:50:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E85F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=semi.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=semi.ac.cn
Received: from localhost.localdomain (unknown [159.226.228.11])
	by APP-03 (Coremail) with SMTP id rQCowACnMV29ODlrro1vAQ--.15807S2;
	Sun, 03 Jan 2027 01:50:02 +0800 (CST)
From: Gaobin Huang <huanggaobin23@semi.ac.cn>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	adilger.kernel@dilger.ca,
	jack@suse.cz,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	djbw@kernel.org,
	nvdimm@lists.linux.dev,
	linux-cxl@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ext4: Unmap and invalidate DAX mappings on device shutdown
Date: Sun,  3 Jan 2027 01:49:47 +0800
Message-Id: <20270102174947.1080625-1-huanggaobin23@semi.ac.cn>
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
X-CM-TRANSID:rQCowACnMV29ODlrro1vAQ--.15807S2
X-Coremail-Antispam: 1UD129KBjvJXoWxKF45Wr18JryDtrW7Wr1kGrg_yoW7Cw45pr
	95KF9Ikw4kXa9F9Fs3Jw48ZF1Yg3Z7Kay8WryfKwnIyrn0qryxtr4UtF17AF12gFZ5ur4a
	qF4UAa47urWUt3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBmb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWUJVW8JwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18Mc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
	FIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6r4l42
	xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWU
	GwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI4
	8JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4U
	MIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I
	8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUydMaDUUUU
X-CM-SenderInfo: xkxd0wxjdruxrqstq2xhplhtffof0/1tbiDAMADGs5Eqsb3wAAss

When an ext4 filesystem is mounted with -o dax=always on a PMEM/CXL DAX
block device, ext4 passes NULL holder/ops to fs_dax_get_by_bdev(), and
ext4_shutdown() only calls ext4_force_shutdown() to abort the journal.
Unlike XFS (which unmaps and invalidates DAX mappings via
MF_MEM_PRE_REMOVE), ext4 leaves live userspace FS-DAX PTEs and DAX xarray
entries intact when the backing device is removed.

Because ordinary FS-DAX PTEs do not hold dev_pagemap percpu_ref pins,
pmem_release_disk() -> del_gendisk() -> bdev_mark_dead() ->
ext4_shutdown() returns immediately, and devm_memremap_pages_release() ->
memunmap_pages() -> arch_remove_memory() tears down the ZONE_DEVICE
vmemmap while userspace processes still hold live FS-DAX user PTEs.
When any such process subsequently calls munmap() or exits,
unmap_page_range() / __zap_vma_range() dereferences the unmapped vmemmap
struct page under the page table spinlock, causing a deterministic kernel
page fault Oops with IRQs disabled and preempt_count != 0:

  EXT4-fs (pmem0): shut down requested (2)
  Aborting journal on device pmem0-8.
  BUG: unable to handle page fault for address: ffffea000642bc08
  #PF: supervisor read access in kernel mode
  #PF: error_code(0x0000) - not-present page
  PGD 16ff3d067 P4D 16ff3d067 PUD 16ff3c067 PMD 0
  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
  Comm: probe Not tainted
  RIP: 0010:__zap_vma_range+0x948/0x27c0
  Call Trace:
   unmap_vmas+0x1c5/0x3a0
   unmap_region+0x11d/0x1d0
   do_vmi_align_munmap+0x31f/0x3c0
   __x64_sys_munmap+0x3a/0x50
  note: probe exited with irqs disabled
  note: probe exited with preempt_count 1

Furthermore, if the detached physical address range is later reused (for
example by rebinding the PMEM/CXL region or reconfiguring it as online
System RAM via dax_kmem), the unrevoked read-only user PTE (left Present
and read-only after sync_filesystem() -> dax_entry_mkclean()) continues
to translate directly to the same physical address without entering the
kernel, exposing newly written data or onlined RAM to the stale mapping.
When dax_kmem re-establishes the vmemmap for that range, a subsequent
munmap() or exit of the stale VMA tears down a live buddy-allocator
struct page, triggering "BUG: Bad page map" / BAD_PAGE taint and
corrupting the per-CPU freelist (observed as a NULL pointer dereference
in __rmqueue_pcplist() from an unrelated process).

Fix this by rejecting new DAX faults after shutdown inside
filemap_invalidate_lock_shared() in ext4_dax_huge_fault(), and walking
sb->s_inodes in ext4_shutdown() to unmap_mapping_range() and
invalidate_inode_pages2() all live IS_DAX() inodes under
filemap_invalidate_lock() before memunmap_pages() frees the vmemmap.

Fixes: f5db130d4443 ("ext4: wire up sops->shutdown")
Cc: stable@vger.kernel.org
Signed-off-by: Gaobin Huang <huanggaobin23@semi.ac.cn>
---
Tooling note:
Surfaced during automated QEMU/KVM CXL FS-DAX lifecycle testing.  An AI
coding assistant helped draft the initial analysis, patch, and changelog;
I reviewed all code changes and verified the fix under KASAN+LOCKDEP
in KVM.

 fs/ext4/file.c  |  6 +++++-
 fs/ext4/super.c | 44 +++++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 48 insertions(+), 2 deletions(-)

diff --git a/fs/ext4/file.c b/fs/ext4/file.c
index 2e940b6a6..8e6df12a1 100644
--- a/fs/ext4/file.c
+++ b/fs/ext4/file.c
@@ -895,7 +895,11 @@ static vm_fault_t ext4_dax_huge_fault(struct vm_fault *vmf, unsigned int order)
 	} else {
 		filemap_invalidate_lock_shared(mapping);
 	}
-	result = dax_iomap_fault(vmf, order, &pfn, &error, ext4_iomap_next);
+	if (unlikely(ext4_forced_shutdown(sb)))
+		result = VM_FAULT_SIGBUS;
+	else
+		result = dax_iomap_fault(vmf, order, &pfn, &error,
+					 ext4_iomap_next);
 	if (write) {
 		ext4_journal_stop(handle);
 
diff --git a/fs/ext4/super.c b/fs/ext4/super.c
index 4b62e1e09..a9c721f5e 100644
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -1559,9 +1559,51 @@ static void ext4_destroy_inode(struct inode *inode)
 			 inode->i_ino, EXT4_I(inode));
 }
 
+#ifdef CONFIG_FS_DAX
+static void ext4_dax_unmap_inodes(struct super_block *sb)
+{
+	struct inode *inode, *toput_inode = NULL;
+
+	if (!EXT4_SB(sb)->s_daxdev)
+		return;
+
+	spin_lock(&sb->s_inode_list_lock);
+	list_for_each_entry(inode, &sb->s_inodes, i_sb_list) {
+		struct address_space *mapping = inode->i_mapping;
+
+		spin_lock(&inode->i_lock);
+		if ((inode_state_read(inode) &
+		     (I_FREEING | I_WILL_FREE | I_NEW)) ||
+		    !IS_DAX(inode) ||
+		    (!mapping_mapped(mapping) && mapping_empty(mapping))) {
+			spin_unlock(&inode->i_lock);
+			continue;
+		}
+		__iget(inode);
+		spin_unlock(&inode->i_lock);
+		spin_unlock(&sb->s_inode_list_lock);
+
+		filemap_invalidate_lock(mapping);
+		unmap_mapping_range(mapping, 0, 0, 1);
+		invalidate_inode_pages2(mapping);
+		filemap_invalidate_unlock(mapping);
+
+		iput(toput_inode);
+		toput_inode = inode;
+		cond_resched();
+		spin_lock(&sb->s_inode_list_lock);
+	}
+	spin_unlock(&sb->s_inode_list_lock);
+	iput(toput_inode);
+}
+#else
+static inline void ext4_dax_unmap_inodes(struct super_block *sb) { }
+#endif
+
 static void ext4_shutdown(struct super_block *sb)
 {
-       ext4_force_shutdown(sb, EXT4_GOING_FLAGS_NOLOGFLUSH);
+	ext4_force_shutdown(sb, EXT4_GOING_FLAGS_NOLOGFLUSH);
+	ext4_dax_unmap_inodes(sb);
 }
 
 static void init_once(void *foo)
-- 
2.34.1

