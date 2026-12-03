Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323831;
	b=vvXvzcSBOuHUSYcyrjjsRLNpcJopwyLjRbXKBR3BIc7iuXfq3Fjz9aakk3oGaZLUQkDy
	 T/hkumNR+nczoezcujgPPuZUG4DXKU+Rk5QTJuG8j2ch80g6NUj29HMugscFkDle99G4Z
	 Klb8kr53cAH9U2ryusjx8gcsdDYQQ5gWaEc51e7bmgcCZ+t52vWvcRjpUcLwKS9dQta2i
	 dQSCLV+Tm6f5uCu9/Ji1vu9oUSdth+JXDv5qo+2N4Pr+0fxpNjJeIJP9i/ibSwMayG3OX
	 ZGeScYyW1RJUZwYhhThRLD9kEPfnT2wMeWLchLWnKmNIiInqmdBvElDJxjLLUhVwjNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3u/OjDoU7RbOy6j2D/8w29KzkxVg0nSfsdtiOa5ddJI=;
	b=xAZmHO3sFqt+JnIraH1luh85v10Cr5nV8Bs4aALgr8ugu8c42vpPVyEmkZgam6r4zJn5
	 DoeAaovEHOBB5cuC6UTmHDn7UdCGaRQAkIq7P/J0aXHpEPAHCaWfHlevkeGI7GQBqR2ea
	 zV6LLYAMTTAPPD91kQASSvsJtMVN4iHIVGWAd1aqZSJACiSPhFxil9+3aw/pbnDsr0ncS
	 iLGrg4rPJLTl5elGNH7UXtjYhJ2tnWjwrTCIngrDYHfHG3F8aSfjID61vXkbz7j25xKhw
	 V8VO1XomNrDExDGnABbeXd+IHLVbPAs02PhgotXoIC2fziU2Vt4wsbO2Qm2/X9CHO1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LvksMnMI;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 439FC606A336
	for <linux-ext4@vger.kernel.org>; Thu,  3 Dec 2026 18:50:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 439FC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LvksMnMI
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso112735f8f.1
        for <linux-ext4@vger.kernel.org>; Thu, 03 Dec 2026 10:50:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796323830; x=1796928630; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3u/OjDoU7RbOy6j2D/8w29KzkxVg0nSfsdtiOa5ddJI=;
        b=LvksMnMIDouHCKpiJ3mDylL510N8jn1qRMKMEJwluh1/drw/QUgBH6qsMUSF5cmaCE
         mf6aWBqoUoDuA0sZ79CTZj5DmD4pI3BHEsA3NyU3ccpQFtYYWHcaUkkxMiirv1BSlVm6
         Wa6SOgZ7rJy0rMWn9bqJajGwgNkMCXwRNiZjHkjczzm15zqBhTMsJ1BcCrpHVzQQQGeh
         YuSJqkEMcbo93+JbyF1l7KWvgqGRY1bSdkh2metu6G68SEJNs7SfNpABSnQBGvbNl7F+
         k4qnvfJGmamojdBt+KYwEBCV+O45UgmX+eZ1/352DfiGxe4aHwaIFMUXH4r+veeUNpqy
         sXDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796323830; x=1796928630;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3u/OjDoU7RbOy6j2D/8w29KzkxVg0nSfsdtiOa5ddJI=;
        b=LifW0y2Dr2+UPYkPxcHNSm1C5UdNlSfNXJ00F7X2G6nJNycTgLe/072julSaLSRWfh
         ltUoQNveRrByze4qTTf6odi18HuZ+JBVpMCQX1NzA83Nse1x7uCIMCajxseAC+HTBLGL
         hIB8oT0liy5Vdf3DH897zQPcbESUMXaJcDrCqLiZqS6eHUkQxFosvOxMJYqSED4w+qTJ
         +w3a4R2AjVSmcuvQMDi6C89CcPT0bZgPeqLa1f+QjTR6HQp7npCkvdly0pW5YGj5EPUt
         lgloV2CLpobwEqcG/AhNE3v45bcvfpUY91j8ndPnff+8oFpvaUQj/9MRouWGxtkJ5NZ1
         Siow==
X-Gm-Message-State: APuU4Z/HhQwJNf7f8sZUzsrhf4vOkUXGdSXf2Mt9EA8zVfzM+8k5w7f7
	Ub7hN3Pwn+dEA8BvLu4lpYXDUO7+K37Ay7REuWHTXlbIKKorqLvea7t7agRMxC4tpkQ=
X-Gm-Gg: AZFdTZfKO5PBlDJ+IK4hJxJLCQuCjo5ekOUj17kiby0brGmCOoNhBSWdrsP2/0XgGNy
	GjIcmEZ/9Jgr6SykY0kR7xMvIUCF1Ducfu6U91aJHGSv1fgSFAW3+GKIEHrd6VpIwl6u2g1bwO2
	nK0SXiXuNVYGK46tf6np7LzUwUiNYwLMYINCUxAMg1wa0qc+CvygrgEBmWkiJWOwR4mEPnB0bJv
	Ou54/0WrFvyH27pwQsbzcA4xydddA3EeM6aCjQBAHpIO2kr/6bKnjxz9ttDnpwChrYeGJrTrVA8
	6B59Y/PJ1VBcJsEB5tBuDSHeSAVYpkeijfKYbV1L4pemI/rVf/htz55pavtftuDLsExCESInRj5
	d+qhCKDOFWQd8qrsLZzn2rwK0ocUYucUlADK2LZLgItO6fJWwBvPVi6Ydo2U8nmL38zyHde2iLa
	dweOzHAbW7gPljvTM7vsxZTHoiIgWg11FKedU0iOYYV2SOuO3TpYopdwS0mcPqGZoYxmchNvkQt
	RheEnw45BM411MBb1G6z5tpFMJuWS8uXDDVStYCn2EZFhNGDgjoLTxhnQn+kRpO4hZQA00vj9LP
	lTBK0IxjtwTvvzBr5lQ5Q2ZReItIu7+ZsgrUex5Yjn7FLOSvr5NtEMgETCHHtKAyossOwO1U9YY
	gNl9+
