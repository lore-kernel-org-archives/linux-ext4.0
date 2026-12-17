Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.45.100.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513146;
	b=vhUKtd4G0KJw/egDW09kpxY9D2jZiquzm7Y9HXaEA8O89gECif98iVKYhaqfenldopC4
	 Go3BBGKOAp6t1hVEumi4mxrGWFyhTAHuTbHKA/iowtEi2SWSHOSeda3MNT70fTp/5L6ZN
	 hEs6LbuK71WeXXBHP41hbLgOUsfAoEsf/YCh+ecjWLNkPotFco/Kv0PJxz3lZOku8B05E
	 xBh6NDsa5Bo1WgH+K6YQraPt3L1ywm9iUlRkvUUf4etphn777uPlPjb3rJR7rWA82eTyX
	 m0uknM43hfTmB5YtP0sEazDEYxuEHt/Exzh8Lc1Ve55OBX+xk/YHwgEJuYJuTMm1lSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513146;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=IQgrZw114NV/2b5l6/jp8PYR6TZMX43sz5PNScSh/lY=;
	b=Eb8giSyTFaymHy9e9sw9IlWFbEzxehFZCdaBQEZiTUtDraSx38zf4qGBHeEBdgbcxcSQ
	 xlgErCX7BkPDLsiyX8UnmH9nhPqPLJdS/QNVoIPIsyJRw8yhfXlXdTQiODH8aZjNjLkO9
	 EZqfmfiLg8VWHLf28QQUh3BBbT8fGd/vNbATiNjGYUr6bjum+0uMlNQbXGMLHzsVLLfwS
	 Psqnj0uMrvoP+39eKhmn5eAqhHbLj/xkgrSS0fXSCLZSWwWsYprVAXODDlo1gPJ1zChqh
	 cUoOOAe6j4tXHy15IkK8jjRmmeJNJsaZRHVA6ZdQrNJynUpmeSvj0RGnCPJ6z55cp6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=geekplace.eu;
	spf=pass smtp.mailfrom=geekplace.eu;
	dkim=pass header.d=geekplace.eu header.i=@geekplace.eu header.a=rsa-sha256 header.s=202612 header.b=GLXLMfrZ;
	arc=none smtp.remote-ip=5.45.100.158
