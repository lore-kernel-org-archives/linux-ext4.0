Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798365955;
	b=K7smqQbujW92mJqm3OR3PBGNZBiw50qnEra8XnndHCWaJluku88h8ZjFTq7OuWsnTTQQ
	 KTEhmXfifHkefKtXIz30U91cVe2hklfDJ+B/xn6hMCBq3iB1zuC3m6mfaBAMK6Vobh+3n
	 s9iL4Llp42lTMuzSMVySlG4ncC6ZPvn9mVLNupNx/6C+jclBXfM+ANmti8E7A10UiwIQh
	 twS88882bnN80UStQkjOOaEkK3a4GZKQ4pON2HcIgFLZUlrYn+RiigK51M0Sp6Cj9mLl3
	 cBmQ0P675TID59PhMgSqD7UPvJhiwQqGPY+UyqOP1+jLcBZfvWGBqS1vJzxsEul6bQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798365955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+c48Zgxj9q2N17yQup7OWuyzMeNio/22aBOit4KMfBE=;
	b=Iz0QJI3LV+TEWBBlCaNcECoy1jKYteGTSGnyG5pnMLl+c4WIoKnJKLy7yqUwqZKGN7I7
	 e/HH5NnBKL7mtWVe487vuk7qkSwm/ptegNSr07e/7kc6JhOFjyN0+0d6CxXGv5UFFjlmz
	 vyjMzxDPZMX8Gf1AQXN/SAu5dy27zF15YrVCl8rMIRsV9Nw7aEOHH61Xy/qrqP9QqazLw
	 pQTi+nPTZd6Ds5QDm+7UDgckUdHE2WppSNo//4qUMKuV/jAURsAQWMQzx2AVCI2vduT0A
	 esJ7x3f98tFzmPNj9kZOV8H1sGKk16Lj3BuDZeWd/5PyrQ5O14zag8Lq8ebudeLYu8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Fo+J1vuS;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 884D7606A323
	for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 10:05:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 884D7606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Fo+J1vuS
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f712c0186cso26515545ad.3
        for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 02:05:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1798365954; x=1798970754; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+c48Zgxj9q2N17yQup7OWuyzMeNio/22aBOit4KMfBE=;
        b=Fo+J1vuShRgoAhK3j2nsQCd2gtwST/dpS5E2Xz/xQwFlSYlvWvq9/YQXcgO1oHV1K5
         5FVJ1J0xMQ1uzsHYtZYp0gJJLGfDpLDYHc0QAflqcEGl4hnxhZPy0he5cG0DNt04VyG1
         8dl7OyyxU0irgbYtf9Ag/yMsk54CVh10kd+N5x/pKcksQyywrTQio60nUTiPCqZpZ9hD
         pgXVkyoLrp56eHuOGABgLsybcj8wilRb+wM0eDgsK/URN4XuM/MWoJSX5miX7Fw9HP8u
         i36PtkFeU7fn+mPkmRW+ODbUD+DsZBH9MOr1VR4RQs9dARC+07kvNhHhG4138PG+JeJd
         ctUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798365954; x=1798970754;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+c48Zgxj9q2N17yQup7OWuyzMeNio/22aBOit4KMfBE=;
        b=h1AnxmJss5d5iXAmi4/rAcA1yFwceAXAuluCEbNd0i0MblXzpMRuDPPogxb4Zcrpg6
         96PH7SEgM8Ed/uGoN48RWTHjgmiIprVUmXeeBnjiC3rlxiuClixSfHeVpNdUx2CnU4Ty
         G9m+tTo62SisI3jiZ5eNBFa8mx+gcXmY4Lcg/nJd0yOl1NI/++TQHA5PVcf9Fzmo2iEA
         opsDIK8LtDNlTSRzR0UvomdQhYWiMxL1dYvVkgtEyNZ1zre3TcvAQ91G7Q6gv++5gFQG
         /PjbDCbO6rjiDqDEoGvFh0Adlx+ha5xqGTpQ5Z2GeZiaAkqzC07uByt+aTPHE4bspepK
         kFXw==
X-Gm-Message-State: AB4q+uGxjAYa+LYVBnotIMqcrRsl10UMTdXiFNlLPNWm2F0QqrDnlKPJ
	QSTkdho1hgmAU7Do3YY9I5eANCrQChO2KS18/ruGQR99X8SuTekQico8iC52ZvZTNq4RSYoOTk7
	PMtDKy7w=
