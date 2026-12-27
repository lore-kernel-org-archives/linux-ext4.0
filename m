Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798365955;
	b=kppPw84qM6Tu05QRPuot3e35oitnIqHl+jswOqrUD18oR8OPoaXA/9Si/RNmXyk+PToo
	 CwKmYXDka1Z+Fa4jJ6IrgP+BWui/iRltw+Z0VGR8u/AtvBfbPSCQ7F/04X9hjqhFNxufc
	 FJV/ZviDEXqkPEpEwdG9BQ3dupnDLG+1cBiRzR5c1ZYNXaWrkc8EKG2DsVwH+q/RodINZ
	 XDySfgs/zSUdgNEvlzLzS7t8o1YKchPr+kSgxqu7RFXpZFQ6v6jSrDpk/1bAxX3vmaw6t
	 GSn80KY0ldVc4elGVqwMTO9ALl1Ssk4CGFw3oWwvyYXlBigmKdfqGybiWoOngoSBK5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798365955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WMEq8VZYgSxgMnxTRQgFIPOCCjy7O8TQ21+VgkBP03k=;
	b=MOIxBCSsMae15upqb/akCV/sGg3L1Swr04DzgdIjxcnvtG8VMdhf1BbJwick/nwiX9gG
	 erigWccDaqYnjNCrjqAKaVtJXjhXZ5K4aGg0ZVpC+CfjZ2/l0GhHlOXNZud1gZnBuZ+Xy
	 B+HNoglp12/bSOMbZgF5tPvI5mHvz1RlPcGyok3Cm542L2CkcBhjoqtL3XwMrBGynIb2L
	 bH00sr7XirWvf+Wl+d4K/lNHMrX3WvAgzPHRYHtW7k3gvo33xDowljIbKtWmfmhg0QX73
	 oXhbMgR/8NLEvq98pt5ng0kfz3FH9mBU6yx6gVrUSmeVZxEujCWxn1xMPOsoKGFFikA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=q6THobtA;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C425606A321
	for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 10:05:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C425606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=q6THobtA
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8dfd7870927so2604669b3a.1
        for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 02:05:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1798365955; x=1798970755; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WMEq8VZYgSxgMnxTRQgFIPOCCjy7O8TQ21+VgkBP03k=;
        b=q6THobtARBK+l0jvN1CUJhxFxEyWviYEak8XPW6nY2YMKbPFUVrmen/goloDzcMjtu
         aAJXcsNuJ00/HSZz9ieRoZtB+Q2w2Q76R5vNJBPQbxtTwQTKkOptkUQiA+VA25f3m7Wo
         Rf/fWBIyDd9ua0dUtDh1OnmNR9DkKQsf+P6NcAhon9Kqmkl63/IsOcOGyMvp64eyWmH+
         gJj6aZh1dZdz+8N6B+YMHQDsp8ERxKhJcLhAWv28+64fcnHa/PqSUjNnjXjVIQfjJYjQ
         +G2skmN6H3QmQIzJ7HFEIRM1nI5X0cBHa6pAr/JlLVXb46TowPkscGYR3ADSTo9yJ1PR
         Cmyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798365955; x=1798970755;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WMEq8VZYgSxgMnxTRQgFIPOCCjy7O8TQ21+VgkBP03k=;
        b=hATOWeHUz9osaGmei2L7oUrnMQLusk43DeYJUJp6eZnVQf9DkBGmxPxC7zoSDTvJz6
         xE69KEtPXcK4kcbedpKQggifjrTN0TwTGkeB2Jny2ocDVtSTCel6st3hSeAAfBZoaoKv
         EYRevr83iT2jd1fpgT4PBOLM5CyxNgjClGDaMFNGsJ0qZFIzA6iV8B6NxD5OUYelxMyI
         w/2cNzpueegwN6IBeOZMOS1bCJI0yhV1qwfnk7N7jTtUm2tNMy+d9uUh2laDHYDFjJY+
         xs5trd+pLVbZajj028Y5bRsV0nXhcxYW8zTOtZ16tkslp30Gc0qynjR/DpR/ww5Y1Xwd
         Njpw==
X-Gm-Message-State: AB4q+uGCZgX/h0rj2mbkeUao0iDH85bw2iy49zBSpNUgRRZmsQZiB/ss
	+CBadE4hS2TLBK6HHtsdwO0Tj6m2a1YMjvWPEYqkJeWGO+lqRBGZPDRmMf65zvji3urCm6SBtj+
	f05dpuGs=
