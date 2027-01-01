Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.94.85.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798822267;
	b=u39g3ByAzrthH4RKZ4pwG9I2siqEHra8qtQ+EC3BgcENsBFq7oefAt/HdUztN3mfIS+j
	 S45uV16uawbRiJCL0x8s78Z1P0NbMRUo8uf0N6+E3LFtzmmR9eOuBkALOYxnUBQpeNf+o
	 znm/B7glMGDkgQpz66uSXWz+V0nTLznRp5i6bOQfyrQoXuKjLY5qB/0dId0waJyLw3wX0
	 hvXWui8pTH7lcB4DixcfINwbM4c2x+9lxAvub+ba9rXmk4Q18IhtW3JHkc4vrasDKwvxA
	 r/id8G8rohM+pay94iX631J06ZXxTeau2l1LrKnNT4Z6klrwV+6eCCRgQW1itT6WM0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798822267;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Synology-Virus-Status:X-Synology-Spam-Status:X-Synology-Spam-Flag;
	bh=R3LswZhnu7kEThX7ghEa01LoEH/hEJeW5ghn6Oz2Lc4=;
	b=LIXG9b3nI2eYPzCxycwFm8NOIoA/3+R4VY3U8w0NnX+4O0P5RUBzuvGPhry/GKBuTCr0
	 1Amd9ihW+yS0slPWSH6nhX9B3XO1UidNXpuvOKuUHUWPd//5O+kexVTflLHZNJm7pfwIQ
	 m4OsApXaBEQW0i1RagNwctHZVt++MRHK8ub2Y9NfK4Y7Pz0IMb9YucpiCHakwN1refXOz
	 SSLGsaWis2znJjNAmISBkxqhwV1KOa3wicv6f7ACtKsNtq2OvgnSOMW0BoXttOloxxnYL
	 1pBkt9RACH/ENGFH1JCnoDCE26JD7w7uaUGQNyarl1AGJUZVbNuySjVwMi294ajNlrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=embeddedsolutions.hr;
	spf=pass smtp.mailfrom=embeddedsolutions.hr;
	dkim=pass header.d=embeddedsolutions.hr header.i=@embeddedsolutions.hr header.a=rsa-sha256 header.s=default header.b=BsTch4sj;
	arc=none smtp.remote-ip=85.94.85.137
