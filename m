Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590652;
	b=DTtgz3u0xaTZ9nOUa68qDcQqa/ebnrlpeKe2pZkV7dFE+Vb1rYf0z39bGgxy6RyWM1Ov
	 ADpPIzKaXSBhDitF7df/4kb79L8zSpzXiful18McsuEjv5ngGi+RgqqTlRgDrrPOJ6QLe
	 HFYQl4Pf2gC3fE3MWx7brEegLAN2mvwUo6gi/pNyfvOfLiP/lkFJQkLJVBCGnFxdIySsd
	 bMMWs4+CJpr1R4ckRPPx1df1NuAvwKJC6p2zsHVcxT2gi3Wbdvi5/byyvYOzBnRIXqOrf
	 rmvultyU56w6b2pbh5Vz5+f+t4TDgsxqpUuQJo5t1ZFYcpjZNULujt8MxDRMmAsCJfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yhRgLQNmkOlx9alVn0kTvpj8LwmvQ36GsWrS6RQQNI4=;
	b=r3LCCMNGekZherPuGAOj3nK5/4zYa914WFW+ufZXR97QvkxHw6wOr4ZfHuuZ+WNtFXLX
	 MkX4QG3K6islD+cOwuNJ6bZE6ALXxyOMTjbu2/SrgQxUHsmYvXeQtx614e3ShwYEk+htn
	 80sKeEveFU17nIu7nBX+F1owv9FABlRf0lZFsAFoDtQFAGqx+VbZyQD50gDr7AL1KWAWm
	 SMvXmIKjdw1vk56RcbB+30Eug8nv4ner1hh+R01+h2Zst5yplLA95nAIroeOxBnAtqxIm
	 wD4J3PfzKwTG7Hn/A8G5HsZF4MLU2BfmiHNAKxc/CfcqZm8gyiF8WL51Xe3vRCaFXMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uUlol+N4;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4F19606A336
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 10:44:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4F19606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uUlol+N4
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-38753d0732aso454938eec.1
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 02:44:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590651; x=1798195451; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yhRgLQNmkOlx9alVn0kTvpj8LwmvQ36GsWrS6RQQNI4=;
        b=uUlol+N475rJjy93WQA+5W/VBgMWOk6b+gkZUjL0HZPmk3x+WDKvboWG72YqqaKy52
         ogpl2SkImGEFD/GudQwfkSf7q4TEDKNzcDp/FbYlJ++P1F8Bsswj2OhVlmDq+1KDUrtf
         wYr53dcM18pFJxmr7l50lZkJttoaKUE3a1gSEbvB12hmriVvoj/pWs+rD72uZFlZAA5i
         kJASI4UGLpMTk76Cdf+WeLz9C60+OIgJS6LvyF0X7CYc3CexvtYQDJLLenSHxOkF/Wh/
         lB8htaXzc2Vw1W+m1YnhyqY3UDmBtsgwy5jqnn50tD2g3UaWP5Vorc14W4QZUaJSNbuN
         j91w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590651; x=1798195451;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yhRgLQNmkOlx9alVn0kTvpj8LwmvQ36GsWrS6RQQNI4=;
        b=fdYtPHSo9Z9HTDxxB31lwDn/BMU/6r7B52ua11RsDdx5/W0IFlZfkrHzeMxAQA+4C6
         J2MXcjdLtiPlIXpBRtAFE1w+S7B7FrY3Zoi5Bw5YY6kdRFNAipYJ5tfVlzd46AWlEqMQ
         wu8Tzbi9jXJjiD7AciVwwE0yYo8Yth9QMQhnzuND1JGRuAJpd9EDiZBZ2gvwUlGB8IQz
         MGRTtKagoRb06g2+sxFmvkCu1/Zb2MlX9Ydp7QQux/t3D9c9QYTVbBfGMtz6qP/breg2
         n+qhG4UNTcyGGq74LMWdLOBYq/CMXKNTkEigdR2VAw1O3xByAH1niQlVGcTbVPQyvkja
         hcng==
X-Forwarded-Encrypted: i=1; AL+hErGPZvrAJ5LW+oHjnVxOV8NzQWzX8r6hdkBIa6em0EfORVL7UWHhuQSyNa8T9P94hhgapLKdng7hNBzE@vger.kernel.org
X-Gm-Message-State: AB4q+uHriNxoTSqGJOZU6Rl3m3pxbTGfq3DiQXPV6LR0yQm7EsW5qcPU
	qmyKr25XIHLSTXyggmUD7HDYEg+8RgURKvLf4E0BeGi8eoO8lBggOL7o
