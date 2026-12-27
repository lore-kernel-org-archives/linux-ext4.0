Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798359316;
	b=f5WQCj6tsTzL6ZvhnwrBOjibz+RyAf6TxK9UHSbLzhE4sRCFxj6ubMzn6LgJ9CHXT5xt
	 ABqhjeS1VNVebzUIZzqO9pWnR74oFTCkGhfe5wUoiJ67z77nd6ixdied9ZbRs9lIBn49P
	 XQ0vxg63/PBEpEBrERU0WycpXNGu4RF6LgPixxz8+iwdjaYYRu/jkaMVoF96ut+1IWcXR
	 h5nmARJ/GLv4hNIiRzoV5vZJOD8GbCoGhVyno1MQ8bmTLEWYmEbhZ4za+wE02tzc91k/J
	 h/UItg+dJ0HfFGq7ik9YQPLDhPZPKDg4t84v20sSbgwJ9KRnFVni5ODNwY1vb2i53yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798359316;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=w+FJLbmsUB4DZYDnUI7GaAqvL2GT3D2Buh0iTSkRUjc=;
	b=Y/+Cr3y26jUTHosOUA91eQxsVmLWMbObbrOxcN4OzW6fUjnH4fAKbaJnX4TuC5SoVfCY
	 jtFZCODazxhWufmMh1t3DjU15Y6vKzZCtpDkNgDGu4WCvSE+U7jD80GrZfyM0JU5NyNQD
	 GL3JPVgCiN6wEFb4sV0VwzsGOzvQy5WrbF1xwLze+9+/0wr3aSxtptZKwbz+Y4HqJ797J
	 39tqwbq/MsHA9OgiPWPa7neQKjI4cCR44dKOW2Uy9PU2EUyUpt340fXhp/aE9v3yc5Kjl
	 qoJzGagJCQVk0+RkyGYVsjmc16d/urWv1FR1+x4AP1ZI1ms2UsPJEOXREdA3hwzoODg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=njh89Opb;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2CB4606A32A;
	Sun, 27 Dec 2026 08:15:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2CB4606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=njh89Opb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=w+
	FJLbmsUB4DZYDnUI7GaAqvL2GT3D2Buh0iTSkRUjc=; b=njh89Opb0iDHOwlJWW
	oZi8I9fipi/NyoihbCi9kcB5aivHx5kSemVhksSRuJ4MQDy2jr82QDjplP+HO01n
	BcnqdC1e1igdKS1xm6SKIhDVHfW0hrtzQdR/1XcUitjS16YHS5gcBxgUEKywzmxc
	mCMe2eaBc1eE+yP9dlDU3IH4I=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wDnD5rwyDBr_xbPQg--.14746S2;
	Sun, 27 Dec 2026 16:14:41 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: tytso@mit.edu
Cc: adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	jack@suse.cz,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	linux-ext4@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ext4: persist feature state when enabling features online
Date: Sun, 27 Dec 2026 08:14:40 +0000
Message-Id: <20261227081440.3016454-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wDnD5rwyDBr_xbPQg--.14746S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxKw1fZw48XFyxWry7JF4fZrb_yoWfKF13pF
	4Fv3Wqyrsaqw1fCanrXr4rX3Wayr10kayUGryIkw1Yvr1UKFy3AF97KFn5ZF1DXay3XFs2
	93s0va1YgwnrX37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jOHUDUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8hFVY2swyPFnhQAA3V


EXT4_IOC_SET_TUNE_SB_PARAM can enable DIR_INDEX while ext4 is mounted.
The validation path initializes the hash seed and algorithm in memory, but
the superblock update only persists the default hash algorithm.  The seed
and hash signedness remain unset on disk, so a later mount can use different
hash parameters from those used to create indexed directories.

The ioctl can also enable EA_INODE without metadata_csum.  In that case the
in-memory checksum seed is not initialized as it is during mount, so EA
inode hashes created before unmount do not match the seed selected after
remount.  EA_INODE is also incompatible with filesystems created by Hurd.

