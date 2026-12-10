Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890121;
	b=0cFhRteRg3h3Dx/hU8zsNlWGt15hbY2KWiWgJzIFA+M3vqs91KH3RiLH8ZJ4i2q1tXr1
	 85EKmhLLpaYXzbXkAnsbSLGMcnChfPSjOeqXn7O2CkReKkdqDb2isSW8yoJkT6pNRlPwx
	 zC55UENI8tS6cZAEw7PsKe2F60Q4Ufwwg6nDEg3X+4u080XbcEygZziK4+kE3sWY/rcaV
	 jeAdvfMEReCLHCio6ffugqB5aWgultEuAlKKRPAReVAtfg9KtLBXKlPAE2T1RWT6e84I8
	 lLgJa6OxXedBhrtYtxb80X3xUaNuPNZcrLtNa8BYYV5kg4COMRC6ZiVBAIhFUWpdUdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EfYB+NvUBPDqIlnRlhkZAQawgjrhbw3TO+Cl4xWrTME=;
	b=o7H2z+NAaYpJMgM6nzk5laNP7IjmNK1BLgNANVfbxziBzC0OywwwDtCotU8F2XhgL75a
	 99R198ualUgE/beuda8IEqcrJSKEpXTq57Yd46GpVmtKBL6W1t6ALBcRkADwOLcRE2Yju
	 2vXDdbd3/pgdx2tzlZpFRU7ticbB9KqTNACopy+wCUQNVItwncA0+D1xHGUnjK2CsCO/z
	 O8DS7frVScqW6tXFMt1EB6wIngzrfG9mTRTme8/+5FHBUUbR6X8Qf8fryOlu88mZWLu4G
	 Dff3RA0wd3rTQFXLh9jibbgAEJUyXERj6753dZL9gPb/1y33lrBjBRpjjAB2jy8cU5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aHoU8zD5;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4272606A685
	for <linux-ext4@vger.kernel.org>; Thu, 10 Dec 2026 08:08:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4272606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aHoU8zD5
Received: by mail-pj2-f7.google.com with SMTP id d9443c01a7336-2f0c72f9a1fso13022945ad.1
        for <linux-ext4@vger.kernel.org>; Thu, 10 Dec 2026 00:08:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796890120; x=1797494920; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EfYB+NvUBPDqIlnRlhkZAQawgjrhbw3TO+Cl4xWrTME=;
        b=aHoU8zD5Uc4bnffMi9vjYWRfUIIFGHN7/qZRzDk+lRtqUkJXl09PEwUKujtvgWHxol
         X52+6c+NXWqvg+NqA8y3HxTLxENO1sbOsrneThK9zjQD26ZfYTBm0kxKGW4g9u9WOoPy
         4SGqI80z/alykYdt1Knd5AUyqqvDa6IO/jLZB64d0/9LM87zE3whj4ICHkgKKS06yUOW
         JrDd+cc6rp9Za+Ws0sgAz93o9MxWWSj3dN8GMwoOsbPkvmrKQ7+G7IqNjINCMSt8zXj7
         bz1HYZ8R9FrEX4qaFexPhl/uRv6QqcxH2nbLCBiUMm2hORpS/ubKHw1qDfY3ye0f7G5o
         BaSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890120; x=1797494920;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EfYB+NvUBPDqIlnRlhkZAQawgjrhbw3TO+Cl4xWrTME=;
        b=gUlfjZxC4x5FDjwkV0oWFkl2CEOeebDI8N5eJEcdgKFZBoyrwArEKNFfQXijXpIfNv
         zWHRdjzVE8Z0VvBKooMbmoThtWpxCjDo4FjgxCaaiGnCfkhpXSrcQfZ/vc6JF2tCXBqu
         kY9T0NqGFNcfDLlE/n1cCJLeEKSpzlZgW+AkBDAIpuNmlBzT7WIHZzAvZFGQ4oLMroF+
         8Xjt93ifN0Y2lKbuvUyXj3B2qpMYCdPPQD1zAP5omVTgQUYhaEC7/oYWgL2mviwkHur4
         TxjsptKeJozAolLyZF/P6bPTR+jIn4RPbsltes6dcYnXJg2QJPXb0GiOJbWO89wfEQsJ
         7LYg==
X-Gm-Message-State: APuU4Z85hsHK8er2wOl3Twrc1XAQsAA9mMXhFiwo65ozn1aKcJj1901J
	NgSRMMLMyuOPd3cvIQZya9HcnIATXRrR0pyG89XCH79IBwa6TaPiPSaxrdMrmqaBJgpUmw==