X-Gm-Gg: AZFdTZfTz0BFZrTc6kqhyKbwiS9IAYzzvCQ5O284coYP5+WEh/xIZXyhIEojP2zkOts
	ZsJsAhydEUxDaFhSwvdBGApYkBHUTuxVjKxsKud+9r48C/a/vlHTpuJwAaux/cVQMXgp59V0RbE
	s2JA3E6lqrl0pi3e6QCUQfB8MPkGe+0DrjMOhsAdMFfmWAGcMWPUtPkh9dAVl4wZcahLSXb/5/m
	EvvCNVc2UMfx7OsqGM2duTtnAOwP9wJwG5+oXbarHiWhX/KESGcwCuFDIHty94+axDJ72hsea1g
	vweNFqVPORXzpAm2YzbHtEF6yC2eLRuawfqwfr68Y6wxqnZqkxs3ltGrPey7hCB2y2QBW6N5jvW
	MuC570QNC9ju8vwHsqqFl3wIJ6vOOUfCgnNgi4c9t+uAnYYPM6WGydx6cX6JbURDA3VLwYQGIWU
	MN6qFSYYBTl+AinXLU627FGxqxb1Iw0Vjp1AsZKh87SCuBiFB7nDcNWYsO2lWJv+2e2QL/ZJ7DV
	LsndIeU6OAqaeWFNo9W8vHJdr0lejnUqCSjWvMG2kcbs4XR08uPHCXaSRrmDF/bvouXbm/b/HlE
	Nync885kH5UXrTPccF8uJC4Ll1IyVjd1NIL3fsXqQC9+vUn7UEeq0s/6+dEVTj/29z1I57bKu/4
	cx0eQ4s1kYgOuN/3swdwlZZVL3NaEV6/Yw+d6
X-Received: by 2002:a17:902:fc85:b0:2f7:62fa:c4ac with SMTP id d9443c01a7336-2f7722eb4ddmr157477845ad.41.1798365953889;
        Sun, 27 Dec 2026 02:05:53 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbafsm17802871b3a.53.2026.12.27.02.05.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:05:53 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	jack@suse.cz,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com
Subject: [RFC PATCH v2 09/12] ext4: declare the credits of inode creation
Date: Sun, 27 Dec 2026 03:03:19 -0700
Message-ID: <20261227100543.692846-10-adilger@dilger.ca>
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

Add ext4_tcred_dir_add(), which declares a new directory entry: a
new directory block with its mapping and the directory owner's
quota, and for an htree directory the split of every index level.
Add ext4_tcred_once(), which tells a caller whether a change was
already declared for an object.

__ext4_new_inode() takes the caller's context and declares the new
inode itself, once its owner is known: the inode allocation, the
owner's quota entries, the ACL, security and encryption xattrs that
ext4_xattr_credits_for_new_inode() counted at 10 credits each, and
the orphan list entry that the error paths add.  The caller names
the new inode with etc_new_key for its own declarations on it (the
first block of a new directory or of a slow symlink).

Start the create, mknod, mkdir, symlink and tmpfile handles with
declared credits through ext4_new_inode_start_handle_tc().

Credits requested and blocks dirtied, measured as for chown:

  handle                 before   after   dirtied
  ------                 ------   -----   -------
  create                     63      43         8
  mknod                      63      43         8
  mkdir                      63      46         9
  symlink                    63      43         8
  symlink, 200 bytes         63      46        10
  tmpfile                    34      19         7

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 fs/ext4/ext4.h            | 11 +++--
 fs/ext4/ext4_jbd2.h       |  7 ++++
 fs/ext4/ext4_tcred-test.c | 55 +++++++++++++++++++++++++
 fs/ext4/ext4_tcred.c      | 62 ++++++++++++++++++++++++++++
 fs/ext4/ialloc.c          | 69 +++++++++++++++++++++++++++++--
 fs/ext4/migrate-test.c    |  3 +-
 fs/ext4/namei.c           | 86 ++++++++++++++++++++++++---------------
 fs/ext4/xattr-test.c      |  3 +-
 8 files changed, 254 insertions(+), 42 deletions(-)

diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
index dc2c181337..04f9a39524 100644
--- a/fs/ext4/ext4.h
+++ b/fs/ext4/ext4.h
@@ -3088,20 +3088,25 @@ extern int ext4fs_dirhash(const struct inode *dir, const char *name, int len,
 
 /* ialloc.c */
 extern int ext4_mark_inode_used(struct super_block *sb, int ino);
+struct ext4_tcred;
 extern struct inode *__ext4_new_inode(const struct mnt_idmap *, handle_t *,
 				      struct inode *, umode_t,
 				      const struct qstr *qstr, __u32 goal,
 				      uid_t *owner, __u32 i_flags,
 				      int handle_type, unsigned int line_no,
-				      int nblocks);
+				      int nblocks, struct ext4_tcred *tc);
 
 #define ext4_new_inode(handle, dir, mode, qstr, goal, owner, i_flags)          \
 	__ext4_new_inode(&nop_mnt_idmap, (handle), (dir), (mode), (qstr),      \
-			 (goal), (owner), i_flags, 0, 0, 0)
+			 (goal), (owner), i_flags, 0, 0, 0, NULL)
 #define ext4_new_inode_start_handle(idmap, dir, mode, qstr, goal, owner, \
 				    type, nblocks)		    \
 	__ext4_new_inode((idmap), NULL, (dir), (mode), (qstr), (goal), (owner), \
-			 0, (type), __LINE__, (nblocks))
+			 0, (type), __LINE__, (nblocks), NULL)
+/* start the handle with the credits declared in @tc plus the new inode */
+#define ext4_new_inode_start_handle_tc(idmap, dir, mode, qstr, type, tc)   \
+	__ext4_new_inode((idmap), NULL, (dir), (mode), (qstr), 0, NULL,      \
+			 0, (type), __LINE__, 0, (tc))
 
 
 extern void ext4_free_inode(handle_t *, struct inode *);
