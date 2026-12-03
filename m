Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323838;
	b=LHXa0Z3IDfjnlyoGFCDLMK+8L6e3zrJOiQsl1EZ2GdlyG3Xt7m8a83mvOe4BRUFOz/JC
	 VjvnEbxA2/6DjpJ+00ASQoGWDBVc9cjzdrXm0A4CdD90Nt3IDOhuFvQ7BTHuNjkj1zvbc
	 az6Npfr75Vbo0PS2W3BtH3RHsp7YuQZyPmII7ZwbnFD7lDctLxJgODVON0QNnnYWU/dvN
	 w+era4xpEFMo8lRZyc6bjywlmWlycyipfy52cmGZLUARgR0tYmSUJsAPy2/FjbPNWsXNR
	 Qh9RC4DTISi6xW0zYiiTxzP+UZC3YmE1SmIaTPKX6dcHKZZ82r+jkOH4nh5q6ZayCvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MFfE0Z4a6AlKoJZ/euAJiHRpqa3jNEFWszBQZb9Lgi0=;
	b=xFVcU5ZnJNGH9hhpECYQIaSwrPSeTT99oDPalMnmhAetg0PSwy2DFxaaNLxUxZRMMOgr
	 U9es4p8IU8Os4eGxj5jsz7HpkMjnVit8LcrKZ0Xxq63g/G5hL9gvDD0NVTrtUzs/k9W1j
	 J3Q8oKi+PT6xM5NHmI9LkofkmIcHqNJkTCPd8pa18Qzj9ifmS0pei9rZyXE/PAp/7Vx8/
	 8qXReFGBwbk7gOTHuVG+NWvWsfzGHWY6qrKKEK+TMf5nG7jS2R6THnU32nrcsHDfBmF0z
	 P8idq4x0VAIMzmDiSn0QJF76ICKOPm2AyAvbCLnquMmyOTywuWIqBGKm2j6JsOSKGbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ep8z/qy4";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB6B7606A332
	for <linux-ext4@vger.kernel.org>; Thu,  3 Dec 2026 18:50:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB6B7606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ep8z/qy4
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-490d59c3edaso79140f8f.1
        for <linux-ext4@vger.kernel.org>; Thu, 03 Dec 2026 10:50:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796323836; x=1796928636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MFfE0Z4a6AlKoJZ/euAJiHRpqa3jNEFWszBQZb9Lgi0=;
        b=Ep8z/qy43pBp+u0d1lbilh6WcXfG6ZSYNhxQbieNvTfMyjNq5uLAGLbY6hZvYZNEuU
         P3TSgpl2ODPNeFSam5HMyJuO4M5OwgCpXSmoZt1CeUEEPGELvwbWWRdvrIkl0iQNnur6
         Y9XVUDUznGJ+NOX8PkWAjaCPsae5y3etBd3N/c2qAQM2LtevUUAvijqqbDweYresKyFS
         +U8q36IX7EvEuEaNTg2eDzk7HvqocIFfBP6k1/1UaEbRnGHpaqO8/YK5fj9f9VtgFdcF
         PQjVXvQniupCyMMaFdMT6RMXfSKzvkFs/lWWoIdLPYtsjiwtiWWmxuUHYFeasmLLipGb
         3vfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796323836; x=1796928636;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MFfE0Z4a6AlKoJZ/euAJiHRpqa3jNEFWszBQZb9Lgi0=;
        b=ovdmB7VxiYEyoxbVqL92AY0RZtulW1m+A4UmEYInkGy10t/nPFU3fG6T+ROYMJlxXH
         Wx/45sjXQhTKUdB7j6IuFqaUecdAgnFlEwUXPvBTLWIWrpxXminUhPWJGtwSUHiXYLJU
         IAiphKrjtqDdw25AUW15fRaavztvr54eB47I7+CT0+2PMvL4UQfpktBaILKT5jgisnwJ
         p8nFk5xknTSMnpK+D/vG54BulynZOswc9TjcioKx2NCX3DS1v8gEh5CQFl9JoRgbjd6t
         FLr5fv3ri5okcBQHhPvbbmF+0Uep09DH19TkAlqsoTHeDnYKuM4dP3PmTYwXExn23SjK
         Rf7Q==
