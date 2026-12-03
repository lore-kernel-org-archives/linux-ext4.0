Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.45.100.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292397;
	b=awGTKJMTpPq3LrNM+ZsUtOa1gu31ISY1GQWSBg7qh22shmCA6LrMxgEp3exkbzgLY7l9
	 Jeudug+3MLFSEtTCiau27caZWSX+ZBVOJ++hPEy0+8FC2B1UffhQ7lw4IED/3xl1G/Ut4
	 Ik9IZgA9N7OZ7mPTScVjL5Ff9XB8HMlzIYN+iHfGPeeNxKLxgaYCkCWJ/QS/mznmn6WtI
	 tF43DK89shhsCGKHUm2y3idgC1/SAx3y9PFKBuwoHqskid10XN5pWveqZCE3YkhgT30uc
	 QixHpH27DI8QTeBeLaNAiq3E1XoEr51hfSL6Z7Wlu5E0cFIwV++7wM1lP3IueumAqtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292397;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=V4Vk0MewPi4tuG6ohjrvFIcNcjIrSEAGInDv17+X2AY=;
	b=0FuAlKvno35zzE8TM3pYeSo2MI9yFU1vbCqre/qalxZt/ocXI7q5bEP4MPxXTB94bUO5
	 Q8wJnsmylKyFcoMWMJ8LtY6n5sALf2J4lJKMnmmzyRmx2zAVr8mrr+FOZtUNkRkQC2cVy
	 WJ0ZBuQZhw5ryI74ffzj1PY6n9+/gxumPJRmBQCUF4XHfjDgc4KafaIrZctKhWqrnQlsh
	 rBcpjgQIYMWHrXiyVcF8kShHZ6E7KOAcBC+JVaUG0u6hCVrILgRJw5D1VECUaTQgLWkqV
	 QnaLb7+AHhas0yN1xywy8aWZGR8M9+PJcp3LrFc6S6L/GCGqbRgl06PLIj4DroRARVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=geekplace.eu;
	spf=pass smtp.mailfrom=geekplace.eu;
	arc=none smtp.remote-ip=5.45.100.158
