Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.63.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798628081;
	b=0TqqAGtESDlTHr5EwR7GeZ24fYE1+9WE/7/BoqOmm22mOqfTTpsomojNrplR9Auc55ff
	 XWojOxxKKmhWxVb8CaM1GM3Bs2udmn9qaEvC2xc9Em3Gb3wF5z92EmpT+XuZnIul6dLjV
	 /coutD317paJwAUv58CMeR30sNDKI9nGYnC8buOlM4YsdGyg52aVdXBjx99QI3LWtGHbM
	 06RQeD91jP9rj8vPsn07QzaFzV2oNtPV052Wl3SnffPiB7Sij3tLXTdVL315pAmQy5Ztn
	 NYobIDntKjW+s/3Re2AE3/CvmbqUDqyMSesVyy+mDsy33qOmGvBwhZAG77hq7V0B1yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798628081;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-USESPAMBG:From:To:Cc:Subject:Date:
	 X-OQ-MSGID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=wDdupp2PpOmmNhSGNy4URxH0bLaHIR4IUjIkDhOXz0c=;
	b=kET6To/YpWGNSEtCZF61JPjFFIk8xF6tF/B/nssDDZ69t+2mQMiTgqm2i+aoZMgFdwBv
	 NlT/x0bnZGv2KUIR5G15ewGyFQpztTvWJGNfspKAUZtvMkhKb3b06xmvrHD//312vzH+M
	 uw5NajqlyjcaCGzIfkjbfUQZ+UYwub+svtIaG2FRy2fdoj6MvWiAFWSKFL+JS0h37K5ZM
	 sH3bFl/9riR448XJ+DPqA/BllvWPIom9r1jBtIfiQU/LsAgJKh3ZCCIqZZ4vU2FfSSaht
	 C+mSA9UJkT1mXZjbhbmDHCvmbbdIq1NV1h+ffdRvqf4njLDrm+8n2qXbL5Wd/nfHaBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=ZzPph73w;
	arc=none smtp.remote-ip=162.62.63.194
Received: from out162-62-63-194.mail.qq.com (out162-62-63-194.mail.qq.com [162.62.63.194])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54EB4606A335;
	Wed, 30 Dec 2026 10:54:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54EB4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=ZzPph73w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1798628070;
	bh=wDdupp2PpOmmNhSGNy4URxH0bLaHIR4IUjIkDhOXz0c=;
	h=From:To:Cc:Subject:Date;
	b=ZzPph73wGJIENZkR7XlPwq7IFxfg8BDeIgM0Dz4+7VmDnoTCc17GWhZ2gysNGxmci
	 Ep7P52Vca8/cCqUVQC63HiLzl+TkvCdokCcDC6fZJCJohGyfeGMU+sxYLKqW+GkTu4
	 /Is3yfpWUgNn+yVL7jL9Jm8hP73YdnEfCpjVgpuo=
