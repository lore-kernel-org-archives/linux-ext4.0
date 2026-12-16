Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433669;
	b=xA+73+u/DLz2/GYLHq7WyUj4shdkegwx4psipRN4PRH5wNs9TlRk6Y5mQJJHAMTst9L0
	 mX/22JOmylNX3Yj5U9+W+CmfccHZmSy2JY1XqlPXvZWBa8+ZXCgWKBqLeCpZzwrsVbdIq
	 lCSXlVglwefmsoRQeYAO27ZUldnnR8NO3WezNbNijQdpXIRYuDK/cPOLqI9/wQJXSkB0A
	 oB2RFwrCEG0b+U69SCz6Zf3jvhzKiTTLzsSxcttTzdg3bQzL/+T+nLcjE5G/hTy+xmj0K
	 OfuEM7/kHvdpMI3nU/HsevyyzYAFSfZe4DL3tZXYpTdEP9jLZgpg5u6Bw0XntBFkETQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5oZUkLL39ZhrNfSp8ruw7fk24MJTFgw1OxKXF0KbZbY=;
	b=Q/yoXNu9pj5q2oX6igl5WoTNSbwItnT1X9xrC+Mk2fpfQetn4K1tk3DGitqyWdQ4PkgG
	 g23jea1deauU9VdxWKO5ETcBJcHxjUWu8+hJcG9k/iIZai3YfOpjy/9R6q5ZHrDMfnwOA
	 iHXsqI9zz2HTBLMwuchzres0Ol5dDE+C30vnHobxfd6ipdR/h+ge0R+CqyPTrAhb6ieaZ
	 cKKDETlibxmrTdrwS9DEfvrKY1ZSV98GWlRRExMBrfvfMr+Gpy4dw6Nzlc56LSl/DBG1l
	 gvAFqXhLrNEK9INHkH/ie+EYA++cBY4/YAnmvbVCJJbBuCrMfYYEXTXqLGgnb9pBXxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0xKpzMIy;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 789E3606A331
	for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 15:07:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 789E3606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0xKpzMIy
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38741546de9so492831eec.0
        for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 07:07:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797433668; x=1798038468; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5oZUkLL39ZhrNfSp8ruw7fk24MJTFgw1OxKXF0KbZbY=;
        b=0xKpzMIyZoZzwnIFsGqLC2isHqRpHyZXTCIYjlWXO8ZKU61jSSBNFWRRMW/+Po+3CK
         /g4aJ98l2NtHTSotnQjedVjTGExA39p9ZQJIlP/HyP+lBiN6K5p8zQjQ1ZO/JlCEq8VY
         /A0Z7wQxfVFyBjgMAhfl9WTXcikJP+8+3VUZujzeYgGdbPTKFA/RRrPGzwaUGc2WD4io
         zzEOMiDFhFexpzLb7BwnCGvTcqmzkiyT/PS9qbbGU6Pu+t9bRAybX6tcalUKDa0tWrvP
         rNHjMcBIteFZhoXZIcyKrRgMZktBqsbnQCJP07Jc41uMQV5y3Srw9++ToQzrdEQP8HHG
         RuPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433668; x=1798038468;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5oZUkLL39ZhrNfSp8ruw7fk24MJTFgw1OxKXF0KbZbY=;
        b=nQh9qpKWAewp5VSNN1HerllA+JH6QKrQvbc45C4lHyVJ0yL3jMqeHCtCPO74m+eW/n
         DYn8ImHJ/tPPZuvSEfbNOh89ku2Wrp++WEqum6+j50p8KXDx1/NiOI68SkkV0pVRlnqS
         jlvJX85YJR0anIqwbL9Zysz7ZcZdtyOtv0/fhZSj5etNJHt+/6CoTe7OvegYFYslfqX4
         OBGno7U+q7hBT/kIiw9R8h0uwV87DL+nkvYk0CqfHCDEdEfj1nu3UxG9BM9HlsBK+OOZ
         axRzbIEpSw5aZne8jvUChPDWMOJI6yck4Vjw3W/tFBBoKBzDVykd7VRURy/gsAC5QACV
         kZug==
X-Forwarded-Encrypted: i=1; AL+hErHpNWj704Dlkj2Kkb6ZjP4HKoy++ZoBDxxrlpV6uKSXqO1IuI7pxvsWEBYD3TgaEcdKPnc+Zd+LIDdf@vger.kernel.org
X-Gm-Message-State: AB4q+uFwPGy0gLceFKWYJv8O2dajV5IYFH3bb1iTKs17Khv4pHf0Z2O/
	2TXqktYSYcexDe17cnZ2B2qLnvnLnwp2LYEHSnCWPW+ni5I5v1f//w8R
X-Gm-Gg: AZFdTZe4cJY3k9GvUdlBNWGdrfj4aqhv6TIrt4vKH7hvICuwfC3a4Ipr6NzzkymIHpr
	QZWBxhmfRssbBdgNAo/5IEelIAtvc2QJnuIQjqxiJqJ3ZpbxgXGJD41pe6wVB4R72rVAqvLjW/G
	gNelJsk+I+k7z6Z5W1LSfLby5DURTjOTGI3SeikP51FraM4Ij01kzltj833wk13Kj5jkzQbI6ps
	hoZRVCpJSVO1h8X2sAwqLTTpT9o46nwt82cNjrWFNXa6LbTHBv/Tp7eI8Kw2sAXfQtMrWRcVzC7
	gqIuuoobxnCUNix5zrjgTuiaOsH8nA01DXqUve2VmfSKrByHQq/Fc83VR1RqgrifYberZZiZdnv
	7fvjnxAasrY+9WwjSoESUlIaU6stxj5tP/0ma5IYuVkptIAKh9e30aKS0yvmStfgkE9G3gIQdrB
	OqrQrJfF0STsmCpGavoG/nqVfYpdz7rpORRXQTRVK1E8rr/j76UWRg6CFSkjtqSWvKdGhN1KgB8
	IvJB3yRXrZnWErCg1WiMBq3f6mFlyjnAUOVZV2uQBfaJe+uxY8iGLmDdjxpr/Iil/mXYjmy+zm9
	XAoZZ33kzEQPMWpDaN1TCtfkjKfQRg/IXYhkivDUJ8KJfZpXFXt1YzFcwRGBIkU3v3DuKfG6UDv
	O3d6Nzkvb6zJz8jJAnvv8fuRgTJnM1q1aMTxAU6tPLV5NkqVHAmxrHXZQW8c=
X-Received: by 2002:a05:7300:50c:b0:38a:43f3:f05a with SMTP id 5a478bee46e88-38a5766874dmr3346842eec.13.1797433667199;
        Wed, 16 Dec 2026 07:07:47 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm273477eec.23.2026.12.16.07.07.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:07:46 -0800 (PST)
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
Subject: [PATCH v6 05/10] filelock: trace delegation grants blocked by the bloom filter
Date: Wed, 16 Dec 2026 15:07:25 +0000
Message-ID: <20261216150730.96063-6-dennylin0707@gmail.com>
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
index 3f414a72a51f..0c905a340a93 100644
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
index 8d037a3a8c2d..317f2cb6574d 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -1204,7 +1204,7 @@ __alloc_init_deleg(struct nfs4_client *clp, struct nfs4_file *fp,
 	struct nfs4_stid *stid;
 	long n;
 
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

