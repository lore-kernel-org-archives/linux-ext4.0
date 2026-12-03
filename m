Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323833;
	b=DnhKdcUKq8wI3YOi34ou1kQYOu4LBve4tKfDTl+ls6ntoDXV+AhwFvf3D8Y2thILhWNo
	 3ycAt49ItlLrvLBHPm9xVLJQW90ydnhEGWVdcUg8Dkag/7FoBL786hhQFLkskOJNv1w3V
	 96PXo9sNtOXHxd3RiA0azP6+Akzo6Oy8yEjjg4VWzqGgN+MvuGGl+UMS0ugrhWzhaJm05
	 tViAxZBYSZKkfeyB61XnTfHvnio3WCjdGjsZ0Q6k3lMURiGZ+RURysFbxrC0TKzOn4l6i
	 teGkqKeyKfn32dE/KJIsmQwNkCNfneQvCUO/EdgX0QwYfkYf9sAk6maaA7r+d8ssd2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Zpx9ngVymVNzijUp4Q5tZF5it/IwyV4j9DFGFMJKmJk=;
	b=CplBiM+xHwDTueeAJSiwEni2QbS6HEIrjHffCi1wX7VkIs0wbm6GBfHfJ9P0BFORC7ay
	 RsE1FbhuGwzHPesWtJHSkWUYpLNVK8W5OE5ypU1YNzmFiOjSnj+AY6Z62j3GZmkn5Ftiy
	 cfgTC95NfNkBYLELqJi8yprhJRpSZLX+B1W9+bVduk6WvCFYq0ZWMC5MfC135j+h8vyvo
	 6Wo633vHK7UqVLG6ZyArZpx2cDXDiNihdrZqIOEqnA4UzZXIQABFnXkWhMnZQ2K0Z5wc3
	 8e3zp39OwqU0ni1H19qgbd1HyI3+ecaMBvS2uQxQUntK9tiSQHF6cpSsB2tRdAyoekg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OMOJY3iZ;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CAF0606A32D
	for <linux-ext4@vger.kernel.org>; Thu,  3 Dec 2026 18:50:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CAF0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OMOJY3iZ
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so117202f8f.0
        for <linux-ext4@vger.kernel.org>; Thu, 03 Dec 2026 10:50:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796323832; x=1796928632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zpx9ngVymVNzijUp4Q5tZF5it/IwyV4j9DFGFMJKmJk=;
        b=OMOJY3iZQLiBei15QoPh3tPsQyb1kctogvwZHBAzyKTA1QtCvt51bsk02UoRxrCTAk
         KvrW9wSn6Usyreij4gN/K/10QgD9Nnkjzy04hqyUnFjAx4dymoNbBvhkuI4VP5XMs6Ks
         hjYzx/rCEg57fVZLFvjZv0xvQvUSoOfVHsChO6yELnjbiSzTGS4fXqtzB6XlxzuY3p0Z
         rBY1WBcNJGcUDpyBEClOruYawPlDTI7kqNAWYKFQP836oPan96c2oo/AHTTuFMvwGy7q
         Jvh/dVPDdBNidiqHiEuipOltQHL8DqodHrfyNe4/nDGRA116dSk9dn49LeQLoSgrlPjI
         ixcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796323832; x=1796928632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zpx9ngVymVNzijUp4Q5tZF5it/IwyV4j9DFGFMJKmJk=;
        b=FN5bV4ZxdiSqOCltZUIO6mMeggttXVqauPfC2Mfm/sxv8S0439zoXgIVY5KJUFZdRT
         w2m2RosQ6s9GRTtjwXFpT5hMAT+z+iQyaELdesB1TDs73rF8peBA/C43Pgz0xotJSsw8
         pq0SBWAXYN5PNZJcoY0FXmatEFJaM1f9u53UfOxl8AtLATmaVe+pH71wzNWp3FcZxGlH
         ydnwnyPefl0+QRy6+XHfK3YJzXmAy8j5oaTkFaT+jkboEs/CS/LQ1v2Wn+g2L+eDsKWH
         TQazU7h1b2JAvoEXb0SNbPV5ckTL0mkFE1nTpXbGVn9ZiPBMnmP99ho0rMbTWF2heAhU
         DbdA==
X-Gm-Message-State: APuU4Z9UV8YSElMsDOZCY8n5HD9LeFUUblC/W/iKXjY3FowF67m0pkil
	9qcQ9HX0x+ywLfnH8D20VnkEvQ6+H9K2Mt3QHMIzgp/MKN3GOoRUELrB1c5U/rVIulM=