X-Gm-Message-State: APuU4Z8jUNZHph67AzVU5fD6eYC2H37aZIwUxvmQDjNxZ2LCheinsBqY
	6WRuUIphiokM5uDAk6fxCRZAa7WPdgD9EicZuYfVhV0PLmumhzjihyx9lYA/aJw/mME=
X-Gm-Gg: AZFdTZfPeq16C9/CPOeQkAZrA/QwLFrv1BtwMPKVE6RTLpD1Podo/fIXb+ASErOtRZ5
	UNwEU8IQJXFEb+UHZYCHY+uc0/NUX+ryJ9+kRM0ZK7Qpx4E1/fAY1UoxHzx2/9k/Qlwuq2GljTQ
	AZuf+4AYeGB05xjtQd1iWjhdEIFUihk6frjQevX0g6TM2jDLlUgz/1y/nlY4uFLdrI9HwWT56KZ
	7k7n+okJb0oGN2wOs2iyIadmsynvFXBKuLSuXgLDvfarBVvldxtbVj6smKuIqIp9NHUMG5lCsbI
	1IJiZxssORnACtAYg81ttnicH9J8dGw/NUttsb2ZBGqFbUa6h5VguBKfg779QJPmCbR/rCmI71+
	XEDNPZP081ZDnRLucVZGteKXys/zYk3kljHEwQfI3UPqU6Z18N0jJdf3zmH9OULDb4omnX2llfY
	L8yhZ556Q/ximkRRydfbuaqapz0sY+H8Sf6M69d6ucO+A8Qgfrmb02EPwMdEHop66LBMoZsLZBV
	9MCMdCmWIQHDTpcY4F0aYEObzHrADa1HArXlaqbETSUScX3IkJ90hacvpmSJw1+4fXhR2x+kJgS
	oMzKPirwnDkmgxrfsI83VaIJLS3c0lsIexKquLt34yuzNhKQCh/rSM3Tk8g=
X-Received: by 2002:a05:6000:1281:b0:4a8:f1a5:efbb with SMTP id ffacd0b85a97d-4cf45b2da85mr4990263f8f.12.1796323836262;
        Thu, 03 Dec 2026 10:50:36 -0800 (PST)
Received: from Cluster2.powerhub ([2a0a:ef40:979:8501:225:90ff:fefc:9ffe])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm753124f8f.41.2026.12.03.10.50.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:50:35 -0800 (PST)
From: Artem Blagodarenko <artem.blagodarenko@gmail.com>
X-Google-Original-From: Artem Blagodarenko <ablagodarenko@thelustrecollective.com>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	jack@suse.cz,
	adilger.kernel@dilger.ca,
	ablagodarenko@thelustrecollective.com,
	Artem Blagodarenko <artem.blagodarenko@gmail.com>
Subject: [PATCH v15 11/13] ext4: add dirdata set/get helpers
Date: Thu,  3 Dec 2026 18:49:33 +0000
Message-ID: <20261203184938.422849-12-ablagodarenko@thelustrecollective.com>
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

Add helpers to set and retrieve dirdata payload and hook them up at
the appropriate call sites.

Enable dirdata for casefold+encryption hashes and storing unique
128-bit file identifier in the directory entry for testing.

Signed-off-by: Artem Blagodarenko <artem.blagodarenko@gmail.com>
Assisted-by: Claude:claude-opus-5-5
---
 fs/ext4/dir.c    |   8 +-
 fs/ext4/ext4.h   |   7 ++
 fs/ext4/inline.c |  10 +-
 fs/ext4/namei.c  | 319 +++++++++++++++++++++++++++++++++++++++++------
 4 files changed, 298 insertions(+), 46 deletions(-)

diff --git a/fs/ext4/dir.c b/fs/ext4/dir.c
index 4372e23abb81..896edb80b3fb 100644
--- a/fs/ext4/dir.c
+++ b/fs/ext4/dir.c
@@ -304,9 +304,13 @@ static int ext4_readdir(struct file *file, struct dir_context *ctx)
 					u32 hash;
 					u32 minor_hash;
 
