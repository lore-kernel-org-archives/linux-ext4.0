Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798885579;
	b=H8QcJrPbQC3MIwSk+Hsx86d3IxAz32IKMKT1cKEFhElTHlaSxXSKtx0LiGpxQ/MSFgWb
	 /V5u3FgegTddw6Wb8ZMZ7deWoTy0nhZnoqFSgrcrPBZY/8oi6FPLQfpxRX5LEeUylU4Vz
	 xHEeuwuQ10J4HyWr5/dxfFAYc3xHLYSpdNRrqkukMcT0Per0QsyIjbj5cqJHcH+fps9E4
	 n2vLUWzNFDBnzS08Vle+ytq/Z473xi6sAV74x9uaqh/7k1BVOgDmEFpQFPXLaTofsT7zq
	 bgOWnETYUC0dQbR9WRoIZUBSjTLgc+fWG/VwQEYBiOtqKo3wF9V0kTwHLvED9nKg8ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798885579;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-USESPAMBG:From:To:Cc:Subject:Date:
	 X-OQ-MSGID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=fxbsjo1kS5ynRTdVjatmHKA+r/L7Oo9yP486vET98Ns=;
	b=Nf35eSdeB7p+Dj2mApNZmxxZmbX93xSfzVNfsh9sNDLBq5bqiPoBr7A/BLrzUrMubOBd
	 q5ILBXkCy+djwCroivCou2SgIEXbq5Bsrnl9TSoNeDqxbCAGTMVqKPQwW18iOGo25KbyT
	 6BRwTw9zTGpyXsUHdrjkfWF20SSOF4/MNN7O1o7e2kM262iadJ7x6KmcQmPwBLajAh3+s
	 IpwtgG4xPEH1YEpriQxAiU51SpsBCyxHe/fmy/r23t7TOwVcUpZikGdBSGOjoA6Wealms
	 9XrOWymki3LPDNEz458FFcsH699LC0otakw5sbcOjYKf/vYc2e0CJmEro6Gnr5ZDKmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=LJZWcW7B;
	arc=none smtp.remote-ip=203.205.221.252
Received: from out203-205-221-252.mail.qq.com (out203-205-221-252.mail.qq.com [203.205.221.252])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33D15606A31F;
	Sat,  2 Jan 2027 10:26:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33D15606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=LJZWcW7B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1798885574;
	bh=fxbsjo1kS5ynRTdVjatmHKA+r/L7Oo9yP486vET98Ns=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LJZWcW7Bhc4JNfcAxYQJPYCiuEqlrsyhAXzVHGGl7fLb4n46ClINwxmCSQkTRQ3Bl
	 8Ltwr/WVmIgc9CaUQEX3hd7ueBP1zeaCPT9G7sW9U1ZHn/YoIuLhm8eRh45D/25dN/
	 c2jKe3XWYqEHFMHPs3wwjwYgBM8HWRRbl/99PXOE=
Received: from [10.66.65.112] ([183.222.218.120])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id 68B078BF; Sat, 02 Jan 2027 18:26:11 +0800
X-QQ-mid: xmsmtpt1798885571tq4euuvda
Message-ID: <tencent_D4342997084A6906B0CE20B17B1692D54405@qq.com>
X-QQ-XMAILINFO: MSavithc86ZZwTBUU4rE2Xp5uVmLucwM+FMFlD0lXPIyXts5ENEJtD0a3goUVK
	 DrIu/sxZkREOcT6PS0iVMP/Y6Se2tl5J0tacGquNY+Za0vay40my8wsmYHlcV0CNiWJ4sOhA44nY
	 aY4LoaoG/ySh7tXfPbX9vILZwiMeXwWcPkKQDIpiGf9PZ5VJbxT6qGlD1O1A0Nz6RY03NUHpRTen
	 NHGhpJK6buko2oQCuuy4Op6ZOlqRFdiYuUBaXZvpxILkb/CbRC/TdHkSCmzWnkFYNDssP+QxXqVe
	 ryGDCc62DYHJ0oxMzt/KKR7iiBQs936CwZLrgM6WocDfyXkro2xeyIbkR4BgLRJzJUTxSQjdSktJ
	 32xjRV79SNuH90UZplQC9QESEMj3LCfOczuDdXoUH9UXO9run3RaNTFxneDfc3axmHdMRB9iDneh
	 j36+8p0VfrbU4qwyYClWOW5rUoJUmJmp3T7D/oLG/gkTOd9LFtdC79AI93IOyffBLC1kJ9X5GLPO
	 fkC283W99s+DcsbbNJa0sant4fihSl+i5CQrZHcoKG09fd5c3/T2gbcYOHlHHPqFhBEZVIlPcZS2
	 oeOHe9yggjh5VSpoanmLaI0eS9ESwXq+I3x8aeCrSnATMMhvbTY1WkDuxCfZw8i1tVierSri9TTn
	 BQxCq3hTPQSPJBhYyW90gavgagwXMrlpguh4IEGkH6e4eLw8WtBN9RMUAnrX26mol/AwlSCC8WYB
	 SoigiRW60mbUQbp+ZTkoHlZ5wBKHHf27ymoXPcBWOCkrI3dH4slMJDsY3fPMcKN7kMUQMEEHU6sq
	 VL2cO6St1L9sP18LZkVr4dKPitYLl0y0wUUJhcLqDKD2YRRI3h9kNA9jnQBuBPH8hoJW0qb/RmUp
	 0Yn0KiXg233F6QQIs1yH/8ms0qxqYRT7xMLzK+JnJMNH1kEBB7MjVYFeEmuj5fFQmr0c6PVxO5Mv
	 tgzP/je26v+VC2cQspkyywP6EDGX1AC30Wg25PIbRhzA4u4uV5Dc72dGTWijCs4FlY9Do0O345TI
	 YcBxkA5WsmvOxWoSyyI2ObB95oihuztTi/F4e17ai/d/bs2MhVi0pyqbeiXtxSOC0pSAZIw2eK/N
	 rcuubB6DRZpUOOlnz7mTJ/joMY4g==
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-USESPAMBG: true
From: Jelasin <captainai@foxmail.com>
To: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 linux-mm@kvack.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Nico Pache <nico.pache@linux.dev>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Jan Kara <jack@suse.cz>, linux-ext4@vger.kernel.org,
 linux-kernel@vger.kernel.org, Pedro Falcato <pfalcato@suse.de>, tytso@mit.edu
