Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798365949;
	b=cwGNGc3fmpDFJu9JYYosvNuoiJWJotdt/qhi+T8usdKtScvpyR46VhrcGPwIdVYwqS9I
	 KibEThqbH7G/cBGnNCFnLjGtC2xP0JUDyybzORWe8vC2cGegD7tHpBU2sbY2B9IF7vZA6
	 /kGIMvK8xuSKkfGRmqJTwnkiyYbDIqzCjV+raN15Nney0LO/U0adFaJ5JhLc8/rJAJaaA
	 214buS6sfS6NH68hjzmgTAmKAltB0zSOlS86REb7fAKK6hQNM4KSMwUlYGa/a2+jc6jDu
	 BrdlfAqeaYfPGnZggSvVP6K0VdQlgx1jHsLEsYrnH53FwL7gKt4GcBoQSv6buoyixcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798365949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZvrK9RFWlJ1Z401bL2oWjBlFuk2f7//tz8BPyd3S8zw=;
	b=QQ7QdDfz/Qx9jQGCrRiCFikG/XgmMtnyBfpj6lFJjB9tN0eJeggAytT3ufFaTrOwvXDI
	 q+1uYHBoIY1LLduadBJKELizTu/SrMRBbbeqUdOsKaLf0awkTTCT92fa9XUTUQ8fe0zod
	 qlKR8YEY5k77NAR+NCKF17MZyhcAl/AKJJ9OVSJTHc1SKp2eX8/4ERbUg0LNM7FBaOq62
	 xJcUaacfvwcz2qRTrmilLWvW6uqvUqhmJkLInWcTrcU20THe1T2OVQB21G1DskfWy9P1k
	 pkV1cpLhmN6ywOq5NsQPzIvT00SjZKOaFcgNtfEIOznsH7+LIjcyN7jYlX33SPqC7qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="gD9Yom/k";
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A7B606A331
	for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 10:05:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6A7B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gD9Yom/k
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8dfd7870927so2604645b3a.1
        for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 02:05:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1798365948; x=1798970748; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZvrK9RFWlJ1Z401bL2oWjBlFuk2f7//tz8BPyd3S8zw=;
        b=gD9Yom/kXzmVQ2wKD8ImiK4XC9fdzN/E7Opyir1OBdCbigaKUxET27lj9LnmOQcjoM
         4sTrfr0nsBoLIXUwiuVcjh5g7qzbsIUc1xFRrozxuXl9FS3rsNswdFy1kD6AAUhQnh8n
         v3mza68u0Knh2WGc1F5oUoGjB+8uMHivlzsVYcJcx6beWaVQmlEmEWQYkrbmWEDM/+zF
         E3JTea3IUuTQhk/+ZkVfAtF4ZUx3EssLx0NIyiQJ6vhxzq51pC6nbRE3+4DrlTZKgwT2
         JWZ0GLCQf/rwBpvm+AGPwxbzuvuEND5spAzJKbZi0lVARudmC879UmKKBTMiQOXKv8ka
         jY+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798365948; x=1798970748;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZvrK9RFWlJ1Z401bL2oWjBlFuk2f7//tz8BPyd3S8zw=;
        b=vfY/zu9KSYUt9wb3lbkyT+bEYTOz/IjbGiQtElZo2K/rbG1XghKpB99OrOKWK/TJJp
         s+D6ROyqTBGUEFGB5ylfv3TJZh7meoLaIwJaSyNEmZL9d02fpFp947LQoZmJqQxmLzJe
         OhO+CzpOMe3+7BssAShTd4vVV93GPAXUMzB4dAJT3cmA7JaA2n8C5QX+tnspzXOFvorI
         ptB7UfV3Vh4tucc2DwrqDxRCNyTco463/1vxQYbgKs9g9LQ8Im6E9NarcnnU8gWQh2vw
         s9xjUPmNAUsSuWqDG9sM8LxX3Y80BfrkpZWZdksRG0jAdJdI/LqX5D0xkoZZBWTWeNbd
         wNtA==
X-Gm-Message-State: AB4q+uE2dsBs8PVHrbPJJDHuoMgildeIzwbBizjWz9cGIoafu1ElTmyp
	wHeh70DIm1Kqsawcdtlwtne9HjRAEZijy/MoVGA7YrhI4k3MmYB5QDJ6kixWXSWDSL7dEHxqq0N
	8lajehmw=