X-Gm-Gg: AZFdTZfnYqwkQ8TY/XOloQFr74WhGnwtms+QMSXwQRu5zAr7mwCRziHpr+WH91JcexS
	t7w94o/uRcVIf2q5NFL8ywDWl56DgoDVwcGm36J8qwpmycHnTnqQldDejyi+jIUuXYsTI6O6wqc
	M/gnYwtz74RpIe2v3KPNWtqb1Gw8GSKHo7rCXs97uS5zC0x0VPRMuYvX4fwm4sdavwddy+kicXi
	+WpmSvPP8YpluAvSt6IUIOHJYVRql/h2tDARXTJ2RoWX7KwQt9jfEn2ChLpQrUk8SeGMZf8NxUT
	U64MJVGOxDJbzLLda4FN12OKMFQysLWGGwSO4PQyOPNCJWsrH+VuSys87Rqx7vvqFJXB6WCilUu
	DNVLDAp+934gDdk/qTVdYUKEBI9O0ZskpO0WvHwsT4YNJfBvyCRF752BBA3EE7NNbrsMeBBkiIs
	vba1yyZFGIZH5pUIl9gKQjYaUksJY/+QNbUR9uHPX2g2z2u2ll18iDmj06mDmkNXI02RuABcd7X
	otMwcswpT/Mf7HRRxDfZxUFlTOvvKPifi+rmhTY/xjaISQkJYNOUhCItD2PfAHiNlaQYQIcWejq
	5G6iQs3gMJPNDBXJbA84fDaPjDRZVd1S9gNH4IBTY0lwTL3TJtor8H3U3DVujy3gTBQqADPTIty
	UD5nf1vkJf9rUbXE=
X-Received: by 2002:a05:6a00:94d2:b0:8e4:6e7d:3555 with SMTP id d2e1a72fcca58-8f274dd339cmr13089481b3a.32.1798365954752;
        Sun, 27 Dec 2026 02:05:54 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbafsm17802871b3a.53.2026.12.27.02.05.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:05:54 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	jack@suse.cz,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com
Subject: [RFC PATCH v2 10/12] ext4: declare the credits of link, unlink and rmdir
Date: Sun, 27 Dec 2026 03:03:20 -0700
Message-ID: <20261227100543.692846-11-adilger@dilger.ca>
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

Add ext4_tcred_dir_del(), which declares removing a directory entry,
or rewriting one in place: the directory inode and the block holding
the entry.

Start the link, unlink and rmdir handles with declared credits.  The
inode whose last link is removed, or an O_TMPFILE inode that gets
its first link, also changes the orphan list.

Credits requested and blocks dirtied, measured as for chown:

  handle                 before   after   dirtied
  ------                 ------   -----   -------
  link                       41      27         3
  unlink, other links        28       5         3
  unlink, last link          28       6         4
  rmdir                      28       5         3

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 fs/ext4/ext4_jbd2.h       |  2 ++
 fs/ext4/ext4_tcred-test.c | 14 ++++++++++++++
 fs/ext4/ext4_tcred.c      | 17 +++++++++++++++++
 fs/ext4/namei.c           | 29 +++++++++++++++++++++++++----
 4 files changed, 58 insertions(+), 4 deletions(-)

diff --git a/fs/ext4/ext4_jbd2.h b/fs/ext4/ext4_jbd2.h
index d320371242..ff26fee7e8 100644
--- a/fs/ext4/ext4_jbd2.h
+++ b/fs/ext4/ext4_jbd2.h
@@ -576,6 +576,8 @@ unsigned int ext4_tcred_xattr_set(struct ext4_tcred *tc, const void *key,
 				  bool is_create);
 unsigned int ext4_tcred_dir_add(struct ext4_tcred *tc, const void *key,
 				struct inode *dir);
+unsigned int ext4_tcred_dir_del(struct ext4_tcred *tc, const void *key,
+				struct inode *dir);
 
 static inline unsigned int ext4_tcred_total(const struct ext4_tcred *tc)
 {
diff --git a/fs/ext4/ext4_tcred-test.c b/fs/ext4/ext4_tcred-test.c
index dac8eab4ce..85b2b373c3 100644
--- a/fs/ext4/ext4_tcred-test.c
+++ b/fs/ext4/ext4_tcred-test.c
@@ -656,6 +656,19 @@ static void tcred_test_dir_add(struct kunit *test)
 	ext4_tcred_fini(&tc);
 }
 
+/* the directory inode and the block of the entry */
+static void tcred_test_dir_del(struct kunit *test)
+{
+	struct tcred_test_ctx *ctx = test->priv;
+	struct inode *d = tcred_test_inode(test, 12, S_IFDIR | 0755);
+	struct ext4_tcred tc;
+
+	ext4_tcred_init(&tc, ctx->sb);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_dir_del(&tc, NULL, d), 2U);
+	KUNIT_EXPECT_EQ(test, ext4_tcred_dir_del(&tc, NULL, d), 1U);
+	ext4_tcred_fini(&tc);
+}
+
 static struct kunit_case tcred_test_cases[] = {
 	KUNIT_CASE(tcred_test_init_sb),
 	KUNIT_CASE(tcred_test_blocks_saturate),
@@ -684,6 +697,7 @@ static struct kunit_case tcred_test_cases[] = {
 	KUNIT_CASE(tcred_test_xattr_set_ea_inode),
 	KUNIT_CASE(tcred_test_once),
 	KUNIT_CASE(tcred_test_dir_add),
+	KUNIT_CASE(tcred_test_dir_del),
 	{}
 };
 
diff --git a/fs/ext4/ext4_tcred.c b/fs/ext4/ext4_tcred.c
index dc4fd49389..f7c7d34642 100644
--- a/fs/ext4/ext4_tcred.c
+++ b/fs/ext4/ext4_tcred.c
@@ -855,3 +855,20 @@ unsigned int ext4_tcred_dir_add(struct ext4_tcred *tc, const void *key,
 }
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_tcred_dir_add);
 
