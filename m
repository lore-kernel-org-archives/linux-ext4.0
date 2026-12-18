Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590651;
	b=o9vnVQZ8Yz4ygWYENLGYtT+cscOgjWoUPc6e1iZR4R6/StLJSoZld4CupUAeVLz48cK7
	 h3916kI6AdneiyZxlBFN4dPJIXVDohq1xuRGep/iUQPdcpWwhfp5KcIsOn4Yvf+LOZVps
	 cI7tFTdHsqimoSqimyq/Xa2Kh/pHHemGkPhasM92wZWOA9CSvGoTayQeU5USOPHFwGTi7
	 KEG9hVuWrGaTo/pylk8cM98Q17j/ojtADB/MBbSOl/sPKoHjx5+ZS9yy+ksrhcglIvydp
	 IWqG5Fo5MYDidMLJFb9nGGdj7itOA2cCYtg/yL1m0oaGB/Xk+W2/gjBdgIsRcUhG39w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+/DNv7L+3b621QXEJQ5rorGlkbyZK5iBnDEIue7P5dU=;
	b=nPMvQ3aAlFuPQAdtUh6+yW9PLCzBJ1yPgJmoohY1HX9jNkBI7SFyZq2IO4Md1oQc0dE8
	 DKVxjvptPxbHyRItpIGSp312Rudc1BWuDaxxtrwMTqLd+Szz+gVF1Gx2WB5JSsm7wsfbY
	 ouPQ1cPfFZdqqD/X9Beq2oktHC3Dw4pQJykJfIw7ea7skLyKF+2kzUD+PoXfk5pL5sU1r
	 yqZ3+sjkN6DQydf25DGWlr9/iR/7pX1GjknXAA5aQ6OeEkEtRRFVAKv9g0I0Qw7hJPmQj
	 jB1MHK0IDnoqKCOExRYZPIuAKlQKANnSpRS+8BRDzvDoUQR9em+gUBKZj9fWnvngC2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VjgCQDPi;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F7D606A6BB
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 10:44:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74F7D606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VjgCQDPi
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-38a285505cdso35497eec.0
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 02:44:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590650; x=1798195450; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+/DNv7L+3b621QXEJQ5rorGlkbyZK5iBnDEIue7P5dU=;
        b=VjgCQDPiDf0GeVvhFdiPNxptwsOcCQU8WN99nPbm2/n3Svqxw+YFYtjJwehAyoxfQ1
         uFJ58lbUzu1P+9flOI94Rcn+CmjDiUP7l0N9fbKfwQwW8yMTXBiFcvqhbGw+o1tBRkKs
         dX0W/+eGHNjpcm4UAlhMCxTWlCVnH5ZNgBm0/xWO9zQM80oe7uiBK3qYJYh51NHNVW3x
         lesz2H0HyMWD+PmhA9XnhR17aC/bfs2ATsv7Tk7UyJt+kPbC/PYioALtQSlx8T4bM1yH
         2Z2UU9246ndhIC24qRpVgp6draU8lQ/pFM9SQSk0VOm359Xg5Da8loojz1sUcib0Wn7y
         Qv/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590650; x=1798195450;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+/DNv7L+3b621QXEJQ5rorGlkbyZK5iBnDEIue7P5dU=;
        b=CJszv6Ei20MMu9dDb+UwfLcXo1Vk1B2eStJbAT6vvZB10HzFDr6P7oJUpN8KQ9Na1z
         l9/6ajMjDuWtYAr6iX0LTz5fSP3Ttjcz3emtk2zjU/cqXiL2r7LF9kSUbIo6EhAVrPzH
         hrfp45NgHhs8ddx2YZn8PqPMpgz35790S9nzWnEOKLTJh0jpv13Pv+PfP0soUkYhFs9E
         V76qACLD/SGkzbvD0/PMz6qBedvVap3tTKH+eklSL7XYVvDLxV3pLroi0XNZn3O6/ukD
         qk43GTpFURQgBHMDWMb9BvqvpzuaocX5PymVWcfaHsO69LIMuVFRIL9SX6691du51WrE
         8ZNA==
