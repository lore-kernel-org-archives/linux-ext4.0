Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433663;
	b=tyZv1HPX+3Qu6z61/6McOa8AGH982IQoXkylKT2o+Th20rKbxjJnLPdmgPPO9XeSm03y
	 XdqeHpRCz3uAWuu5qnkE7CjLuNJb4zeoQievx33NuzbefG0qZy7Gg875/8WyBzIyOKlqp
	 OkG6CnZsxv1x4yYvoePOxNRais4tGA0hnpaWxROdn7jhtjuiwCk4G/azxo09r+Da8Mdsm
	 ngqytIUahXbBxZJH6I+waKOnXiNnnVMf23FGM9us5tOcUfNesA2TmXDkSuJqQzyd8CPm9
	 DE3PYKPcoq2KzcusF0xs0egxOgMdErtHwIgCnGxtxjf9AgsIovp8lBGkJfOgcrB9oZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OvDSjRt3F4jW4Iqs2Zz2XGUPmSgTPXpJnsRjZQi5Wtw=;
	b=4328/V7nIYAe2lYLc+xLb3lDLuSZ6vVGgc7KusayedRCKjegg5JRSFJlk64iUpH1eFYz
	 mVN2QtobxRWJmrUbRtZgtkKkkq5OODBrOS901UM2Ow+c7vKXEFoIdZcY5nzIofEuIPwJS
	 yShy7tvtJwJk2CsQRGLq+wIzSyY8n+OGvrOuF9svLdbMYi5TPxKHrUmafJ+zKN4NdsZZN
	 ywCSG5oBaUn15FPNk0C5dm25b9uj1fkJn87RdCl55bf0CoG8afWzOSZxCdT498Sw404O6
	 3AU6XdKHBEYHCsG0Vnk32iY6WJX3Fg8C0gnJQsffKL8Y86h99vAEnG02FY2z0YeOFVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rf+ch+JY;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E708606A33A
	for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 15:07:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E708606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rf+ch+JY
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-382afece6d8so500091eec.1
        for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 07:07:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797433662; x=1798038462; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OvDSjRt3F4jW4Iqs2Zz2XGUPmSgTPXpJnsRjZQi5Wtw=;
        b=Rf+ch+JYQXXcP1P75L7kfdY98d2s63v+Gh/DlCiqbDn8X3aUxNwhu6Vy1+MeHVCq7S
         HliUvs60IfA5JC3dUinJUM7baMgZDz6rG/NJfa3HTdKuhLnPppYglqm/YgiTwCVSuAeG
         ONCsmxG0MTNCIBLa/+s8YCLLj5nSynMlgPrerQ3RGWnqw0WsVuWl/9ZgdwMeXOy+EQFP
         E6rK0/u/yBp+aEPz4C6TsctzijCtMmdtjOCIizsaZwmilrXOTXcgQPFiJlH3u7mzJGtD
         cBJDGj8LeHvwnndqMe6uXrN+XiCrnmlxDf6OoG2x1WuVzUj0NVBQeqGAKp+8zSPI0kB3
         HBbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433662; x=1798038462;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OvDSjRt3F4jW4Iqs2Zz2XGUPmSgTPXpJnsRjZQi5Wtw=;
        b=qgWjKnuoF3hL4fbyYarEznki9fndn+qtp/x8NryfiLeM88lorSk/RKuhVLpzKWWHW8
         DUIByPd1pFxJWXZQJjfBFgsDiJn5UDxD4ZpGOKuLVZaHJRGfntrTXWSXnhUEJUt5ykny
         d4kGKUTEnVJjGyd4D4yDlFodr6IjDFS1gRGnrEAQ9wd5wLii3d6v1gQOZN4KL53Zgtq6
         xTNfLNRcR/za4PBIyLYYr34qwV0Fmjho8SuQ+cj5Gp+iruRsP1Zz0fSlVLsQh5AqkiQU
         V9yQ0ml/dzIfEASQBkpj0i/LF1Pl4zk1UohYOFvRw6usX6wF1EEUboSKYMZBK6i0mwoG
         +A0A==
X-Forwarded-Encrypted: i=1; AL+hErEHdEa1j6bCxjIEeihuCQgGTSDjC5DVgne1BHyhyXJpCdaQ00vQpDT7ZcW8KzXmhTFjeUMEVON13UdC@vger.kernel.org
X-Gm-Message-State: AB4q+uHUVaTqU4qkqjWH58XreXyKclRtXFyR4GprpQQYn66eoOUdGt9S
	VExe0mq5tMjusHLvqf24ofl72ZZQo9X59BHDkWn+vGlxHigvfskxnFhC
