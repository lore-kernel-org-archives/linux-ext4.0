Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797092501;
	b=bXJtq9Tz7vB5zta1rv5HB3m5zrDjR9K1DHkzGvNPnbzJEk2QG1ufyCvE7BMK//M0YqmY
	 t0EnQX6sYTqbbDD8sVq/eQDs4n+NjBW96UZb2SNvJQHA/07SVqBhk5gme0CaPEDI8gjb7
	 juu5YWK7miWXEE5+MgRkTeyAXaLYmcjZRelwPzvPMB+0avwLHpYjXGM8zizXGyl9aJT5H
	 WMDxkTCQD2YbsMf4SG7m1J+0AOBMJlMZjD3eouOtXqBfbVor9SMJxqiKNji/RxqxrfOux
	 rmbtblPiIzLQhD4LmN6D3wwOyR9NwZO2ht4S9dk4NA6icah01QPfcOwCJWsVTz40+Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797092501;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3/Jbxc60iNw/loGnagXElotMcCWnVcdb5L3dJFBhdpU=;
	b=nsdvpKCBEt+zi6ZANFNz2zxmiNSGIkX7O/iWlTip6Hz67PFkuMECl54o3AkJ5Xe37Txl
	 f6zWSR2+Ydh00FzpNMUN7eqtx4wA2ijME45SBsTMjiuv2wR3O7RL4BKuv++vVGbqh8zRo
	 YIoZIhWCAU3dBIExFMee/uzz7eeaaUwjF8XrFx3V94kX/yruz6JMwxeqAGrsySEJw7ubH
	 xOW0/x7AbWpHAxd1II7on9cFZFoSQdFecwEzDczp9CLCf1tS22RaATXdq3WmW+t4OIxtO
	 fRQYOZjnFxRUjryEKjx3EBNF8BoQstfTdN9liYYlnaoQyMElSalSwBagrbeDk70d3mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="F/CTor69";
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64693606A31D
	for <linux-ext4@vger.kernel.org>; Sat, 12 Dec 2026 16:21:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64693606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F/CTor69
Received: by mail-pj2-f7.google.com with SMTP id d9443c01a7336-2f0c72f9a1fso13723205ad.1
        for <linux-ext4@vger.kernel.org>; Sat, 12 Dec 2026 08:21:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797092500; x=1797697300; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3/Jbxc60iNw/loGnagXElotMcCWnVcdb5L3dJFBhdpU=;
        b=F/CTor691FFf3u+9JxIkS5xUNTFEhKJWIZ0wCtPgyG8bkDlbh3tOZ+CiGQxL71hKcn
         Le5SHqqVqD99jXeS2W3UKO3N9oBoFVhYLXwwmm/dhU3sZblKK02at6c/e0oifdA6B1TP
         VLZGcVis8JFey4BC229lVAxsQbnGGdoaRoKsdrsft/VQy6ZcxZRn/nGimh5T6CCX1hE0
         tOJVl0tq5AJrzttPLcCNgyJC+RF/5DwH+2UkmSgpvMefPEh1uVEhnUdUK4JvF/jBepA1
         L1BiDsYD7dkr32S0BG1muCWTPr/9BbCR7eQ2a77rVwqNEkRDa1DGscZiLbt47KKjR6XD
         Gvtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797092500; x=1797697300;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3/Jbxc60iNw/loGnagXElotMcCWnVcdb5L3dJFBhdpU=;
        b=QE7P7qFromEkdAS0Plrffp6BpMv4tKNe2oy0rKqn+IriOmJI9DOIzrdscB8VnS6guw
         zK7Lc2oe69p0/hEOe9t2pf30TlP8KDH7i5k/eVfEVWPp9L9OZlgsYttJSjdTpstff68n
         yojCsbowFuRAJH/kXTT3Uw3wo7c4BziK50QDAA8KN0Rs34HY/JxgUxeNFQVpeCiRzGUz
         Gaq0FADBll8rSw2fRF8HFQ2CexHVXs8g/jKNcNMMgDj+3uktv7IYzKy5ednujLO/WmSO
         5XN7onWmMGrl0rcFb7RxwCawAT/uqHS+A33LHjeN0iKS1oewfpH81ED/CPEmx7GhjC2P
         PWIA==