Subject: [PATCH v3] mm/khugepaged: fix bufferless folio left behind on
 collapse rollback
Date: Sat, 02 Jan 2027 02:25:55 -0800
X-OQ-MSGID: <179888555596.1816170.9499759929444904589@foxmail.com>
In-Reply-To: <sashiko-outbox-295302@kernel.org>
References: <tencent_E69EE4DA422DCF54D489253ACCCEB3EE880A@qq.com>
 <sashiko-outbox-293872@kernel.org>
 <tencent_B0B9599744017303A1706652EA3613ED6709@qq.com>
 <sashiko-outbox-295302@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

collapse_file() calls filemap_release_folio() on each folio before
try_to_unmap() and before checking folio_ref_count().  For buffer-head
filesystems such as ext4, filemap_release_folio() detaches the
buffer_heads via try_to_free_buffers() and clears the folio dirty bit.

If a folio has an unexpected reference, for example a GUP pin acquired
by process_vm_writev() racing with MADV_COLLAPSE, the refcount check
fails with SCAN_PAGE_COUNT and collapse_file() rolls back.  The folio
is put back into the page cache, but its buffer_heads are already gone.
When the GUP pin is released, unpin_user_pages_dirty_lock() calls
folio_mark_dirty(), which reaches ext4_dirty_folio() and triggers
WARN_ON_ONCE(!folio_buffers(folio)).  With panic_on_warn disabled,
ext4 writeback later drops the dirty folio with a "page ... does not
have buffers attached" warning, losing the data written through the
GUP pin.

Fix this by unmapping the folio and verifying that it has no unexpected
references while its private data is still attached, then releasing the
private data.  The expected reference count includes the private data
reference and the PG_private_2 reference used by fscache.

Private data can also be detached asynchronously without the folio
lock, for example by NFS commit completion.  If that happens between
reading the private-data state and checking folio_ref_count(), the
private-data reference can disappear and mask an extra reference such
as a GUP pin.  Re-check after the private data has been released, or
was detached asynchronously, that no private data, including
PG_private_2, remains attached and that only the expected base
references remain.

A FOLL_PIN holder can also mark the folio dirty without holding the
folio lock while filemap_release_folio() is running.  Re-check dirty
and writeback after the post-release reference check before collapsing.

The folio lock prevents removal from the page array and the xa_lock is
not needed until the post-release check, so acquire the mapping xa_lock
once after the private-data release rather than bouncing it around the
release call.  The post-release re-check still runs unconditionally
because asynchronous private-data detachment can make
folio_needs_release() false while invalidating the earlier reference
count observation.

Fixes: 1b6444331beb ("mm/khugepaged: enable clean pagecache folio collapse for writable files")
Signed-off-by: Jelasin <captainai@foxmail.com>
---
Changes in v3:
- Take mapping xa_lock once after filemap_release_folio() instead of
  taking it before and dropping/reacquiring it around the release call.
- Account for the PG_private_2 reference in the pre-release refcount
  check and check folio_has_private() after release.