X-Gm-Gg: AZFdTZfhVfQxCouwUREBa6U5L4LQoG+/YIP29HpO9CP7Loi+2hjuIyN/rqQF3t4KBJd
	9l8+ATfK3j/FLZi2DWpRze+MxqCMWU4Lp/UmlBRiG3meFFlXDFb+z+3OfdfqMmifapa0jWbcrPE
	MzzfarJslHUNujYjSiqaqEC1FWFO7xszF8463EIJwWq7w58/eheW/orBYJ0pdA72WQMVysQXl2E
	H5O2hpjANPOQ7mxBuV+KfPBESoGlC64uC+wkFla1GjdVhfqnu6vUBg+V3w6KcvZ3HwAEy1wqkeY
	ldjXf/WdHtOSoQAArfzjddS0jYt1zrClGrfW5mndIQJ9xOScOlUiTy9tvL3DdlenFP2wyyedMct
	NerwGUeMHj/JKbMxfBmC7TCYZRZow2T59taMKJI1A8EZZh9UWOJnQT5WKxo/jKkFlHXAkdYaf2g
	PeVwnKCZq7eptd3AubbzrAzRM4H5MuwlG2hUXYJ3URNstxl+nRyfUXVVHaZ1aBiZdyUT1l+5zHF
	FJBKaGYK08OYXWeAITsLlMdbLk5ysaHnUiY2BidspMfPIN7dE5qMwITN+c+42q7BrZSQNQeJHT2
	fLGZXDeYZ9OpfjBgEl8budAa1pQEq1NTiA/+43XAuLCc/aQtgpbIcxWNaNChVR21vbosFs/fB8L
	hSxC8VrCHcynDoXwllZAEBFNYo5uyTk0UCI1jN4IMzDdUic5XLXF7Y59OkT0=
X-Received: by 2002:a05:7300:8189:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-38a53e6cb71mr4280737eec.1.1797433662136;
        Wed, 16 Dec 2026 07:07:42 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm273477eec.23.2026.12.16.07.07.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:07:41 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jlayton@kernel.org
Cc: cel@kernel.org,
	alex.aring@gmail.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	neil@brown.name,
	okorniev@redhat.com,
	dai.ngo@oracle.com,
	tom@talpey.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	mjguzik@gmail.com,
	zhaogongyi@bytedance.com,
	hi@tychen.cc,
	linux-fsdevel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v6 01/10] filelock: move nfsd's delegation bloom filters into file locking
Date: Wed, 16 Dec 2026 15:07:21 +0000
Message-ID: <20261216150730.96063-2-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216150730.96063-1-dennylin0707@gmail.com>
References: <20261216150730.96063-1-dennylin0707@gmail.com>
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

nfsd keeps two bloom filters of recently recalled delegations so it does
not grant them again immediately. Move the filters to fs/locks.c so nfsd
and F_SETDELEG can use the same lookup and insertion functions.

The nfsd filter currently hashes a knfsd_fh, which the file locking code
cannot construct. Hash the filehandle that exportfs_encode_fid() returns
for the inode instead, and the inode number and i_generation if it
returns none. Different knfsd filehandles of one inode now share an
entry, while inodes that differ only in their filehandles, such as files
in btrfs snapshots, keep separate entries. FILE_LOCKING selects EXPORTFS
for this, as FHANDLE and FANOTIFY do.

Encoding a filehandle may sleep, so callers compute the key in sleepable
context and keep it. nfsd computes it in nfsd4_file_hash_insert() before
taking inode->i_lock and keeps it in nfs4_file, so the asynchronous
recall callback can record it without dereferencing fi_inode after the
delegation has been returned.

Suggested-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/Kconfig               |   1 +
 fs/locks.c               | 124 +++++++++++++++++++++++++++++++++++++++
 fs/nfsd/nfs4state.c      |  84 ++------------------------
 fs/nfsd/state.h          |   1 +
 include/linux/filelock.h |  17 ++++++
 5 files changed, 147 insertions(+), 80 deletions(-)