X-Gm-Message-State: AB4q+uGjKCLlyW7Z+dWp1zghhwsZnYtt1cX7zhJcqq3oxxaln4v0JoRg
	JZYkuUfOnWFKEjs8nuOBCx4A+jEIKcbv19xHqZ9EE26D2iUa7csr5UiXUBJoxmL3WFQ=
X-Gm-Gg: AZFdTZdaEOYmGEkCBPrVd/mKsmXwMwRLfWz5aapnl04C/rZ0+sJcRKV+4apPsrEwmq5
	MWowr6z3hikU2a3hodOym0MpzPpVO5PYLnhQ/7Jj3UZ255tREJRVFF+qOecqPmWm+zRzC4kE2tJ
	RNRLj+gOXmZrpnNzhlmBeTowH2qUvb2tC5f8RkCXhliENOcOu8npYs0JDgfCmI+I5EQ/plp82g9
	l2pFtkwwM7ixcvEn6G/pq2ClOiE9eUOhPtdDBGr4GhaO1BmZ/q0Q4+S3G96SklHZ/ZmmTUQhwQo
	X4GTHwelnuhFwX7pK2qFvzQxd47LqI5gm0luHxR6A9Wl8B4bwIJuRvHdSvH6KMyMw8RXSHJsWKT
	P3o5gLKipiArwRF75ZwQscOPrJfvA/WoXKx8zEmAH84kV77Vb99iaa1je1Q2+UJezjeSUMPY2J9
	0yscRIafriiCk62StONjw8OWSeeZGLOUvnXMBJtjpgJiWd1NeazpVH9drY/dvRn209zKOCwhAeL
	ND533d8It4uRFfyTtfEQZ+GvnU5HYmZ4D6KOV6tbBatvXpRE3V4sXzqm9HsJFqWMz1Vf0N4g+gc
	mIKcYO+LHsavLKoJxRUSa1o0EScRRsbhbowJ4BlVbw==
X-Received: by 2002:a17:903:1aac:b0:2f0:96e5:1850 with SMTP id d9443c01a7336-2f49f579405mr18420735ad.58.1797092499608;
        Sat, 12 Dec 2026 08:21:39 -0800 (PST)
Received: from localhost.localdomain ([61.149.15.167])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3079f9dsm5219095ad.23.2026.12.12.08.21.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:21:38 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: linux-ext4@vger.kernel.org
Cc: Theodore Ts'o <tytso@mit.edu>,
	Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Baokun Li <libaokun1@huawei.com>,
	hongao <hongao@uniontech.com>,
	Yifei Chu <yifeichu24@gmail.com>
Subject: [PATCH v4 3/3] ext4: kunit: test a failed ext4_ext_dirty() while splitting
Date: Sat, 12 Dec 2026 16:21:22 +0000
Message-Id: <20261212162122.916869-4-yifeichu24@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212162122.916869-1-yifeichu24@gmail.com>
References: <20261212162122.916869-1-yifeichu24@gmail.com>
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

Cover a split that cannot complete because the inode could not be dirtied
with the truncated extent: make __ext4_ext_dirty() fail on its first
invocation and succeed on the second one, which writes the restored length
back.

The case is expressed with the existing test_split_convert() runner -- an
exp_err field says what the split has to report -- so the parameter fields
that describe the expected extent tree stay in use, and the path returned
by ext4_find_extent() is released with the newly exported
ext4_free_ext_path().

Without the fix in the previous patch this test fails: err is 0 instead of
-EIO and the extent is split at map->m_lblk, i.e. the extent tree does not
reflect the split that failed.  With both patches applied the whole
ext4_extents_test suite passes (pass:31 fail:0).
Signed-off-by: Yifei Chu <yifeichu24@gmail.com>
---
 fs/ext4/extents-test.c | 62 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)