Initialize DIR_INDEX hash state in the superblock update callback, after
write access has been obtained, and persist the seed, signedness, and default
algorithm used by the running filesystem.  Initialize the EA inode checksum
seed from the UUID when neither metadata_csum nor csum_seed is enabled, so
it matches the value selected on the next mount.  Reject EA_INODE on Hurd
filesystems.  Keep validation free of live-state changes when the ioctl is
rejected before the superblock update.

Add KUnit coverage for the persisted directory hash state, EA inode seed
initialization, validation side effects, and Hurd incompatibility.

Fixes: 04a91570ac67 ("ext4: implemet new ioctls to set and get superblock parameters")
Cc: stable@vger.kernel.org

Tested: build of fs/ext4/ioctl.o and fs/ext4/ioctl-test.o.
Signed-off-by: Shawn Shao <shawnq1@163.com>

---
 fs/ext4/ioctl-test.c | 39 ++++++++++++++++++++++++-----
 fs/ext4/ioctl.c      | 71 ++++++++++++++++++++++++++++++++++------------------
 2 files changed, 79 insertions(+), 31 deletions(-)

diff --git a/fs/ext4/ioctl-test.c b/fs/ext4/ioctl-test.c
index 8cdb4f7dd639b..ad40742268d1e 100644
--- a/fs/ext4/ioctl-test.c
+++ b/fs/ext4/ioctl-test.c
@@ -558,6 +558,9 @@ static void test_sb_callbacks_and_setparams(struct kunit *test)
 	params.set_feature_compat_mask = EXT4_FEATURE_COMPAT_DIR_INDEX;
 	params.set_feature_incompat_mask = EXT4_FEATURE_INCOMPAT_CSUM_SEED;
 	params.set_feature_ro_compat_mask = EXT4_FEATURE_RO_COMPAT_PROJECT;
+	memset(sbi->s_hash_seed, 0, sizeof(sbi->s_hash_seed));
+	sbi->s_hash_unsigned = 0;
+	es->s_flags = 0;
 
 	ext4_sb_setparams_test(sbi, es, &params);
 
@@ -571,8 +574,13 @@ static void test_sb_callbacks_and_setparams(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, ext4_get_resgid(es), 0x87654321U);
 	KUNIT_EXPECT_EQ(test, le32_to_cpu(es->s_default_mount_opts),
 			(u32)(EXT4_DEFM_ACL | EXT4_DEFM_XATTR_USER));
-	/* EDIT_FEATURES + DIR_INDEX overrides s_def_hash_version from sbi */
+	/* EDIT_FEATURES + DIR_INDEX persists the hash state used in memory. */
 	KUNIT_EXPECT_EQ(test, es->s_def_hash_version, DX_HASH_TEA);
+	for (i = 0; i < 4; i++)
+		KUNIT_EXPECT_EQ(test, le32_to_cpu(es->s_hash_seed[i]),
+				sbi->s_hash_seed[i]);
+	KUNIT_EXPECT_NE(test, le32_to_cpu(es->s_flags) &
+			(EXT2_FLAGS_UNSIGNED_HASH | EXT2_FLAGS_SIGNED_HASH), 0U);
 	KUNIT_EXPECT_EQ(test, le16_to_cpu(es->s_raid_stride), 16);
 	KUNIT_EXPECT_EQ(test, le32_to_cpu(es->s_raid_stripe_width), 128U);
 	KUNIT_EXPECT_EQ(test, le16_to_cpu(es->s_encoding), EXT4_ENC_UTF8_12_1);
@@ -591,6 +599,17 @@ static void test_sb_callbacks_and_setparams(struct kunit *test)
 			le32_to_cpu(es->s_feature_ro_compat) &
 			EXT4_FEATURE_RO_COMPAT_PROJECT, 0U);
 	KUNIT_EXPECT_NE(test, le16_to_cpu(es->s_state) & EXT4_ERROR_FS, 0);