diff --git a/fs/ext4/ext4_jbd2.h b/fs/ext4/ext4_jbd2.h
index 3a1934cf33..d320371242 100644
--- a/fs/ext4/ext4_jbd2.h
+++ b/fs/ext4/ext4_jbd2.h
@@ -515,6 +515,8 @@ struct ext4_tcred_obj {
 #define EXT4_TCO_XATTR_OLD	0x02	/* old xattr block counted */
 #define EXT4_TCO_ORPHAN		0x04	/* orphan list update counted */
 #define EXT4_TCO_QUOTA(type)	(0x10 << (type)) /* held entry counted */
+#define EXT4_TCO_NEW		0x80	/* ext4_tcred_once(): new inode declared */
+#define EXT4_TCO_USER		0x100	/* first flag for other callers */
 
 struct ext4_tcred_qid {
 	u32	etq_id;
@@ -535,6 +537,7 @@ struct ext4_tcred {
 	struct ext4_tcred_obj	*etc_objs;	/* etc_iobjs or allocated */
 	unsigned short		 etc_nqids;
 	bool			 etc_nogrow;	/* table could not grow */
+	const void		*etc_new_key;	/* key of inode being created */
 	struct ext4_tcred_obj	 etc_iobjs[EXT4_TCRED_OBJS];
 	struct ext4_tcred_qid	 etc_qids[EXT4_TCRED_QIDS];
 };
@@ -546,6 +549,8 @@ unsigned int ext4_tcred_groups(struct ext4_tcred *tc, unsigned int bbitmaps,
 			       unsigned int ibitmaps, unsigned int gdescs);
 unsigned int ext4_tcred_inode(struct ext4_tcred *tc, const void *key,
 			      struct inode *inode);
+bool ext4_tcred_once(struct ext4_tcred *tc, const void *key,
+		     struct inode *inode, unsigned int flag);
 unsigned int ext4_tcred_inode_alloc(struct ext4_tcred *tc, const void *key);
 unsigned int ext4_tcred_orphan(struct ext4_tcred *tc, const void *key,
 			       struct inode *inode);
@@ -569,6 +574,8 @@ unsigned int __ext4_tcred_xattr_set(struct ext4_tcred *tc, const void *key,
 unsigned int ext4_tcred_xattr_set(struct ext4_tcred *tc, const void *key,
 				  struct inode *inode, size_t value_len,
 				  bool is_create);
+unsigned int ext4_tcred_dir_add(struct ext4_tcred *tc, const void *key,
+				struct inode *dir);
 
 static inline unsigned int ext4_tcred_total(const struct ext4_tcred *tc)
 {
diff --git a/fs/ext4/ext4_tcred-test.c b/fs/ext4/ext4_tcred-test.c
index 826132032d..dac8eab4ce 100644
--- a/fs/ext4/ext4_tcred-test.c
+++ b/fs/ext4/ext4_tcred-test.c
@@ -603,6 +603,59 @@ static void tcred_test_xattr_set_quota(struct kunit *test)
 }
 #endif
 
+/* a change made once per object, whatever the number of declarations */
+static void tcred_test_once(struct kunit *test)
+{
+	struct tcred_test_ctx *ctx = test->priv;
+	struct ext4_tcred tc;
+	int key;
+
+	ext4_tcred_init(&tc, ctx->sb);
+	KUNIT_EXPECT_TRUE(test, ext4_tcred_once(&tc, &key, NULL,
+						EXT4_TCO_USER));
+	KUNIT_EXPECT_FALSE(test, ext4_tcred_once(&tc, &key, NULL,
+						 EXT4_TCO_USER));
+	KUNIT_EXPECT_TRUE(test, ext4_tcred_once(&tc, &key, NULL,
+						EXT4_TCO_USER << 1));
+	/* an object that cannot be tracked is declared every time */
+	KUNIT_EXPECT_TRUE(test, ext4_tcred_once(&tc, NULL, NULL,
+						EXT4_TCO_USER));
+	KUNIT_EXPECT_TRUE(test, ext4_tcred_once(&tc, NULL, NULL,
+						EXT4_TCO_USER));
+	KUNIT_EXPECT_EQ(test, ext4_tcred_total(&tc), 1U);
+	ext4_tcred_fini(&tc);
+}
+
+/*
+ * A new directory block (inode, block, tree, bitmaps and descriptors)
+ * and the split of each htree level.
+ */
+static void tcred_test_dir_add(struct kunit *test)
+{
+	struct tcred_test_ctx *ctx = test->priv;
+	struct inode *d = tcred_test_inode(test, 12, S_IFDIR | 0755);
+	struct ext4_tcred tc;
+	int key;
+
+	ext4_tcred_init(&tc, ctx->sb);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_dir_add(&tc, NULL, d),
+			1U + 1U + 11U + 2 * 2 + 4U);
+	ext4_tcred_fini(&tc);
+
+	ext4_set_feature_largedir(ctx->sb);
+	ext4_tcred_init(&tc, ctx->sb);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_dir_add(&tc, NULL, d),
+			1U + 1U + 11U + 2 * 3 + 6U);
+	ext4_tcred_fini(&tc);
+	ext4_clear_feature_largedir(ctx->sb);
+
+	/* a directory created in the handle */
+	ext4_tcred_init(&tc, ctx->sb);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_dir_add(&tc, &key, NULL),
+			1U + 1U + 2U + 2 * 2 + 4U);
+	ext4_tcred_fini(&tc);
+}
+
 static struct kunit_case tcred_test_cases[] = {
 	KUNIT_CASE(tcred_test_init_sb),
 	KUNIT_CASE(tcred_test_blocks_saturate),
@@ -629,6 +682,8 @@ static struct kunit_case tcred_test_cases[] = {
 	KUNIT_CASE(tcred_test_inode_alloc),
 	KUNIT_CASE(tcred_test_xattr_set),
 	KUNIT_CASE(tcred_test_xattr_set_ea_inode),
+	KUNIT_CASE(tcred_test_once),
+	KUNIT_CASE(tcred_test_dir_add),
 	{}
 };
 
diff --git a/fs/ext4/ext4_tcred.c b/fs/ext4/ext4_tcred.c
index ca6d94d977..dc4fd49389 100644
--- a/fs/ext4/ext4_tcred.c
+++ b/fs/ext4/ext4_tcred.c
@@ -241,6 +241,39 @@ unsigned int ext4_tcred_inode(struct ext4_tcred *tc, const void *key,
 }
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_tcred_inode);
 