Received: from embeddedsolutions.hr (mail.embeddedsolutions.hr [85.94.85.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AFD1606A68D;
	Fri,  1 Jan 2027 16:51:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AFD1606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=embeddedsolutions.hr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=embeddedsolutions.hr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=embeddedsolutions.hr header.i=@embeddedsolutions.hr header.a=rsa-sha256 header.s=default header.b=BsTch4sj
Received: from Minowboard.voljatel.hr (unknown [192.168.1.66])
	by embeddedsolutions.hr (Postfix) with ESMTP id 4B9364563981;
	Fri,  1 Jan 2027 17:50:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=embeddedsolutions.hr;
	s=default; t=1798822257;
	bh=Si3GILvKDvwOuaLChygfMKg8feO9q5eykI2K5OAWG/A=;
	h=From:To:Cc:Subject:Date;
	b=BsTch4sjq4BVTtinPwC+Jzc0/6R2PFkxzrYYb7J6CM3t3t2fTVquD6v+/f3c7lAdC
	 M/28lV+/D3rHeVn4Y0Yeew4O+4Zrobk5N81JjDruOwPqa4EVaahTqIOAy3VtkF1UpF
	 3J3+LlwW+CVzGooz+O2B9at4P83uOiDF1iGV9BJw=
From: Darko Tominac <darko@embeddedsolutions.hr>
To: Theodore Ts'o <tytso@mit.edu>
Cc: pfalcato@suse.de,
	sunjunchao@bytedance.com,
	zhujia.zj@bytedance.com,
	syzbot+ecab51a4a5b9f26eeaa1@syzkaller.appspotmail.com,
	Yi Wen <shicenci@gmail.com>,
	Matthew Wilcox <willy@infradead.org>,
	stable@vger.kernel.org,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	linux-ext4@vger.kernel.org
Subject: [PATCH] ext4: don't invalidate folios when delayed allocation fails
Date: Fri,  1 Jan 2027 17:50:56 +0100
Message-Id: <20270101165056.1470493-1-darko@embeddedsolutions.hr>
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
X-Synology-Virus-Status: no
X-Synology-Spam-Status: score=3.409, required 8, ARC_NA 0, FREEMAIL_CC 0, FROM_HAS_DN 0, TO_DN_SOME 0, FREEMAIL_ENVRCPT 0, TO_MATCH_ENVRCPT_ALL 0, TAGGED_RCPT 0, R_MISSING_CHARSET 0.5, BROKEN_CONTENT_TYPE 0, MIME_GOOD -0.1, RCPT_COUNT_TWELVE 0, MID_CONTAINS_FROM 0.5, RCVD_COUNT_ZERO 0, FROM_EQ_ENVFROM 0, MIME_TRACE 0, __NOT_SPOOFED 0, __BODY_URI_ONLY 0, SUSPICIOUS_RECIPS 2.51, NO_RECEIVED -0.001
X-Synology-Spam-Flag: no

When writeback cannot allocate blocks, e.g. because the filesystem is
corrupted, mpage_release_unused_pages() frees the buffers of the folio
and marks it !uptodate. The data is then gone from memory as well:
reads and mappings of the file show what is on disk.

Moreover, somebody can hold a reference to the folio from GUP and
dirty it afterwards, e.g. process_vm_writev() to a mapped ext4 file:

  WARNING: fs/ext4/inode.c:4632 at ext4_dirty_folio+0x2f/0x40
  Call Trace:
   unpin_user_pages_dirty_lock+0xc7/0x110
   process_vm_rw_core.constprop.0+0x2ca/0x510
   process_vm_rw+0x10b/0x160
   __x64_sys_process_vm_writev+0x27/0x30

The next writeback finds no buffers and drops the folio. Without [1]
the folio also stays counted in NR_FILE_DIRTY. Once enough pages have
leaked this way, dirty throttling stalls writers to all filesystems
until reboot.

Direct IO reads into a mapped ext4 file dirty the folio in the same
way. On top of that, since commit 9b25f381de6b ("ext4: unmap
invalidated folios from page tables in mpage_release_unused_pages()")
they can lose the data they have read, as the folio is unmapped and
then read from disk again.

That commit and commit 4e800c0359d9 ("ext4: bugfix for mmaped pages in
mpage_release_unused_pages()") handle page tables mapping the folio
but a reference from GUP cannot be taken back. So don't invalidate the
folio, as suggested in [2], and behave like iomap since
commit e9c3a8e820ed ("iomap: don't invalidate folios after writeback
errors"): the folio is cleaned but stays uptodate, and its data can be
read until it is reclaimed. The lost data is reported by fsync() since
commit 8eb922c5c467 ("ext4: record writeback error when discarding
pages on failed delalloc").

The blocks of the folio are not reserved any more. Make its buffers
look like holes and let mpage_submit_folio() clean it, which also
zeroes the part beyond EOF.

Data stored through a GUP reference after the failure still does not
get to disk but we no longer warn about it.

Link: https://lore.kernel.org/linux-ext4/20261203090009.16730-1-zhujia.zj@bytedance.com/ [1]
Link: https://lore.kernel.org/linux-ext4/20251205133739.GA19558@macsyma.lan/ [2]
Fixes: c4a0c46ec92c ("ext4: invalidate pages if delalloc block allocation fails.")
Fixes: 9b25f381de6b ("ext4: unmap invalidated folios from page tables in mpage_release_unused_pages()")
Reported-by: syzbot+ecab51a4a5b9f26eeaa1@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=ecab51a4a5b9f26eeaa1
Reported-by: Yi Wen <shicenci@gmail.com>
Closes: https://lore.kernel.org/linux-ext4/CAPHJ_V+_=Av8pAM+N+oc4JRmtqBjhcimh3B_pSy_N+5qecm6Mg@mail.gmail.com/
Suggested-by: Matthew Wilcox <willy@infradead.org>
Cc: stable@vger.kernel.org # 8eb922c5c467: ext4: record writeback error when discarding pages on failed delalloc
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Darko Tominac <darko@embeddedsolutions.hr>
---
Tested on 4282ca8931bb, x86-64. linux-next 20261229 has the same
fs/ext4/inode.c, and the patch applies to the dev branch of ext4.git.

Keeping mm from releasing the buffers of pinned folios [3] is not
enough here, ext4 itself marks them !uptodate. With [1], [3] and
Julian Sun's "ext4: fix buffered writeback error handling" v4 applied,
the data is still lost and __folio_mark_dirty() still warns; with this
patch on top neither happens. On top of that series it needs
git am -3.

[3] https://lore.kernel.org/linux-ext4/20261119-gup-dirty-what-v1-0-236d69f25c24@suse.de/

- syzbot's reproducers: 847 folios dirtied without buffers before,
  0 after
- Yi Wen's reproducer with sync in parallel, 10 runs each: 30203
  before, 0 after; on an Atom E3826 37918 before, 0 after
- fsstress, GUP users and random allocation failures on seven ext4
  configurations, KASAN and lockdep: 29 before, 0 after, e2fsck clean
- write to another filesystem after 700 pages have leaked, with a
  dirty limit of 512 pages: not finished in 60 s before, 0.2 s after
- xfstests, groups quick, shutdown, eio, enospc and mmap: no new
  failures (462 pass, 5 fail with and without the patch, 248 not run);
  with 1k blocks 90 pass, 0 fail
- ext4 KUnit tests pass
- a backport to 6.18.46 on real hardware: the same reproducers,
  0 after

Not tested: DAX. Only built: i386, s390.

 fs/ext4/inode.c | 47 ++++++++++++++++++++++++++---------------------
 1 file changed, 26 insertions(+), 21 deletions(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index e15b4b001..2a9c3a6e3 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -1888,6 +1888,30 @@ struct mpage_da_data {
 	unsigned int journalled_more_data:1;
 };
 
+static void mpage_submit_folio(struct mpage_da_data *mpd, struct folio *folio);
+
+/*
+ * Blocks for the folio cannot be allocated and we give up on writing it. Make
+ * its buffers look like holes so that there is nothing to submit and writeback
+ * only cleans the folio. Do not invalidate the folio: it may have other users,
+ * who have it mapped or hold a reference from GUP and can dirty it again.
+ */
+static void mpage_discard_folio(struct mpage_da_data *mpd, struct folio *folio)
+{
+	struct buffer_head *head = folio_buffers(folio);
+	struct buffer_head *bh = head;
+
+	do {
+		clear_buffer_mapped(bh);
+		clear_buffer_new(bh);
+		clear_buffer_delay(bh);
+		clear_buffer_unwritten(bh);
+	} while ((bh = bh->b_this_page) != head);
+
+	mpd->start_pos = folio_pos(folio);
+	mpage_submit_folio(mpd, folio);
+}
+
 static void mpage_release_unused_pages(struct mpage_da_data *mpd,
 				       bool invalidate)
 {
@@ -1932,27 +1956,8 @@ static void mpage_release_unused_pages(struct mpage_da_data *mpd,
 				continue;
 			BUG_ON(!folio_test_locked(folio));
 			BUG_ON(folio_test_writeback(folio));
-			if (invalidate) {
-				if (folio_mapped(folio)) {
-					folio_clear_dirty_for_io(folio);
-					/*
-					 * Unmap folio from page
-					 * tables to prevent
-					 * subsequent accesses through
-					 * stale PTEs. This ensures
-					 * future accesses trigger new
-					 * page faults rather than
-					 * reusing the invalidated
-					 * folio.
-					 */
-					unmap_mapping_pages(folio->mapping,
-						folio->index,
-						folio_nr_pages(folio), false);
-				}
-				block_invalidate_folio(folio, 0,
-						folio_size(folio));
-				folio_clear_uptodate(folio);
-			}
+			if (invalidate)
+				mpage_discard_folio(mpd, folio);
 			folio_unlock(folio);
 		}
 		folio_batch_release(&fbatch);

base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.34.1