+
+	/* Enabling EA_INODE initializes the seed used again on the next mount. */
+	memset(&params, 0, sizeof(params));
+	es->s_feature_ro_compat = 0;
+	es->s_feature_incompat = 0;
+	sbi->s_csum_seed = 0;
+	params.set_flags = EXT4_TUNE_FL_EDIT_FEATURES;
+	params.set_feature_incompat_mask = EXT4_FEATURE_INCOMPAT_EA_INODE;
+	ext4_sb_setparams_test(sbi, es, &params);
+	KUNIT_EXPECT_EQ(test, sbi->s_csum_seed,
+			ext4_chksum(~0, es->s_uuid, sizeof(es->s_uuid)));
 }
 
 /*
@@ -605,7 +624,6 @@ static void test_validate_tune_sb_params(struct kunit *test)
 	struct ext4_sb_info *sbi = &ctx->sbi;
 	struct ext4_super_block *es = ctx->es;
 	struct ext4_tune_sb_params params;
-	uuid_t uu;
 
 	/* Unterminated mount_opts -> -E2BIG */
 	memset(&params, 0, sizeof(params));
@@ -664,7 +682,7 @@ static void test_validate_tune_sb_params(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, ext4_validate_tune_sb_params_test(sb, &params),
 			-EOPNOTSUPP);
 
-	/* Enabling DIR_INDEX via FEATURES initializes hash seed & default alg */
+	/* Enabling DIR_INDEX validates without changing live hash state. */
 	memset(sbi->s_hash_seed, 0, sizeof(sbi->s_hash_seed));
 	sbi->s_def_hash_version = 0;
 	memset(&params, 0, sizeof(params));
@@ -682,9 +700,18 @@ static void test_validate_tune_sb_params(struct kunit *test)
 			(u32)EXT4_FEATURE_COMPAT_DIR_INDEX);
 	KUNIT_EXPECT_EQ(test, params.set_feature_ro_compat_mask,
 			(u32)EXT4_FEATURE_RO_COMPAT_DIR_NLINK);
-	memcpy(&uu, sbi->s_hash_seed, UUID_SIZE);
-	KUNIT_EXPECT_FALSE(test, uuid_is_null(&uu));
-	KUNIT_EXPECT_EQ(test, sbi->s_def_hash_version, DX_HASH_HALF_MD4);
+	KUNIT_EXPECT_EQ(test, sbi->s_hash_seed[0], 0U);
+	KUNIT_EXPECT_EQ(test, sbi->s_def_hash_version, 0);
+
+	/* EA_INODE is supported online except for Hurd filesystems. */
+	memset(&params, 0, sizeof(params));
+	params.set_flags = EXT4_TUNE_FL_EDIT_FEATURES;
+	params.set_feature_incompat_mask = EXT4_FEATURE_INCOMPAT_EA_INODE;
+	KUNIT_EXPECT_EQ(test, ext4_validate_tune_sb_params_test(sb, &params), 0);
+	es->s_creator_os = cpu_to_le32(EXT4_OS_HURD);
+	KUNIT_EXPECT_EQ(test, ext4_validate_tune_sb_params_test(sb, &params),
+			-EOPNOTSUPP);
+	es->s_creator_os = cpu_to_le32(EXT4_OS_LINUX);
 
 	/* Encoding without CASEFOLD -> -EINVAL; with CASEFOLD -> UTF8_12_1 */
 	memset(&params, 0, sizeof(params));
