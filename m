Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904766;
	b=TSXM3U+p9ohpf3NfNL0mMnFJClAdRg5Ar+XBTsdGcwFMCcUhbucBSnvN6ixBtVrh9QRJ
	 Kvp6RKOepiU4Fzo8Ume816c17//BJJzlRGgaZOqRAByvpKuL0056GO0SIjZrvZ86l03xZ
	 A+9in0gaHMWlDUzbBZPisSgVhMPWon1zNddlF7Rvvd6GaRSsJYeaerMNwvH6Ih8DupZiA
	 kf2AKsFoxFRlljsIg1PrbgPa/gZcik1y5qBLFarP6QGFVGoIoC+V5+jseLlh6KOIwAMtq
	 ecUVb/mO0LJEpY39bve4t1RoUnnYoJYPcNRU+KBedE7JaSDy3qCupaWFb3PqX2j/apA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sKZCgLcPbW1btNU/JiSz3wTUD48hAVx/GVh5SZJ5WXs=;
	b=ZZL24r1sE2H2JEnMjwXEd+FlarCqm0LdPCfaPrQNCG5WywbTXO52+K8QRvTY2WLRgHbV
	 CZwnxa6imfNcPS6Hx3bMfN/orG3UpgSONtNYGgseqxX78XaEhp6Q6A3TESL4Cbg+5JNNH
	 W0Jp960XYDitQyGJDteMSDNnLRSqCQWOljG9pbndzf+EfODmbPXFcrk/jKeVLN1qx1dSr
	 15R7hZwMZesycsmOff9Ctx4Grp2DcU/0RbKi8dsJz2kOZAgQE/+/o5AVhZsIWjLvkJ5VL
	 ffLp/r6869dIWYfMCwHwOlzQVCsReFLUNx3zwemiVP4UI8qcpqmu75wLbCHwPXdHu+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uK6PLuly;
	arc=none smtp.remote-ip=74.125.227.200
