Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322368;
	b=hBVNeGDVt2Q38lJCQWuC4+RcMuL7mpqf6CIGe80pV7fV1pHQYQZxaGtrdcUuHDIS6JKX
	 3FGin+D6l9UsD5nUv1cOGqoIKlQpPi/eBueGPSWXiTbfPqH6Fb4tPZevTddazF5JiiQ3f
	 BTLb3ivOdZ0hrRq45jseNevyRiJZC46lDiCQr+Jze6RHFBpoaI1ADOgQrsZnaJWOmlM98
	 tIn5/OxjDtyW2rg/QtNcQugaZs1v43kW9VWh2ISKb5qbFMWNH1/QxMmOQ9RJUjtPR8/tI
	 Hd31V6eVVlGbr3aO5zK6QwKcvAIACTd1Z4yrIKwIGt+PIxjz12nDWj4HXv//v/+CpSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EjHeMAW/jFmyQAxfIUtE4MMirqPq0Y3iRdnZsssRAjQ=;
	b=rGT/QyJ6dNIO1Te+KNw11ncLWAmAQ28q/iNgK+fcriaOOF2ttkMjHKSDXd/U6LDU3K8w
	 lVOqX2bzpU7OYLTQ/CbOqBOjTAFD9MZ7HmXaMZBPYh14O6vMYlYTp8kTvquYwsPVrQn6y
	 rzjL3aPrIjePhFgsLHJmwvnjpLk1b5/znDXZyLkGflYnIOR+z3BtMm5b6wCoH4VaDoKSz
	 aDXe0rtR0fCmtEqgTsTw8IIxqZJzIOlvobAD50KR/2aVvbZie615VY9rg+hotLph/uLQW
	 x1zs69GeZQp5mZMmWZgyszJh9ILPPWjeufkdlPendKH020bX95eKnEU3Pvw3Y0p3mMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AbzHP7jE;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FED6606A68D
	for <linux-ext4@vger.kernel.org>; Tue, 15 Dec 2026 08:12:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FED6606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AbzHP7jE
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-33e5ae86ff2so28711eec.0
        for <linux-ext4@vger.kernel.org>; Tue, 15 Dec 2026 00:12:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322366; x=1797927166; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EjHeMAW/jFmyQAxfIUtE4MMirqPq0Y3iRdnZsssRAjQ=;
        b=AbzHP7jE018vkcVsQX9KRTcJTtHLgnvlDcPhqYKWZHOExTSfCffFMlZ/uWfazYB87G
         NkdptmIg3X+z1R1lhct58CttHoOauon9XII1FT7OYecZ53MrNE1pi3X1k+zyAUYlBrgJ
         5A0KgWE0ahOm/ExgMkXlhRWXUETvUS70QEidHKfTM5T32xpYBVx8WT6smOs6NDSmZDcM
         LOMN7imAwJSH73B0ziFJk7jo3A9B2KSQW5VF9AaLY20J/xymW6ZIWOE0rcnrrfCWUBvj
         N2mxbAU0ecVF4WQvxwJL5GKak7b+ntTonGbbA9MXJLSMuVWuQCd2SRizCpn0dfPQHKBp
         JSWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322366; x=1797927166;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EjHeMAW/jFmyQAxfIUtE4MMirqPq0Y3iRdnZsssRAjQ=;
        b=LxGoWR7KAT3Cadekb7jXS1FLdtW9AT+M60WZ3c08WqpCTeg026MZIcn2AiqsCn0MO1
         oES+5ChNuJLrePh6pV2oQ5OsfQFN4Ugo38ptxEeOcA3iIqktKB7KkWhqNLJP7zGxlza/
         n//VnAESWPyolEvLbKcn+7KJMn8SXkEZEyt+rxhyylpIis8KJrbVvZtw9lr8q6nABGJV
         Xl6EhJBXt8AzAdbEyLS/OwkRkLkEhu+A/PvzjWOSDCReeVfIeeZwE0pMJK0LKwbLnXc6
         d3AvvIu+2sx3yj0K9MJX0r/GQJZQtdttymp481sBGGLT7qgS+kgjSxIARnif23AVxkBS
         As7A==
