Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.58.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798798405;
	b=JHglwfsO9BZYB5Z4xtI2Nyy2pgBT14vDkyWfqEa0Em/fXHJXYEJSiSv9CSeCCwmEJ305
	 +EZA0LQWjiy2CTUF0iBH+yI1Lvyb/TO5xWizzOkVEJcyEbsEBojd8hwv+22bOt3B4YOpj
	 Of8FWbIeUOe8dsE1eKMN2VpB82m3CJ3XJ6be8i79qJmfcsLho1ApaxgzrAU51y0K4Ogm3
	 +U3DGb07EqP1L5p7kRmrn+QkNJ+ossSqZwJnrjHqkEfIY5Z5/d4MDnNcQH40djyleGgty
	 U3PFsJYkvSDN0WKRjCcLafUmMCpws200LgMeD3wnm5FtaBOAr7Dy2jEo63QdizgJnYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798798405;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-USESPAMBG:From:To:Cc:Subject:Date:
	 X-OQ-MSGID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ja7mT3G3P71y8UmXwjhuQMiphvk26Z9RBROLrdOlEro=;
	b=TuU4ZctliL/WjoiwIQ7MQ34zivKNU3So1v/cIxow5oBIPbX8FT0u6VV3EDxE0A6UkkQc
	 gIpOy053dy9PjKCYHoHOyrWa3L2CkghogiDWbhSFbIqvt6Tu+q8Aqnd+oTrWOMTLpSgq5
	 BrUxjhF9FCE6XSGH5Pub9ZOVoCOdFcqfrE0+PSmxBxE2NZb/rcE/go97ovXUaT5+tVj1r
	 npPRoMI+TCtrQ65iEJXSYoWzFUWvixLQXg1yN/E64+8bpN0wuWb35ZbWY7V6J6ae45INR
	 uxZ7LwYi4/zx8JzAWT24qucO3/KnkUQjrSToMPR+XdLl5y8L9E/91oN3qIqGsqqdDHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=CDOzeGAS;
	arc=none smtp.remote-ip=162.62.58.69
Received: from out162-62-58-69.mail.qq.com (out162-62-58-69.mail.qq.com [162.62.58.69])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BB27606A689;
	Fri,  1 Jan 2027 10:13:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BB27606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=CDOzeGAS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1798798392;
	bh=ja7mT3G3P71y8UmXwjhuQMiphvk26Z9RBROLrdOlEro=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CDOzeGASKQUxFk3K/fBLuOswh+TlM0ARf1qeqOReHLGfGNIrjFzbQRQtF5QYSxSmX
	 d3Sc8a9blI0u9KxCEwuipYERgnE0Cu7TguOxlIoKeixqy9/1anaTUbbWS+1osKnp9J
	 GtZ9Fktdc4fpLBSMIWdexKwliAweZPvU3O+kCFHQ=
Received: from [10.66.65.112] ([183.222.218.120])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id 3488F815; Fri, 01 Jan 2027 18:13:08 +0800
X-QQ-mid: xmsmtpt1798798388ti6c3xieg
Message-ID: <tencent_B0B9599744017303A1706652EA3613ED6709@qq.com>
X-QQ-XMAILINFO: Mi9y8J8807RSIBpvujX9xfvnAi+KipwsATUAMXkxmniS3XU96nu2ScQzS+jeKc
	 c5CW5XqT1WG4MVrWuo46iPwoijFjS1fgBbpmuGyNZ/bhNy5TT1D8zIZhVmJLNOlQrdC6gs0Eow84
	 iL1AsRnjES2L1/9qncHZt5b9rY7R09V5xGo+MQscHzTZMeyup7cldrfmGcO756/nHvwX0BCiTgQG
	 zRtOTHME2LOGVUQEN7D3MVAKzV9F/sVrGmgTbNFBK1BI5o9ly5/nJU1CxbQYCD+BAWm10G07ZM49
	 v2bvPiwYlNSBgVnD43e10Cp8o1aHbbaFRXWMuMYFMH18D0vrnh/Ve4z3YDZSs1BmaX0rXnyNOtRw
	 FdOtp/FKWA6+7M2TRmwjDusErdPloUzpzcwBzvx6AFMl3EEPcYE9OkutkCCNlsbwwrKsgsujboJ6
	 uTbva3DZCNzeBNAfCZKsokbM4GpQhNI74fU6z9yXiOjy0a8yxLAFc1FRx9C/46sMSsOXEWjRI3HU
	 31UoEWqJ3z0aFAXLTZYtPd8FODrbi+DVgmfWtqbIucyQcWs/2LTN3mBQLa22pqxxBMMcCP7lHtnS
	 J87GDESYHabO5f850LbsGyk2JeYOG373P2N7XCW6Vqjltu0Yyo4jVl0iPeLgcfdzsLhsngkPl5vQ
	 NnIV42QWjyT63Ju+/bn+bRMRdT/Opy9cV+MwaHBDGwyYeS0OIzrzwT3Ja/WLj0UMKo+0+X+FS7iP
	 gZ4RKG3fulta6YrbsmGrFGU93FnP4agQjCZE28tu3Inv5jyEH7fTDvBFU8pcweErWZeU0Vi0nU3i
	 f1VNm+lE8TnLydcZ+SdZvJyw1ZNnMCusjN+TvljmVWwRQMjdq99QfLeWigcxQ4z+1t50ghcQo7oI
	 STl9yvvckDz/fqBCchAdckQ30+gdEDNrr5SDjNqMibHkutzUrFv23IGvvsZUZ7difsvCEI/YplIS
	 NktAtf1Y2UpwqAcKTN+rhgqHa//MOfiaHgqEUWOZKJcL3k9nQ3mfx9nWiI6nHoC4iDYQgeYDYZ9h
	 UU5IIUENf+HVy6Z0SGj7rWLHCZs6LcNxKGVvC13/tsXwLBRLlzE2zNXR6rqBi2sOkA8bpv8O7J+M
	 5vGaW9b5lBIceDrbU=
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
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
 linux-kernel@vger.kernel.org, Pedro Falcato <pfalcato@suse.de>