Received: from zulu.geekplace.eu (zulu.geekplace.eu [5.45.100.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12533606A32D
	for <linux-ext4@vger.kernel.org>; Thu, 17 Dec 2026 13:12:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12533606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=geekplace.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=geekplace.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=geekplace.eu header.i=@geekplace.eu header.a=rsa-sha256 header.s=202612 header.b=GLXLMfrZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=geekplace.eu;
	s=202612; t=1797513142;
	bh=IQgrZw114NV/2b5l6/jp8PYR6TZMX43sz5PNScSh/lY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=GLXLMfrZu2SVk4uI+/kLAm8bhlUXh7+nMljsIgHnLaNrvIkECMg829Sab2V9xGMa9
	 6IXLTkx6ZPyrwAn/RzoYCR06QMdEORImpN2eb0qUNkplEageCjdo9id4O92QEvcO32
	 0k0/kFSDiqCvlr/MB3pzIz4GtHduLGee6EdH0mozhYmzS4/1pVaXHCXkGa5XBywrYS
	 PwvC27JRSNtSe3ODk5XfLUT8EOYZy1G7bfCN/KZqdXIbHOHFC4ZypJlln9TeArP/ME
	 ysDoVLMMvc9yO3sJY/9jjJx0/2ipyAAnKmw8cKSv2gVkaHKTTifFrRzcGl31CCNsUe
	 9u0iBWzjKRzYg==
Received: from neo-pc.sch (unknown [IPv6:2001:4090:a245:86a3:34fb:50ff:feac:591b])
	by zulu.geekplace.eu (Postfix) with ESMTPSA id 262C94A059D;
	Thu, 17 Dec 2026 14:12:22 +0100 (CET)
From: Florian Schmaus <flo@geekplace.eu>
Date: Thu, 17 Dec 2026 14:12:19 +0100
Subject: [PATCH v2 2/2] ext4: test that ext4_readpage_inline() keeps
 uptodate buffers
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
Message-Id: <20261217-ext4-inline-readpage-v2-2-55c33154d563@geekplace.eu>
References: <20261217-ext4-inline-readpage-v2-0-55c33154d563@geekplace.eu>
In-Reply-To: <20261217-ext4-inline-readpage-v2-0-55c33154d563@geekplace.eu>
To: Theodore Ts'o <tytso@mit.edu>, 
 Andreas Dilger <adilger.kernel@dilger.ca>, 
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
 Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Zhang Yi <yi.zhang@huawei.com>, Tao Ma <boyu.mt@taobao.com>
Cc: linux-ext4@vger.kernel.org, Florian Schmaus <flo@geekplace.eu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2834; i=flo@geekplace.eu;
 h=from:subject:message-id; bh=6jSenTaWX3/xXPtVQ7s95WH4vyIxr5k4DkUdzNo18UU=;
 b=owGbwMvMwMWoZLn8xddWhSDG02pJDNnK97cGnUxacDpzo+E5FkXJE1V/fartOI0vTlYTO3hg6
 TUBNe9XnYzrWRgYuRhmiimyTC9lnW+leOdh9pPf62AGsTKBTJEWaWAAAhYGvtzEvFIjHSM9U21D
 PUMgQ8coHiKnx6CRWVxcmlqkm1ZQ5JCXX5JYkpmfV6yXX5CaV5BeoJeWmVaSkZFfVJwKNEIvL7X
 E0tzc1MDU0s3Y0cjQxdnV0MzJ1cTNydHVyMjY0tHc1cLN1MLUyMDUiIGLUwDmGtfd7H+4rrqdnJ
 LOeXKm0M2e57ONdjLKzL1kstrRdVY1W+XMfdr/2TnDNRrstaWZF3OemuGum53zq3WNgbDN36PSn
 h7WP+dMTV0VoG5ypZ7xz3a5umXB3MYcvwVntKpualvue72ZTS3EeO6J9Oqoox1b4r5l/y/esCon
 6d1e+1vxJ1pD73T4LlHIdjA4YXXt/Yz8k5ZPNv753NavYr/z6XUfGY3K76lSGxPCL+nu7PzrW3j
 4xYSNpn/sS/e49hWv55P7N6cv/eiM63NVWIJcJ7nkFB2e7Z8za1rzPIuPN386nAtVKSprNZvkHb
 Rr5ZLWPSe8zv61j1J89bwy5BwX60SFoMPn3BJtHhkkf3qydsLb5VEA
X-Developer-Key: i=flo@geekplace.eu; a=openpgp;
 fpr=1357B01865B2503C18453D208CAC2A9678548E35

After a delalloc conversion of inline data, buffered writes can leave a
folio past the first one partially uptodate until writeback. Add a case
to the inline data KUnit tests that checks that ext4_readpage_inline()
keeps the uptodate buffer of such a folio, zeroes the other buffers and
marks all of them uptodate.

Signed-off-by: Florian Schmaus <flo@geekplace.eu>
---
 fs/ext4/inline-test.c | 42 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/fs/ext4/inline-test.c b/fs/ext4/inline-test.c
index b3d7c51ad216..0d9c6cb57f4a 100644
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
@@ -960,6 +961,47 @@ static void test_readpage_inline_link_and_iomap(struct kunit *test)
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
+	/*
+	 * ext4_readpage_inline() unlocks the folio, so keep reclaim from
+	 * freeing the buffers before they are checked below.
+	 */
+	get_bh(head);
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
+	put_bh(head);
+	folio_put(folio);
+
 	/* 4. ext4_readpage_inline when ext4_get_inode_loc fails -> propagates error */
 	truncate_inode_pages(&inode->i_data, 0);
 	ctx->get_inode_loc_err = -EIO;

-- 
2.56.1

