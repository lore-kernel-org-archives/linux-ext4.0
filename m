Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797807921;
	b=UjZ2luunJASkMUxfYhnTB9ow5Gx5bMaXhifrMv5pVZlt5IbJMkKC6l9limnO74r81O3f
	 CtN3Dl3k9200fKsKr1W7GFA+FFZQutq8SG92sVBtBqk90UkpJqU5LXhetcXo/dLcXeIzE
	 EiRDJuEenoeevm4JUPP/4FLRFq0Wc6ZgopAErpPgYqzLePZ0rF2JEg0+bmcazBQ/H08XR
	 KJA9fOeg/FlgfoOA2d5XJAfjwrWqkWf1WC6AGZwSpHZNAXkf13LcGpY5bieVGTsR4Juek
	 LEJJjM+VpTpTryiBY2MUKZkUfanGeqAlXag4Fv8ZiobFvcSD8YRjfNv9ifHzQpfzVoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797807921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UkBXfpJh9skCQxmyCrVmly2dSKLd87UsPN+vv8xdmIk=;
	b=FLTeiMxRqWrAp1s9FQ4b688V8h5NZG8lDQCOxoU3Heho4Zp4NpaJIc9Zp+KDEFiMTgYq
	 Gz+QUQsCFhRy8iR+hVeZn3yV2X5cbtFhec3qMhExXdrutVpbnvS2kYhoIFK8K5RVf9dmI
	 zSvOr6hrrTy0JEAcSAGeqSpLDu0NaiQ/YR2INjyi5BCl85u79QAtkpBjTh8ijE6RBbZHL
	 JoI9hgkir+yYLkCpQ4QLlf9imAQQajiHixK3gWsVVrzQ9IsXlykAcfXkUNUe/RqrjRg4l
	 ayCm9X787aZWli/JdGQPPhpqFls3iocRyR9VdVRka0xLLbShi8//weY1+HXLgemTa3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jSfNRCjX;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 679DC606A31A
	for <linux-ext4@vger.kernel.org>; Sun, 20 Dec 2026 23:05:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 679DC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jSfNRCjX
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f71d900664so4008155ad.0
        for <linux-ext4@vger.kernel.org>; Sun, 20 Dec 2026 15:05:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797807920; x=1798412720; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UkBXfpJh9skCQxmyCrVmly2dSKLd87UsPN+vv8xdmIk=;
        b=jSfNRCjXrL1ohybZMdAG2NtvFmlgA1hbDT+MMGtWOxqMjEif5g0az1md8GF9qCzv0E
         5TLQaXBE3Qw4hgblYx+6TLUjCrqowBXSJcfURFPMophcig5Nc2uL8PzjDvHCa+rZXota
         kXeMG21x4BT0eY/a1KfoEtwa1tH/wx7rgLNO//QTtQLvGQL4U8vYVNA2j6G+cmtHLSjo
         DTaEp7r2bg6qPeHEnfBpfWFBhT7mXaUHagY1on3SvCHoXc2GRPS/ies7s4mzaRMGe/yj
         bGXxCUeKrdvfauwQhE9q/H/dYwNW2n6KVY62vo5Zm8tj869h/dAKPA7USil5r8IaIBF5
         o5kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797807920; x=1798412720;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UkBXfpJh9skCQxmyCrVmly2dSKLd87UsPN+vv8xdmIk=;
        b=uZ5JSutBYGDOLGJ9Hh+EP2Xwh+bh9pykUA0QE9kpD9J6q5DqNUkwoYPQ7bGOS3bM6N
         1/dCzJcFhIy6y+pIiU371kwOpk68X0l/DAtPd8R2Vvj1cy2TNcy2JOumXrvCjjOSPmpt
         xYNBM+Xmjd1/sKYuGuv0C6ZqlyYhN6oj9BmShaG7HmHivuTKsdVxmxBsiPEeUgR3JZU1
         POpE1AFDQMCtoj0dlt9f9fBIlP3Cca3UWgd+oVz9R52mI4JFPmfytoOcdeGaUdKX7mR1
         UpTlktGVQQk7anc1FyInoRarIBBrN8bZBsRVsuNP+kycbrQ5Tee6qU594eMoue7haFnE
         BJ0A==