X-Gm-Gg: AZFdTZdUtj76hof0dnPZKb72qZg1mp1d9q3iXk6okwxf3nTLBdIriy5oLq7P8Kq8yzx
	TOYu9jmdh3AE6VqRsjJPvtsO1puRtn4tuwe3cGlDi63x46FA7neVjmpclyig6ZQ5g7ojJSsPsqm
	gemA+/s8y7ssWdvEdrB6mGUpcDBuU3LltMAijPZ+OK0/+idH/1R5y6tqMzwpHE1s/Z+i9rRq/IT
	NXsIRaNGmL6vOCYAk3zJanG5uhRUOIE4TUL7M0F34qzw/YkZZRmAKojazQXoe7n1jLQHfXLQG/1
	kvzG6dZpKXNem8S96Brr4IfQO8BGSfecO08xxr4FDyRLV1MqvzSUhWgn3wG9+pWs4ouF7i1P9oc
	VuTU9NIJkMYjLhQ7knRHreO5yq+1v3v0fB07edCgUObpVrpukbx/2eOA11vMeNDQmyIaC3dFUnP
	haN4kVq49V/SQ34AbR5S4j07glN56n8LF8HhR3qyhV6eXVEZ6mEVtuhEuxie7i+Qv6Ij2SAevw1
	roGNHgrINvZC4V/No23BPQxPWV8WTdPxLdsUppHy3ZzaOY60wjTn/DnKpZ0HBCI3GvOylNRh1Q2
	u7XakCS69VlNMV5ZvcyoHIK1X6nsgnwstujuQiYSYQ==
X-Received: by 2002:a05:6a20:b08d:b0:3e2:1823:2b46 with SMTP id adf61e73a8af0-41c565bce99mr6245293637.6.1796890119927;
        Thu, 10 Dec 2026 00:08:39 -0800 (PST)
Received: from localhost.localdomain ([61.149.15.167])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17474f4casm2984963a12.25.2026.12.10.00.08.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:08:39 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: linux-ext4@vger.kernel.org
Cc: Theodore Ts'o <tytso@mit.edu>,
	Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Baokun Li <libaokun1@huawei.com>,
	hongao <hongao@uniontech.com>,
	Yifei Chu <yifeichu24@gmail.com>
Subject: [PATCH 2/2] ext4: kunit: test a failed ext4_ext_dirty() while splitting
Date: Thu, 10 Dec 2026 08:08:30 +0000
Message-Id: <20261210080830.538569-3-yifeichu24@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210080830.538569-1-yifeichu24@gmail.com>
References: <20261210080830.538569-1-yifeichu24@gmail.com>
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

A split has to report failure when the inode could not be dirtied with the
truncated extent.  Make __ext4_ext_dirty() fail on its first invocation
and succeed on the second one, which writes the restored length back, then
check that ext4_split_convert_extents() returns the error and leaves the
extent untouched.

With the fix from the previous patch removed, this test fails: err is 0
instead of -EIO and the extent is split at map->m_lblk, i.e. the extent
tree does not reflect the split that failed.  With both patches applied
the whole ext4_extents_test suite passes (pass:31 fail:0).

Signed-off-by: Yifei Chu <yifeichu24@gmail.com>

---
 fs/ext4/extents-test.c | 82 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 82 insertions(+)

diff --git a/fs/ext4/extents-test.c b/fs/ext4/extents-test.c
index 6b53a3f..0b6736c 100644
--- a/fs/ext4/extents-test.c
+++ b/fs/ext4/extents-test.c
@@ -101,6 +101,9 @@ struct kunit_ext_test_param {
 	/* disable zeroout */
 	bool disable_zeroout;
 
+	/* fail the n-th __ext4_ext_dirty() call with -EIO, 0: never */
+	int dirty_fail_at;
+
 	/* no of extents expected after split */
 	int nr_exp_ext;
 
@@ -155,10 +158,23 @@ static void extents_kunit_exit(struct kunit *test)
 	kfree(k_ctx.k_data);
 }
 
+static int dirty_calls;
+
 static int __ext4_ext_dirty_stub(const char *where, unsigned int line,
 				 handle_t *handle, struct inode *inode,
 				 struct ext4_ext_path *path)
 {
+	struct kunit *test = kunit_get_current_test();
+	const struct kunit_ext_test_param *param;
+
+	if (!test)
+		return 0;
+
+	param = test->param_value;
+	dirty_calls++;
+	if (param && param->dirty_fail_at && dirty_calls == param->dirty_fail_at)
+		return -EIO;
+
 	return 0;
 }
 
