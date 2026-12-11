Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998831;
	b=zeLfxVbncQAPNlXofoTnI78SVJ6ZfIaLPGVWxTxS8ZsbxiDc7Qe6dE+NjtgsRpXpf4cp
	 n0KF43mIGj3HfFjdBjGFYvrOgL44XivWrC+UWeqDpeecCpKwtQnFhhV+NbPg7r4EbtnlQ
	 wMDOPVZ8qKsPV1KW8y4o9lr3OvqPQMPBJWCiAvGeBOyTZBFy4V195nlQ1IgnfIMtr81RN
	 lMzrhnNFURtlJ5g/HbK2I3TQp6yuS7sZEmwL8fp3kuc2F8UZMO9m3KH/5yUdYztQazHJs
	 TSTJVk4G4aSS1D2XrAfneKC4T3zCmG2yh5lUqHp9aoTBiR0y6ES8Jgx6Yap+ARlQhtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TN0R2Qoqa7FZSsY9kOXusxjeP1OQawWfV/lli3zQw2M=;
	b=fVHxpLuODUWOwIe08YQ75B84KdfxKu1kAAkyktLBlGwBPMon3bw3dP9wtNYJ6bxPD98p
	 ZNtP3dOEuMJJYjuMEDC48JGW1gTiCrnf6x24x7qcMCYBsSoTqEJtSIf6EuqEjZCRYiOxG
	 cR2oI2iIZXG1OmtfpFCQ7Xo+yg7oi+JvhYdHqlPteo3aEmdvVKXYRWfCQh09TIJhVKcs4
	 CEEyGctZQnT/lxk9moJUJvzMAxTrKudQ+I8WSi3Qg4Vhu8qKW9fn++SIS7AvcBznPwVoa
	 MFlpfzbPJUX22gw17HL6zNw1Xf0KvX9LIIAArWgzb2wOkPefw665N+QSrdFY23qPgAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lwsp8IkH;
	arc=none smtp.remote-ip=74.125.227.128
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52AFF606A31A
	for <linux-ext4@vger.kernel.org>; Fri, 11 Dec 2026 14:20:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52AFF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lwsp8IkH
Received: by mail-pj2-f0.google.com with SMTP id 98e67ed59e1d1-3b094d5f1b4so183962a91.0
        for <linux-ext4@vger.kernel.org>; Fri, 11 Dec 2026 06:20:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796998831; x=1797603631; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TN0R2Qoqa7FZSsY9kOXusxjeP1OQawWfV/lli3zQw2M=;
        b=Lwsp8IkHBylty9AmlOY685B5BoAJzl7GYejGcy3CWHsjg/95R4FjD6afS/S/znsA8O
         4MyLLjh9oHKsdS88ww5vEGrjl8QUiTiGmaZ1M7cAq+0TOehUSACeYh5e59LU7c+rONuk
         T4RLodhiwSQ3hdknnutk/284Eg0v9QRn4/4k4UmzlHge5BR//oUoYID+eXc15ymjy+QI
         I0UD7iiPcJNBKGLK+9N5heoodKA7wmlfdhgrUl/LHGK2lkmdAwTRd6l0jxqLX2fowXXh
         oP+k5Gr85QXFudnMupN35l/rlsi3vImCqAPvazB9V1t79uxMiW460Q5/P4Fs3SCLtTqz
         5WzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998831; x=1797603631;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TN0R2Qoqa7FZSsY9kOXusxjeP1OQawWfV/lli3zQw2M=;
        b=K0oXEOQe3hT8R8zsCbEatRaZp5vcuKC/ynRp81qTG9fSVYxJUMHNQX2znhPNPI11TM
         uRnM/puA5cH2pLWOtTCpLFD89hdmvXFfJfpjdg97kHW3iHHyJmYH3aF6849eYbxoahXI
         m0UP0t7qGvAj4rK22w10Ywb4s1d3SeaOa3WgVWiUXzMf2XJRth+7Az2ylHd8b/Iuqdus
         S+G18tawIEZbT8eL0aaAWV/Zmg+8RGHfWb4BeOjebO396CoO1CnH2t3FiSedrElyizo0
         Vsvyj0fce7WgHRlw/hBLLs9zrGCJLiava7/x0MgP5CnHEfXTBDh5KizVdox2B27pwW59
         YcRA==
X-Gm-Message-State: AB4q+uEFehwpQ80txsGmbHZK5mifcQ/Yg50S0xIE57bU0+ilxIW/b8ms
	KQIDQoTSlwRUlXTmpz+FiKiyXUuQA3NCvXoYtGyQncXRBzqYbj3qGzzA1whHqj8KhR8=