+/**
+ * ext4_tcred_once() - check for a repeated declaration on an object
+ * @tc: declaration context
+ * @key: object identity, or NULL to use @inode
+ * @inode: the inode, or NULL if it is allocated in this handle
+ * @flag: caller's flag for the change, EXT4_TCO_USER or above
+ *
+ * For a change that modifies the same blocks however often it is made
+ * to an object in one handle, so that the caller declares it only the
+ * first time.
+ *
+ * Return: true the first time @flag is seen for the object, and always
+ * if the object cannot be tracked
+ */
+bool ext4_tcred_once(struct ext4_tcred *tc, const void *key,
+		     struct inode *inode, unsigned int flag)
+{
+	struct ext4_tcred_obj *to;
+
+	/* the flags below EXT4_TCO_NEW mark what the context counted */
+	if (WARN_ON_ONCE(flag < EXT4_TCO_NEW))
+		return true;
+	to = ext4_tcred_obj(tc, key, inode);
+	if (!to)
+		return true;
+	if (to->eto_flags & flag)
+		return false;
+	to->eto_flags |= flag;
+
+	return true;
+}
+EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_tcred_once);
+
 /**
  * ext4_tcred_inode_alloc() - declare the allocation of a new inode
  * @tc: declaration context
@@ -793,3 +826,32 @@ unsigned int ext4_tcred_xattr_set(struct ext4_tcred *tc, const void *key,
 }
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_tcred_xattr_set);
 
+/**
+ * ext4_tcred_dir_add() - declare adding a directory entry
+ * @tc: declaration context
+ * @key: object identity, or NULL to use @dir
+ * @dir: the directory, or NULL if it is created in this handle
+ *
+ * Counts a new directory block with its mapping and the directory
+ * owner's quota for it, and for an htree directory the split of every
+ * index level (old and new index block, bitmap and descriptor, as
+ * EXT4_INDEX_EXTRA_TRANS_BLOCKS).  The quota of a new directory is
+ * declared by the caller.
+ *
+ * Return: credits added
+ */
+unsigned int ext4_tcred_dir_add(struct ext4_tcred *tc, const void *key,
+				struct inode *dir)
+{
+	unsigned int levels = ext4_dir_htree_level(tc->etc_sb);
+	unsigned int credits = ext4_tcred_map(tc, key, dir, 1, 1, 1);
+
+	if (dir)
+		credits += ext4_tcred_quota_ids(tc, ext4_tcred_obj(tc, key, dir),
+						dir, EXT4_TCRED_QUOTA_UPDATE);
+
+	return credits + ext4_tcred_blocks(tc, 2 * levels) +
+	       ext4_tcred_groups(tc, levels, 0, levels);
+}
+EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_tcred_dir_add);
+
diff --git a/fs/ext4/ialloc.c b/fs/ext4/ialloc.c
index 3f24063d50..c43ea04913 100644
--- a/fs/ext4/ialloc.c
+++ b/fs/ext4/ialloc.c
@@ -988,6 +988,58 @@ static int ext4_xattr_credits_for_new_inode(struct inode *dir, mode_t mode,
 	return nblocks;
 }
 