X-Gm-Gg: AZFdTZe0yupRmNI7jDjC4BQwQxv0x6nQVlNvpKT3aBcxH97/o54v8oz9BFCiL36NyhX
	6+jENYjkqqnm5wNenfqQ/PyNGDp1XoCaYiI0p7fikD//ubFv93brYFTFdqcsnnMOiPmsNgkpaHP
	Sub09gBCQKq7zERB+03uwLz5jbwmflpEXEBvqWOoig+e0rITZ0Ssg5idllBF46nLxOK3UVgLywH
	uOmYrWlslFGaRJJsM5jQeY3q/jdBKFwb/YMVGL8Upjo787HCf8qM6U/L+Y1U+QNzeDyRnyincDJ
	GQZG5ZSGuGucDolDj0/U7pJz8wf8XBHXxz8oEM2OhX6UGdMYlCVSk4gXVXhwiHVO9qzRn96a7cV
	KVPaSfSyIC6Dwu/wIdUrwz6kpwaKFVER2DhnxbpTn1O7A8WGYahp5+vltCgBGHSktfTAQ4P/9GU
	7W7TqTNUlAvieraDWF+8qv+EgFPmvk2594gfqYIKAIUlMVDkxFkwnfho0BF9AyQsuC7h/G2FvrZ
	xd5uS+15/lBGOczQ212JhTEHK+jtqtU8onCzv1tw1DAd2kUpl68kHRkWHDtqtXNF4SsQgiPYtbl
	cNrsZxyyoXPWJMYMzarF4t16CbFVyRVNFAAVkMVwKolzCuryeJ3fQ6XqLnmZTUmtK82MUiWiYP/
	lyFh9JLzU1XiotICbI5adlxLY6OErDEjpeyAgadA0PH7UMhmbdnrXT5dye1w=
X-Received: by 2002:a05:7301:3c0e:b0:387:428e:611e with SMTP id 5a478bee46e88-38a725fc313mr5779211eec.23.1797590650916;
        Fri, 18 Dec 2026 02:44:10 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm21884803eec.18.2026.12.18.02.44.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:44:10 -0800 (PST)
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
Subject: [PATCH v7 06/10] filelock: add inode_set_generation() helper
Date: Fri, 18 Dec 2026 10:43:51 +0000
Message-ID: <20261218104355.47010-7-dennylin0707@gmail.com>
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

On ext2, and on ext4 without metadata_csum, a file owner can change
i_generation with FS_IOC_SETVERSION. The filehandle, and so the key in
the shared bloom filters, contains the generation, so changing it after
a recall lets the owner request a new delegation while a VFS operation
is still waiting.

Add inode_set_generation() for filesystems that let userspace set
i_generation. The callers hold i_rwsem, excluding a concurrent
delegation grant. The helper computes the key before and after the
change and gives the delegations on the inode the new key under
flc_lock, so that removing one later records the new key. It then adds
the new key if the old one is blocked; a removal that recorded the old
key before the update is seen by that lookup. A real generation change
starts the 30 to 60 seconds again for that inode; setting the same value
does not. ext2 and ext4 will use it for FS_IOC_SETVERSION.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c               | 35 +++++++++++++++++++++++++++++++++++
 include/linux/filelock.h |  6 ++++++
 2 files changed, 41 insertions(+)

diff --git a/fs/locks.c b/fs/locks.c
index 34e613c249e1..87dcb4673d73 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1631,6 +1631,41 @@ void block_delegations(u32 hash)
 }
 EXPORT_SYMBOL_GPL(block_delegations);
 
+/**
+ * inode_set_generation - change the generation of an inode
+ * @inode: inode to change
+ * @generation: new generation
+ *
+ * Filesystems that let userspace set i_generation should use this, so that
+ * an inode blocked from new delegations stays blocked under its new
+ * generation. The caller must hold the inode lock.
+ *
+ * Context: May sleep.
+ */
+void inode_set_generation(struct inode *inode, u32 generation)
+{
+	struct file_lock_context *ctx = locks_inode_context(inode);
+	struct file_lease *fl;
+	u32 old_hash, new_hash;
+
+	lockdep_assert_held_write(&inode->i_rwsem);
+	if (inode->i_generation == generation)
+		return;
+	old_hash = delegation_hash(inode);
+	inode->i_generation = generation;
+	new_hash = delegation_hash(inode);
+	if (ctx) {
+		spin_lock(&ctx->flc_lock);
+		list_for_each_entry(fl, &ctx->flc_lease, c.flc_list)
+			if (fl->c.flc_flags & FL_DELEG)
+				fl->fl_deleg_hash = new_hash;
+		spin_unlock(&ctx->flc_lock);
+	}
+	if (delegation_hash_blocked(old_hash))
+		block_delegations(new_hash);
+}
+EXPORT_SYMBOL_GPL(inode_set_generation);
+
 static void lease_clear_pending(struct file_lease *fl, int arg)
 {
 	switch (arg) {
diff --git a/include/linux/filelock.h b/include/linux/filelock.h
index 2bb0c489ddc3..77a9a032c441 100644
--- a/include/linux/filelock.h
+++ b/include/linux/filelock.h
@@ -238,6 +238,7 @@ int lease_modify(struct file_lease *, int, struct list_head *);
 u32 delegation_hash(struct inode *inode);
 bool delegation_blocked(struct inode *inode, u32 hash);
 void block_delegations(u32 hash);
+void inode_set_generation(struct inode *inode, u32 generation);
 u32 inode_lease_ignore_mask(struct inode *inode);
 
 struct notifier_block;
@@ -454,6 +455,11 @@ static inline void block_delegations(u32 hash)
 {
 }
 
+static inline void inode_set_generation(struct inode *inode, u32 generation)
+{
+	inode->i_generation = generation;
+}
+
 struct files_struct;
 static inline void show_fd_locks(struct seq_file *f,
 			struct file *filp, struct files_struct *files) {}
-- 
2.43.0