X-Forwarded-Encrypted: i=1; AL+hErGWpKAPmqXvH3PiY+3Vo06yS/oTPM1LbbSL1ybHacdmmd7h4mYw6ULgFQIxxSRxAKzVztO3IuWxGYFB@vger.kernel.org
X-Gm-Message-State: AB4q+uFOG51xnqACOfwoZOasjpo5fXjAROnWbj1sK00tQN7PrhuN0U7Q
	aDJZcAx5lX1U1u2eYPYIgNGbB86/ryoWYyi2qNVILQ0K39/rDq1boZa+
X-Gm-Gg: AZFdTZey3Fry41Q5aip5qYAiYdMWACXQMg7dgQGpvu/+MAPl87NCpLnPN8LKmUvCbxg
	+S7Lue8LLkASrnO1t1NtoARb1WOpf1ACL+bWFgWAnt6RjhaQyyJXEPWkgooU3J8bHfXydplab22
	Guhv8lJ9GSSBpxDfaMHhgrDc9aMP5s1Awah0Fgl0JHNQwYmiYMAP2MBMyRnn+OmwTcVeXk2r23s
	0oeiBa/avDKPCTOPkiasfOeWr6jrlddR2sLCBLO0F3tSJLIz+i/l4so8nhUgbqdzfYqjfyZH+E6
	KV/uIHX5zffUhUBV0PT0XdZYbOYHLeJ3Nrf0lhP7VI9QuE1JPURYnTCtZRfU6muWKNILgsI+coy
	g9CVBnKVCKG2MlYiPs+AvcM4txETEIloBvcgDKZCupdbmfJGudwv/YEeTJ6y66AL/ziFgypbu8y
	FgMRpU8kBN/hiZBhh2FkYXQkL7DJl6LLfKeDmb7bAP/gTvaujuHoLz7xhlFAqUuXDJeivD3PbbS
	9H1rvjClN74Abnu/X46P+1AHgd4eP7ktmPRFk5WyfT59KAT+iMHb2ajrmhwbexyGJaVS7lJBAoe
	DTI3V3IZRVDB8IQUnF75TLjmddD+fKdvXH3dEGrP7DNBoG0CRwVUhNmU9QgTEbWlwMSvHpG/WxV
	XcyZm08J4FP/yEXr3W8d8C6fkRAMuGq4vazodfj8HbD20utON88cGMn7jNO8=
X-Received: by 2002:a05:7301:1686:b0:386:9e9c:867 with SMTP id 5a478bee46e88-38a72603cadmr7235257eec.10.1797590649665;
        Fri, 18 Dec 2026 02:44:09 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm21884803eec.18.2026.12.18.02.44.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:44:09 -0800 (PST)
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
Subject: [PATCH v7 05/10] filelock: trace delegation grants blocked by the bloom filter
Date: Fri, 18 Dec 2026 10:43:50 +0000
Message-ID: <20261218104355.47010-6-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218104355.47010-1-dennylin0707@gmail.com>
References: <20261218104355.47010-1-dennylin0707@gmail.com>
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

The shared filter can refuse requests from both nfsd and F_SETDELEG.
Add a tracepoint at the common lookup result so each refusal caused by
a filter hit is reported once, with the device and full inode number.
delegation_blocked() now takes the inode along with its key for this.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c                      | 33 +++++++++++++++++++++------------
 fs/nfsd/nfs4state.c             |  2 +-
 include/linux/filelock.h        |  4 ++--
 include/trace/events/filelock.h | 20 ++++++++++++++++++++
 4 files changed, 44 insertions(+), 15 deletions(-)

diff --git a/fs/locks.c b/fs/locks.c
index 18242eea32e4..34e613c249e1 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1564,17 +1564,7 @@ u32 delegation_hash(struct inode *inode)
 }
 EXPORT_SYMBOL_GPL(delegation_hash);
 
