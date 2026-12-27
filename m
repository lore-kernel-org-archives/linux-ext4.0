Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798365950;
	b=c11mcf4SUeEqh0gQVoQShnDD9Uo85M6GWiY2Xq6XgCHJBa2dPd+d8HGKdwNECteJNsCD
	 FVDCvDAGU7ZgWEc5OgwSapytHcvulDixSAP6vZi7UwJgraI1Jq5qTH7FE4VygGClvJYIA
	 pqCcnNGrSbsPg8fwrxy1Zwli9Tcua4EQksh1FB8jH9Ek57gk6u6tIpPzX/ut9e956HtW5
	 Wes5Rj6h/LUruAjpGZg4OquzM77zVW651TbSLBD9O/3VVywhLfwPhV7ZkiTSrrgOLFSbx
	 C6vB2Bd/Tsg6ZA9TsxpaHUlnPeusLfDN1PXoHiPjeiXrsd1XaefLEwrIzBzQoSeh1bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798365950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4WczUImXqvmRdnp6YTDT/VEDDecLxDZ+Z5e3695Z6ME=;
	b=krspF4fGkeFNlCvUXzbyru2B5BlgloOttOuI0YmjBhqAMEvWhP1GC6HR7JKGlT6mOHGE
	 8ebz85DwXBd5lvcIgt3m3ay4YuHjkoE7LB8eB6NyxMF75NcWIunyo7pzgwkzhsa4EQ/6T
	 ss8fbmmOdBkWw8R8PhQLOBiwxlbHjzSNHP74ZcF9gEtsuxA+YAfeHZhtINPM1wZ/cm+If
	 6IDt9JdD943964Vf0mUwG/C+nUVbh54/yfdiU6cMYyuZshu4c+YohVsI7ZBbZqclxvzHS
	 3bFiGF6dwV7sW52yqnZEkCx8fxUf102Nf/rLlPE2wEOJHxHI9tIHmBT60M9JEpP2QNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=n0o5Rxgc;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B46E1606A326
	for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 10:05:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B46E1606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=n0o5Rxgc
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8f27d31fc4cso2945067b3a.0
        for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 02:05:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1798365949; x=1798970749; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4WczUImXqvmRdnp6YTDT/VEDDecLxDZ+Z5e3695Z6ME=;
        b=n0o5RxgcXSqLVjHvqDqiiR0Ejre4FPq+imL0l/RiqUcICZxtDTE8UWY4aZ1wly3h3h
         BNJ/1IpyJisCSGbYOPEHOhIvxO8n2ozqLG887SSVSw8iT1gusSjCoOIDb8JjoDWWkLw/
         1v9DuSr7LWzm5q1C65bDiS2ajmRGvXRB1oKzdPjwQ93QfcwtCBwBaYEg1YcFYlYY4GjN
         VvDL1moFO4nZGrM8je5xft36vmQfNrXzvXrs5M3/Sgz7+p2nNnb2nxtp36uOoAF9bgEJ
         TKcnsYqNbKATmrGHzxCJPWBMBVumt79MqevWuIyl9n4D8yOI5vuZWojVhEvVG2+5uJuC
         kVyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798365949; x=1798970749;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4WczUImXqvmRdnp6YTDT/VEDDecLxDZ+Z5e3695Z6ME=;
        b=RT+Do7r7iIurH9TfXRXP9/ESlacF149SUBUUu5Fyl+EKoLBZ/KGpt4NGnEOqgvM2bt
         2wIW6h1z2BdZkpEp8TG7L1rDNKpVTWvsnISm0WxgyMluBtyCwXx42Cz4cA7mCbm4eKqH
         4qT4eNJDIxCyUDUGdaujt9Dg9rHsW1qRYhyp+EUlmFZ8BQJRcIUBREhrZdJZLlEqutGq
         mr1nDCW5ZK5LtEtmr8vdaRqh5nnb2s3I5l4nMjCrm9zsqGO1PlzwN5d0WOhnoLXnWu5j
         Ah0EE/xIYxN3uLkUS414Frv3FRXXPqfyGCknpmVAM0B6r7pGVOrc9bu7NurbgrBzCIpI
         EGiQ==
X-Gm-Message-State: AB4q+uFYd9rQXNNHBtDyvjVooAYDrWIu3IL3AL+HwLKFi56Fv6zOtYau
	F67krYDh7ONZKZjonYQigFHVi8USeT3QRbR8qt0vtcDDlCJQXHs447cndqR3zWMA+LCWwmThQnb
	xr2bzLZM=