X-Gm-Message-State: AB4q+uHxab/7K5AnfNHUCgo7WLzWzyr6dKyEMVnjXcy8j6FkbT/x9m+v
	35ji/hcoOVB6f3zGyg7r1KK0BSFowB7G0VhwEcNhEhbWcP1Ys0CAhjIGrVQFetNTK8w=
X-Gm-Gg: AZFdTZfvwrM/Ga4RZN29EFJ30K9r2xac+2PD/J9vWYjc4ocGX0CilmnOrGnJSq0hWug
	WkrCMGdAxeEAv2oOhXD8yz3UaI+M9azwI0FTLlkGi7oUcUyWcuFeitpjh4XJc0P/R5LND7sLS/R
	9IfkAVBk5KsE9jxeY/S+1UQ8y8Y1QD+zbzX2GQyxdKzlsZKfM0flzzn/2YyhyLI1vaPPAt7gAe5
	jDWlCqn0MSs8/C8oklZ1MPCnNEDuBBmvEKYVqADGY8vZPRXy2Dz9m1c3tru3dXzS9AE0UKYq3V5
	1K0WkSd3X3etEfGMzBYZMnjp9wbUXPbCKsqvfcyWv7f+4ORLHYA+kTTM5RzsHNfb6/GZAgHeFQZ
	frpK5a7kRgpGTSaeYguvNE3W8MLYmBPvqqLL29wm/oFVoS41FK40b36W2hbaLPvhvsTnQeGW5L0
	pGOAQksksYIf1iC7HrFImjIuXg5QsYuh4VGKl6dR4bOcQiF3RKnjBvz8RxWGYne837iOvZkADmK
	PKQqfFz835L2+XxQYDtzdwOJBMdUQXr3GRSHgk8JZHdQ9g9H2eovIjrWvT7Lmd54VLcwugXm011
	XykuemEtTnsJdcJdsKptzOjudxLoe/1DD5H2p0LDSggZ3w2dboyD/WoIKXbeGfwGAgbyMhv698B
	GMkBadKGlBxvUMvs=
X-Received: by 2002:a17:903:324d:b0:2f5:34d5:54ee with SMTP id d9443c01a7336-2f58cffc11bmr40279625ad.36.1797807919710;
        Sun, 20 Dec 2026 15:05:19 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a072dd7sm32055835ad.0.2026.12.20.15.05.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:05:18 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: Theodore Ts'o <tytso@mit.edu>
Cc: linux-ext4@vger.kernel.org,
	Andreas Dilger <adilger@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>
Subject: [RFC PATCH 2/2] ext4: declare the credits of namespace and chown handles
Date: Sun, 20 Dec 2026 16:04:41 -0700
Message-ID: <20261220230454.1130621-3-adilger@dilger.ca>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220230454.1130621-2-adilger@dilger.ca>
References: <20261220230454.1130621-2-adilger@dilger.ca>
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

Start the create, mknod, mkdir, symlink, link, unlink, rmdir and
rename handles and the chown quota transfer handle with credits
declared through struct ext4_tcred instead of sums of the
EXT4_*_TRANS_BLOCKS macros.

__ext4_new_inode() takes the caller's context and declares the new
inode itself, once its owner is known: the inode allocation, the
owner's quota entries and the ACL, security and encryption xattrs
that ext4_xattr_credits_for_new_inode() counted at 10 credits each.
The caller names the new inode with etc_new_key for its own
declarations on it (the first block of a new directory or of a slow
symlink).

chown declares only the quota types that change: the new entry may
be allocated and the old one is updated, with the quota file inode
counted once per type.

Credits requested and blocks dirtied (jbd2_handle_stats on v7.4-rc7,
4KiB blocks, 1TiB filesystem with the quota and project features,
10 runs of each, largest number of actually dirtied blocks):

  handle                 before   after   dirtied
  ------                 ------   -----   -------
  create                     63      41         8
  mknod                      63      41         8
  mkdir                      63      52         9
  symlink                    63      41         8
  symlink, 200 bytes         63      52        10
  link                       41      26         3
  unlink, other links        28       5         3
  unlink, last link          28       6         4
  rmdir                      28       5         3
  rename                     69      27         3
  rename to another dir      69      27         4
  rename over a file         69      29         2
  chown uid                 250      77         2
  chown uid and gid         250     151         3