diff --git a/fs/Kconfig b/fs/Kconfig
index 70a1d0760d28..f8981917773a 100644
--- a/fs/Kconfig
+++ b/fs/Kconfig
@@ -114,6 +114,7 @@ config EXPORTFS_BLOCK_OPS
 config FILE_LOCKING
 	bool "Enable POSIX file locking API" if EXPERT
 	default y
+	select EXPORTFS
 	help
 	  This option enables standard file locking support, required
 	  for filesystems like NFS and for the flock() system
diff --git a/fs/locks.c b/fs/locks.c
index 6e4ff7fcec05..98bbe5a99d4b 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -49,6 +49,7 @@
  *
  */
 #include <linux/capability.h>
+#include <linux/exportfs.h>
 #include <linux/file.h>
 #include <linux/fdtable.h>
 #include <linux/filelock.h>
@@ -61,6 +62,7 @@
 #include <linux/rcupdate.h>
 #include <linux/pid_namespace.h>
 #include <linux/hashtable.h>
+#include <linux/jhash.h>
 #include <linux/percpu.h>
 #include <linux/sysctl.h>
 
@@ -1486,6 +1488,128 @@ static int posix_lock_inode_wait(struct inode *inode, struct file_lock *fl)
 	return error;
 }
 
+/*
+ * When we recall a delegation, we should be careful not to hand it
+ * out again straight away.
+ * To ensure this we keep a pair of bloom filters ('new' and 'old')
+ * in which the filehandles of recalled delegations are "stored".
+ * If a filehandle appear in either filter, a delegation is blocked.
+ * When a delegation is recalled, the filehandle is stored in the "new"
+ * filter.
+ * Every 30 seconds we swap the filters and clear the "new" one,
+ * unless both are empty of course.  This results in delegations for a
+ * given filehandle being blocked for between 30 and 60 seconds.
+ *
+ * Each filter is 256 bits.  We hash the filehandle to 32bit and use the
+ * low 3 bytes as hash-table indices.
+ *
+ * 'blocked_delegations_lock', which is always taken in block_delegations(),
+ * is used to manage concurrent access.  Testing does not need the lock
+ * except when swapping the two filters.
+ */
+static DEFINE_SPINLOCK(blocked_delegations_lock);
+static struct bloom_pair {
+	int	entries, old_entries;
+	time64_t swap_time;
+	int	new; /* index into 'set' */
+	DECLARE_BITMAP(set[2], 256);
+} blocked_delegations;
+
+/**
+ * delegation_hash - return the key of an inode in the delegation filters
+ * @inode: inode to get the key of
+ *
+ * The key is a hash of the filehandle that exportfs encodes for @inode, so
+ * inodes that differ only in their filehandles, such as files in btrfs
+ * snapshots, get different keys. If no filehandle can be encoded, the
+ * inode number and i_generation are hashed instead.
+ *
+ * Callers keep the key, so that they can look it up or note a recall while
+ * holding a spinlock or after the inode is gone.
+ *
+ * Context: May sleep.
+ * Return: the key of @inode.
+ */
+u32 delegation_hash(struct inode *inode)
+{
+	u32 fh[MAX_HANDLE_SZ / 4];
+	int len = ARRAY_SIZE(fh);
+	int type;
+
+	might_sleep();
+	type = exportfs_encode_fid(inode, (struct fid *)fh, &len);
+	if (type > 0 && type < FILEID_INVALID)
+		return jhash2(fh, len, inode->i_sb->s_dev);
+	return jhash_3words(lower_32_bits(inode->i_ino),
+			    upper_32_bits(inode->i_ino),
+			    inode->i_generation, inode->i_sb->s_dev);
+}
+EXPORT_SYMBOL_GPL(delegation_hash);
+
+/**
+ * delegation_blocked - check whether delegations with a key are blocked
+ * @hash: key of the inode, from delegation_hash()
+ *
+ * Other inodes can share the key, so this can also return true for an
+ * inode that never had a delegation recalled.
+ *
+ * Return: true if a delegation with key @hash was recalled in the last
+ * 30 to 60 seconds.
+ */
+bool delegation_blocked(u32 hash)
+{
+	struct bloom_pair *bd = &blocked_delegations;
+
+	if (bd->entries == 0)
+		return false;
+	if (ktime_get_seconds() - bd->swap_time > 30) {
+		spin_lock(&blocked_delegations_lock);
+		if (ktime_get_seconds() - bd->swap_time > 30) {
+			bd->entries -= bd->old_entries;
+			bd->old_entries = bd->entries;
+			bd->new = 1-bd->new;
+			memset(bd->set[bd->new], 0,
+			       sizeof(bd->set[0]));
+			bd->swap_time = ktime_get_seconds();
+		}
+		spin_unlock(&blocked_delegations_lock);
+	}
+	if (test_bit(hash&255, bd->set[0]) &&
+	    test_bit((hash>>8)&255, bd->set[0]) &&
+	    test_bit((hash>>16)&255, bd->set[0]))
+		return true;
+
+	if (test_bit(hash&255, bd->set[1]) &&
+	    test_bit((hash>>8)&255, bd->set[1]) &&
+	    test_bit((hash>>16)&255, bd->set[1]))
+		return true;
+
+	return false;
+}
+EXPORT_SYMBOL_GPL(delegation_blocked);
+
+/**
+ * block_delegations - block new delegations after a recall
+ * @hash: key of the inode, from delegation_hash()
+ *
+ * New delegations with key @hash are refused for the next 30 to 60
+ * seconds.
+ */
+void block_delegations(u32 hash)
+{
+	struct bloom_pair *bd = &blocked_delegations;
+
+	spin_lock(&blocked_delegations_lock);
+	__set_bit(hash&255, bd->set[bd->new]);
+	__set_bit((hash>>8)&255, bd->set[bd->new]);
+	__set_bit((hash>>16)&255, bd->set[bd->new]);
+	if (bd->entries == 0)
+		bd->swap_time = ktime_get_seconds();
+	bd->entries += 1;
+	spin_unlock(&blocked_delegations_lock);
+}
+EXPORT_SYMBOL_GPL(block_delegations);
+
 static void lease_clear_pending(struct file_lease *fl, int arg)
 {
 	switch (arg) {
diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 45c105a1fd2b..8d037a3a8c2d 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -41,7 +41,6 @@
 #include <linux/ratelimit.h>
 #include <linux/sunrpc/svcauth_gss.h>
 #include <linux/sunrpc/addr.h>
-#include <linux/jhash.h>
 #include <linux/string_helpers.h>
 #include <linux/fsnotify.h>
 #include <linux/rhashtable.h>
@@ -1195,83 +1194,6 @@ static void nfs4_free_deleg(struct nfs4_stid *stid)
 	atomic_long_dec(&nn->nfsd_delegations);
 }
 
-/*
- * When we recall a delegation, we should be careful not to hand it
- * out again straight away.
- * To ensure this we keep a pair of bloom filters ('new' and 'old')
- * in which the filehandles of recalled delegations are "stored".
- * If a filehandle appear in either filter, a delegation is blocked.
- * When a delegation is recalled, the filehandle is stored in the "new"
- * filter.
- * Every 30 seconds we swap the filters and clear the "new" one,
- * unless both are empty of course.  This results in delegations for a
- * given filehandle being blocked for between 30 and 60 seconds.
- *
- * Each filter is 256 bits.  We hash the filehandle to 32bit and use the
- * low 3 bytes as hash-table indices.
- *
- * 'blocked_delegations_lock', which is always taken in block_delegations(),
- * is used to manage concurrent access.  Testing does not need the lock
- * except when swapping the two filters.
- */
-static DEFINE_SPINLOCK(blocked_delegations_lock);
-static struct bloom_pair {
-	int	entries, old_entries;
-	time64_t swap_time;
-	int	new; /* index into 'set' */
-	DECLARE_BITMAP(set[2], 256);
-} blocked_delegations;
-
-static int delegation_blocked(struct knfsd_fh *fh)
-{
-	u32 hash;
-	struct bloom_pair *bd = &blocked_delegations;
-
-	if (bd->entries == 0)
-		return 0;
-	if (ktime_get_seconds() - bd->swap_time > 30) {
-		spin_lock(&blocked_delegations_lock);
-		if (ktime_get_seconds() - bd->swap_time > 30) {
-			bd->entries -= bd->old_entries;
-			bd->old_entries = bd->entries;
-			bd->new = 1-bd->new;
-			memset(bd->set[bd->new], 0,
-			       sizeof(bd->set[0]));
-			bd->swap_time = ktime_get_seconds();
-		}
-		spin_unlock(&blocked_delegations_lock);
-	}
-	hash = jhash(&fh->fh_raw, fh->fh_size, 0);
-	if (test_bit(hash&255, bd->set[0]) &&
-	    test_bit((hash>>8)&255, bd->set[0]) &&
-	    test_bit((hash>>16)&255, bd->set[0]))
-		return 1;
-
-	if (test_bit(hash&255, bd->set[1]) &&
-	    test_bit((hash>>8)&255, bd->set[1]) &&
-	    test_bit((hash>>16)&255, bd->set[1]))
-		return 1;
-
-	return 0;
-}
-
-static void block_delegations(struct knfsd_fh *fh)
-{
-	u32 hash;
-	struct bloom_pair *bd = &blocked_delegations;
-
-	hash = jhash(&fh->fh_raw, fh->fh_size, 0);
-
-	spin_lock(&blocked_delegations_lock);
-	__set_bit(hash&255, bd->set[bd->new]);
-	__set_bit((hash>>8)&255, bd->set[bd->new]);
-	__set_bit((hash>>16)&255, bd->set[bd->new]);
-	if (bd->entries == 0)
-		bd->swap_time = ktime_get_seconds();
-	bd->entries += 1;
-	spin_unlock(&blocked_delegations_lock);
-}
-
 static struct nfs4_delegation *
 __alloc_init_deleg(struct nfs4_client *clp, struct nfs4_file *fp,
 		   struct nfs4_clnt_odstate *odstate, u32 dl_type,
@@ -1282,7 +1204,7 @@ __alloc_init_deleg(struct nfs4_client *clp, struct nfs4_file *fp,
 	struct nfs4_stid *stid;
 	long n;
 
-	if (delegation_blocked(&fp->fi_fhandle))
+	if (delegation_blocked(fp->fi_deleg_hash))
 		return ERR_PTR(-EAGAIN);
 
 	n = atomic_long_inc_return(&num_delegations);
@@ -6232,6 +6154,8 @@ nfsd4_file_hash_insert(struct nfs4_file *new, const struct svc_fh *fhp)
 	struct nfs4_file *fi;
 	int err;
 
+	new->fi_deleg_hash = delegation_hash(inode);
+
 	rcu_read_lock();
 	spin_lock(&inode->i_lock);
 
@@ -6386,7 +6310,7 @@ static bool nfsd4_cb_recall_prepare(struct nfsd4_callback *cb)
 	struct nfsd_net *nn = net_generic(dp->dl_stid.sc_client->net,
 					  nfsd_net_id);
 
-	block_delegations(&dp->dl_stid.sc_file->fi_fhandle);
+	block_delegations(dp->dl_stid.sc_file->fi_deleg_hash);
 
 	/*
 	 * We can't do this in nfsd_break_deleg_cb because it is
diff --git a/fs/nfsd/state.h b/fs/nfsd/state.h
index 7afdf6ef6727..51baaadccb68 100644
--- a/fs/nfsd/state.h
+++ b/fs/nfsd/state.h
@@ -813,6 +813,7 @@ struct nfs4_file {
 	struct nfsd_file	*fi_rdeleg_file;
 	int			fi_delegees;
 	struct knfsd_fh		fi_fhandle;
+	u32			fi_deleg_hash;
 	bool			fi_had_conflict;
 #ifdef CONFIG_NFSD_PNFS
 	struct list_head	fi_lo_states;
diff --git a/include/linux/filelock.h b/include/linux/filelock.h
index e909db319067..4131599a14cb 100644
--- a/include/linux/filelock.h
+++ b/include/linux/filelock.h
@@ -234,6 +234,9 @@ int generic_setlease(struct file *, int, struct file_lease **, void **priv);
 int kernel_setlease(struct file *, int, struct file_lease **, void **);
 int vfs_setlease(struct file *, int, struct file_lease **, void **);
 int lease_modify(struct file_lease *, int, struct list_head *);
+u32 delegation_hash(struct inode *inode);
+bool delegation_blocked(u32 hash);
+void block_delegations(u32 hash);
 u32 inode_lease_ignore_mask(struct inode *inode);
 
 struct notifier_block;
@@ -436,6 +439,20 @@ static inline int lease_modify(struct file_lease *fl, int arg,
 	return -EINVAL;
 }
 
+static inline u32 delegation_hash(struct inode *inode)
+{
+	return 0;
+}
+
+static inline bool delegation_blocked(u32 hash)
+{
+	return false;
+}
+
+static inline void block_delegations(u32 hash)
+{
+}
+
 struct files_struct;
 static inline void show_fd_locks(struct seq_file *f,
 			struct file *filp, struct files_struct *files) {}
-- 
2.43.0