X-Gm-Gg: AZFdTZehK3elOFErYobsLwJsHqqeMwflLnJj+ZttEF5ejIJJZQDYfUAHpy6Sv9OEtVN
	c8KMbKwjzF9zUj6RePJG50xbyHi0b5vZWcqAQ+iX2A2IKTsmqUmi5r8f/NHcclUHffODadDKgjP
	tDL+LC3Lirr7nLP/FlzpsNU+LpXekGocr0xxK/Z++HKqesDdJiHrmMLF1YwDYsEoabHRw8n6f0Q
	fd9y8OCzHJgu8rsloBZ8/tTtl2sBQVpPBiOz0u87S4ubMzzCVpM3BxtBAAtnEg+45IEwvLAZmL7
	hxCLHOJSzD+GZ6h18eC2HZUJq6u7SpvxEZHwY0M3WX1jh5xSkEtSUluz12MfPGaGGj2ILWd95nd
	Avzyfpd4B7v/mpBAk9HyOw+yZekiOcbTF43/LuJ/IxXDc4egy0xldI9gh/Hti/rRm0wAHnlXO/C
	yOzM4LP0AzqBtr583dbbD4Xumyy5aCeOt6ZGrPOyEH4uinsPYNy0JLWiLOH/gI1Ssklwrpn436L
	j4QQ+4eREUnespfFA7BJ8SHqJNusHrN8G2Sw1ef59OWPWY0SlSivEQe3sg+F5O5Z8ghCstKhQtN
	Yi/cQJlTAUPj7+KGvXxQnYIxS+/oSH8+9wD591t1eYJeokAGUYvQrbYZ9g/AKOI7jmE9MxVKzPV
	Zbmnyfug1q9VbQN+//jNjNBCsD/6qG9B4+E/F
X-Received: by 2002:a05:6a00:4199:b0:8e0:9b97:67d2 with SMTP id d2e1a72fcca58-8f274e26663mr12028809b3a.50.1798365948914;
        Sun, 27 Dec 2026 02:05:48 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbafsm17802871b3a.53.2026.12.27.02.05.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:05:48 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	jack@suse.cz,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com
Subject: [RFC PATCH v2 04/12] ext4: add KUnit tests for the quota credit declarations
Date: Sun, 27 Dec 2026 03:03:14 -0700
Message-ID: <20261227100543.692846-5-adilger@dilger.ca>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227100543.692846-1-adilger@dilger.ca>
References: <20261227100543.692846-1-adilger@dilger.ca>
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

Test the quota declarations of struct ext4_tcred: an entry counted
once per (type, id) for the largest change, the quota file inode,
bitmap and descriptor once per type, nothing without quota and no
project quota without the project feature, the limit of 12 tracked
ids, the rewrite counted once per inode, and an entry that the inode
holds never counted as an allocation.

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 fs/ext4/ext4_tcred-test.c | 155 ++++++++++++++++++++++++++++++++++++++
 fs/ext4/ext4_tcred.c      |   4 +
 2 files changed, 159 insertions(+)

diff --git a/fs/ext4/ext4_tcred-test.c b/fs/ext4/ext4_tcred-test.c
index f1e9374038..df908d17a8 100644
--- a/fs/ext4/ext4_tcred-test.c
+++ b/fs/ext4/ext4_tcred-test.c
@@ -324,6 +324,154 @@ static void tcred_test_map(struct kunit *test)
 	ext4_tcred_fini(&tc);
 }
 