+/*
+ * Declare the allocation of @inode, its owner's quota, the xattrs set
+ * at creation, as ext4_xattr_credits_for_new_inode() counts them, and
+ * the orphan list entry that the error paths add.  @inode has its ids
+ * and dquots, but no inode number or blocks yet.  The caller names the
+ * new inode with etc_new_key in its own declarations, and a retry with
+ * the same context and key declares nothing more.
+ */
+static int ext4_tcred_new_inode(struct ext4_tcred *tc, struct inode *dir,
+				struct inode *inode, mode_t mode, bool encrypt)
+{
+	const void *key = tc->etc_new_key;
+	int type;
+
+	if (WARN_ON_ONCE(!key))
+		key = inode;
+	if (!ext4_tcred_once(tc, key, NULL, EXT4_TCO_NEW))
+		return 0;
+	ext4_tcred_inode_alloc(tc, key);
+	ext4_tcred_orphan(tc, key, NULL);
+	for (type = 0; type < EXT4_MAXQUOTAS; type++)
+		ext4_tcred_quota_obj(tc, key, inode, type);
+#ifdef CONFIG_EXT4_FS_POSIX_ACL
+	{
+		struct posix_acl *p = get_inode_acl(dir, ACL_TYPE_DEFAULT);
+
+		if (IS_ERR(p))
+			return PTR_ERR(p);
+		if (p) {
+			size_t acl_size = ext4_acl_size(p->a_count);
+
+			ext4_tcred_xattr_set(tc, key, inode, acl_size, true);
+			if (S_ISDIR(mode))
+				ext4_tcred_xattr_set(tc, key, inode, acl_size,
+						     true);
+			posix_acl_release(p);
+		}
+	}
+#endif
+#ifdef CONFIG_SECURITY
+	/* security xattrs are assumed to be at most 1KiB */
+	ext4_tcred_xattr_set(tc, key, inode, 1024, true);
+#ifdef CONFIG_INTEGRITY
+	ext4_tcred_xattr_set(tc, key, inode, 1024, true);
+#endif
+#endif
+	if (encrypt)
+		ext4_tcred_xattr_set(tc, key, inode,
+				     FSCRYPT_SET_CONTEXT_MAX_SIZE, true);
+	return 0;
+}
+
 /*
  * There are two policies for allocating an inode.  If the new inode is
  * a directory, then a forward search is made for a block group with both
@@ -1003,7 +1055,7 @@ struct inode *__ext4_new_inode(const struct mnt_idmap *idmap,
 			       umode_t mode, const struct qstr *qstr,
 			       __u32 goal, uid_t *owner, __u32 i_flags,
 			       int handle_type, unsigned int line_no,
-			       int nblocks)
+			       int nblocks, struct ext4_tcred *tc)
 {
 	struct super_block *sb;
 	struct buffer_head *inode_bitmap_bh = NULL;
@@ -1023,7 +1075,7 @@ struct inode *__ext4_new_inode(const struct mnt_idmap *idmap,
 
 	KUNIT_STATIC_STUB_REDIRECT(__ext4_new_inode, idmap, handle, dir, mode,
 				   qstr, goal, owner, i_flags, handle_type,
-				   line_no, nblocks);
+				   line_no, nblocks, tc);
 
 	/* Cannot create files in a deleted directory */
 	if (!dir || !dir->i_nlink)