+					struct dx_hash_info hi = {};
+
 					if (IS_CASEFOLDED(inode)) {
-						hash = EXT4_DIRENT_HASH(de);
-						minor_hash = EXT4_DIRENT_MINOR_HASH(de);
+						ext4_dirent_hash_get(de, inode,
+							sb->s_blocksize, &hi);
+						hash = hi.hash;
+						minor_hash = hi.minor_hash;
 					} else {
 						hash = 0;
 						minor_hash = 0;
diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
index 98014749e5d4..0083606e99d0 100644
--- a/fs/ext4/ext4.h
+++ b/fs/ext4/ext4.h
@@ -4206,6 +4206,13 @@ extern int __ext4_unlink(struct inode *dir, const struct qstr *d_name,
 			 struct inode *inode, struct dentry *dentry);
 extern int __ext4_link(struct inode *dir, struct inode *inode,
 		       const struct qstr *d_name, struct dentry *dentry);
+extern bool ext4_dirent_hash_get(struct ext4_dir_entry_2 *de,
+				 struct inode *dir, int buf_size,
+				 struct dx_hash_info *hinfo);
+extern unsigned char ext4_dirdata_get(struct ext4_dir_entry_2 *de,
+				      struct inode *dir, int buf_size,
+				      struct ext4_dirent_fid  *lufid,
+				      struct dx_hash_info *hinfo);
 
 #define S_SHIFT 12
 static const unsigned char ext4_type_by_mode[(S_IFMT >> S_SHIFT) + 1] = {
diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
index d43d9d03d0a1..13309768528d 100644
--- a/fs/ext4/inline.c
+++ b/fs/ext4/inline.c
@@ -1380,10 +1380,14 @@ int ext4_inlinedir_to_tree(struct file *dir_file,
 		}
 
 		if (ext4_hash_in_dirent(dir)) {
-			hinfo->hash = EXT4_DIRENT_HASH(de);
-			hinfo->minor_hash = EXT4_DIRENT_MINOR_HASH(de);
+			if (!ext4_dirent_hash_get(de, dir, inline_size,
+						  hinfo)) {
+				hinfo->hash = 0;
+				hinfo->minor_hash = 0;
+			}
 		} else {
-			err = ext4fs_dirhash(dir, de->name, de->name_len, hinfo);
+			err = ext4fs_dirhash(dir, de->name, de->name_len,
+					     hinfo);
 			if (err) {
 				ret = err;
 				goto out;
diff --git a/fs/ext4/namei.c b/fs/ext4/namei.c
index 8a1c292ddd2f..ae58ce5120e1 100644
--- a/fs/ext4/namei.c
+++ b/fs/ext4/namei.c
@@ -1000,22 +1000,26 @@ static int htree_dirblock_to_tree(struct file *dir_file,
 			/* silently ignore the rest of the block */
 			break;
 		}
-		if (ext4_hash_in_dirent(dir)) {
-			if (de->name_len && de->inode) {
-				hinfo->hash = EXT4_DIRENT_HASH(de);
-				hinfo->minor_hash = EXT4_DIRENT_MINOR_HASH(de);
+		if (de->name_len && de->inode) {
+			if (ext4_hash_in_dirent(dir)) {
+				if (!ext4_dirent_hash_get(de, dir,
+						dir->i_sb->s_blocksize, hinfo)) {
+					hinfo->hash = 0;
+					hinfo->minor_hash = 0;
+				}
 			} else {
-				hinfo->hash = 0;
-				hinfo->minor_hash = 0;
+				err = ext4fs_dirhash(dir, de->name,
+						     de->name_len, hinfo);
+				if (err < 0) {
+					count = err;
+					goto errout;
+				}
 			}
 		} else {
-			err = ext4fs_dirhash(dir, de->name,
-					     de->name_len, hinfo);
-			if (err < 0) {
-				count = err;
-				goto errout;
-			}
+			hinfo->hash = 0;
+			hinfo->minor_hash = 0;
 		}
+
 		if ((hinfo->hash < start_hash) ||
 		    ((hinfo->hash == start_hash) &&
 		     (hinfo->minor_hash < start_minor_hash)))
@@ -1196,6 +1200,239 @@ static inline int search_dirblock(struct buffer_head *bh,
  * Directory block splitting, compacting
  */
 
+/*
+ * ext4_dirdata_get() - Read dirdata fields from a directory entry.
+ * @de:       directory entry
+ * @dir:      directory inode (used for fscrypt+casefold hash fallback)
+ * @buf_size: size of the buffer holding @de
+ * @dfid:     if non-NULL and EXT4_DIRENT_LUFID is set, LUFID data is
+ *            copied here
+ * @hinfo:    if non-NULL, receives the casefold hash and minor hash
+ *
+ * Reads any dirdata stored in @de.  If the dirdata feature is not enabled,
+ * falls back to reading the hash stored inline after the filename (for
+ * compatibility with the older casefold+fscrypt format).
+ *
+ * Returns a bitmask of EXT4_DIRENT_* flags indicating which fields were read.
+ *
+ * Compatibility note: enabling EXT4_FEATURE_INCOMPAT_DIRDATA on a filesystem
+ * that already has casefolded+encrypted directories is NOT safe without a
+ * prior migration pass.  Before dirdata, the casefold+fscrypt hash was stored
+ * as a raw 8 bytes immediately after the filename with no flag in file_type.
+ * After dirdata is enabled, this function expects the hash to be present only
+ * when EXT4_DIRENT_CFHASH (0x40) is set in file_type; existing entries that
+ * carry the raw hash are silently misread as having no hash at all, breaking
+ * directory lookups.  e2fsck must be run to convert all affected entries to
+ * the EXT4_DIRENT_CFHASH extension format before the feature flag is set with
+ * tune2fs.  Detection heuristic: in a casefold+encrypted directory, an entry
+ * with rec_len >= round_up(name_len, 4) + 8 and no EXT4_DIRENT_CFHASH bit
+ * carries a raw pre-dirdata hash that must be migrated.
+ */
+unsigned char ext4_dirdata_get(struct ext4_dir_entry_2 *de, struct inode *dir,
+			       int buf_size,
+			       struct ext4_dirent_fid *dfid,
+			       struct dx_hash_info *hinfo)
+{
+	unsigned char ret = 0;
+	unsigned int data_offset = de->name_len + 1;
+	unsigned int rec_len = ext4_rec_len_from_disk(de->rec_len, buf_size);
+
+	/* data_offset is relative to de->name, which itself starts
+	 * EXT4_BASE_DIR_LEN bytes into the entry -- rec_len is relative to
+	 * the start of the entry, so add the header size before comparing,
+	 * or this lets reads run EXT4_BASE_DIR_LEN bytes past the entry. */
+	if (EXT4_BASE_DIR_LEN + data_offset > rec_len)
+		return ret;
+
+	/* compatibility: hash stored inline after filename (no dirdata) */
+	if (hinfo && !ext4_has_feature_dirdata(dir->i_sb) &&
+	    ext4_hash_in_dirent(dir)) {
+		if (ext4_dirent_rec_len(de->name_len, dir) > rec_len)
+			return ret;
+		hinfo->hash = EXT4_DIRENT_HASH(de);
+		hinfo->minor_hash = EXT4_DIRENT_MINOR_HASH(de);
+		ret |= EXT4_DIRENT_CFHASH;
+		return ret;
+	}
+
+	/* EXT4_DIRENT_* bits are only meaningful when the feature is enabled */
+	if (!ext4_has_feature_dirdata(dir->i_sb))
+		return ret;
+
+	if (de->file_type & EXT4_DIRENT_LUFID) {
+		struct ext4_dirent_fid *disk_fid =
+			(struct ext4_dirent_fid *)((char *)de +
+			EXT4_BASE_DIR_LEN + data_offset);
+		unsigned int dlen;
+		/* struct ext4_fid df_fid[] does not provide the array size.
+		 * First, verify that the header lies within the valid area, then
+		 * verify that the entire record fits within it. */
+		if (EXT4_BASE_DIR_LEN + data_offset +
+		    sizeof(disk_fid->df_header) > rec_len)
+			return ret;
+
+		dlen = disk_fid->df_header.ddh_length;
+		if (dlen == 0 ||
+		    EXT4_BASE_DIR_LEN + data_offset + dlen > rec_len)
+			return ret;
+
+		if (dfid) {
+			memcpy(dfid, disk_fid, dlen);
+			ret |= EXT4_DIRENT_LUFID;
+		}
+		data_offset += dlen;
+	}
+
+	/* Skip INO64 for now*/
+	if (de->file_type & EXT4_DIRENT_INO64) {
+		struct ext4_dirent_data_header *ddh =
+			(struct ext4_dirent_data_header *)((char *)de +
+				EXT4_BASE_DIR_LEN + data_offset);
+		unsigned int dlen;
+
+		if (EXT4_BASE_DIR_LEN + data_offset + sizeof(*ddh) > rec_len)
+			return ret;
+
+		dlen = ddh->ddh_length;
+		if (dlen < sizeof(*ddh) ||
+		    EXT4_BASE_DIR_LEN + data_offset + dlen > rec_len)
+			return ret;
+
+		data_offset += dlen;
+	}
+
+	if (!hinfo)
+		return ret;
+
+	if (de->file_type & EXT4_DIRENT_CFHASH) {
+		struct ext4_dirent_hash *dh =
+			(struct ext4_dirent_hash *)((char *)de + EXT4_BASE_DIR_LEN + data_offset);
+		unsigned int dlen;
+
+		if (EXT4_BASE_DIR_LEN + data_offset + sizeof(*dh) > rec_len)
+			return ret;
+		dlen = dh->dh_header.ddh_length;
+		if (dlen < sizeof(*dh) ||
+		    EXT4_BASE_DIR_LEN + data_offset + dlen > rec_len)
+			return ret;
+
+		hinfo->hash = le32_to_cpu(dh->dh_hash);
+		hinfo->minor_hash = le32_to_cpu(dh->dh_minor_hash);
+		ret |= EXT4_DIRENT_CFHASH;
+	}
+
+	return ret;
+}
+
+/*
+ * ext4_dirent_hash_get() - read the hash stored in a casefold+fscrypt entry
+ * @de:       directory entry, already checked by ext4_check_dir_entry()
+ * @dir:      directory inode, for which ext4_hash_in_dirent() is true
+ * @buf_size: size of the buffer holding @de
+ * @hinfo:    receives the hash and minor hash
+ *
+ * The hash is in the CFHASH record when the entry has one, and otherwise
+ * at the fixed offset after the name, as written before dirdata.  That
+ * offset is only read when the entry is long enough to hold the hash and
+ * carries no other dirdata record, which would sit at the same offset.
+ * '.' and '..' are such short entries.
+ *
+ * Return: %true if @hinfo was filled in, %false if @de holds no hash.
+ */
+bool ext4_dirent_hash_get(struct ext4_dir_entry_2 *de, struct inode *dir,
+			  int buf_size, struct dx_hash_info *hinfo)
+{
+	unsigned int rec_len = ext4_rec_len_from_disk(de->rec_len, buf_size);
+
+	if (ext4_has_feature_dirdata(dir->i_sb) &&
+	    (de->file_type & ~EXT4_FT_MASK))
+		return ext4_dirdata_get(de, dir, buf_size, NULL, hinfo) &
+		       EXT4_DIRENT_CFHASH;
+
+	if (ext4_dirent_rec_len(de->name_len, dir) > rec_len)
+		return false;
+	hinfo->hash = EXT4_DIRENT_HASH(de);
+	hinfo->minor_hash = EXT4_DIRENT_MINOR_HASH(de);
+	return true;
+}
+
+/*
+ * ext4_dirdata_set() - Write dirdata fields into a directory entry.
+ * @de:    directory entry (name must already be set)
+ * @dir:   directory inode
+ * @data:  LUFID data to store (or NULL)
+ * @fname: filename info carrying the casefold hash
+ *
+ * Writes any required dirdata into @de after the filename.  If the dirdata
+ * feature is not enabled, falls back to writing the hash inline after the
+ * filename (for compatibility with the older casefold+fscrypt format).
+ *
+ * See ext4_dirdata_get() for the compatibility constraint: enabling the
+ * dirdata feature on a filesystem with existing casefolded+encrypted
+ * directories requires an e2fsck migration pass before tune2fs sets the
+ * EXT4_FEATURE_INCOMPAT_DIRDATA superblock flag.
+ */
+static void ext4_dirdata_set(struct ext4_dir_entry_2 *de, struct inode *dir,
+			     struct ext4_dirent_fid *dfid,
+			     struct ext4_filename *fname)
+{
+	struct dx_hash_info *hinfo = &fname->hinfo;
+	unsigned int data_offset = de->name_len + 1;
+	unsigned int rec_len = ext4_rec_len_from_disk(de->rec_len,
+						       dir->i_sb->s_blocksize);
+
+	/* Clear the gap byte between the filename and the first dirdata
+	 * extension to avoid leaking stale memory to disk.  Use pointer
+	 * arithmetic rather than de->name[name_len] to stay within the
+	 * declared name[] array bounds under FORTIFY_SOURCE.  Only write it
+	 * when there is actually room (entries that exactly fill their slot
+	 * have rec_len == EXT4_BASE_DIR_LEN + name_len with no gap). */
+	if (EXT4_BASE_DIR_LEN + data_offset <= rec_len)
+		*((char *)de + EXT4_BASE_DIR_LEN + de->name_len) = 0;
+
+	if (dfid) {
+		unsigned int dlen = dfid->df_header.ddh_length;
+
+		if (EXT4_BASE_DIR_LEN + data_offset + dlen > rec_len) {
+			EXT4_ERROR_INODE(dir, "Can not insert FID");
+			return;
+		}
+
+		memcpy((char *)de + EXT4_BASE_DIR_LEN + data_offset, dfid, dlen);
+		de->file_type |= EXT4_DIRENT_LUFID;
+		data_offset += dlen;
+	}
+
+	if (ext4_hash_in_dirent(dir)) {
+		if (ext4_has_feature_dirdata(dir->i_sb)) {
+			struct ext4_dirent_hash *dh =
+				(struct ext4_dirent_hash *)((char *)de +
+					EXT4_BASE_DIR_LEN + data_offset);
+
+			if (EXT4_BASE_DIR_LEN + data_offset + sizeof(*dh) > rec_len) {
+				EXT4_ERROR_INODE(dir, "Can not insert dhash dirdata");
+				return;
+			}
+
+			dh->dh_header.ddh_length = sizeof(*dh);
+			dh->dh_hash = cpu_to_le32(hinfo->hash);
+			dh->dh_minor_hash = cpu_to_le32(hinfo->minor_hash);
+			de->file_type |= EXT4_DIRENT_CFHASH;
+		} else {
+			/* Compatibility: store hash inline after filename */
+			if (EXT4_BASE_DIR_LEN + data_offset +
+			    sizeof(struct ext4_dir_entry_hash) > rec_len) {
+				EXT4_ERROR_INODE(dir, "Can not insert dhash");
+				return;
+			}
+
+			EXT4_DIRENT_HASHES(de)->hash = cpu_to_le32(hinfo->hash);
+			EXT4_DIRENT_HASHES(de)->minor_hash =
+						cpu_to_le32(hinfo->minor_hash);
+		}
+	}
+}
+
 /*
  * Create map of hash values, offsets, and sizes, stored at end of block.
  * Returns number of entries mapped.
@@ -1219,11 +1456,13 @@ static int dx_make_map(struct inode *dir, struct buffer_head *bh,
 					 ((char *)de) - base))
 			return -EFSCORRUPTED;
 		if (de->name_len && de->inode) {
-			if (ext4_hash_in_dirent(dir))
-				h.hash = EXT4_DIRENT_HASH(de);
-			else {
+			if (ext4_hash_in_dirent(dir)) {
+				if (!ext4_dirent_hash_get(de, dir, blocksize,
+							  &h))
+					return -EFSCORRUPTED;
+			} else {
 				int err = ext4fs_dirhash(dir, de->name,
-						     de->name_len, &h);
+							 de->name_len, &h);
 				if (err < 0)
 					return err;
 			}
@@ -1327,8 +1566,9 @@ EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_fname_setup_ci_filename);
  * Return: %true if the directory entry matches, otherwise %false.
  */
 static bool ext4_match(struct inode *parent,
-			      const struct ext4_filename *fname,
-			      struct ext4_dir_entry_2 *de)
+		       const struct ext4_filename *fname,
+		       struct ext4_dir_entry_2 *de,
+		       int buf_size)
 {
 	struct fscrypt_name f;
 
@@ -1355,10 +1595,15 @@ static bool ext4_match(struct inode *parent,
 		 * considering the calculated hash.
 		 */
 		if (sb_no_casefold_compat_fallback(parent->i_sb) &&
-		    IS_ENCRYPTED(parent) && fname->cf_name.name &&
-		    (fname->hinfo.hash != EXT4_DIRENT_HASH(de) ||
-		     fname->hinfo.minor_hash != EXT4_DIRENT_MINOR_HASH(de)))
-			return false;
+		    IS_ENCRYPTED(parent) && fname->cf_name.name) {
+			struct dx_hash_info de_hinfo;
+
+			if (!ext4_dirent_hash_get(de, parent, buf_size,
+						  &de_hinfo) ||
+			    fname->hinfo.hash != de_hinfo.hash ||
+			    fname->hinfo.minor_hash != de_hinfo.minor_hash)
+				return false;
+		}
 		/*
 		 * Treat comparison errors as not a match.  The
 		 * only case where it happens is on a disk
@@ -1389,11 +1634,18 @@ int ext4_search_dir(struct buffer_head *bh, char *search_buf, int buf_size,
 	dlimit = search_buf + buf_size;
 	while ((char *) de < dlimit - EXT4_BASE_DIR_LEN) {
 		/* this code is executed quadratically often */
-		/* do minimal checking `by hand' */
+		/* Decode rec_len before ext4_match() so that ext4_dirdata_get()
+		 * inside ext4_match() never uses an unvalidated rec_len as a
+		 * read bound.  A crafted entry with rec_len > buf_size would
+		 * let ext4_dirdata_get() read past the block buffer. */
+		de_len = ext4_rec_len_from_disk(de->rec_len,
+						dir->i_sb->s_blocksize);
+		if (de_len <= 0 || (char *)de + de_len > dlimit)
+			return -EFSCORRUPTED;
 		if (de->name + de->name_len <= dlimit &&
 		    (!ext4_hash_in_dirent(dir) ||
 		     (char *)de + ext4_dirent_rec_len(de->name_len, dir) <= dlimit) &&
-		    ext4_match(dir, fname, de)) {
+		    ext4_match(dir, fname, de, buf_size)) {
 			/* found a match - just to be sure, do
 			 * a full check */
 			if (ext4_check_dir_entry(dir, NULL, de, bh, search_buf,
@@ -1402,11 +1654,6 @@ int ext4_search_dir(struct buffer_head *bh, char *search_buf, int buf_size,
 			*res_dir = de;
 			return 1;
 		}
-		/* prevent looping on a bad block */
-		de_len = ext4_rec_len_from_disk(de->rec_len,
-						dir->i_sb->s_blocksize);
-		if (de_len <= 0)
-			return -EFSCORRUPTED;
 		offset += de_len;
 		de = (struct ext4_dir_entry_2 *) ((char *) de + de_len);
 	}
@@ -1979,7 +2226,7 @@ int ext4_find_dest_de(struct inode *dir, struct buffer_head *bh,
 		if (ext4_check_dir_entry(dir, NULL, de, bh,
 					 buf, buf_size, offset))
 			return -EFSCORRUPTED;
-		if (ext4_match(dir, fname, de))
+		if (ext4_match(dir, fname, de, buf_size))
 			return -EEXIST;
 		nlen = ext4_dir_entry_len(de, buf_size, dir);
 		rlen = ext4_rec_len_from_disk(de->rec_len, buf_size);
@@ -2016,17 +2263,7 @@ void ext4_insert_dentry_data(struct inode *dir, struct inode *inode,
 	ext4_set_de_type(inode->i_sb, de, inode->i_mode);
 	de->name_len = fname_len(fname);
 	memcpy(de->name, fname_name(fname), fname_len(fname));
-	/* 'data' (the LUFID payload) and the CFHASH are written by
-	 * ext4_dirdata_set(), which is introduced in the next patch that adds
-	 * the dirdata set/get helpers.  Until then, only the casefold hash is
-	 * stored at the legacy fixed offset for encrypted+casefolded dirs. */
-	if (ext4_hash_in_dirent(dir)) {
-		struct dx_hash_info *hinfo = &fname->hinfo;
-
-		EXT4_DIRENT_HASHES(de)->hash = cpu_to_le32(hinfo->hash);
-		EXT4_DIRENT_HASHES(de)->minor_hash =
-						cpu_to_le32(hinfo->minor_hash);
-	}
+	ext4_dirdata_set(de, dir, data, fname);
 }
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_insert_dentry_data);
 
-- 
2.52.0