+#ifdef CONFIG_QUOTA
+/* returns the credits of the first quota entry allocated of a type */
+static unsigned int tcred_test_quota_enable(struct kunit *test)
+{
+	struct tcred_test_ctx *ctx = test->priv;
+
+	ext4_set_feature_quota(ctx->sb);
+	ext4_set_feature_project(ctx->sb);
+	return EXT4_QUOTA_INIT_BLOCKS(ctx->sb);
+}
+
+/*
+ * An entry is counted once per (type, id) for the largest change; the
+ * quota file inode, bitmap and descriptor once per type.
+ */
+static void tcred_test_quota_ids(struct kunit *test)
+{
+	struct tcred_test_ctx *ctx = test->priv;
+	unsigned int init;
+	struct ext4_tcred tc;
+
+	init = tcred_test_quota_enable(test);
+	ext4_tcred_init(&tc, ctx->sb);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_quota(&tc, USRQUOTA, 100,
+					       EXT4_TCRED_QUOTA_INIT), init);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_quota(&tc, USRQUOTA, 100,
+					       EXT4_TCRED_QUOTA_INIT), 0U);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_quota(&tc, USRQUOTA, 101,
+					       EXT4_TCRED_QUOTA_INIT), init - 3);
+
+	KUNIT_EXPECT_EQ(test, ext4_tcred_quota(&tc, GRPQUOTA, 5,
+					       EXT4_TCRED_QUOTA_UPDATE), 1U);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_quota(&tc, GRPQUOTA, 5,
+					       EXT4_TCRED_QUOTA_DEL), 0U);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_quota(&tc, GRPQUOTA, 5,
+					       EXT4_TCRED_QUOTA_INIT), init - 1);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_quota(&tc, GRPQUOTA, 5,
+					       EXT4_TCRED_QUOTA_UPDATE), 0U);
+}
+
+/* nothing without quota, and no project quota without the feature */
+static void tcred_test_quota_disabled(struct kunit *test)
+{
+	struct tcred_test_ctx *ctx = test->priv;
+	struct inode *f = tcred_test_inode(test, 12, S_IFREG | 0644);
+	struct ext4_tcred tc;
+
+	ext4_tcred_init(&tc, ctx->sb);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_quota(&tc, USRQUOTA, 100,
+					       EXT4_TCRED_QUOTA_INIT), 0U);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_quota_inode(&tc, f,
+						     EXT4_TCRED_QUOTA_INIT), 0U);
+
+	ext4_set_feature_quota(ctx->sb);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_quota(&tc, PRJQUOTA, 1,
+					       EXT4_TCRED_QUOTA_INIT), 0U);
+	/* user and group only */
+	KUNIT_EXPECT_EQ(test, ext4_tcred_quota_inode(&tc, f,
+						     EXT4_TCRED_QUOTA_UPDATE), 2U);
+	ext4_tcred_fini(&tc);
+}
+
+/* ids beyond EXT4_TCRED_QIDS are counted every time */
+static void tcred_test_quota_many_ids(struct kunit *test)
+{
+	struct tcred_test_ctx *ctx = test->priv;
+	struct ext4_tcred tc;
+	unsigned int id, credits;
+
+	tcred_test_quota_enable(test);
+	ext4_tcred_init(&tc, ctx->sb);
+	for (id = 0, credits = 0; id <= EXT4_TCRED_QIDS; id++)
+		credits += ext4_tcred_quota(&tc, USRQUOTA, id,
+					    EXT4_TCRED_QUOTA_UPDATE);
+	KUNIT_EXPECT_EQ(test, credits, EXT4_TCRED_QIDS + 1);
+	for (id = 0, credits = 0; id <= EXT4_TCRED_QIDS; id++)
+		credits += ext4_tcred_quota(&tc, USRQUOTA, id,
+					    EXT4_TCRED_QUOTA_UPDATE);
+	KUNIT_EXPECT_EQ(test, credits, 1U);
+}
+
+/* each inode rewrites the entries of its ids, once per inode */
+static void tcred_test_quota_inode(struct kunit *test)
+{
+	struct tcred_test_ctx *ctx = test->priv;
+	unsigned int init;
+	struct inode *f = tcred_test_inode(test, 12, S_IFREG | 0644);
+	struct inode *g = tcred_test_inode(test, 13, S_IFREG | 0644);
+	struct ext4_tcred tc;
+
+	init = tcred_test_quota_enable(test);
+	ext4_tcred_init(&tc, ctx->sb);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_quota_inode(&tc, f,
+						     EXT4_TCRED_QUOTA_UPDATE), 3U);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_quota_inode(&tc, f,
+						     EXT4_TCRED_QUOTA_UPDATE), 0U);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_quota_inode(&tc, g,
+						     EXT4_TCRED_QUOTA_UPDATE), 3U);
+	ext4_tcred_fini(&tc);
+
+	/* entries the inode does not hold may have to be allocated */
+	ext4_tcred_init(&tc, ctx->sb);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_quota_inode(&tc, f,
+						     EXT4_TCRED_QUOTA_INIT),
+			3 * (init + 1));
+	/* allocated once per id, rewritten once per inode */
+	KUNIT_EXPECT_EQ(test, ext4_tcred_quota_inode(&tc, g,
+						     EXT4_TCRED_QUOTA_INIT), 3U);
+	ext4_tcred_fini(&tc);
+}
+
+/* an entry the inode holds exists */
+static void tcred_test_quota_held(struct kunit *test)
+{
+	struct tcred_test_ctx *ctx = test->priv;
+	unsigned int init;
+	struct inode *f = tcred_test_inode(test, 12, S_IFREG | 0644);
+	struct dquot *dquot;
+	struct ext4_tcred tc;
+	int key;
+
+	dquot = kunit_kzalloc(test, sizeof(*dquot), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, dquot);
+	init = tcred_test_quota_enable(test);
+	RCU_INIT_POINTER(EXT4_I(f)->i_dquot[USRQUOTA], dquot);
+	KUNIT_EXPECT_TRUE(test, ext4_tcred_quota_held(f, USRQUOTA,
+						      TCRED_TEST_UID));
+	KUNIT_EXPECT_FALSE(test, ext4_tcred_quota_held(f, USRQUOTA,
+						       TCRED_TEST_UID + 1));
+	KUNIT_EXPECT_FALSE(test, ext4_tcred_quota_held(f, GRPQUOTA,
+						       TCRED_TEST_GID));
+
+	ext4_tcred_init(&tc, ctx->sb);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_quota_inode(&tc, f,
+						     EXT4_TCRED_QUOTA_INIT),
+			1 + 2 * (init + 1));
+	ext4_tcred_fini(&tc);
+
+	/* the rewrite of a held entry, once per object */
+	ext4_tcred_init(&tc, ctx->sb);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_quota_obj(&tc, NULL, f, USRQUOTA), 1U);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_quota_obj(&tc, NULL, f, USRQUOTA), 0U);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_quota_obj(&tc, &key, f, USRQUOTA), 1U);
+	ext4_tcred_fini(&tc);
+	RCU_INIT_POINTER(EXT4_I(f)->i_dquot[USRQUOTA], NULL);
+}
+#endif
+
 static struct kunit_case tcred_test_cases[] = {
 	KUNIT_CASE(tcred_test_init_sb),
 	KUNIT_CASE(tcred_test_blocks_saturate),
@@ -338,6 +486,13 @@ static struct kunit_case tcred_test_cases[] = {
 	KUNIT_CASE(tcred_test_extents_dir),
 	KUNIT_CASE(tcred_test_extents_other),
 	KUNIT_CASE(tcred_test_map),
+#ifdef CONFIG_QUOTA
+	KUNIT_CASE(tcred_test_quota_ids),
+	KUNIT_CASE(tcred_test_quota_disabled),
+	KUNIT_CASE(tcred_test_quota_many_ids),
+	KUNIT_CASE(tcred_test_quota_inode),
+	KUNIT_CASE(tcred_test_quota_held),
+#endif
 	{}
 };
 
diff --git a/fs/ext4/ext4_tcred.c b/fs/ext4/ext4_tcred.c
index 2e7ce27dad..6f331d346c 100644
--- a/fs/ext4/ext4_tcred.c
+++ b/fs/ext4/ext4_tcred.c
@@ -331,6 +331,7 @@ unsigned int ext4_tcred_quota(struct ext4_tcred *tc, int type, u32 id,
 
 	return credits;
 }
+EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_tcred_quota);
 
 static u32 ext4_tcred_qid(struct inode *inode, int type)
 {
@@ -363,6 +364,7 @@ bool ext4_tcred_quota_held(struct inode *inode, int type, u32 id)
 	return ext4_tcred_qid(inode, type) == id &&
 	       rcu_access_pointer(EXT4_I(inode)->i_dquot[type]);
 }
+EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_tcred_quota_held);
 
 /*
  * One quota type of the object @to: the rewrite of its entry, once per
@@ -415,6 +417,7 @@ unsigned int ext4_tcred_quota_obj(struct ext4_tcred *tc, const void *key,
 	return ext4_tcred_quota_to(tc, ext4_tcred_obj(tc, key, inode), inode,
 				   type, 0, EXT4_TCRED_QUOTA_UPDATE);
 }
+EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_tcred_quota_obj);
 
 static unsigned int ext4_tcred_quota_ids(struct ext4_tcred *tc,
 					 struct ext4_tcred_obj *to,
@@ -452,6 +455,7 @@ unsigned int ext4_tcred_quota_inode(struct ext4_tcred *tc,
 	return ext4_tcred_quota_ids(tc, ext4_tcred_obj(tc, NULL, inode),
 				    inode, op);
 }
+EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_tcred_quota_inode);
 
 #else
 bool ext4_tcred_quota_held(struct inode *inode, int type, u32 id)
-- 
2.43.0