X-Gm-Gg: AZFdTZdoQamm6somy02s6jeWd51smKCmSYtbFVn9YdsTRKIdDf70QAX2fkiH7aYsB2c
	ecU5ozrZkm0OAEZr6gU3Bi1QTnWFYdkk/Vab58H5Cg/ElwkQt2f7LjohC1FWKGFDkiXSty4/FWi
	vSSwpxyHAAOvgoEiLCa4r0AJaG55TaRZtg0s5fe4w/NxMXTZqIGezhD+n5uJXrAUPHzHWpPaX+Y
	/FHMjNKD2Gz9dz7pVdNi1Gav0zrzvMAOFG747llEiXTar9gdrR/RIKEyOHPoqKPz92JHolq3uR3
	6QTpJlD52FegKp7sAEP3kvhqGzB7tgSqKixV7zAQmPUgYBAF+QiZiSBJYfKEP6r4cQ+GV3PINhh
	ycxHKIwQr2yiKk1H983MT0zioCB70bX5j3NJf4pLe0UiQescqzmGRBZx7j2EigM7M+cGBwO0B0v
	VlFjBsnar1YluEUR3OSyu19H1/H5epB1o1OhcvO1brzJNpJelZyVkXi52TWx/7Rd3+DDAFoYCjK
	VBcUUaIx8lC8CG3UpaBSc2ESbLyjIG46Jjb5YR3iq/AqWQlh7s+WzuJFsrjZOr2me9tGhn7jve4
	H4rdQ6sUDUyCdT2yuInmtSZYBsxv9mqPFQtjquFEXw==
X-Received: by 2002:a17:90b:5790:b0:3b3:c45e:c715 with SMTP id 98e67ed59e1d1-3b8ba825b9cmr2318391a91.50.1796998830534;
        Fri, 11 Dec 2026 06:20:30 -0800 (PST)
Received: from localhost.localdomain ([61.149.15.167])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf002b59sm3934077a91.4.2026.12.11.06.20.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:20:30 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: linux-ext4@vger.kernel.org
Cc: Theodore Ts'o <tytso@mit.edu>,
	Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Baokun Li <libaokun1@huawei.com>,
	hongao <hongao@uniontech.com>,
	Yifei Chu <yifeichu24@gmail.com>
Subject: [PATCH v3 3/3] ext4: kunit: test a failed ext4_ext_dirty() while splitting
Date: Fri, 11 Dec 2026 14:20:10 +0000
Message-Id: <20261211142010.720179-4-yifeichu24@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211142010.720179-1-yifeichu24@gmail.com>
References: <20261211142010.720179-1-yifeichu24@gmail.com>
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
 fs/ext4/extents-test.c | 54 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/fs/ext4/extents-test.c b/fs/ext4/extents-test.c
index 6b53a3f..4b65e95 100644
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
 
@@ -155,10 +161,23 @@ static void extents_kunit_exit(struct kunit *test)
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
 
@@ -314,6 +333,7 @@ static int extents_kunit_init(struct kunit *test)
 			      0);
 
 	/* Add stubs */
+	dirty_calls = 0;
 	kunit_activate_static_stub(test, __ext4_ext_dirty,
 				   __ext4_ext_dirty_stub);
 	kunit_activate_static_stub(test, ext4_ext_zeroout, ext4_ext_zeroout_stub);
@@ -414,6 +434,12 @@ static void test_split_convert(struct kunit *test)
 	case TEST_SPLIT_CONVERT:
 		path = ext4_split_convert_extents_test(NULL, inode, &map,
 					path, param->split_flags, NULL);
+		if (param->exp_err) {
+			KUNIT_EXPECT_TRUE_MSG(test, IS_ERR(path),
+					      "split should have failed");
+			if (IS_ERR(path))
+				KUNIT_EXPECT_EQ(test, param->exp_err, PTR_ERR(path));
+		}
 		break;
 	case TEST_CREATE_BLOCKS:
 		ext4_map_create_blocks_helper(test, inode, &map, param->split_flags);
@@ -485,6 +511,8 @@ static void test_split_convert(struct kunit *test)
 		ex = ex + 1;
 	}
 
+	ext4_free_ext_path(path);
+
 	if (!param->is_zeroout_test)
 		return;
 
@@ -990,6 +1018,21 @@ static const struct kunit_ext_test_param test_handle_unwritten_params[] = {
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
@@ -1017,6 +1060,15 @@ static int test_convert_initialized_param_init(struct kunit *test)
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
@@ -1040,6 +1092,8 @@ static struct kunit_case extents_test_cases[] = {
 				   test_convert_initialized_param_init, NULL),
 	KUNIT_CASE_PARAM_WITH_INIT(test_split_convert, kunit_array_gen_params,
 				   test_handle_unwritten_init, NULL),
+	KUNIT_CASE_PARAM_WITH_INIT(test_split_convert, kunit_array_gen_params,
+				   test_split_dirty_failure_init, NULL),
 	{}
 };
 