X-Forwarded-Encrypted: i=1; AL+hErFykvBOHwKK0K7gVX8mm/WRdXN02g3aNfPT2kuxerYGr9j2jof8EEJkiiiTExmVVDNoBv2lwgEfM0Y4@vger.kernel.org
X-Gm-Message-State: AB4q+uFVMsqrRc31kDwAQd3uYgaywcuGvO8UrD3uY4hNv4TeYX0ADVDT
	k+aSNp52sp0dzKmws8gbcxZm/zDeiJNcoBTGWeyylSNeBPJnZBp3Rkf+
X-Gm-Gg: AZFdTZfiooHRhRjXHLvRyFjPl6usPy2z4AWftOdbseym6ji2gCbprh5owAkyjotyYhA
	QLU3AuK5roRa0qCJFHPb6W7Ktj6Kr2Q+a9l1JeCkvPTeH8Yezmaemw1tuBBB1oX5K/a2ZJ3q2yW
	8FqblQgCs3UGzJYqaysBbYyoPwzGS85CQRZn1bCZUp5iEMFaV61S2hwpZvt6aIU3jL4+F+0EgXb
	ygSiZjU3+id+RD76TzgAr4xg0MJj3b2dFME7XO9KqoPQAfO6ArF05hb6FP0Q8ErifAgwDl4P8NF
	Xj4eh9Szh2cgKjbvUtJ7Py5YZPHIZibXE09tQKvoaUa/UgY8o5TTf2e4FiJAgq/RHy2HsDw+exl
	qJlhCIsSyicsr4iVDtgf0/DHu7aFzfzamxKLi9tGfh72hAquPC2rejGaNE4vsMwVPwWhWQ1zbYe
	s+86joiHHHQKIwbv8MqbYi08LYEf3cf4K9Fm5ITvzmnZUfmw2Rd9P37qlgXf2NFv22GF6hXJFWq
	097kNrvKs8hSFt48c1M6Kzh2XJyB85hOaucLIWYaEYTiUgicPzqUjrg5JpVfREKP3tn+Id10dN0
	IuX0NZxaEZfS+EN9n4Jcr6+gQbqrJJF5yJ4Mw6DIgLf3SRJyrB2TWkD+Ix0zgo/UkwNK1F+/oD2
	77TKisz9Ua9Oubvd9WD5snId8HANHJh6KsNE6qyYr3doRYNVCrmYV6GGqGDk=
X-Received: by 2002:a05:7300:ec0c:b0:386:959c:11ac with SMTP id 5a478bee46e88-38a40aa1f02mr1892819eec.6.1797322366358;
        Tue, 15 Dec 2026 00:12:46 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm3340554eec.8.2026.12.15.00.12.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:12:46 -0800 (PST)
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
Subject: [PATCH v5 1/9] filelock: move nfsd's delegation bloom filters into file locking
Date: Tue, 15 Dec 2026 08:12:23 +0000
Message-ID: <20261215081231.96219-2-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215081231.96219-1-dennylin0707@gmail.com>
References: <20261215081231.96219-1-dennylin0707@gmail.com>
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
cannot construct. Hash s_dev, both halves of i_ino, and i_generation
instead, so different filehandles for the same inode now share one
entry. Generating a filehandle at the existing call sites would invoke
filesystem encode_fh methods that may sleep while these paths hold
spinlocks.

Save the hash in nfs4_file when it is initialized, while the inode is
alive. The asynchronous recall callback can then record that hash
without dereferencing fi_inode after the delegation has been returned.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c               | 113 +++++++++++++++++++++++++++++++++++++++
 fs/nfsd/nfs4state.c      |  83 ++--------------------------
 fs/nfsd/state.h          |   1 +
 include/linux/filelock.h |  17 ++++++
 4 files changed, 134 insertions(+), 80 deletions(-)