- Re-check dirty and writeback after the post-release refcount check.

 mm/khugepaged.c | 78 +++++++++++++++++++++++++++++++++++++++++++++++----------
 1 file changed, 65 insertions(+), 13 deletions(-)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index d0a07f8..a2c43bf 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -2458,34 +2458,28 @@ retry:
 			goto out_unlock;
 		}
 
-		if (!filemap_release_folio(folio, GFP_KERNEL)) {
-			result = SCAN_PAGE_HAS_PRIVATE;
-			folio_putback_lru(folio);
-			goto out_unlock;
-		}
-
 		if (folio_mapped(folio))
 			try_to_unmap(folio,
 					TTU_IGNORE_MLOCK | TTU_BATCH_FLUSH);
 
-		xas_lock_irq(&xas);
-
-		VM_BUG_ON_FOLIO(folio != xa_load(xas.xa, index), folio);
-
 		/*
 		 * We control 2 + nr_pages references to the folio:
 		 *  - we hold a pin on it;
 		 *  - nr_pages reference from page cache;
 		 *  - one from lru_isolate_folio;
+		 * In addition, private data attached to the folio (e.g.,
+		 * buffer_heads) and PG_private_2 each hold one reference.
 		 * If those are the only references, then any new usage
 		 * of the folio will have to fetch it from the page
 		 * cache. That requires locking the folio to handle
 		 * truncate, so any new usage will be blocked until we
 		 * unlock folio after collapse/during rollback.
 		 */
-		if (folio_ref_count(folio) != 2 + folio_nr_pages(folio)) {
+		if (folio_ref_count(folio) !=
+		    2 + folio_nr_pages(folio) +
+		    folio_has_attached_private(folio) +
+		    folio_test_private_2(folio)) {
 			result = SCAN_PAGE_COUNT;
-			xas_unlock_irq(&xas);
 			folio_putback_lru(folio);
 			goto out_unlock;
 		}
@@ -2504,7 +2498,65 @@ retry:
 		 * have to take the folio lock before modifying file contents
 		 * without a mapping, typically via write_begin_get_folio().
 		 */
-		if (!is_shmem && folio_test_dirty(folio)) {
+		if (!is_shmem && (folio_test_dirty(folio) ||
+				  folio_test_writeback(folio))) {
+			result = SCAN_PAGE_DIRTY_OR_WRITEBACK;
+			folio_putback_lru(folio);
+			goto out_unlock;
+		}
+
+		/*
+		 * Release filesystem private data (e.g., buffer_heads) only
+		 * after verifying that the folio is unmapped and has no
+		 * unexpected references. filemap_release_folio() may drop
+		 * buffer_heads and clear the folio dirty bit, which is not
+		 * reversible; doing that before try_to_unmap() and the
+		 * refcount check can leave a bufferless folio in the page
+		 * cache if we later have to roll back.
+		 *
+		 * Guard the release call with folio_needs_release() so shmem
+		 * folios and file folios without private data do not call
+		 * into the filesystem release handler unnecessarily.
+		 */
+		if (folio_needs_release(folio)) {
+			if (!filemap_release_folio(folio, GFP_KERNEL)) {
+				result = SCAN_PAGE_HAS_PRIVATE;
+				folio_putback_lru(folio);
+				goto out_unlock;
+			}
+		}
+
+		xas_lock_irq(&xas);
+
+		VM_BUG_ON_FOLIO(folio != xa_load(xas.xa, index), folio);
+
+		/*
+		 * Private data can be detached asynchronously without the
+		 * folio lock (e.g., by NFS commit completion), so the
+		 * private-data reference accounted for above may have gone
+		 * away before filemap_release_folio() ran. If that masked an
+		 * extra reference (e.g., a GUP pin), collapsing the folio
+		 * would orphan the pinned folio. Re-check after private data
+		 * has been released (or was detached asynchronously) that no
+		 * private data, including PG_private_2, remains attached and
+		 * only the expected base references remain.
+		 */
+		if (folio_has_private(folio) ||
+		    folio_ref_count(folio) != 2 + folio_nr_pages(folio)) {
+			result = SCAN_PAGE_COUNT;
+			xas_unlock_irq(&xas);
+			folio_putback_lru(folio);
+			goto out_unlock;
+		}
+
+		/*
+		 * A GUP writer can mark the folio dirty without holding the
+		 * folio lock while filemap_release_folio() runs, after the
+		 * pre-release dirty check. Re-check dirty and writeback now
+		 * that only the expected base references remain.
+		 */
+		if (!is_shmem && (folio_test_dirty(folio) ||
+				  folio_test_writeback(folio))) {
 			result = SCAN_PAGE_DIRTY_OR_WRITEBACK;
 			xas_unlock_irq(&xas);
 			folio_putback_lru(folio);
-- 
2.98.0