diff --git a/fs/ext4/ioctl.c b/fs/ext4/ioctl.c
index d60a48bf77070..11dc60d3dd6a8 100644
--- a/fs/ext4/ioctl.c
+++ b/fs/ext4/ioctl.c
@@ -1381,6 +1381,48 @@ static void ext4_sb_setparams(struct ext4_sb_info *sbi,
 	if (params->set_flags & EXT4_TUNE_FL_MOUNT_OPTS)
 		strscpy_pad(es->s_mount_opts, params->mount_opts);
 	if (params->set_flags & EXT4_TUNE_FL_EDIT_FEATURES) {
+		if (params->set_feature_compat_mask &
+		    EXT4_FEATURE_COMPAT_DIR_INDEX) {
+			uuid_t uu;
+			int i;
+
+			memcpy(&uu, sbi->s_hash_seed, UUID_SIZE);
+			if (uuid_is_null(&uu))
+				generate_random_uuid((char *)&sbi->s_hash_seed);
+			if (params->set_flags & EXT4_TUNE_FL_DEF_HASH_ALG)
+				sbi->s_def_hash_version = params->def_hash_alg;
+			else if (!sbi->s_def_hash_version)
+				sbi->s_def_hash_version = DX_HASH_HALF_MD4;
+
+			if (le32_to_cpu(es->s_flags) & EXT2_FLAGS_UNSIGNED_HASH) {
+				sbi->s_hash_unsigned = 3;
+			} else if (le32_to_cpu(es->s_flags) &
+				   EXT2_FLAGS_SIGNED_HASH) {
+				sbi->s_hash_unsigned = 0;
+			} else {
+#ifdef __CHAR_UNSIGNED__
+				es->s_flags |= cpu_to_le32(EXT2_FLAGS_UNSIGNED_HASH);
+				sbi->s_hash_unsigned = 3;
+#else
+				es->s_flags |= cpu_to_le32(EXT2_FLAGS_SIGNED_HASH);
+				sbi->s_hash_unsigned = 0;
+#endif
+			}
+			for (i = 0; i < 4; i++)
+				es->s_hash_seed[i] = cpu_to_le32(sbi->s_hash_seed[i]);
+			es->s_def_hash_version = sbi->s_def_hash_version;
+		}
+		if (params->set_feature_incompat_mask &
+		    EXT4_FEATURE_INCOMPAT_EA_INODE) {
+			u32 metadata_csum = le32_to_cpu(es->s_feature_ro_compat) &
+					    EXT4_FEATURE_RO_COMPAT_METADATA_CSUM;
+			u32 csum_seed = le32_to_cpu(es->s_feature_incompat) &
+					EXT4_FEATURE_INCOMPAT_CSUM_SEED;
+
+			if (!metadata_csum && !csum_seed)
+				sbi->s_csum_seed = ext4_chksum(~0, es->s_uuid,
+							       sizeof(es->s_uuid));
+		}
 		es->s_feature_compat |=
 			cpu_to_le32(params->set_feature_compat_mask);
 		es->s_feature_incompat |=
@@ -1393,9 +1435,6 @@ static void ext4_sb_setparams(struct ext4_sb_info *sbi,
 			~cpu_to_le32(params->clear_feature_incompat_mask);
 		es->s_feature_ro_compat &=
 			~cpu_to_le32(params->clear_feature_ro_compat_mask);
-		if (params->set_feature_compat_mask &
-		    EXT4_FEATURE_COMPAT_DIR_INDEX)
-			es->s_def_hash_version = sbi->s_def_hash_version;
 		if (params->set_feature_incompat_mask &
 		    EXT4_FEATURE_INCOMPAT_CSUM_SEED)
 			es->s_checksum_seed = cpu_to_le32(sbi->s_csum_seed);
@@ -1495,28 +1534,10 @@ static int ext4_validate_tune_sb_params(struct super_block *sb,
 					EXT4_TUNE_FL_ENCODING_FLAGS;
 			}
 		}
-		if (params->set_feature_compat_mask &
-		    EXT4_FEATURE_COMPAT_DIR_INDEX) {
-			uuid_t uu;
-
-			memcpy(&uu, sbi->s_hash_seed, UUID_SIZE);
-			if (uuid_is_null(&uu))
-				generate_random_uuid((char *)&sbi->s_hash_seed);
-			if (params->set_flags & EXT4_TUNE_FL_DEF_HASH_ALG)
-				sbi->s_def_hash_version = params->def_hash_alg;
-			else if (sbi->s_def_hash_version == 0)
-				sbi->s_def_hash_version = DX_HASH_HALF_MD4;
-			if (!(es->s_flags &
-			      cpu_to_le32(EXT2_FLAGS_UNSIGNED_HASH)) &&
-			    !(es->s_flags &
-			      cpu_to_le32(EXT2_FLAGS_SIGNED_HASH))) {
-#ifdef __CHAR_UNSIGNED__
-				sbi->s_hash_unsigned = 3;
-#else
-				sbi->s_hash_unsigned = 0;
-#endif
-			}
-		}
+		if ((params->set_feature_incompat_mask &
+		     EXT4_FEATURE_INCOMPAT_EA_INODE) &&
+		    le32_to_cpu(es->s_creator_os) == EXT4_OS_HURD)
+			return -EOPNOTSUPP;
 	}
 	if (params->set_flags & EXT4_TUNE_FL_ENCODING) {
 		if (!enabling_casefold)
-- 
2.47.1