X-Gm-Gg: AZFdTZfp/t73nOhMt0haSvvZF2nAGcAg+MrwxlhW4paYS1LWqVmgZy8okkIR5PyjWoD
	UElc0l8v3Db9kvHORnB5Q56vzfyr4vFMSmrgt6ogYiFKqT/Yg2ngevDGF7RYZGu5AdvgTdg0DGp
	wlX3qqR68ioaZE3U+6HXpLeK6+nO3WLH8GtFgy2CzPcPRqOp55Ow4v/S7FvF3ryif2Pbh3v46gx
	9aKCyB93BtYswe9apE7PotlOspKseFG6marDAvMqFwKBqzgSeeOwjWLW8I05fGBim7t5iKDeBgi
	m2q+FRmrHqUfaDRr93m4A7lmuV/HQGv4bh4KxN0+Fbm0SvN0r8+nLe27W3p4TAQVOgIYxe6slt5
	DXcXJhX7PMsZFMXFLf6MTJOu49fwFXNZvgYJgIDfbRIqi433P5gqBn4CTlrWD05QTkFi3dIPtvr
	o8G8AiPZi71B21N8954EqWd4aWuc7vfqHo3VDgc6f+NEU9I1wrEFAo5alHix02Zb8Wp0kIAiicL
	uGNkWcoNHVRjr3gJXiat6pBEVPcsjLm1kzskSqLodasnWlFOwCCCvzCd3LZdySpMyj6DeJtiRA0
	/bascYHpnPuKdoRyzc1PIPiP0Thp1Lps0NZ5Ry0VNyWz1DgbRiCdVMNVloLTq5SAugT4Q2pHoc8
	H6+tuDqdr59F1RBY=
X-Received: by 2002:a05:6a00:4f92:b0:890:92c9:9630 with SMTP id d2e1a72fcca58-8f274e3873cmr13751293b3a.60.1798365947974;
        Sun, 27 Dec 2026 02:05:47 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbafsm17802871b3a.53.2026.12.27.02.05.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:05:47 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	jack@suse.cz,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com
Subject: [RFC PATCH v2 03/12] ext4: declare quota changes and the credits of chown
Date: Sun, 27 Dec 2026 03:03:13 -0700
Message-ID: <20261227100543.692846-4-adilger@dilger.ca>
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

Add the quota declarations to struct ext4_tcred:
ext4_tcred_quota() for an entry named by type and id,
ext4_tcred_quota_inode() for the entries of an inode's ids, and
ext4_tcred_quota_obj() for an entry that an inode holds.