X-Received: by 2002:a05:6000:18ad:b0:4cd:f74a:cc73 with SMTP id ffacd0b85a97d-4cdf74ace4cmr9013078f8f.45.1796323829615;
        Thu, 03 Dec 2026 10:50:29 -0800 (PST)
Received: from Cluster2.powerhub ([2a0a:ef40:979:8501:225:90ff:fefc:9ffe])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm753124f8f.41.2026.12.03.10.50.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:50:29 -0800 (PST)
From: Artem Blagodarenko <artem.blagodarenko@gmail.com>
X-Google-Original-From: Artem Blagodarenko <ablagodarenko@thelustrecollective.com>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	jack@suse.cz,
	adilger.kernel@dilger.ca,
	ablagodarenko@thelustrecollective.com,
	Artem Blagodarenko <artem.blagodarenko@gmail.com>
Subject: [PATCH v15 02/13] ext4: use the e2fsck limit for htree index nodes
Date: Thu,  3 Dec 2026 18:49:24 +0000
Message-ID: <20261203184938.422849-3-ablagodarenko@thelustrecollective.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261203184938.422849-1-ablagodarenko@thelustrecollective.com>
References: <20261203184938.422849-1-ablagodarenko@thelustrecollective.com>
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

From: Artem Blagodarenko <artem.blagodarenko@gmail.com>

Since commit 471fbbea7ff7 ("ext4: handle casefolding with encryption"),
dx_node_limit() passes the directory to ext4_dir_rec_len(), which for a
casefolded+encrypted directory reserves 8 bytes for a hash in the fake
dirent at the start of an index node.  That dirent never holds a name or
a hash, and e2fsck computes the limit without it.  e2fsck also only
treats a block as an index node when its limit has that value.

As a result, on a casefolded+encrypted directory deep enough to have
index nodes, e2fsck reports the index nodes the kernel wrote as corrupt
leaf blocks ("directory corrupted"), and the kernel refuses the index
nodes that e2fsck -D wrote ("dx entry: limit 510 != node limit 509",
4k blocks with metadata_csum).

Compute the limit without the hash, as e2fsck does, and keep accepting
the old value so that directories written by older kernels can still be
read.  Older kernels already reject index nodes written by e2fsck -D;
they will reject those written by this kernel in the same way.

Fixes: 471fbbea7ff7 ("ext4: handle casefolding with encryption")
Signed-off-by: Artem Blagodarenko <artem.blagodarenko@gmail.com>
Assisted-by: Claude:claude-opus-5-5
---
 fs/ext4/namei.c |  2 +-
 fs/ext4/namei.h | 25 +++++++++++++++++++++++--
 2 files changed, 24 insertions(+), 3 deletions(-)

diff --git a/fs/ext4/namei.c b/fs/ext4/namei.c
index 1d3b71cd51d6..1caa041b4286 100644
--- a/fs/ext4/namei.c
+++ b/fs/ext4/namei.c
@@ -768,7 +768,7 @@ dx_probe(struct ext4_filename *fname, struct inode *dir,
 
 		entries = ((struct dx_node *) frame->bh->b_data)->entries;
 
-		if (dx_get_limit(entries) != dx_node_limit(dir)) {
+		if (!dx_node_limit_ok(dir, dx_get_limit(entries))) {
 			ext4_warning_inode(dir,
 				"dx entry: limit %u != node limit %u",
 				dx_get_limit(entries), dx_node_limit(dir));
diff --git a/fs/ext4/namei.h b/fs/ext4/namei.h
index 2539ed588966..41a12410433a 100644
--- a/fs/ext4/namei.h
+++ b/fs/ext4/namei.h
@@ -149,16 +149,37 @@ static inline unsigned int dx_root_limit(struct inode *dir, unsigned int infosiz
 	return entry_space / sizeof(struct dx_entry);
 }
 
-static inline unsigned int dx_node_limit(struct inode *dir)
+static inline unsigned int __dx_node_limit(struct inode *dir,
+					   const struct inode *hash_dir)
 {
 	unsigned int entry_space = dir->i_sb->s_blocksize -
-			ext4_dir_rec_len(0, dir);
+			ext4_dir_rec_len(0, hash_dir);
 
 	if (ext4_has_feature_metadata_csum(dir->i_sb))
 		entry_space -= sizeof(struct dx_tail);
 	return entry_space / sizeof(struct dx_entry);
 }
 
+/*
+ * The fake dirent at the start of an index node never holds a name, so no
+ * room is reserved for a casefold+fscrypt hash in it.  This is the limit
+ * e2fsck computes and expects.
+ */
+static inline unsigned int dx_node_limit(struct inode *dir)
+{
+	return __dx_node_limit(dir, NULL);
+}
+
+/*
+ * Older kernels did reserve the hash in casefolded+encrypted directories,
+ * so their index nodes have a limit one smaller.  Accept those too.
+ */
+static inline bool dx_node_limit_ok(struct inode *dir, unsigned int limit)
+{
+	return limit == dx_node_limit(dir) ||
+	       limit == __dx_node_limit(dir, dir);
+}
+
 #if IS_ENABLED(CONFIG_EXT4_KUNIT_TESTS)
 struct buffer_head *ext4_append_test(handle_t *handle, struct inode *inode,
 				     ext4_lblk_t *block);
-- 
2.52.0

