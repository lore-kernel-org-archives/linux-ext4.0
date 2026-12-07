Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635829;
	b=iO6D7WVirdM4cdHTmbCcighnGaIFBB7t36zpcsjpx+SgifsEKbVm8XfIicUSOhuvwEC7
	 KKwNVqSFGsoF4pO3LfLkM/mQnyJKjecH938/qlghdGbVW7OPJ6t0UfWplw3xZ5GxXZRbQ
	 ZMEiX8gAqZNEfxfBL34K0gskzU/g+100FjJSVDZasBkhNUT4oZE0x94rQoMDwBKwwt13L
	 F1j37FfvyYhPeH2e4qFQLRFYVfpTb+Rn+/04VnZPIO9gdOaiU99UgSYTiHv0kjLc9PB0H
	 aRx89W1ELSwXM/+yLuhSSHnOdImZ++peka6v1pIcC5hB4mRKnIJDwEQPxi8GB6nZyRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635829;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DUG1V6g4i1wnxhUpFTMO8w1mvN9iDWzdes0qs1Mib0c=;
	b=Uy7m82i41JPuqAMSGw6EiOWN2OLzzmEwzwmxo6CuJc0W+6RDMTTmX2WZQTRsMUD/IQWC
	 dSRaA8wbNLBdLjgZHtsh8oAa6A8bvEUsfosZyN8kUk6Qss75WeegQcipO7NmOiiZGiZYO
	 uhJ+EHv1LGy1S9r1B9KM04LYREX67VtqEwthOWrmmzJ6Cq1eaCrLzrYk+2JJ9cqFI8bib
	 iIfeuD66uYWSOauDPyMXMojUqV6GN0zLTyS6PRZ6nZW8FCPt5NouYsDRG1YyIKPkqWZxI
	 acFSE6BCDyLr/4A8qZxc5C0SIGr/QBLQ4g93CwoVOiQBv/OuutqvO204sY4wAdL19UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EAaFWjRg;
	arc=none smtp.remote-ip=91.218.175.161
Received: from mta0.migadu.com (out-161.mta0.migadu.com [91.218.175.161])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84C2C606A68D
	for <linux-ext4@vger.kernel.org>; Mon,  7 Dec 2026 09:30:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84C2C606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EAaFWjRg
X-Envelope-To: linux-ext4@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=so/DOnNx0ToX4otxrOtXMpoO0fOoSRQzhdkUcfyKsaA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796635822; v=1; x=1797240622;
 b=EAaFWjRg+csS1J12HezJ91e41+wUezmJTZ2ogMDj9Nw/gbCP8X8o9e8zMMU91kZrf/ywHoax
 94WO3gp+oYGDBHQAEDdDAnsC3vYfnT09EKeDfalJZD5I8PLNtN6KkD2EByyZjbGZK0pA6jluCpm
 KPTral6Nrw8n3F3Vf+J71Uhw=
X-Envelope-To: linux-ext4@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 34db76eb0ebc4b43;
	Mon, 07 Dec 2026 09:30:21 +0000
X-Mizu-Trace-ID: 34db76eb0ebc4b43
X-Migadu-Flow: FLOW_OUT
From: Mengmeng Zhao <mengmeng.zhao@linux.dev>
To: sashiko-bot@kernel.org
Cc: dri-devel@lists.freedesktop.org,
	linux-ext4@vger.kernel.org,
	media-ci@linuxtv.org,
	nj.shetty@samsung.com,
	nvdimm@lists.linux.dev,
	sashiko-reviews@lists.linux.dev,
	tytso@mit.edu
Subject: [RFC PATCH v4 09/13] iomap: don't fallback to buffered io for dma-buf iterator
Date: Mon,  7 Dec 2026 17:30:12 +0800
Message-ID: <20261207093012.186688-1-mengmeng.zhao@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-243800@kernel.org>
References: <sashiko-outbox-243800@kernel.org>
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

From: Mengmeng Zhao <zhaomengmeng@kylinos.cn>

-ENOTBLK tells the file system to retry the write as buffered I/O.
A dma-buf iterator has no pages, so it can't fallback. Return the
real error instead.

-ENOTBLK from the file system's iomap_iter_next_fn callback becomes
-EOPNOTSUPP if nothing was transferred, while a partial transfer still
returns its progress.

Only files with a dma-buf I/O tag reach these branches.
XFS and ext4 add the tag in the last two patches.

V2: remove mapping -EBUSY to -EAGAIN under dma-buf, which will trigger
ASSERT failure and an infinite loop in xfs_file_dio_write_unaligned.
(sashiko review)

Signed-off-by: Mengmeng Zhao <zhaomengmeng@kylinos.cn>
Reviewed-by: Li Wang <liwang@kylinos.cn>
Signed-off-by: Anuj Gupta <anuj20.g@samsung.com>
Signed-off-by: Nitesh Shetty <nj.shetty@samsung.com>
---
 Documentation/filesystems/iomap/operations.rst |  4 ++++
 fs/iomap/direct-io.c                           | 12 +++++++++---
 2 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/Documentation/filesystems/iomap/operations.rst b/Documentation/filesystems/iomap/operations.rst
index a5784dee0850..8870ebfcffcb 100644
--- a/Documentation/filesystems/iomap/operations.rst
+++ b/Documentation/filesystems/iomap/operations.rst
@@ -519,6 +519,10 @@ Return Values
    cache before issuing the I/O to storage.
    The ``begin`` or ``end`` functions may also return
    this value.
+   A dma-buf iterator cannot fall back to buffered I/O: a page invalidation
+   failure is returned as is, and ``-ENOTBLK`` from the filesystem's
+   ``iomap_iter_next_fn`` callback becomes ``-EOPNOTSUPP`` when nothing was
+   transferred, or a short I/O if some data was already transferred.
 
  * ``-EIOCBQUEUED``: The asynchronous direct I/O request has been
    queued and will be completed separately.
diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
index 1cd907204501..a8848b597081 100644
--- a/fs/iomap/direct-io.c
+++ b/fs/iomap/direct-io.c
@@ -717,8 +717,11 @@ static int iomap_dio_iter(struct iomap_iter *iter, struct iomap_dio *dio)
  * the correct total number of bytes transferred; this is essential for
  * completing partial requests asynchronously.
  *
- * Returns -ENOTBLK In case of a page invalidation invalidation failure for
- * writes.  The callers needs to fall back to buffered I/O in this case.
+ * Returns -ENOTBLK in case of a page invalidation failure for writes, and
+ * the caller needs to fall back to buffered I/O.  A dma-buf iterator cannot
+ * use that fallback: the invalidation error is returned as is, and a
+ * filesystem -ENOTBLK becomes -EOPNOTSUPP if nothing was transferred, or a
+ * short I/O if some data was already transferred.
  */
 struct iomap_dio *
 __iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
@@ -832,7 +835,7 @@ __iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
 					 * the caller tries again.
 					 */
 					ret = -EAGAIN;
-				} else {
+				} else if (!iov_iter_is_dmabuf_map(iter)) {
 					/* fall back to buffered write */
 					ret = -ENOTBLK;
 				}
@@ -879,6 +882,9 @@ __iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
 	if (ret == -ENOTBLK) {
 		wait_for_completion = true;
 		ret = 0;
+		/* a partial transfer is still reported as a short I/O */
+		if (!dio->size && iov_iter_is_dmabuf_map(iter))
+			ret = -EOPNOTSUPP;
 	}
 	if (ret < 0)
 		iomap_dio_set_error(dio, ret);
-- 
2.43.0