RENAME_EXCHANGE, tmpfile, truncate, the write and fallocate paths and
setxattr are not yet converted.

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 fs/ext4/ext4.h         |  11 +++-
 fs/ext4/ext4_jbd2.h    |   1 +
 fs/ext4/ialloc.c       |  59 +++++++++++++++--
 fs/ext4/inode.c        |  32 +++++++--
 fs/ext4/migrate-test.c |   3 +-
 fs/ext4/namei.c        | 144 +++++++++++++++++++++++++++--------------
 fs/ext4/xattr-test.c   |   3 +-
 7 files changed, 192 insertions(+), 61 deletions(-)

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
index b3b550c1ab..f4e8987c6b 100644
--- a/fs/ext4/ext4_jbd2.h
+++ b/fs/ext4/ext4_jbd2.h
@@ -527,6 +527,7 @@ struct ext4_tcred {
 	unsigned short		 etc_maxobjs;
 	struct ext4_tcred_obj	*etc_objs;	/* etc_iobjs or allocated */
 	unsigned short		 etc_nqids;
+	const void		*etc_new_key;	/* key of inode being created */
 	struct ext4_tcred_obj	 etc_iobjs[EXT4_TCRED_OBJS];
 	struct ext4_tcred_qid	 etc_qids[EXT4_TCRED_QIDS];
 };
diff --git a/fs/ext4/ialloc.c b/fs/ext4/ialloc.c
index 3f24063d50..7199644dc5 100644
--- a/fs/ext4/ialloc.c
+++ b/fs/ext4/ialloc.c
@@ -988,6 +988,48 @@ static int ext4_xattr_credits_for_new_inode(struct inode *dir, mode_t mode,
 	return nblocks;
 }
 
+/*
+ * Declare the allocation of @inode, its owner's quota and the xattrs set
+ * at creation, as ext4_xattr_credits_for_new_inode() counts them.  The
+ * caller names the new inode with etc_new_key in its own declarations.
+ */
+static int ext4_tcred_new_inode(struct ext4_tcred *tc, struct inode *dir,
+				struct inode *inode, mode_t mode, bool encrypt)
+{
+	const void *key = tc->etc_new_key ?: inode;
+
+	ext4_tcred_inode_alloc(tc, key);
+	ext4_tcred_quota_inode(tc, inode, EXT4_TCRED_QUOTA_UPDATE);
+#ifdef CONFIG_EXT4_FS_POSIX_ACL
+	{
+		struct posix_acl *p = get_inode_acl(dir, ACL_TYPE_DEFAULT);
+
+		if (IS_ERR(p))
+			return PTR_ERR(p);
+		if (p) {
+			size_t acl_size = p->a_count * sizeof(ext4_acl_entry);
+
+			ext4_tcred_xattr_set(tc, key, NULL, acl_size, true);
+			if (S_ISDIR(mode))
+				ext4_tcred_xattr_set(tc, key, NULL, acl_size,
+						     true);
+			posix_acl_release(p);
+		}
+	}
+#endif
+#ifdef CONFIG_SECURITY
+	/* security xattrs are assumed to be at most 1KiB */
+	ext4_tcred_xattr_set(tc, key, NULL, 1024, true);
+#ifdef CONFIG_INTEGRITY
+	ext4_tcred_xattr_set(tc, key, NULL, 1024, true);
+#endif
+#endif
+	if (encrypt)
+		ext4_tcred_xattr_set(tc, key, NULL,
+				     FSCRYPT_SET_CONTEXT_MAX_SIZE, true);
+	return 0;
+}
+
 /*
  * There are two policies for allocating an inode.  If the new inode is
  * a directory, then a forward search is made for a block group with both
@@ -1003,7 +1045,7 @@ struct inode *__ext4_new_inode(const struct mnt_idmap *idmap,
 			       umode_t mode, const struct qstr *qstr,
 			       __u32 goal, uid_t *owner, __u32 i_flags,
 			       int handle_type, unsigned int line_no,
-			       int nblocks)
+			       int nblocks, struct ext4_tcred *tc)
 {
 	struct super_block *sb;
 	struct buffer_head *inode_bitmap_bh = NULL;
@@ -1023,7 +1065,7 @@ struct inode *__ext4_new_inode(const struct mnt_idmap *idmap,
 
 	KUNIT_STATIC_STUB_REDIRECT(__ext4_new_inode, idmap, handle, dir, mode,
 				   qstr, goal, owner, i_flags, handle_type,
-				   line_no, nblocks);
+				   line_no, nblocks, tc);
 
 	/* Cannot create files in a deleted directory */
 	if (!dir || !dir->i_nlink)