Received: from fedora ([183.222.218.120])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id D4E9AAE3; Wed, 30 Dec 2026 18:53:14 +0800
X-QQ-mid: xmsmtpt1798627994tlajlrqcl
Message-ID: <tencent_E69EE4DA422DCF54D489253ACCCEB3EE880A@qq.com>
X-QQ-XMAILINFO: M1rD3f8svNznOWaRQGP6MHeeq7t3A4T3Pnjnjw3UqSTN8eAW4dXnx9Rid9h15i
	 B3t3jCH1Bun6lvRvnXDMcbWa3/U9AVOQgCvpPD8+vyXMnkE+VwNoePfv/fO8eARmSqrDJ7VDFnBm
	 U2/5zlDqLSDiTRMvZoG6XA+jQ8bz0w4MU1ecll7NO5g1Ya6mW5b7UskJMUemVls5aXWbjfqv/gEA
	 HVBQjJw2ewScu7MtWcJSKIosg138t/rPNXMIP1dA22G35YnioyYj3rC3/v2jxAWoWkuRXf08fl5N
	 ZCBH3FalCaEGKe9++w2x9simYCbdJT6FgbK2v3I5z4tM6XcjWxHQw8mUVLwZmNisq8fitdak2O0X
	 XXW6UOE7C8gOpwTTp7zpkUSqplFo3u5OS8DVtt4rlkGSx6t8kZDvFbm5ua2JdAtkA8uFnWdOXX59
	 52K7O7FyCWCDP52bx9xrBl30ucZacR0UJ0MbVQNiCLFeiyTm0SHBAI4QmW8zp0AhjIPp6BdhCeS6
	 L56+lVHAU0boU7aQu67tKyVUglXSvK7MfHF0l9KjzuTBNJQnVAiIYXNT+wmxH6YQkwSSM2RBqgfI
	 z7FkjaIvXePtPAr8X+zrsZ7i4GOsCLVeZswASOLnsXWC/w/Nxu7gKWI5Jxw46EXuKXk9oGNLZbia
	 MuKZnrBJuyXRKqr7RHhCkXLrFqfRgcsr/qu7+pD1vybkPFNbJB8+yPbfFxg2fcMQcs/vHDDTz23D
	 JDB6rOkRnpK/21EOQ2gXQD9qx5llhAxu+DuCJJkJG0IkXgRt+xxtXHEnOX8L/nOCVA5zSfHhYbqV
	 AKVF/fbyuHrcwc9sVXqrfBGX1e4+OglFLyjBIwggnGVyzt9nhyqHhFhklhBnvVbgHzAekzISrgBn
	 S/nFAEd3qS3W7IyFpB2kCg3ZQfzckrMMObBjCtSmmHoJqUZmxEmNt9wJdA0Y374fP4sKoIc1g6i2
	 j0k4quqYXS/2by2vNK/UOw+DFjXhODflnXa2bbGxZevWOia22ub44ap55sGAMueqbt4Aqp9P43X4
	 hGFgsm3gPiEttIJoMMWmz1xFmHC9LhJ4hSxdKbN/xxSh/rzzJFL+Av+Gvi8EFFW5ZGi5y61Q5o78
	 dehLdU
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-USESPAMBG: true
From: Jelasin <captainai@foxmail.com>
To: David Hildenbrand <david@kernel.org>,
	Zi Yan <ziy@nvidia.com>,
	linux-mm@kvack.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Nico Pache <nico.pache@linux.dev>,
	Dev Jain <dev.jain@arm.com>,
	Barry Song <baohua@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	Kiryl Shutsemau <kas@kernel.org>,
	Jan Kara <jack@suse.cz>,
	linux-ext4@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jelasin <captainai@foxmail.com>
Subject: [PATCH] mm/khugepaged: fix bufferless folio left behind on collapse rollback
Date: Wed, 30 Dec 2026 02:53:06 -0800
X-OQ-MSGID: <20261230105306.338954-1-captainai@foxmail.com>
X-Mailer: git-send-email 2.98.0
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

Fixes: 1b6444331beb ("mm/khugepaged: enable clean pagecache folio collapse for writable files")
Signed-off-by: Jelasin <captainai@foxmail.com>
---
 mm/khugepaged.c | 29 ++++++++++++++++++++++-------
 1 file changed, 22 insertions(+), 7 deletions(-)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index d0a07f8..d4de8da 100644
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
@@ -2511,6 +2509,23 @@ retry:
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
+		 */
+		xas_unlock_irq(&xas);
+		if (!filemap_release_folio(folio, GFP_KERNEL)) {
+			result = SCAN_PAGE_HAS_PRIVATE;
+			folio_putback_lru(folio);
+			goto out_unlock;
+		}
+		xas_lock_irq(&xas);
+
 		/*
 		 * Accumulate the folios that are being collapsed.
 		 */
-- 
2.98.0