diff --git a/fs/locks.c b/fs/locks.c
index 6e4ff7fcec05..2030f1b5f994 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -61,6 +61,7 @@
 #include <linux/rcupdate.h>
 #include <linux/pid_namespace.h>
 #include <linux/hashtable.h>
+#include <linux/jhash.h>
 #include <linux/percpu.h>
 #include <linux/sysctl.h>
 
@@ -1486,6 +1487,118 @@ static int posix_lock_inode_wait(struct inode *inode, struct file_lock *fl)
 	return error;
 }
 
+/*
+ * When we recall a delegation, we should be careful not to hand it
+ * out again straight away.
+ * To ensure this we keep a pair of bloom filters ('new' and 'old')
+ * in which the inodes of recalled delegations are "stored".
+ * If an inode appears in either filter, a delegation is blocked.
+ * When a delegation is recalled, the inode is stored in the "new"
+ * filter.
+ * Every 30 seconds we swap the filters and clear the "new" one,
+ * unless both are empty of course.  This results in delegations for a
+ * given inode being blocked for between 30 and 60 seconds.
+ *
+ * Each filter is 256 bits.  We hash the inode to 32bit and use the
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
+ * A caller that may note a recall after the inode is gone can compute the
+ * key while the inode is alive and pass it to block_delegations() later.
+ *
+ * Return: a hash of the inode number, i_generation and s_dev.
+ */
+u32 delegation_hash(struct inode *inode)
+{
+	return jhash_3words(lower_32_bits(inode->i_ino),
+			    upper_32_bits(inode->i_ino),
+			    inode->i_generation, inode->i_sb->s_dev);
+}
+EXPORT_SYMBOL_GPL(delegation_hash);
+
+static bool delegation_hash_blocked(u32 hash)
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
+
+/**
+ * delegation_blocked - check whether delegations on an inode are blocked
+ * @inode: inode to check
+ *
+ * Other inodes can share the key, so this can also return true for an
+ * inode that never had a delegation recalled.
+ *
+ * Return: true if a delegation on @inode was recalled in the last 30 to
+ * 60 seconds.
+ */
+bool delegation_blocked(struct inode *inode)
+{
+	return delegation_hash_blocked(delegation_hash(inode));
+}
+EXPORT_SYMBOL_GPL(delegation_blocked);
+
+/**
+ * block_delegations - block new delegations after a recall
+ * @hash: key of the inode, from delegation_hash()
+ *
+ * New delegations on the inode are refused for the next 30 to 60 seconds.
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
index 45c105a1fd2b..ea478ed4635d 100644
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
+	if (delegation_blocked(fp->fi_inode))
 		return ERR_PTR(-EAGAIN);
 
 	n = atomic_long_inc_return(&num_delegations);
@@ -5599,6 +5521,7 @@ static void nfsd4_file_init(const struct svc_fh *fh, struct nfs4_file *fp)
 	memset(fp->fi_access, 0, sizeof(fp->fi_access));
 	fp->fi_aliased = false;
 	fp->fi_inode = d_inode(fh->fh_dentry);
+	fp->fi_deleg_hash = delegation_hash(fp->fi_inode);
 #ifdef CONFIG_NFSD_PNFS
 	INIT_LIST_HEAD(&fp->fi_lo_states);
 	atomic_set(&fp->fi_lo_recalls, 0);
@@ -6386,7 +6309,7 @@ static bool nfsd4_cb_recall_prepare(struct nfsd4_callback *cb)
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
index e909db319067..4e180337541d 100644
--- a/include/linux/filelock.h
+++ b/include/linux/filelock.h
@@ -234,6 +234,9 @@ int generic_setlease(struct file *, int, struct file_lease **, void **priv);
 int kernel_setlease(struct file *, int, struct file_lease **, void **);
 int vfs_setlease(struct file *, int, struct file_lease **, void **);
 int lease_modify(struct file_lease *, int, struct list_head *);
+u32 delegation_hash(struct inode *inode);
+bool delegation_blocked(struct inode *inode);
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
+static inline bool delegation_blocked(struct inode *inode)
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