The rewrite of an entry is counted once per object and quota type,
as another thread may change the id of one of the objects.  The
allocation of an entry that the inode does not hold already
(ext4_tcred_quota_held()) is counted once per (type, id), and the
quota file inode with its bitmap and descriptor once per quota type.
An entry whose usage drops to zero is released by
quota_release_workfn() in its own handle since
commit dabc8b207566 ("quota: fix dqput() to follow the guarantees
dquot_srcu should provide"), so a deletion only rewrites the entry.
Start the chown quota transfer handle with declared credits.  It
reserved EXT4_MAXQUOTAS_INIT_BLOCKS() + EXT4_MAXQUOTAS_DEL_BLOCKS()
for all quota types; declare only the types that change: the new
entry may be allocated and the old one is updated.

Credits requested and blocks dirtied (jbd2_handle_stats on v7.4-rc7,
4KiB blocks, 1TiB filesystem with the quota and project features,
10 runs of each, largest number of actually dirtied blocks):

  handle                 before   after   dirtied
  ------                 ------   -----   -------
  chown uid                 250      77         2
  chown uid and gid         250     151         3

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 fs/ext4/ext4_jbd2.h  |  32 ++++++
 fs/ext4/ext4_tcred.c | 240 +++++++++++++++++++++++++++++++++++++++++++
 fs/ext4/inode.c      |  32 +++++-
 3 files changed, 300 insertions(+), 4 deletions(-)

diff --git a/fs/ext4/ext4_jbd2.h b/fs/ext4/ext4_jbd2.h
index a3177cc82e..d924f4ce86 100644
--- a/fs/ext4/ext4_jbd2.h
+++ b/fs/ext4/ext4_jbd2.h
@@ -471,6 +471,9 @@ static inline int ext4_journal_destroy(struct ext4_sb_info *sbi, journal_t *jour
  *
  * - the superblock, once per handle;
  * - an inode table block, once per object and once per table block;
+ * - the rewrite of a quota entry, once per object and quota type, the
+ *   allocation of an entry once per (type, id), and the quota file
+ *   inode once per quota type;
  * - block and inode bitmaps and group descriptors, at most once per
  *   group and once per descriptor block in the filesystem.
  *
@@ -485,9 +488,20 @@ static inline int ext4_journal_destroy(struct ext4_sb_info *sbi, journal_t *jour
  * caller that may declare that many calls ext4_tcred_fini() once it has
  * the total.  An object that cannot be tracked is counted in full.
  * The declarations may sleep, to grow the table.
+ *
+ * The caller calls dquot_initialize() on the inodes whose quota it
+ * declares, before the declaration: quota changes in a handle do not
+ * initialize the dquots of an inode, except those of a new inode.
  */
 #define EXT4_TCRED_OBJS		8
 #define EXT4_TCRED_OBJS_MAX	1024
+#define EXT4_TCRED_QIDS		12
+
+enum ext4_tcred_qop {
+	EXT4_TCRED_QUOTA_UPDATE	= 1,	/* change an existing quota entry */
+	EXT4_TCRED_QUOTA_DEL	= 2,	/* usage may drop to zero, as UPDATE */
+	EXT4_TCRED_QUOTA_INIT	= 3,	/* entry may have to be allocated */
+};
 
 struct ext4_tcred_obj {
 	const void	*eto_key;
@@ -496,6 +510,13 @@ struct ext4_tcred_obj {
 };
 
 #define EXT4_TCO_INODE		0x01	/* inode table block counted */
+#define EXT4_TCO_QUOTA(type)	(0x10 << (type)) /* held entry counted */
+
+struct ext4_tcred_qid {
+	u32	etq_id;
+	u8	etq_type;
+	u8	etq_op;
+};
 
 struct ext4_tcred {
 	struct super_block	*etc_sb;
@@ -504,11 +525,14 @@ struct ext4_tcred {
 	unsigned int		 etc_ibitmaps;	/* inode bitmap changes */
 	unsigned int		 etc_gdescs;	/* group descriptor changes */
 	unsigned int		 etc_gcredits;	/* credits of the above */
+	unsigned int		 etc_qfiles;	/* quota file inodes counted */
 	unsigned short		 etc_nobjs;
 	unsigned short		 etc_maxobjs;
 	struct ext4_tcred_obj	*etc_objs;	/* etc_iobjs or allocated */
+	unsigned short		 etc_nqids;
 	bool			 etc_nogrow;	/* table could not grow */
 	struct ext4_tcred_obj	 etc_iobjs[EXT4_TCRED_OBJS];
+	struct ext4_tcred_qid	 etc_qids[EXT4_TCRED_QIDS];
 };
 
 void ext4_tcred_init(struct ext4_tcred *tc, struct super_block *sb);
@@ -518,6 +542,14 @@ unsigned int ext4_tcred_groups(struct ext4_tcred *tc, unsigned int bbitmaps,
 			       unsigned int ibitmaps, unsigned int gdescs);
 unsigned int ext4_tcred_inode(struct ext4_tcred *tc, const void *key,
 			      struct inode *inode);
+unsigned int ext4_tcred_quota(struct ext4_tcred *tc, int type, u32 id,
+			      enum ext4_tcred_qop op);
+bool ext4_tcred_quota_held(struct inode *inode, int type, u32 id);
+unsigned int ext4_tcred_quota_obj(struct ext4_tcred *tc, const void *key,
+				  struct inode *inode, int type);
+unsigned int ext4_tcred_quota_inode(struct ext4_tcred *tc,
+				    struct inode *inode,
+				    enum ext4_tcred_qop op);
 unsigned int ext4_tcred_extents(struct ext4_tcred *tc, struct inode *inode,
 				unsigned int nblocks, unsigned int nextents,
 				unsigned int nalloc);
diff --git a/fs/ext4/ext4_tcred.c b/fs/ext4/ext4_tcred.c
index 674007baae..2e7ce27dad 100644
--- a/fs/ext4/ext4_tcred.c
+++ b/fs/ext4/ext4_tcred.c
@@ -8,6 +8,7 @@
 
 #include <linux/slab.h>
 #include <linux/sched/mm.h>
+#include <linux/quotaops.h>
 
 #include "ext4.h"
 #include "ext4_jbd2.h"
@@ -239,6 +240,245 @@ unsigned int ext4_tcred_inode(struct ext4_tcred *tc, const void *key,
 }
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_tcred_inode);
 
+#ifdef CONFIG_QUOTA
+/*
+ * Blocks changed for one quota entry, beyond the quota inode and groups.
+ *
+ * An entry whose usage drops to zero is not deleted in this handle:
+ * since v6.6 (commit dabc8b207566 "quota: fix dqput() to follow the
+ * guarantees dquot_srcu should provide") dqput() leaves the release to
+ * quota_release_workfn(), and ext4_release_dquot() starts its own handle
+ * there.  So EXT4_TCRED_QUOTA_DEL only rewrites the entry, which exists
+ * as long as the quota file agrees with the usage of the inodes.
+ */
+static unsigned int ext4_tcred_qop_blocks(struct super_block *sb,
+					  enum ext4_tcred_qop op)
+{
+	switch (op) {
+	case EXT4_TCRED_QUOTA_INIT:
+		return DQUOT_INIT_ALLOC *
+		       (EXT4_SINGLEDATA_TRANS_BLOCKS(sb) - 3) +
+		       DQUOT_INIT_REWRITE;
+	case EXT4_TCRED_QUOTA_DEL:
+	case EXT4_TCRED_QUOTA_UPDATE:
+		return 1;
+	}
+	return 0;
+}
+
+/* project quota needs the project feature */
+static bool ext4_tcred_qtype(struct super_block *sb, int type)
+{
+	return type != PRJQUOTA || ext4_has_feature_project(sb);
+}
+
+/**
+ * ext4_tcred_quota() - declare a change of a quota entry
+ * @tc: declaration context
+ * @type: quota type (USRQUOTA, GRPQUOTA, PRJQUOTA)
+ * @id: quota id
+ * @op: how much the entry may change
+ *
+ * Each (@type, @id) is counted once, for the largest @op declared.  An
+ * entry that may be allocated also changes the quota file inode and a
+ * block bitmap and group descriptor, counted once per type as
+ * EXT4_QUOTA_INIT_BLOCKS() assumes.
+ *
+ * Return: credits added
+ */
+unsigned int ext4_tcred_quota(struct ext4_tcred *tc, int type, u32 id,
+			      enum ext4_tcred_qop op)
+{
+	struct super_block *sb = tc->etc_sb;
+	struct ext4_tcred_qid *tq = NULL;
+	unsigned int credits;
+	int i;
+
+	if (!ext4_quota_capable(sb) || !ext4_tcred_qtype(sb, type))
+		return 0;
+
+	for (i = 0; i < tc->etc_nqids; i++) {
+		if (tc->etc_qids[i].etq_type == type &&
+		    tc->etc_qids[i].etq_id == id) {
+			tq = &tc->etc_qids[i];
+			break;
+		}
+	}
+
+	if (tq) {
+		if (tq->etq_op >= op)
+			return 0;
+		credits = ext4_tcred_qop_blocks(sb, op) -
+			  ext4_tcred_qop_blocks(sb, tq->etq_op);
+		tq->etq_op = op;
+	} else {
+		credits = ext4_tcred_qop_blocks(sb, op);
+		if (tc->etc_nqids < EXT4_TCRED_QIDS) {
+			tq = &tc->etc_qids[tc->etc_nqids++];
+			tq->etq_type = type;
+			tq->etq_id = id;
+			tq->etq_op = op;
+		}
+	}
+	credits = ext4_tcred_blocks(tc, credits);
+
+	if (op == EXT4_TCRED_QUOTA_INIT &&
+	    (!tq || !(tc->etc_qfiles & BIT(type)))) {
+		tc->etc_qfiles |= BIT(type);
+		credits += ext4_tcred_blocks(tc, 1) +
+			   ext4_tcred_groups(tc, 1, 0, 1);
+	}
+
+	return credits;
+}
+
+static u32 ext4_tcred_qid(struct inode *inode, int type)
+{
+	switch (type) {
+	case USRQUOTA:
+		return i_uid_read(inode);
+	case GRPQUOTA:
+		return i_gid_read(inode);
+	case PRJQUOTA:
+		return from_kprojid(&init_user_ns,
+				    READ_ONCE(EXT4_I(inode)->i_projid));
+	}
+	return 0;
+}
+
+/**
+ * ext4_tcred_quota_held() - check if an inode holds a quota entry
+ * @inode: the inode
+ * @type: quota type (USRQUOTA, GRPQUOTA, PRJQUOTA)
+ * @id: quota id
+ *
+ * An inode with initialized dquots holds a reference on the entry of
+ * each of its ids, which keeps the entry allocated in the quota file,
+ * so that a change of the inode's usage only rewrites the entry.
+ *
+ * Return: true if @id is the inode's id of @type and its entry is held
+ */
+bool ext4_tcred_quota_held(struct inode *inode, int type, u32 id)
+{
+	return ext4_tcred_qid(inode, type) == id &&
+	       rcu_access_pointer(EXT4_I(inode)->i_dquot[type]);
+}
+
+/*
+ * One quota type of the object @to: the rewrite of its entry, once per
+ * object and type, and the allocation of entry @id if @op may need it
+ * and the inode does not hold the entry.
+ *
+ * The rewrite is counted for each object, even if several objects of
+ * the handle have the same id: if another thread changes the id of
+ * one of them before the handle runs, the handle changes the entries
+ * of both ids.  That thread allocates the entry of the new id in its
+ * own handle (dquot_transfer()), and the inode holds it from then on.
+ */
+static unsigned int ext4_tcred_quota_to(struct ext4_tcred *tc,
+					struct ext4_tcred_obj *to,
+					struct inode *inode, int type, u32 id,
+					enum ext4_tcred_qop op)
+{
+	unsigned int credits = 0;
+
+	if (!ext4_quota_capable(tc->etc_sb) ||
+	    !ext4_tcred_qtype(tc->etc_sb, type))
+		return 0;
+	if (op == EXT4_TCRED_QUOTA_INIT &&
+	    !(inode && ext4_tcred_quota_held(inode, type, id)))
+		credits += ext4_tcred_quota(tc, type, id, op);
+	if (!to || !(to->eto_flags & EXT4_TCO_QUOTA(type))) {
+		if (to)
+			to->eto_flags |= EXT4_TCO_QUOTA(type);
+		credits += ext4_tcred_blocks(tc, 1);
+	}
+
+	return credits;
+}
+
+/**
+ * ext4_tcred_quota_obj() - declare a rewrite of a quota entry an inode holds
+ * @tc: declaration context
+ * @key: object identity, or NULL to use @inode
+ * @inode: the inode
+ * @type: quota type (USRQUOTA, GRPQUOTA, PRJQUOTA)
+ *
+ * The entry is counted once per object and @type, see
+ * ext4_tcred_quota_inode().
+ *
+ * Return: credits added
+ */
+unsigned int ext4_tcred_quota_obj(struct ext4_tcred *tc, const void *key,
+				  struct inode *inode, int type)
+{
+	return ext4_tcred_quota_to(tc, ext4_tcred_obj(tc, key, inode), inode,
+				   type, 0, EXT4_TCRED_QUOTA_UPDATE);
+}
+
+static unsigned int ext4_tcred_quota_ids(struct ext4_tcred *tc,
+					 struct ext4_tcred_obj *to,
+					 struct inode *inode,
+					 enum ext4_tcred_qop op)
+{
+	unsigned int credits = 0;
+	int type;
+
+	for (type = 0; type < EXT4_MAXQUOTAS; type++)
+		credits += ext4_tcred_quota_to(tc, to, inode, type,
+					       ext4_tcred_qid(inode, type), op);
+
+	return credits;
+}
+
+/**
+ * ext4_tcred_quota_inode() - declare a change of an inode's quota usage
+ * @tc: declaration context
+ * @inode: the inode, whose user, group and project ids are charged
+ * @op: how much the entries may change
+ *
+ * The entry of each id is rewritten once per inode.  An entry that the
+ * inode holds (ext4_tcred_quota_held()) exists, whatever the @op;
+ * otherwise %EXT4_TCRED_QUOTA_INIT also counts its allocation, once per
+ * id.  The caller calls dquot_initialize() on the inode before, as quota
+ * changes in a handle do not initialize the dquots of an inode.
+ *
+ * Return: credits added
+ */
+unsigned int ext4_tcred_quota_inode(struct ext4_tcred *tc,
+				    struct inode *inode,
+				    enum ext4_tcred_qop op)
+{
+	return ext4_tcred_quota_ids(tc, ext4_tcred_obj(tc, NULL, inode),
+				    inode, op);
+}
+
+#else
+bool ext4_tcred_quota_held(struct inode *inode, int type, u32 id)
+{
+	return false;
+}
+
+unsigned int ext4_tcred_quota_obj(struct ext4_tcred *tc, const void *key,
+				  struct inode *inode, int type)
+{
+	return 0;
+}
+
+unsigned int ext4_tcred_quota(struct ext4_tcred *tc, int type, u32 id,
+			      enum ext4_tcred_qop op)
+{
+	return 0;
+}
+
+unsigned int ext4_tcred_quota_inode(struct ext4_tcred *tc,
+				    struct inode *inode,
+				    enum ext4_tcred_qop op)
+{
+	return 0;
+}
+#endif
+
 /*
  * Extent tree or indirect blocks changed to map @nblocks logically
  * contiguous blocks of @inode in @nextents extents, as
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
-- 
2.43.0