Received: from zulu.geekplace.eu (zulu.geekplace.eu [5.45.100.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54884606A32D
	for <linux-ext4@vger.kernel.org>; Thu,  3 Dec 2026 10:06:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54884606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=geekplace.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=geekplace.eu
Received: from neo-pc.sch (unknown [IPv6:2001:4091:a245:83c3:34fb:50ff:feac:591b])
	by zulu.geekplace.eu (Postfix) with ESMTPSA id 478FC4A04E3;
	Thu, 03 Dec 2026 11:06:33 +0100 (CET)
From: Florian Schmaus <flo@geekplace.eu>
Date: Thu, 03 Dec 2026 11:06:30 +0100
Subject: [PATCH 2/2] ext4: test that ext4_readpage_inline() keeps uptodate
 buffers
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
Message-Id: <20261203-ext4-inline-readpage-v1-2-1dd69e69f53b@geekplace.eu>
References: <20261203-ext4-inline-readpage-v1-0-1dd69e69f53b@geekplace.eu>
In-Reply-To: <20261203-ext4-inline-readpage-v1-0-1dd69e69f53b@geekplace.eu>
To: Theodore Ts'o <tytso@mit.edu>, 
 Andreas Dilger <adilger.kernel@dilger.ca>, 
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
 Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Zhang Yi <yi.zhang@huawei.com>, Tao Ma <boyu.mt@taobao.com>
Cc: linux-ext4@vger.kernel.org, Florian Schmaus <flo@geekplace.eu>, 
 =?utf-8?q?Ulrich_M=C3=BCller?= <ulm@gentoo.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2655; i=flo@geekplace.eu;
 h=from:subject:message-id; bh=V0beQRqF9ZBngYL0VLVVEhhnzdgZFquowj2Pa5WhCpI=;
 b=owGbwMvMwMWoZLn8xddWhSDG02pJDNmC9uqfvRb7eW51fNGQ5JFervhbwMTSNIjhcGuVPUONy
 Q9pVfNOxvUsDIxcDDPFFFmml7LOt1K88zD7ye91MINYmUCmSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 IZChYxQPkdNj0MgsLi5NLdJNKyhyyMsvSSzJzM8r1ssvSM0rSC/QS8tMK8nIyC8qTgUaoZeXWmJ
 pbm5qYGrpZuxoZOji7Gpo5uRq4ubk6GpkZGzpaO5q4WZqYWpkYGrEwMUpAHON3kn2v3K31qYm2m
 94xaw+VW7DX8fqN/KFy349N9ptbGP4s+mL6PpYlkM1kU0bCjRk2p01cwI3ntFauEvPs6o/Nz1jc
 UHr90Ybf55vOY/qn9iviND/67oz8WjHA7n/77PqJeTq17AfYZY5ev1SlEt1boPGslVm7qtWWuk2
 Mq2ftWPG8W1qoc/avtp7K3vcmPVA5PWdPzxVuvYR+X9bxE7/+jdp0zuxKTz1vwrqlPO3+DhHt0z
 2L2plPfHizPrURecljte3Wvgk2ERPT0y6N1vDaY7LMz2PqbyvO4JuJblnbtF/+FzYfscct5pr7P
 3b7D+/5CkLkaw3+eESYJ03Ld4svE+x3OlQgPPm1gert7mtbWEBAA==
X-Developer-Key: i=flo@geekplace.eu; a=openpgp;
 fpr=1357B01865B2503C18453D208CAC2A9678548E35

After a delalloc conversion of inline data, buffered writes can leave a
folio past the first one partially uptodate until writeback. Add a case
to the inline data KUnit tests that checks that ext4_readpage_inline()
keeps the uptodate buffer of such a folio, zeroes the other buffers and
marks all of them uptodate.

Signed-off-by: Florian Schmaus <flo@geekplace.eu>
---
 fs/ext4/inline-test.c | 36 ++++++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/fs/ext4/inline-test.c b/fs/ext4/inline-test.c
index b3d7c51ad216..1558454d9d8b 100644
--- a/fs/ext4/inline-test.c
+++ b/fs/ext4/inline-test.c
@@ -895,6 +895,7 @@ static void test_readpage_inline_link_and_iomap(struct kunit *test)
 {
 	struct inline_test_ctx *ctx = test->priv;
 	struct inode *inode = &ctx->ei.vfs_inode;
+	struct buffer_head *head, *bh;
 	struct folio *folio;
 	struct iomap iomap = { 0 };
 	char content[85];
@@ -960,6 +961,41 @@ static void test_readpage_inline_link_and_iomap(struct kunit *test)
 	kunmap_local(kaddr);
 	folio_put(folio);
 
+	/*
+	 * 3b. ext4_readpage_inline on folio->index > 0 with only some buffers
+	 * uptodate: keeps their data, zeroes the other buffers and marks all
+	 * of them uptodate. Buffered writes after a delalloc conversion
+	 * leave such a folio behind until writeback destroys the inline data.
+	 */
+	folio = __filemap_get_folio(&inode->i_data, 2,
+				    FGP_LOCK | FGP_ACCESSED | FGP_CREAT,
+				    GFP_KERNEL);
+	KUNIT_ASSERT_FALSE(test, IS_ERR(folio));
+	kaddr = kmap_local_folio(folio, 0);
+	memset(kaddr, 0xff, PAGE_SIZE);
+	memset(kaddr + TEST_BLOCK_SIZE, 0xab, TEST_BLOCK_SIZE);
+	kunmap_local(kaddr);
+	head = create_empty_buffers(folio, TEST_BLOCK_SIZE, 0);
+	set_buffer_uptodate(head->b_this_page);
+
+	ret = ext4_readpage_inline(inode, folio);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_TRUE(test, folio_test_uptodate(folio));
+	KUNIT_EXPECT_FALSE(test, folio_test_locked(folio));
+	kaddr = kmap_local_folio(folio, 0);
+	KUNIT_EXPECT_NULL(test, memchr_inv(kaddr, 0, TEST_BLOCK_SIZE));
+	KUNIT_EXPECT_NULL(test, memchr_inv(kaddr + TEST_BLOCK_SIZE, 0xab,
+					   TEST_BLOCK_SIZE));
+	KUNIT_EXPECT_NULL(test, memchr_inv(kaddr + 2 * TEST_BLOCK_SIZE, 0,
+					   PAGE_SIZE - 2 * TEST_BLOCK_SIZE));
+	kunmap_local(kaddr);
+	bh = head;
+	do {
+		KUNIT_EXPECT_TRUE(test, buffer_uptodate(bh));
+		bh = bh->b_this_page;
+	} while (bh != head);
+	folio_put(folio);
+
 	/* 4. ext4_readpage_inline when ext4_get_inode_loc fails -> propagates error */
 	truncate_inode_pages(&inode->i_data, 0);
 	ctx->get_inode_loc_err = -EIO;

-- 
2.56.1