-/**
- * delegation_blocked - check whether delegations with a key are blocked
- * @hash: key of the inode, from delegation_hash()
- *
- * Other inodes can share the key, so this can also return true for an
- * inode that never had a delegation recalled.
- *
- * Return: true if a delegation with key @hash was recalled in the last
- * 30 to 60 seconds.
- */
-bool delegation_blocked(u32 hash)
+static bool delegation_hash_blocked(u32 hash)
 {
 	struct bloom_pair *bd = &blocked_delegations;
 
@@ -1597,6 +1587,25 @@ bool delegation_blocked(u32 hash)
 
 	return false;
 }
+
+/**
+ * delegation_blocked - check whether delegations on an inode are blocked
+ * @inode: inode to check
+ * @hash: key of @inode, from delegation_hash()
+ *
+ * Other inodes can share the key, so this can also return true for an
+ * inode that never had a delegation recalled.
+ *
+ * Return: true if a delegation with key @hash was recalled in the last
+ * 30 to 60 seconds.
+ */
+bool delegation_blocked(struct inode *inode, u32 hash)
+{
+	if (!delegation_hash_blocked(hash))
+		return false;
+	trace_deleg_blocked(inode);
+	return true;
+}
 EXPORT_SYMBOL_GPL(delegation_blocked);
 
 /**
@@ -2114,7 +2123,7 @@ generic_add_lease(struct file *filp, int arg, struct file_lease **flp, void **pr
 		goto out;
 
 	error = -EAGAIN;
-	if (is_deleg && delegation_blocked(lease->fl_deleg_hash))
+	if (is_deleg && delegation_blocked(inode, lease->fl_deleg_hash))
 		goto out;
 
 	locks_insert_lock_ctx(&lease->c, &ctx->flc_lease);
diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index e383c2ceebc3..58ca2da9fecc 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -1225,7 +1225,7 @@ __alloc_init_deleg(struct nfs4_client *clp, struct nfs4_file *fp,
 	long n;
 
 	nfsd4_file_set_deleg_key(fp);
-	if (delegation_blocked(fp->fi_deleg_hash))
+	if (delegation_blocked(fp->fi_inode, fp->fi_deleg_hash))
 		return ERR_PTR(-EAGAIN);
 
 	n = atomic_long_inc_return(&num_delegations);
diff --git a/include/linux/filelock.h b/include/linux/filelock.h
index ed07ede323df..2bb0c489ddc3 100644
--- a/include/linux/filelock.h
+++ b/include/linux/filelock.h
@@ -236,7 +236,7 @@ int kernel_setlease(struct file *, int, struct file_lease **, void **);
 int vfs_setlease(struct file *, int, struct file_lease **, void **);
 int lease_modify(struct file_lease *, int, struct list_head *);
 u32 delegation_hash(struct inode *inode);
-bool delegation_blocked(u32 hash);
+bool delegation_blocked(struct inode *inode, u32 hash);
 void block_delegations(u32 hash);
 u32 inode_lease_ignore_mask(struct inode *inode);
 
@@ -445,7 +445,7 @@ static inline u32 delegation_hash(struct inode *inode)
 	return 0;
 }
 
-static inline bool delegation_blocked(u32 hash)
+static inline bool delegation_blocked(struct inode *inode, u32 hash)
 {
 	return false;
 }
diff --git a/include/trace/events/filelock.h b/include/trace/events/filelock.h
index f11284be01ea..b9a04be37aae 100644
--- a/include/trace/events/filelock.h
+++ b/include/trace/events/filelock.h
@@ -275,6 +275,26 @@ TRACE_EVENT(leases_conflict,
 		show_fl_type(__entry->b_fl_type))
 );
 
+TRACE_EVENT(deleg_blocked,
+	TP_PROTO(struct inode *inode),
+
+	TP_ARGS(inode),
+
+	TP_STRUCT__entry(
+		__field(u64, i_ino)
+		__field(dev_t, s_dev)
+	),
+
+	TP_fast_assign(
+		__entry->s_dev = inode->i_sb->s_dev;
+		__entry->i_ino = inode->i_ino;
+	),
+
+	TP_printk("dev=0x%x:0x%x ino=0x%llx",
+		  MAJOR(__entry->s_dev), MINOR(__entry->s_dev),
+		  __entry->i_ino)
+);
+
 #endif /* _TRACE_FILELOCK_H */
 
 /* This part must be outside protection */
-- 
2.43.0