+/**
+ * ext4_tcred_dir_del() - declare removing a directory entry
+ * @tc: declaration context
+ * @key: object identity, or NULL to use @dir
+ * @dir: the directory
+ *
+ * Counts the directory inode and the block holding the entry, which
+ * is also what rewriting an entry in place changes.
+ *
+ * Return: credits added
+ */
+unsigned int ext4_tcred_dir_del(struct ext4_tcred *tc, const void *key,
+				struct inode *dir)
+{
+	return ext4_tcred_inode(tc, key, dir) + ext4_tcred_blocks(tc, 1);
+}
+EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_tcred_dir_del);
diff --git a/fs/ext4/namei.c b/fs/ext4/namei.c
index fe41023e0a..ed70238583 100644
--- a/fs/ext4/namei.c
+++ b/fs/ext4/namei.c
@@ -3014,6 +3014,7 @@ EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_empty_dir);
 
 static int ext4_rmdir(struct inode *dir, struct dentry *dentry)
 {
+	struct ext4_tcred tc;
 	int retval;
 	struct inode *inode;
 	struct buffer_head *bh;
@@ -3050,8 +3051,12 @@ static int ext4_rmdir(struct inode *dir, struct dentry *dentry)
 	if (!ext4_empty_dir(inode))
 		goto end_rmdir;
 
+	ext4_tcred_init(&tc, dir->i_sb);
+	ext4_tcred_dir_del(&tc, NULL, dir);
+	ext4_tcred_orphan(&tc, NULL, inode);
 	handle = ext4_journal_start(dir, EXT4_HT_DIR,
-				    EXT4_DATA_TRANS_BLOCKS(dir->i_sb));
+				    ext4_tcred_total(&tc));
+	ext4_tcred_fini(&tc);
 	if (IS_ERR(handle)) {
 		retval = PTR_ERR(handle);
 		handle = NULL;
@@ -3107,6 +3112,7 @@ int __ext4_unlink(struct inode *dir, const struct qstr *d_name,
 		  struct inode *inode,
 		  struct dentry *dentry /* NULL during fast_commit recovery */)
 {
+	struct ext4_tcred tc;
 	int retval = -ENOENT;
 	struct buffer_head *bh;
 	struct ext4_dir_entry_2 *de = NULL;
@@ -3136,8 +3142,15 @@ int __ext4_unlink(struct inode *dir, const struct qstr *d_name,
 			goto out_bh;
 	}
 
+	ext4_tcred_init(&tc, dir->i_sb);
+	ext4_tcred_dir_del(&tc, NULL, dir);
+	if (inode->i_nlink <= 1)
+		ext4_tcred_orphan(&tc, NULL, inode);
+	else
+		ext4_tcred_inode(&tc, NULL, inode);
 	handle = ext4_journal_start(dir, EXT4_HT_DIR,
-				    EXT4_DATA_TRANS_BLOCKS(dir->i_sb));
+				    ext4_tcred_total(&tc));
+	ext4_tcred_fini(&tc);
 	if (IS_ERR(handle)) {
 		retval = PTR_ERR(handle);
 		goto out_bh;
@@ -3334,12 +3347,20 @@ static int ext4_symlink(const struct mnt_idmap *idmap, struct inode *dir,
 int __ext4_link(struct inode *dir, struct inode *inode,
 		const struct qstr *d_name, struct dentry *dentry)
 {
+	struct ext4_tcred tc;
 	handle_t *handle;
 	int err, retries = 0;
 retry:
+	ext4_tcred_init(&tc, dir->i_sb);
+	ext4_tcred_dir_add(&tc, NULL, dir);
+	/* linking an O_TMPFILE inode takes it off the orphan list */
+	if (inode->i_nlink == 0)
+		ext4_tcred_orphan(&tc, NULL, inode);
+	else
+		ext4_tcred_inode(&tc, NULL, inode);
 	handle = ext4_journal_start(dir, EXT4_HT_DIR,
-		(EXT4_DATA_TRANS_BLOCKS(dir->i_sb) +
-		 EXT4_INDEX_EXTRA_TRANS_BLOCKS) + 1);
+				    ext4_tcred_total(&tc));
+	ext4_tcred_fini(&tc);
 	if (IS_ERR(handle))
 		return PTR_ERR(handle);
 
-- 
2.43.0