@@ -1078,13 +1120,22 @@ struct inode *__ext4_new_inode(const struct mnt_idmap *idmap,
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
diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 07a62d8569..2818462ced 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -7179,13 +7179,37 @@ int ext4_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 
 	if (i_uid_needs_update(idmap, attr, inode) ||
 	    i_gid_needs_update(idmap, attr, inode)) {
+		struct ext4_tcred tc;
 		handle_t *handle;
 
-		/* (user+group)*(old+new) structure, inode write (sb,
-		 * inode block, ? - but truncate inode update has it) */
+		/* only the ids that change: new entry, old entry */
+		ext4_tcred_init(&tc, inode->i_sb);
+		ext4_tcred_inode(&tc, NULL, inode);
+		if (i_uid_needs_update(idmap, attr, inode)) {
+			ext4_tcred_quota(&tc, USRQUOTA,
+				from_kuid(&init_user_ns,
+					  from_vfsuid(idmap,
+						      i_user_ns(inode),
+						      attr->ia_vfsuid)),
+				EXT4_TCRED_QUOTA_INIT);
+			ext4_tcred_quota(&tc, USRQUOTA,
+					 i_uid_read(inode),
+					 EXT4_TCRED_QUOTA_DEL);
+		}
+		if (i_gid_needs_update(idmap, attr, inode)) {
+			ext4_tcred_quota(&tc, GRPQUOTA,
+				from_kgid(&init_user_ns,
+					  from_vfsgid(idmap,
+						      i_user_ns(inode),
+						      attr->ia_vfsgid)),
+				EXT4_TCRED_QUOTA_INIT);
+			ext4_tcred_quota(&tc, GRPQUOTA,
+					 i_gid_read(inode),
+					 EXT4_TCRED_QUOTA_DEL);
+		}
 		handle = ext4_journal_start(inode, EXT4_HT_QUOTA,
-			(EXT4_MAXQUOTAS_INIT_BLOCKS(inode->i_sb) +
-			 EXT4_MAXQUOTAS_DEL_BLOCKS(inode->i_sb)) + 3);
+					    ext4_tcred_total(&tc));
+		ext4_tcred_fini(&tc);
 		if (IS_ERR(handle)) {
 			error = PTR_ERR(handle);
 			goto err_out;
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
index b2753daad4..a939eaf1e9 100644
--- a/fs/ext4/namei.c
+++ b/fs/ext4/namei.c
@@ -2664,22 +2664,38 @@ static int ext4_add_nondir(handle_t *handle,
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
+	ext4_tcred_quota_inode(tc, dir, EXT4_TCRED_QUOTA_UPDATE);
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
@@ -2702,19 +2718,21 @@ static int ext4_create(const struct mnt_idmap *idmap, struct inode *dir,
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
@@ -2851,9 +2869,10 @@ EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_init_new_dir);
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
@@ -2862,12 +2881,14 @@ static struct dentry *ext4_mkdir(const struct mnt_idmap *idmap, struct inode *di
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
@@ -2992,6 +3013,7 @@ EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_empty_dir);
 
 static int ext4_rmdir(struct inode *dir, struct dentry *dentry)
 {
+	struct ext4_tcred tc;
 	int retval;
 	struct inode *inode;
 	struct buffer_head *bh;
@@ -3028,8 +3050,12 @@ static int ext4_rmdir(struct inode *dir, struct dentry *dentry)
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
@@ -3085,6 +3111,7 @@ int __ext4_unlink(struct inode *dir, const struct qstr *d_name,
 		  struct inode *inode,
 		  struct dentry *dentry /* NULL during fast_commit recovery */)
 {
+	struct ext4_tcred tc;
 	int retval = -ENOENT;
 	struct buffer_head *bh;
 	struct ext4_dir_entry_2 *de = NULL;
@@ -3114,8 +3141,15 @@ int __ext4_unlink(struct inode *dir, const struct qstr *d_name,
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
@@ -3220,10 +3254,10 @@ static int ext4_init_symlink_block(handle_t *handle, struct inode *inode,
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
 
@@ -3240,18 +3274,16 @@ static int ext4_symlink(const struct mnt_idmap *idmap, struct inode *dir,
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
@@ -3314,12 +3346,21 @@ static int ext4_symlink(const struct mnt_idmap *idmap, struct inode *dir,
 int __ext4_link(struct inode *dir, struct inode *inode,
 		const struct qstr *d_name, struct dentry *dentry)
 {
+	struct ext4_tcred tc;
 	handle_t *handle;
 	int err, retries = 0;
 retry:
+	ext4_tcred_init(&tc, dir->i_sb);
+	ext4_tcred_dir_add(&tc, NULL, dir);
+	ext4_tcred_quota_inode(&tc, dir, EXT4_TCRED_QUOTA_UPDATE);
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
 
@@ -3613,23 +3654,19 @@ static void ext4_update_dir_count(handle_t *handle, struct ext4_renament *ent)
 
 static struct inode *ext4_whiteout_for_rename(const struct mnt_idmap *idmap,
 					      struct ext4_renament *ent,
-					      int credits, handle_t **h)
+					      handle_t **h,
+					      struct ext4_tcred *tc)
 {
 	struct inode *wh;
 	handle_t *handle;
 	int retries = 0;
 
-	/*
-	 * for inode block, sb block, group summaries,
-	 * and inode bitmap
-	 */
-	credits += (EXT4_MAXQUOTAS_TRANS_BLOCKS(ent->dir->i_sb) +
-		    EXT4_XATTR_TRANS_BLOCKS + 4);
 retry:
-	wh = ext4_new_inode_start_handle(idmap, ent->dir,
-					 S_IFCHR | WHITEOUT_MODE,
-					 &ent->dentry->d_name, 0, NULL,
-					 EXT4_HT_DIR, credits);
+	/* __ext4_new_inode() declares the whiteout inode itself */
+	wh = ext4_new_inode_start_handle_tc(idmap, ent->dir,
+					    S_IFCHR | WHITEOUT_MODE,
+					    &ent->dentry->d_name,
+					    EXT4_HT_DIR, tc);
 
 	handle = ext4_journal_current_handle();
 	if (IS_ERR(wh)) {
@@ -3672,7 +3709,7 @@ static int ext4_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 	int force_reread;
 	int retval;
 	struct inode *whiteout = NULL;
-	int credits;
+	struct ext4_tcred tc;
 	u8 old_file_type;
 
 	if (new.inode && new.inode->i_nlink == 0) {
@@ -3735,16 +3772,27 @@ static int ext4_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 	if (new.inode && !test_opt(new.dir->i_sb, NO_AUTO_DA_ALLOC))
 		ext4_alloc_da_blocks(old.inode);
 
-	credits = (2 * EXT4_DATA_TRANS_BLOCKS(old.dir->i_sb) +
-		   EXT4_INDEX_EXTRA_TRANS_BLOCKS + 2);
+	ext4_tcred_init(&tc, old.dir->i_sb);
+	ext4_tcred_dir_del(&tc, NULL, old.dir);
+	ext4_tcred_dir_add(&tc, NULL, new.dir);
+	ext4_tcred_quota_inode(&tc, new.dir, EXT4_TCRED_QUOTA_UPDATE);
+	ext4_tcred_inode(&tc, NULL, old.inode);
+	/* ".." of a directory moved to another parent */
+	if (S_ISDIR(old.inode->i_mode))
+		ext4_tcred_map(&tc, NULL, old.inode, 0, 0, 1);
+	if (new.inode)
+		ext4_tcred_orphan(&tc, NULL, new.inode);
 	if (!(flags & RENAME_WHITEOUT)) {
-		handle = ext4_journal_start(old.dir, EXT4_HT_DIR, credits);
+		handle = ext4_journal_start(old.dir, EXT4_HT_DIR,
+					    ext4_tcred_total(&tc));
+		ext4_tcred_fini(&tc);
 		if (IS_ERR(handle)) {
 			retval = PTR_ERR(handle);
 			goto release_bh;
 		}
 	} else {
-		whiteout = ext4_whiteout_for_rename(idmap, &old, credits, &handle);
+		whiteout = ext4_whiteout_for_rename(idmap, &old, &handle, &tc);
+		ext4_tcred_fini(&tc);
 		if (IS_ERR(whiteout)) {
 			retval = PTR_ERR(whiteout);
 			goto release_bh;
diff --git a/fs/ext4/xattr-test.c b/fs/ext4/xattr-test.c
index 480bb4ac19..639ba50f89 100644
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