@@ -1078,13 +1130,22 @@ struct inode *__ext4_new_inode(const struct mnt_idmap *idmap,
 		goto out;
 
 	if (!handle && sbi->s_journal && !(i_flags & EXT4_EA_INODE_FL)) {
-		ret2 = ext4_xattr_credits_for_new_inode(dir, mode, encrypt);
+		if (tc)
+			ret2 = ext4_tcred_new_inode(tc, dir, inode, mode,
+						    encrypt);
+		else
+			ret2 = ext4_xattr_credits_for_new_inode(dir, mode,
+								encrypt);
 		if (ret2 < 0) {
 			err = ret2;
 			goto out;
 		}
-		nblocks += ret2;
+		if (!tc)
+			nblocks += ret2;
 	}
+	/* also without a journal, where the handle needs a nonzero count */
+	if (tc && !handle)
+		nblocks = ext4_tcred_total(tc);
 
 	if (!goal)
 		goal = sbi->s_inode_goal;
diff --git a/fs/ext4/migrate-test.c b/fs/ext4/migrate-test.c
index 5a616827e7..26585260c4 100644
--- a/fs/ext4/migrate-test.c
+++ b/fs/ext4/migrate-test.c
@@ -329,7 +329,8 @@ static struct inode *migrate_new_inode_stub(const struct mnt_idmap *idmap,
 					    const struct qstr *qstr,
 					    __u32 goal, uid_t *owner,
 					    __u32 i_flags, int handle_type,
-					    unsigned int line_no, int nblocks)
+					    unsigned int line_no, int nblocks,
+					    struct ext4_tcred *tc)
 {
 	struct kunit *test = active_migrate_test;
 	struct migrate_test_ctx *ctx;
diff --git a/fs/ext4/namei.c b/fs/ext4/namei.c
index b2753daad4..fe41023e0a 100644
--- a/fs/ext4/namei.c
+++ b/fs/ext4/namei.c
@@ -2664,22 +2664,37 @@ static int ext4_add_nondir(handle_t *handle,
  * If the create succeeds, we fill in the inode information
  * with d_instantiate().
  */
+/*
+ * Declare the credits to add a new inode named @dentry to @dir: the new
+ * directory entry and its quota charge.  __ext4_new_inode() declares the
+ * inode itself, its quota and its initial xattrs, under @dentry as key.
+ */
+static void ext4_tcred_new_entry(struct ext4_tcred *tc, struct inode *dir,
+				 struct dentry *dentry)
+{
+	ext4_tcred_init(tc, dir->i_sb);
+	tc->etc_new_key = dentry;
+	ext4_tcred_dir_add(tc, NULL, dir);
+}
+
 static int ext4_create(const struct mnt_idmap *idmap, struct inode *dir,
 		       struct dentry *dentry, umode_t mode)
 {
+	struct ext4_tcred tc;
 	handle_t *handle;
 	struct inode *inode;
-	int err, credits, retries = 0;
+	int err, retries = 0;
 
 	err = dquot_initialize(dir);
 	if (err)
 		return err;
 
-	credits = (EXT4_DATA_TRANS_BLOCKS(dir->i_sb) +
-		   EXT4_INDEX_EXTRA_TRANS_BLOCKS + 3);
 retry:
-	inode = ext4_new_inode_start_handle(idmap, dir, mode, &dentry->d_name,
-					    0, NULL, EXT4_HT_DIR, credits);
+	ext4_tcred_new_entry(&tc, dir, dentry);
+	inode = ext4_new_inode_start_handle_tc(idmap, dir, mode,
+					       &dentry->d_name,
+					       EXT4_HT_DIR, &tc);
+	ext4_tcred_fini(&tc);
 	handle = ext4_journal_current_handle();
 	err = PTR_ERR(inode);
 	if (!IS_ERR(inode)) {
@@ -2702,19 +2717,21 @@ static int ext4_create(const struct mnt_idmap *idmap, struct inode *dir,
 static int ext4_mknod(const struct mnt_idmap *idmap, struct inode *dir,
 		      struct dentry *dentry, umode_t mode, dev_t rdev)
 {
+	struct ext4_tcred tc;
 	handle_t *handle;
 	struct inode *inode;
-	int err, credits, retries = 0;
+	int err, retries = 0;
 
 	err = dquot_initialize(dir);
 	if (err)
 		return err;
 
-	credits = (EXT4_DATA_TRANS_BLOCKS(dir->i_sb) +
-		   EXT4_INDEX_EXTRA_TRANS_BLOCKS + 3);
 retry:
-	inode = ext4_new_inode_start_handle(idmap, dir, mode, &dentry->d_name,
-					    0, NULL, EXT4_HT_DIR, credits);
+	ext4_tcred_new_entry(&tc, dir, dentry);
+	inode = ext4_new_inode_start_handle_tc(idmap, dir, mode,
+					       &dentry->d_name,
+					       EXT4_HT_DIR, &tc);
+	ext4_tcred_fini(&tc);
 	handle = ext4_journal_current_handle();
 	err = PTR_ERR(inode);
 	if (!IS_ERR(inode)) {
@@ -2736,6 +2753,7 @@ static int ext4_mknod(const struct mnt_idmap *idmap, struct inode *dir,
 static int ext4_tmpfile(const struct mnt_idmap *idmap, struct inode *dir,
 			struct file *file, umode_t mode)
 {
+	struct ext4_tcred tc;
 	handle_t *handle;
 	struct inode *inode;
 	int err, retries = 0;
@@ -2745,11 +2763,12 @@ static int ext4_tmpfile(const struct mnt_idmap *idmap, struct inode *dir,
 		return err;
 
 retry:
-	inode = ext4_new_inode_start_handle(idmap, dir, mode,
-					    NULL, 0, NULL,
-					    EXT4_HT_DIR,
-			EXT4_MAXQUOTAS_TRANS_BLOCKS(dir->i_sb) +
-			  4 + EXT4_XATTR_TRANS_BLOCKS);
+	/* __ext4_new_inode() declares the inode and its orphan record */
+	ext4_tcred_init(&tc, dir->i_sb);
+	tc.etc_new_key = file;
+	inode = ext4_new_inode_start_handle_tc(idmap, dir, mode, NULL,
+					       EXT4_HT_DIR, &tc);
+	ext4_tcred_fini(&tc);
 	handle = ext4_journal_current_handle();
 	err = PTR_ERR(inode);
 	if (!IS_ERR(inode)) {
@@ -2851,9 +2870,10 @@ EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_init_new_dir);
 static struct dentry *ext4_mkdir(const struct mnt_idmap *idmap, struct inode *dir,
 				 struct dentry *dentry, umode_t mode)
 {
+	struct ext4_tcred tc;
 	handle_t *handle;
 	struct inode *inode;
-	int err, err2 = 0, credits, retries = 0;
+	int err, err2 = 0, retries = 0;
 
 	if (EXT4_DIR_LINK_MAX(dir))
 		return ERR_PTR(-EMLINK);
@@ -2862,12 +2882,14 @@ static struct dentry *ext4_mkdir(const struct mnt_idmap *idmap, struct inode *di
 	if (err)
 		return ERR_PTR(err);
 
-	credits = (EXT4_DATA_TRANS_BLOCKS(dir->i_sb) +
-		   EXT4_INDEX_EXTRA_TRANS_BLOCKS + 3);
 retry:
-	inode = ext4_new_inode_start_handle(idmap, dir, mode,
-					    &dentry->d_name,
-					    0, NULL, EXT4_HT_DIR, credits);
+	ext4_tcred_new_entry(&tc, dir, dentry);
+	/* the new directory's first block */
+	ext4_tcred_map(&tc, dentry, NULL, 1, 1, 1);
+	inode = ext4_new_inode_start_handle_tc(idmap, dir, mode,
+					       &dentry->d_name,
+					       EXT4_HT_DIR, &tc);
+	ext4_tcred_fini(&tc);
 	handle = ext4_journal_current_handle();
 	err = PTR_ERR(inode);
 	if (IS_ERR(inode))
@@ -3220,10 +3242,10 @@ static int ext4_init_symlink_block(handle_t *handle, struct inode *inode,
 static int ext4_symlink(const struct mnt_idmap *idmap, struct inode *dir,
 			struct dentry *dentry, const char *symname)
 {
+	struct ext4_tcred tc;
 	handle_t *handle;
 	struct inode *inode;
 	int err, len = strlen(symname);
-	int credits;
 	struct fscrypt_str disk_link;
 	int retries = 0;
 
@@ -3240,18 +3262,16 @@ static int ext4_symlink(const struct mnt_idmap *idmap, struct inode *dir,
 	if (err)
 		return err;
 
-	/*
-	 * EXT4_INDEX_EXTRA_TRANS_BLOCKS for addition of entry into the
-	 * directory. +3 for inode, inode bitmap, group descriptor allocation.
-	 * EXT4_DATA_TRANS_BLOCKS for the data block allocation and
-	 * modification.
-	 */
-	credits = EXT4_DATA_TRANS_BLOCKS(dir->i_sb) +
-		  EXT4_INDEX_EXTRA_TRANS_BLOCKS + 3;
 retry:
-	inode = ext4_new_inode_start_handle(idmap, dir, S_IFLNK|S_IRWXUGO,
-					    &dentry->d_name, 0, NULL,
-					    EXT4_HT_DIR, credits);
+	ext4_tcred_new_entry(&tc, dir, dentry);
+	/* the block of a slow symlink */
+	if (disk_link.len > EXT4_N_BLOCKS * 4)
+		ext4_tcred_map(&tc, dentry, NULL, 1, 1, 1);
+	inode = ext4_new_inode_start_handle_tc(idmap, dir,
+					       S_IFLNK | S_IRWXUGO,
+					       &dentry->d_name,
+					       EXT4_HT_DIR, &tc);
+	ext4_tcred_fini(&tc);
 	handle = ext4_journal_current_handle();
 	if (IS_ERR(inode)) {
 		if (handle)
diff --git a/fs/ext4/xattr-test.c b/fs/ext4/xattr-test.c
index 0e85595132..2626fba488 100644
--- a/fs/ext4/xattr-test.c
+++ b/fs/ext4/xattr-test.c
@@ -405,7 +405,8 @@ static struct inode *__ext4_new_inode_stub(const struct mnt_idmap *idmap,
 					   const struct qstr *qstr,
 					   __u32 goal, uid_t *owner,
 					   __u32 i_flags, int handle_type,
-					   unsigned int line_no, int nblocks)
+					   unsigned int line_no, int nblocks,
+					   struct ext4_tcred *tc)
 {
 	struct kunit *test = kunit_get_current_test();
 	struct xattr_test_ctx *ctx = test->priv;
-- 
2.43.0