Received: from mail-pi2-f8.google.com (mail-pi2-f8.google.com [74.125.227.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1812606A325
	for <linux-ext4@vger.kernel.org>; Thu, 10 Dec 2026 12:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1812606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uK6PLuly
Received: by mail-pi2-f8.google.com with SMTP id 41be03b00d2f7-ce14f6457deso154055a12.0
        for <linux-ext4@vger.kernel.org>; Thu, 10 Dec 2026 04:12:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796904765; x=1797509565; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sKZCgLcPbW1btNU/JiSz3wTUD48hAVx/GVh5SZJ5WXs=;
        b=uK6PLuly/Wk4HgejpISXsyH0AoOwm+3ZWEyfXbWYszuLKU6txPHROqhkLv9LvDJhZG
         NmKxXlKkZHdGDwuE9ouC8ULF4KWcEzA/8jHyvIjtl57rdWhoWB2095CNGGfhp4Fi1Bvk
         kEr3RtgBkxeT+v4Qe9PaSTpcFr2a4HTfSXeEOrpo2EJ12pQwi4iX4zaZjeRoAn3n97Tu
         dr1IShZPRyO4w3fRwwohrSnegckUbrEx4sVTcAQdYzMN5tyL3lvKMeFBizLo7p37EJX4
         HhxUh0fPkiEyIVNgJsNvE9rS8FldxaTktgw0w2GYXkpzQikseMdqUOBeiPQEPFiyOaxO
         KaIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796904765; x=1797509565;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sKZCgLcPbW1btNU/JiSz3wTUD48hAVx/GVh5SZJ5WXs=;
        b=TqwbnEAEL2Dg76Kp+2Tqb3E2WzdRMh7AQDtnzwirTvX1UIG/cqoDOtaVJPBJCqn13V
         bZpaig/8S14OG6OrwCQEScLVCmn8JTa+dyvB+e+IW8fJwOwqOCyiR+Bv58nw4QbmqT4Q
         NeJYzIuxLc2xdNfFYRGsxL9CkOXtMoaGd1L18KcqJO3vpwrKODk2SjmnGGeaCycnRSqI
         3k96P0UwaiSozb+r3MzcSJ5JCNzq9pmOCxwyfHUgkQQWeN04AWD7iqKAvqWOxa0ZvQJh
         rKLnP3UJIX8e9rT39rvS8ClDV5TDvzTq1KlWiWltSipSuWKGdjt8IfqxFWtSGps0f0D6
         ZjwQ==
X-Gm-Message-State: APuU4Z9vF9qUg0BNIl7ZSvsQRrkM+sOybBw0/Z5M5U0Qs77r3hylIf7d
	ER20WIW3w09B5FnEhw0vPl7g/G/otYvRdCnbI0Bv8ftlb4Qpg16gi1eGy6ge4JXqq3k=
X-Gm-Gg: AZFdTZdgQ2jZnwfs9JNvEiw/Ib56MR9BvKtDooPrsGYnkBUY8BnkWICbXXjSc4e/+VH
	851L9kjTgF2jAUwnDY3kR06kzLKNXjhbqQokzrqa/YaXGwCMJRUy7soBAiAYoYmlksCbo5iVu+8
	VcJbXiEIm86bML35OOknBHAf8uhPbNpdrLBNy2mxdSuLOD9kGrKi0N3WHDP7tnpVG6tVlWy1jdS
	3pV8mqR5k5OiReRGnvO78zuRFAXIVPRn3cNDolPOsCJMElWOVGQigwy9ecDF4ZsY6XKL1r2tjq9
	hjr49eC6Z1nMNdwMcL7Xv7wJ99BLWZlkTr6bDPQvH05+PjgIyBX3fDSz5UMe22jIa72U217wObL
	h1pBYLLCzE3IiOY9/lVKeOyNZ6LXqBJ5zgCV148KOdcen3c+8vj7tNELgmzO52FnWjfQ/CcXLcD
	I3rJKGycgZpF0dmc3NTIDvxjbM7TAgXIUZHyFQZY9teM9JYzkl0G6g6tlNYbagMGb4e2zOee0wp
	K43uQVNYzQX2PYIkPQ/6MDe3sxPqFZdAd9p39qsUTkoAKj03J1393JSdiHvW95I1poHwCfAJZMr
	mTznhG9foTmIr3aQyG1zIbjjxLinz+Ds+xKTuVQrqw==
X-Received: by 2002:a05:6a21:9098:b0:3fa:2a08:8fb3 with SMTP id adf61e73a8af0-41c5ac08cc3mr5811903637.17.1796904765108;
        Thu, 10 Dec 2026 04:12:45 -0800 (PST)
Received: from localhost.localdomain ([61.149.15.167])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17475a365sm3375564a12.28.2026.12.10.04.12.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:12:44 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: linux-ext4@vger.kernel.org
Cc: Theodore Ts'o <tytso@mit.edu>,
	Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Baokun Li <libaokun1@huawei.com>,
	hongao <hongao@uniontech.com>,
	Yifei Chu <yifeichu24@gmail.com>
Subject: [PATCH v2 2/2] ext4: kunit: test a failed ext4_ext_dirty() while splitting
Date: Thu, 10 Dec 2026 12:12:28 +0000
Message-Id: <20261210121228.584946-3-yifeichu24@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210121228.584946-1-yifeichu24@gmail.com>
References: <20261210121228.584946-1-yifeichu24@gmail.com>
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
 fs/ext4/extents-test.c | 79 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 79 insertions(+)

diff --git a/fs/ext4/extents-test.c b/fs/ext4/extents-test.c
index 6b53a3f..b0db6e4 100644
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
@@ -990,6 +1007,56 @@ static const struct kunit_ext_test_param test_handle_unwritten_params[] = {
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
+}
+
 static void ext_get_desc(struct kunit *test, const void *p, char *desc)
 
 {
@@ -1017,6 +1084,15 @@ static int test_convert_initialized_param_init(struct kunit *test)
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
@@ -1040,6 +1116,9 @@ static struct kunit_case extents_test_cases[] = {
 				   test_convert_initialized_param_init, NULL),
 	KUNIT_CASE_PARAM_WITH_INIT(test_split_convert, kunit_array_gen_params,
 				   test_handle_unwritten_init, NULL),
+	KUNIT_CASE_PARAM_WITH_INIT(test_split_dirty_failure,
+				   kunit_array_gen_params,
+				   test_split_dirty_failure_init, NULL),
 	{}
 };
 