X-Gm-Gg: AZFdTZd6ezYrecFQcpANAfkwRcbvgHUuzaPEaKTkcLaHvxWM7ULXG2v22zs7UcW6U5f
	hl4g0IleKXyi/mQqAJ/YaSwCL9BQsWVWWHHmhfQEb9T5gbuWVwZvwv5Xp5tK8C5SbVtk2UI6zH3
	LA8vXRhwMS0QCZse4b2hjJlZQknC9fStQ3Ry88dv7DxNLlCe1MGRYWUjU98y7OyjbjnDHBiu4xN
	6JBXZ55gR1aiewVhNeGoMawrNOJBoN3vVa8Zp01XTz3LtD1OIdZYfTNEgmuJHJJnBNGHg+6NQN0
	iIoUz/37JBleGan/Hg5peTLjnhtWS47CkFaOJajQsKWhuvk3NFQqSvZIk9h2CCucEiTDCZm9zDa
	A8wmYV0pck2uEkDfsXwiQFw8ROwGXjMgXEjnTy/JBUlCkN9XFuUK9xbDGebHYI6f3lYnBsGo5Ih
	vbRCTDHe/YX/EfehUMslvXn92KGRA75O7O2rzjpmDnnx4b215tIWlynFVU2oGPyDldlCJ4kPTmL
	jSHDhjJXn+HuLHM811lCRF2dG2fAAr0qopFJ2w9vXvpxffm+IYFh9lqzrK2i9utfPO0INHHsEq+
	Y6kEuOlYBKa+qn+a+YqlsiiIabo8EmPJ68vJVf6IjrD56W35Y7gCH/KwhOE=
X-Received: by 2002:a05:6000:186e:b0:487:6f2:1a4c with SMTP id ffacd0b85a97d-4abb225ebacmr86774441f8f.25.1796323831865;
        Thu, 03 Dec 2026 10:50:31 -0800 (PST)
Received: from Cluster2.powerhub ([2a0a:ef40:979:8501:225:90ff:fefc:9ffe])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm753124f8f.41.2026.12.03.10.50.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:50:31 -0800 (PST)
From: Artem Blagodarenko <artem.blagodarenko@gmail.com>
X-Google-Original-From: Artem Blagodarenko <ablagodarenko@thelustrecollective.com>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	jack@suse.cz,
	adilger.kernel@dilger.ca,
	ablagodarenko@thelustrecollective.com,
	Pravin Shelar <pravin.shelar@sun.com>,
	Artem Blagodarenko <artem.blagodarenko@gmail.com>
Subject: [PATCH v15 05/13] ext4: add dirdata format definitions and access helpers
Date: Thu,  3 Dec 2026 18:49:27 +0000
Message-ID: <20261203184938.422849-6-ablagodarenko@thelustrecollective.com>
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

Define the on-disk format for ext4 directory entry extension data.

The upper four bits of de->file_type indicate the presence of
optional data stored after the filename NUL terminator.  This patch
defines flags for LUFID, 64-bit inode numbers, and casefold hash
data stored in that area.

Add struct ext4_dirent_data_header to describe variable-length
extension records and struct ext4_dirent_hash for hash storage used
by casefold and fscrypt.

Provide ext4_dirdata_next() to advance to the next extension record
and ext4_dirent_get_data_len() to compute the total extension data
length associated with a directory entry.

No functional changes.

Signed-off-by: Pravin Shelar <pravin.shelar@sun.com>
Signed-off-by: Artem Blagodarenko <artem.blagodarenko@gmail.com>
Assisted-by: Claude:claude-opus-5-5
---
 fs/ext4/ext4.h | 123 +++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 123 insertions(+)

diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
index a7fc2c2c98e1..a75a8cedd52f 100644
--- a/fs/ext4/ext4.h
+++ b/fs/ext4/ext4.h
@@ -2605,6 +2605,55 @@ struct ext4_dir_entry_tail {
 #define EXT4_FT_SYMLINK		7
 
 #define EXT4_FT_MAX		8
+#define EXT4_FT_MASK		0xf
+
+#if EXT4_FT_MAX > EXT4_FT_MASK
+#error "conflicting EXT4_FT_MAX and EXT4_FT_MASK"
+#endif
+
+/*
+ * d_type has 4 unused bits, so it can hold four types of data. These different
+ * types of data (e.g. fscypt hash, high 32 bits of 64-bit inode number) can be
+ * stored, in flag order, after file-name in ext4 dirent.
+ *
+ * These flags are added to d_type if ext4 dirent has extra data after
+ * filename. This data length is variable and length is stored in first byte
+ * of data. Data starts after filename NUL byte.
+ */
+#define EXT4_DIRENT_LUFID		0x10
+#define EXT4_DIRENT_INO64		0x20
+#define EXT4_DIRENT_CFHASH		0x40
+
+struct ext4_fid {
+	char    fid[16];     /* 128-bit unique file identifier */
+};
+
+struct ext4_dirent_data_header {
+	/* length of this header + the whole data blob */
+	__u8	ddh_length;
+} __packed;
+
+struct ext4_dirent_fid {
+	struct ext4_dirent_data_header df_header;
+	struct ext4_fid                df_fid[];
+};
+
+#define EXT4_LUFID_MAGIC    0xAD200907UL
+struct ext4_dentry_param {
+	__u32	edp_magic;	/* EXT4_LUFID_MAGIC */
+	__u8	edp_dfid[];	/* struct ext4_dirent_fid payload */
+};
+
+/*
+ * The hash words are declared as scalars rather than as a nested
+ * struct ext4_dir_entry_hash: a 4-byte aligned struct inside a packed
+ * struct makes clang warn about unaligned access (-Wunaligned-access).
+ */
+struct ext4_dirent_hash {
+	struct ext4_dirent_data_header	dh_header;
+	__le32				dh_hash;
+	__le32				dh_minor_hash;
+} __packed;
 
 #define EXT4_FT_DIR_CSUM	0xDE
 
@@ -4378,6 +4427,80 @@ static inline bool ext4_dir_entry_is_tail(struct ext4_dir_entry_2 *de)
 	       t->det_reserved_ft == EXT4_FT_DIR_CSUM;
 }
 
+/*
+ * Advance to the next dirdata record header starting from @ddh.
+ *
+ * Uses READ_ONCE() on ddh_length to prevent the compiler from re-fetching this
+ * on-disk field and to guard against a concurrent write racing with any bounds
+ * check the caller performs on the returned pointer.
+ */
+static inline struct ext4_dirent_data_header *
+ext4_dirdata_next(struct ext4_dirent_data_header *ddh)
+{
+	return (struct ext4_dirent_data_header *)
+		((char *)ddh + READ_ONCE(ddh->ddh_length));
+}
+
+/*
+ * ext4_dirent_get_data_len() - Compute the total dirdata length for an entry.
+ * @de: directory entry
+ * @rec_len: the record length of the directory entry (decoded)
+ *
+ * Computes the length of optional data stored after the filename (and its
+ * implicit NUL terminator).  Each extension is indicated by a bit in the
+ * high 4 bits of de->file_type; the first byte of each extension is its
+ * length (including that length byte itself).
+ *
+ * Returns 0 for tail entries and for entries with no dirdata.
+ */
+static inline int ext4_dirent_get_data_len(struct ext4_dir_entry_2 *de,
+					   unsigned int rec_len)
+{
+	__u8 extra_data_flags;
+	struct ext4_dirent_data_header *ddh;
+	int dlen = 0;
+	unsigned int offset;
+
+	if (ext4_dir_entry_is_tail(de))
+		return 0;
+
+	extra_data_flags = (de->file_type & ~EXT4_FT_MASK) >> 4;
+	/* offset from start of entry to after filename + NUL */
+	offset = EXT4_BASE_DIR_LEN + de->name_len + 1;
+
+	/* bounds check: ensure we start reading within the entry */
+	if (offset >= rec_len)
+		return 0;
+
+	ddh = (struct ext4_dirent_data_header *)((char *)de + offset);
+
+	while (extra_data_flags) {
+		if (extra_data_flags & 1) {
+			/* bounds check before reading ddh_length */
+			if (offset + sizeof(*ddh) > rec_len)
+				return 0;
+
+			/* Use READ_ONCE to prevent the compiler from re-fetching
+			 * this disk field and to guard against a concurrent
+			 * write racing with our bounds check below (TOCTOU). */
+			{
+				u8 ddh_len = READ_ONCE(ddh->ddh_length);
+
+				if (ddh_len == 0 || ddh_len > rec_len - offset)
+					return 0;
+				dlen += ddh_len + (dlen == 0);
+				offset += ddh_len;
+				/* advance using the already-validated local copy
+				 * to avoid re-fetching ddh->ddh_length */
+				ddh = (struct ext4_dirent_data_header *)
+					((char *)ddh + ddh_len);
+			}
+		}
+		extra_data_flags >>= 1;
+	}
+	return dlen;
+}
+
 DECLARE_IOMAP_ITER_NEXT(ext4_iomap_next);
 DECLARE_IOMAP_ITER_NEXT(ext4_iomap_next_report);
 DECLARE_IOMAP_ITER_NEXT(ext4_iomap_buffered_write_next);
-- 
2.52.0