@@ -314,6 +330,7 @@ static int extents_kunit_init(struct kunit *test)
 			      0);
 
 	/* Add stubs */
+	dirty_calls = 0;
 	kunit_activate_static_stub(test, __ext4_ext_dirty,
 				   __ext4_ext_dirty_stub);
 	kunit_activate_static_stub(test, ext4_ext_zeroout, ext4_ext_zeroout_stub);
@@ -990,6 +1007,59 @@ static const struct kunit_ext_test_param test_handle_unwritten_params[] = {
 				.len_blk = 1 } } },
 };
 
+static const struct kunit_ext_test_param test_split_dirty_fail_params[] = {
+	{ .desc = "split fails because the first ext4_ext_dirty() fails",
+	  .type = TEST_SPLIT_CONVERT,
+	  .is_unwrit_at_start = 1,
+	  .split_flags = EXT4_GET_BLOCKS_CONVERT,
+	  .split_map = { .m_lblk = EXT_DATA_LBLK + 1, .m_len = 1 },
+	  .dirty_fail_at = 1,
+	  .nr_exp_ext = 1,
+	  .exp_ext_state = { { .ex_lblk = EXT_DATA_LBLK,
+			       .ex_len = EXT_DATA_LEN,
+			       .is_unwrit = 1 } },
+	  .is_zeroout_test = 0 },
+};
+
+static void test_split_dirty_failure(struct kunit *test)
+{
+	const struct kunit_ext_test_param *param =
+		(const struct kunit_ext_test_param *)(test->param_value);
+	struct inode *inode = &k_ctx.k_ei->vfs_inode;
+	struct ext4_ext_path *path;
+	struct ext4_extent *ex;
+	struct ext4_map_blocks map;
+	int err;
+
+	path = ext4_find_extent(inode, EXT_DATA_LBLK, NULL, EXT4_EX_NOCACHE);
+	KUNIT_ASSERT_FALSE(test, IS_ERR(path));
+
+	map.m_lblk = param->split_map.m_lblk;
+	map.m_len = param->split_map.m_len;
+
+	/*
+	 * The first ext4_ext_dirty() fails, the second one (which restores
+	 * ee_len) succeeds.  The extent was not split, so the failure has
+	 * to be reported instead of a path to the untouched extent.
+	 */
+	path = ext4_split_convert_extents_test(NULL, inode, &map, path,
+					       EXT4_GET_BLOCKS_CONVERT, NULL);
+	err = IS_ERR(path) ? PTR_ERR(path) : 0;
+	if (!IS_ERR(path))
+		ext4_free_ext_path(path);
+
+	KUNIT_EXPECT_EQ_MSG(test, -EIO, err,
+			    "split reported success although it failed");
+
+	path = ext4_find_extent(inode, EXT_DATA_LBLK, NULL, EXT4_EX_NOCACHE);
+	KUNIT_ASSERT_FALSE(test, IS_ERR(path));
+	ex = path->p_ext;
+	KUNIT_EXPECT_EQ(test, EXT_DATA_LBLK, le32_to_cpu(ex->ee_block));
+	KUNIT_EXPECT_EQ(test, EXT_DATA_LEN, ext4_ext_get_actual_len(ex));
+	KUNIT_EXPECT_EQ(test, 1, ext4_ext_is_unwritten(ex));
+	ext4_free_ext_path(path);
+}
+
 static void ext_get_desc(struct kunit *test, const void *p, char *desc)
 
 {
@@ -1017,6 +1087,15 @@ static int test_convert_initialized_param_init(struct kunit *test)
 	return 0;
 }
 
+static int test_split_dirty_failure_init(struct kunit *test)
+{
+	size_t arr_size = ARRAY_SIZE(test_split_dirty_fail_params);
+
+	kunit_register_params_array(test, test_split_dirty_fail_params, arr_size,
+				    ext_get_desc);
+	return 0;
+}
+
 static int test_handle_unwritten_init(struct kunit *test)
 {
 	size_t arr_size = ARRAY_SIZE(test_handle_unwritten_params);
@@ -1040,6 +1119,9 @@ static struct kunit_case extents_test_cases[] = {
 				   test_convert_initialized_param_init, NULL),
 	KUNIT_CASE_PARAM_WITH_INIT(test_split_convert, kunit_array_gen_params,
 				   test_handle_unwritten_init, NULL),
+	KUNIT_CASE_PARAM_WITH_INIT(test_split_dirty_failure,
+				   kunit_array_gen_params,
+				   test_split_dirty_failure_init, NULL),
 	{}
 };
 