Subject: [PATCH v2] mm/khugepaged: fix bufferless folio left behind on
 collapse rollback
Date: Fri, 01 Jan 2027 02:12:58 -0800
X-OQ-MSGID: <179879837867.651977.13446003817428253347@foxmail.com>
In-Reply-To: <sashiko-outbox-293872@kernel.org>
References: <tencent_E69EE4DA422DCF54D489253ACCCEB3EE880A@qq.com>
 <sashiko-outbox-293872@kernel.org>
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
reference.

Private data can also be detached asynchronously without the folio
lock, for example by NFS commit completion.  If that happens between
reading the private-data state and checking folio_ref_count(), the
private-data reference can disappear and mask an extra reference such
as a GUP pin.  Re-check after the private data has been released, or
was detached asynchronously, that no private data remains attached and
that only the expected base references remain.

Skip dropping and reacquiring the mapping xa_lock when
filemap_release_folio() has nothing to release.  The post-release
re-check still runs unconditionally because asynchronous private-data
detachment can make folio_needs_release() false while invalidating the
earlier reference-count observation.

Fixes: 1b6444331beb ("mm/khugepaged: enable clean pagecache folio collapse for writable files")
Signed-off-by: Jelasin <captainai@foxmail.com>
---
Hi David and Sashiko,

Thank you for the review.  I was not aware that Pedro is already looking
into this and related issues; if an existing series covers this, please
let me know and I'll rebase or drop this patch.

Changes in v2:
- Re-check folio_has_attached_private() and the exact base folio refcount
  after releasing private data to close the asynchronous NFS private-data
  detachment race.
- Guard the xa_lock drop/reacquire and filemap_release_folio() call with
  folio_needs_release() to avoid an unnecessary xa_lock bounce.

 mm/khugepaged.c | 53 ++++++++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 46 insertions(+), 7 deletions(-)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index d0a07f8..29def51 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -2458,12 +2458,6 @@ retry:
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
@@ -2477,13 +2471,17 @@ retry:
 		 *  - we hold a pin on it;
 		 *  - nr_pages reference from page cache;
 		 *  - one from lru_isolate_folio;
+		 * In addition, private data attached to the folio (e.g.,
+		 * buffer_heads) holds one reference.
 		 * If those are the only references, then any new usage
 		 * of the folio will have to fetch it from the page
 		 * cache. That requires locking the folio to handle
 		 * truncate, so any new usage will be blocked until we
 		 * unlock folio after collapse/during rollback.
 		 */
-		if (folio_ref_count(folio) != 2 + folio_nr_pages(folio)) {
+		if (folio_ref_count(folio) !=
+		    2 + folio_nr_pages(folio) +
+		    folio_has_attached_private(folio)) {
 			result = SCAN_PAGE_COUNT;
 			xas_unlock_irq(&xas);
 			folio_putback_lru(folio);
@@ -2511,6 +2509,47 @@ retry:
 			goto out_unlock;
 		}
 
+		/*
+		 * Release filesystem private data (e.g., buffer_heads) only
+		 * after verifying that the folio is unmapped and has no
+		 * unexpected references. filemap_release_folio() may drop
+		 * buffer_heads and clear the folio dirty bit, which is not
+		 * reversible; doing that before try_to_unmap() and the
+		 * refcount check can leave a bufferless folio in the page
+		 * cache if we later have to roll back.
+		 *
+		 * Avoid bouncing xa_lock when there is nothing to release
+		 * (e.g., shmem folios and file folios without private data).
+		 */
+		if (folio_needs_release(folio)) {
+			xas_unlock_irq(&xas);
+			if (!filemap_release_folio(folio, GFP_KERNEL)) {
+				result = SCAN_PAGE_HAS_PRIVATE;
+				folio_putback_lru(folio);
+				goto out_unlock;
+			}
+			xas_lock_irq(&xas);
+		}
+
+		/*
+		 * Private data can be detached asynchronously without the
+		 * folio lock (e.g., by NFS commit completion), so the
+		 * private-data reference accounted for above may have gone
+		 * away before filemap_release_folio() ran. If that masked an
+		 * extra reference (e.g., a GUP pin), collapsing the folio
+		 * would orphan the pinned folio. Re-check after private data
+		 * has been released (or was detached asynchronously) that no
+		 * private data is still attached and only the expected base
+		 * references remain.
+		 */
+		if (folio_has_attached_private(folio) ||
+		    folio_ref_count(folio) != 2 + folio_nr_pages(folio)) {
+			result = SCAN_PAGE_COUNT;
+			xas_unlock_irq(&xas);
+			folio_putback_lru(folio);
+			goto out_unlock;
+		}
+
 		/*
 		 * Accumulate the folios that are being collapsed.
 		 */
-- 
2.98.0