diff --git a/fs/ext4/extents-test.c b/fs/ext4/extents-test.c
index 6b53a3f..6bda659 100644
--- a/fs/ext4/extents-test.c
+++ b/fs/ext4/extents-test.c
@@ -101,6 +101,12 @@ struct kunit_ext_test_param {
 	/* disable zeroout */
 	bool disable_zeroout;
 
+	/* expected error from the split, 0: expect success */
+	int exp_err;
+
+	/* fail the n-th __ext4_ext_dirty() call with -EIO, 0: never */
+	int dirty_fail_at;
+
 	/* no of extents expected after split */
 	int nr_exp_ext;
 
@@ -155,10 +161,26 @@ static void extents_kunit_exit(struct kunit *test)
 	kfree(k_ctx.k_data);
 }
 
+static int dirty_calls;
+static unsigned int dirty_seen_len[3];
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
+	if (dirty_calls < ARRAY_SIZE(dirty_seen_len) && path && path->p_ext)
+		dirty_seen_len[dirty_calls] = ext4_ext_get_actual_len(path->p_ext);
+	dirty_calls++;
+	if (param && param->dirty_fail_at && dirty_calls == param->dirty_fail_at)
+		return -EIO;
+
 	return 0;
 }
 
@@ -314,6 +336,8 @@ static int extents_kunit_init(struct kunit *test)
 			      0);
 
 	/* Add stubs */
+	dirty_calls = 0;
+	memset(dirty_seen_len, 0xff, sizeof(dirty_seen_len));
 	kunit_activate_static_stub(test, __ext4_ext_dirty,
 				   __ext4_ext_dirty_stub);
 	kunit_activate_static_stub(test, ext4_ext_zeroout, ext4_ext_zeroout_stub);
@@ -414,6 +438,16 @@ static void test_split_convert(struct kunit *test)
 	case TEST_SPLIT_CONVERT:
 		path = ext4_split_convert_extents_test(NULL, inode, &map,
 					path, param->split_flags, NULL);
+		KUNIT_EXPECT_EQ(test, param->exp_err, PTR_ERR_OR_ZERO(path));
+		if (param->exp_err) {
+			/*
+			 * The recovery path must dirty the extent a second time,
+			 * with the original length restored.
+			 */
+			KUNIT_EXPECT_EQ(test, 2, dirty_calls);
+			KUNIT_EXPECT_EQ(test, 2, dirty_seen_len[0]);
+			KUNIT_EXPECT_EQ(test, EXT_DATA_LEN, dirty_seen_len[1]);
+		}
 		break;
 	case TEST_CREATE_BLOCKS:
 		ext4_map_create_blocks_helper(test, inode, &map, param->split_flags);
@@ -485,6 +519,8 @@ static void test_split_convert(struct kunit *test)
 		ex = ex + 1;
 	}
 
+	ext4_free_ext_path(path);
+
 	if (!param->is_zeroout_test)
 		return;
 
@@ -990,6 +1026,21 @@ static const struct kunit_ext_test_param test_handle_unwritten_params[] = {
 				.len_blk = 1 } } },
 };
 
+static const struct kunit_ext_test_param test_split_dirty_fail_params[] = {
+	{ .desc = "split fails because the first ext4_ext_dirty() fails",
+	  .type = TEST_SPLIT_CONVERT,
+	  .is_unwrit_at_start = 1,
+	  .split_flags = EXT4_GET_BLOCKS_CONVERT,
+	  .split_map = { .m_lblk = EXT_DATA_LBLK + 1, .m_len = 1 },
+	  .exp_err = -EIO,
+	  .dirty_fail_at = 1,
+	  .nr_exp_ext = 1,
+	  .exp_ext_state = { { .ex_lblk = EXT_DATA_LBLK,
+			       .ex_len = EXT_DATA_LEN,
+			       .is_unwrit = 1 } },
+	  .is_zeroout_test = 0 },
+};
+
 static void ext_get_desc(struct kunit *test, const void *p, char *desc)
 
 {
@@ -1017,6 +1068,15 @@ static int test_convert_initialized_param_init(struct kunit *test)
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
@@ -1040,6 +1100,8 @@ static struct kunit_case extents_test_cases[] = {
 				   test_convert_initialized_param_init, NULL),
 	KUNIT_CASE_PARAM_WITH_INIT(test_split_convert, kunit_array_gen_params,
 				   test_handle_unwritten_init, NULL),
+	KUNIT_CASE_PARAM_WITH_INIT(test_split_convert, kunit_array_gen_params,
+				   test_split_dirty_failure_init, NULL),
 	{}
 };
 
