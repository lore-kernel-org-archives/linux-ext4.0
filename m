Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323837;
	b=USBkIMXsmWXk3Kb37Y3WXbN+1W0jyNPplycA6keJ18xtLMEntMrN+NbobjLDaVx6XQiP
	 LW6DhvYNYwrmf8JCZyXvrFeGOksgowHSCXL5XENsxrXk3lE1peI+0AMj9EikvgnGRfMVj
	 vWXJdmR6UxOHTKF3uRsOu73u1Xa4trMy7k1RiTtohksfqJKXjLMKmZTeIWASBmt3sYJjs
	 9CAuWkp1fabPtQT5FU8OJmk0kadneNWRZPCxEP+OeFl2KgxhO6/jD3Vuzsy9Ond3vOoZf
	 U66hpcMfZFivuWdW4/TBH0lt+WX32SYtJIjlXEXDv0Xxwi2jHNPZEeFZcEcsvBqR5KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Z4EkzzZ7wCqYKPC6LvmnePqZDtLSJ7UbHf8QxgJ4PAI=;
	b=KFk6NvSkYOnDWmwD81Ro8Y+4djdgeacXXxqBRDXprJ2FKv/7NOKkYklOtud/4d+1Sejz
	 2g5op9ZzPgXGPcsMliByf8R47gAdxSinj1QQQWv3aMLzwfSgBuBrtXZl2ZIGhb3/2OAvY
	 jlSiIVUuo4lDmJTTPvn9jLBxJyoybhVIqoVi0KSrEJuWh34Gpd3aBNXc3H6dQ4GW6Rffo
	 2jUJq9mbjlGyorshsbetVb1B5+QQYNW05Xf9P9NXKpXrgLJyYTwH8/lrxr3XpmRxs7fVm
	 atAh/6KafceDiMsDht/yhYR+IR3yDJroiU+C7hANgoxlGJBkFdBnwc41MPgEFp9ZsRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OoGYftXu;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92DCF606A32D
	for <linux-ext4@vger.kernel.org>; Thu,  3 Dec 2026 18:50:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92DCF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OoGYftXu
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-490d59c3edaso79120f8f.1
        for <linux-ext4@vger.kernel.org>; Thu, 03 Dec 2026 10:50:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796323835; x=1796928635; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z4EkzzZ7wCqYKPC6LvmnePqZDtLSJ7UbHf8QxgJ4PAI=;
        b=OoGYftXu4QM/LQflAGf/E7VPJ8HcZADBiX3LZvpulrGT5bjHHY+mRxMtUIMsXtvIih
         Zo522LGnzGl1k9dwH+mg1ywGBnCOrJ9ZSa4YTSm35LDpBmq1pvgI1EvpvSsku7uRj6ye
         6fBj9SW6M4evz4GbPZoHbj8v8ZZvAYw0+IgeBkJofrg6Tmr91xhS9IVQkjxGz+m1AVMC
         T0hNdky4WjXLQ5Xl1+O6xXpOYaDSr0NWUGJ+YVrCKR42JLbpCzN/HuZEonyFvvOOiIg3
         04hW1uXq42pUFZXCHgnGAh3Cld2Z4JZL8oXYH1mFSqUxQxpjS9ODeC9iIRZgkQusBZTD
         CfbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796323835; x=1796928635;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z4EkzzZ7wCqYKPC6LvmnePqZDtLSJ7UbHf8QxgJ4PAI=;
        b=mMEA1r3/wkbszF37gv9IoGdrvRdiirb+wpG97gjiXpm3iHMX5HsTZfdihvQzANI1XS
         KVjtpKsoMGJAImqU3XK8FlJbDo0HB5NJG2OYZErQ02W7Is3WuegPb5JKrZTGEbdPdMaF
         gsdSsAgpSnDzQ3ZkbCTtxUaxjfSFcT0e0qI3El2t7htM8YnVq8XkSTWk36rRcM73x6Xz
         TMGog33QHEELi6Ki5C4Pk5nQ5N+ARblfOddxET4irGs1nxabsnY67uIb7ltazMxiR/Yc
         dmFPvWdX3TXiOQRgc3uuTFngM/b3t520tbQ9HlSvhMvnh/TMfYBMOgb049dsju4lFrM4
         A7zw==
X-Gm-Message-State: APuU4Z9z0b/p2Ryyid6ysI02yyzk4aZW2WZoTCbAPrhyj2nimYiTSVuK
	cLy1HkJtUc4StDL0+6gQ6eZQun1M3bchhMuGgOPCOQ/ppk47FTp+g97czO/0gwYelDg=
X-Gm-Gg: AZFdTZew+6vm0AZ9Tet2EfzuNtI1O0qg03VB30Ub6HnK2KQbCTFkKRHtnd/exs0aP4v
	S1nDiT0DM6VFWFN58kFThAgvOdzaTuSB+0KFpIoTG+9OZLPpwHBdTZMcY6FUlN0OhNw0l0XcCFM
	kAr5I0PRyAKdxvxnC+1yfOGF3/iYPXgles/b5QDgjt0QxVm+kKgaG2r/yBsKi00MS88EoyfrdSX
	gHV9Gyj2wclQBMHIzazX3K8WUTH0P8PugE5/ZsNob6VNBoF2BdgvTOYAKZdW2s9v11hl7BRt7MX
	rOZJ1ku+rwwdy/l8iJsWQe4z1u5tGrDGsLSY5mjkuTRShMfw22svYjBezAspT8ZntU8Ub6RM/0L
	xwcmDlQpZJTpskFYPHN3cTEEhDCUtSQMUkys6gZlZ3q/K8hyBcpb1oszLKbc3PTKMXRdfqlTi8q
	CJ2cKxFCNLhIbQ/RhDKa3Wl6q/llS46U6hlrXU6sMEoBPbgiLM6tt5nXlVK7HS0lEVfpvn84DKv
	gFUYzhLi+ZhoYViGYLvj2vtXCbgQZJUf8COrTDZP9dtNHafoNBJuaS9pzQbrRzyOlA6GQyThUwY
	eSPztyPB4KSsKgmuY2DPWEsMK63q/JGtCnRYaW5bRRzhHyavu17lGyb+3z21RwSiWDNMMXc5Qbm
	ArJR7FQ==
X-Received: by 2002:a05:6000:2909:b0:492:2b36:a149 with SMTP id ffacd0b85a97d-4cf4bb393b1mr6464509f8f.25.1796323834748;
        Thu, 03 Dec 2026 10:50:34 -0800 (PST)
Received: from Cluster2.powerhub ([2a0a:ef40:979:8501:225:90ff:fefc:9ffe])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm753124f8f.41.2026.12.03.10.50.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:50:34 -0800 (PST)
From: Artem Blagodarenko <artem.blagodarenko@gmail.com>
X-Google-Original-From: Artem Blagodarenko <ablagodarenko@thelustrecollective.com>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	jack@suse.cz,
	adilger.kernel@dilger.ca,
	ablagodarenko@thelustrecollective.com,
	Artem Blagodarenko <artem.blagodarenko@gmail.com>,
	Pravin Shelar <pravin.shelar@sun.com>
Subject: [PATCH v15 09/13] ext4: dirdata feature
Date: Thu,  3 Dec 2026 18:49:31 +0000
Message-ID: <20261203184938.422849-10-ablagodarenko@thelustrecollective.com>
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

When fscrypt and casefold are enabled together for a directory,
all ext4_dir_entry[_2] in that directory store a n 8-byte hash
of the filename after 'name' between 'name_len' and 'rec_len'.

However, there is no clear indication there is important data
stored in these bytes, which are only for padding and alignment
in other directory entries.  This adds complexity to code handling
the on-disk directory entries, and there is no provision for other
metadata to be stored in each dir entry after 'name'.

The dirdata feature adds a mechanism to store multiple metadata
entries in each dir entry after 'name' (including the fchash).
The unused high 4 bits of 'file_type' are used to indicate whether
additional data fields are stored after 'name'.  If a bit is set,
the corresponding dirdata record is present, starting after a NUL
filename terminator.  If present, a record starts with a 1-byte
length (including the length byte itself) and the data immediately
follows the length byte without any alignment.

This allows up to four different dirdata records to be stored in
each entry, and allows unhandled record bytes to be skipped without
having to process the contents, providing forward compatibility.

If and when the fourth and last dirdata record is needed, it is
recommended to further subdivide it into sub-records, with
the first byte being the total length, and then there being a
second byte that gives the sub-record length, etc. as long as
the total record length is less than 255 bytes.  However, this
would not affect compatibility with the current code since the
record length would allow it to be skipped without processing.

Signed-off-by: Pravin Shelar <pravin.shelar@sun.com>
Signed-off-by: Artem Blagodarenko <artem.blagodarenko@gmail.com>
Assisted-by: Claude:claude-opus-5-5
---
 fs/ext4/dir.c         |  2 +
 fs/ext4/ext4.h        | 99 ++++++++++++++++++++++++++++++++++++++++---
 fs/ext4/fast_commit.c |  1 +
 fs/ext4/fast_commit.h |  1 +
 fs/ext4/inline.c      | 22 +++++++---
 fs/ext4/namei.c       | 96 ++++++++++++++++++++++++++++-------------
 fs/ext4/sysfs.c       |  2 +
 7 files changed, 181 insertions(+), 42 deletions(-)

diff --git a/fs/ext4/dir.c b/fs/ext4/dir.c
index 06d8d2eb52ea..4372e23abb81 100644
--- a/fs/ext4/dir.c
+++ b/fs/ext4/dir.c
@@ -95,6 +95,8 @@ int __ext4_check_dir_entry(const char *function, unsigned int line,
 		error_msg = "rec_len % 4 != 0";
 	else if (unlikely(next_offset > size))
 		error_msg = "directory entry overrun";
+	else if (unlikely(ext4_dirent_data_corrupt(dir->i_sb, de, rlen)))
+		error_msg = "dirdata record overruns entry";
 	else if (unlikely(rlen < ext4_dir_entry_len(de, size, fake ? NULL : dir)))
 		error_msg = "rec_len is too small for name_len";
 	else if (unlikely(next_offset > size - ext4_dirent_rec_len(1,
diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
index e34d91cd63ec..98014749e5d4 100644
--- a/fs/ext4/ext4.h
+++ b/fs/ext4/ext4.h
@@ -2385,6 +2385,7 @@ EXT4_FEATURE_INCOMPAT_FUNCS(casefold,		CASEFOLD)
 					 EXT4_FEATURE_INCOMPAT_FLEX_BG| \
 					 EXT4_FEATURE_INCOMPAT_EA_INODE| \
 					 EXT4_FEATURE_INCOMPAT_MMP | \
+					 EXT4_FEATURE_INCOMPAT_DIRDATA | \
 					 EXT4_FEATURE_INCOMPAT_INLINE_DATA | \
 					 EXT4_FEATURE_INCOMPAT_ENCRYPT | \
 					 EXT4_FEATURE_INCOMPAT_CASEFOLD | \
@@ -2655,6 +2656,18 @@ struct ext4_dirent_hash {
 	__le32				dh_minor_hash;
 } __packed;
 
+static inline
+struct ext4_dirent_fid *ext4_dentry_get_fid(struct super_block *sb,
+					    struct ext4_dentry_param *p)
+{
+	if (!ext4_has_feature_dirdata(sb))
+		return NULL;
+	if (p && p->edp_magic == EXT4_LUFID_MAGIC)
+		return (struct ext4_dirent_fid *)p->edp_dfid;
+
+	return NULL;
+}
+
 #define EXT4_FT_DIR_CSUM	0xDE
 
 /*
@@ -2777,6 +2790,8 @@ struct ext4_filename {
 #if IS_ENABLED(CONFIG_UNICODE)
 	struct qstr cf_name;
 #endif
+	/* LUFID/dirdata payload to embed in the new directory entry, or NULL */
+	struct ext4_dirent_fid *dfid;
 };
 
 #define fname_name(p) ((p)->disk_name.name)
@@ -3097,10 +3112,18 @@ extern int ext4_find_dest_de(struct inode *dir, struct buffer_head *bh,
 			     struct ext4_filename *fname,
 			     struct ext4_dir_entry_2 **dest_de,
 			     int dlen);
-void ext4_insert_dentry(struct inode *dir, struct inode *inode,
-			struct ext4_dir_entry_2 *de,
-			int buf_size,
-			struct ext4_filename *fname);
+void ext4_insert_dentry_data(struct inode *dir, struct inode *inode,
+			     struct ext4_dir_entry_2 *de,
+			     int buf_size,
+			     struct ext4_filename *fname,
+			     void *data);
+static inline void ext4_insert_dentry(struct inode *dir, struct inode *inode,
+				      struct ext4_dir_entry_2 *de,
+				      int buf_size,
+				      struct ext4_filename *fname)
+{
+	ext4_insert_dentry_data(dir, inode, de, buf_size, fname, NULL);
+}
 static inline void ext4_update_dx_flag(struct inode *inode)
 {
 	if (!ext4_has_feature_dir_index(inode->i_sb) &&
@@ -3494,8 +3517,14 @@ extern int ext4_ext_swap_inode_data_test(handle_t *handle, struct inode *inode,
 #endif
 
 /* namei.c */
-extern int ext4_init_new_dir(handle_t *handle, struct inode *dir,
-			     struct inode *inode);
+extern int ext4_init_new_dir_data(handle_t *handle, struct inode *dir,
+				  struct inode *inode,
+				  const void *data1, const void *data2);
+static inline int ext4_init_new_dir(handle_t *handle, struct inode *dir,
+				    struct inode *inode)
+{
+	return ext4_init_new_dir_data(handle, dir, inode, NULL, NULL);
+}
 extern int ext4_dirblock_csum_verify(struct inode *inode,
 				     struct buffer_head *bh);
 extern int ext4_htree_fill_tree(struct file *dir_file, __u32 start_hash,
@@ -4509,6 +4538,28 @@ static inline int ext4_dirent_get_data_len(struct ext4_dir_entry_2 *de,
 	return dlen;
 }
 
+/*
+ * ext4_dirent_data_corrupt() - check the dirdata records of an entry
+ * @sb:      super block
+ * @de:      directory entry
+ * @rec_len: the record length of the directory entry (decoded)
+ *
+ * On a dirdata filesystem every record flagged in the high bits of
+ * de->file_type must fit inside the entry.  ext4_dirent_get_data_len()
+ * returns 0 when one does not, which would make the length of the entry
+ * depend on its current rec_len; callers treat that as corruption
+ * instead.  Without the feature the flags are not interpreted.
+ */
+static inline bool ext4_dirent_data_corrupt(struct super_block *sb,
+					    struct ext4_dir_entry_2 *de,
+					    unsigned int rec_len)
+{
+	if (!ext4_has_feature_dirdata(sb) || ext4_dir_entry_is_tail(de) ||
+	    !(de->file_type & ~EXT4_FT_MASK))
+		return false;
+	return ext4_dirent_get_data_len(de, rec_len) == 0;
+}
+
 /*
  * ext4_dir_entry_len() - Compute the required rec_len for a directory entry.
  * @de:        directory entry (used to read name_len and any dirdata length)
@@ -4539,6 +4590,42 @@ static inline unsigned int ext4_dir_entry_len(struct ext4_dir_entry_2 *de,
 		   ext4_dirent_rec_len(de->name_len, dir));
 }
 
+/*
+ * ext4_dirent_new_data_len() - dirdata length for a new entry in @dir
+ * @dir:  directory inode
+ * @dfid: LUFID record to store, or NULL
+ *
+ * Returns the bytes of dirdata records (without the NUL byte after the
+ * name) that ext4_dirdata_set() will write: the LUFID record, and on a
+ * dirdata filesystem the casefold+fscrypt hash as a CFHASH record.
+ */
+static inline unsigned int
+ext4_dirent_new_data_len(const struct inode *dir,
+			 const struct ext4_dirent_fid *dfid)
+{
+	unsigned int dlen = dfid ? dfid->df_header.ddh_length : 0;
+
+	if (ext4_hash_in_dirent(dir) && ext4_has_feature_dirdata(dir->i_sb))
+		dlen += sizeof(struct ext4_dirent_hash);
+	return dlen;
+}
+
+/*
+ * ext4_dirent_new_rec_len() - record length for a new entry in @dir
+ * @dir:      directory inode
+ * @name_len: length of the name
+ * @dlen:     dirdata length from ext4_dirent_new_data_len()
+ */
+static inline unsigned int ext4_dirent_new_rec_len(const struct inode *dir,
+						   unsigned int name_len,
+						   unsigned int dlen)
+{
+	/* With dirdata the hash, if any, is a record counted in @dlen */
+	if (dlen)
+		return ext4_dirent_rec_len(name_len + 1 + dlen, NULL);
+	return ext4_dirent_rec_len(name_len, dir);
+}
+
 
 DECLARE_IOMAP_ITER_NEXT(ext4_iomap_next);
 DECLARE_IOMAP_ITER_NEXT(ext4_iomap_next_report);
diff --git a/fs/ext4/fast_commit.c b/fs/ext4/fast_commit.c
index 9beb423b208f..6af083956b63 100644
--- a/fs/ext4/fast_commit.c
+++ b/fs/ext4/fast_commit.c
@@ -2726,6 +2726,7 @@ static const char * const fc_ineligible_reasons[] = {
 	[EXT4_FC_REASON_MIGRATE] = "Inode format migration",
 	[EXT4_FC_REASON_VERITY] = "fs-verity enable",
 	[EXT4_FC_REASON_MOVE_EXT] = "Move extents",
+	[EXT4_FC_REASON_DIRDATA] = "Dirdata LUFID (not recorded by fast-commit)",
 };
 
 int ext4_fc_info_show(struct seq_file *seq, void *v)
diff --git a/fs/ext4/fast_commit.h b/fs/ext4/fast_commit.h
index 2f77a37fb101..899faeb4e6e0 100644
--- a/fs/ext4/fast_commit.h
+++ b/fs/ext4/fast_commit.h
@@ -100,6 +100,7 @@ enum {
 	EXT4_FC_REASON_MIGRATE,
 	EXT4_FC_REASON_VERITY,
 	EXT4_FC_REASON_MOVE_EXT,
+	EXT4_FC_REASON_DIRDATA,
 	EXT4_FC_REASON_MAX
 };
 
diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
index e3d3853f6f27..d43d9d03d0a1 100644
--- a/fs/ext4/inline.c
+++ b/fs/ext4/inline.c
@@ -1001,12 +1001,12 @@ static int ext4_add_dirent_to_inline(handle_t *handle,
 {
 	int		err;
 	struct ext4_dir_entry_2 *de;
+	/* fname->dfid was set in ext4_add_entry() */
+	struct ext4_dirent_fid *dfid = fname->dfid;
+	unsigned int dlen = ext4_dirent_new_data_len(dir, dfid);
 
-	/* 'dlen' reserves space for dirdata extensions (LUFID, CFHASH) in the
-	 * slot.  The dirdata types are defined in the next patch; until then
-	 * dlen stays 0 and ext4_find_dest_de() ignores dirdata overhead. */
 	err = ext4_find_dest_de(dir, iloc->bh, inline_start,
-				inline_size, fname, &de, 0);
+				inline_size, fname, &de, dlen);
 	if (err)
 		return err;
 
@@ -1015,7 +1015,7 @@ static int ext4_add_dirent_to_inline(handle_t *handle,
 					    EXT4_JTR_NONE);
 	if (err)
 		return err;
-	ext4_insert_dentry(dir, inode, de, inline_size, fname);
+	ext4_insert_dentry_data(dir, inode, de, inline_size, fname, dfid);
 
 	ext4_show_inline_dir(dir, iloc->bh, inline_start, inline_size);
 
@@ -1300,12 +1300,14 @@ int ext4_inlinedir_to_tree(struct file *dir_file,
 	int err = 0, count = 0;
 	unsigned int parent_ino;
 	int pos;
+	unsigned int de_len;
 	struct ext4_dir_entry_2 *de;
 	struct inode *inode = file_inode(dir_file);
 	int ret, inline_size = 0;
 	struct ext4_iloc iloc;
 	void *dir_buf = NULL;
-	struct ext4_dir_entry_2 fake;
+	/* zeroed: without the filetype feature, file_type is never set */
+	struct ext4_dir_entry_2 fake = {};
 	struct fscrypt_str tmp_str;
 
 	ret = ext4_get_inode_loc(inode, &iloc);
@@ -1361,14 +1363,20 @@ int ext4_inlinedir_to_tree(struct file *dir_file,
 			de = &fake;
 			pos = EXT4_INLINE_DOTDOT_SIZE;
 		} else {
+			if (pos + EXT4_BASE_DIR_LEN > inline_size) {
+				ret = count;
+				goto out;
+			}
 			de = (struct ext4_dir_entry_2 *)(dir_buf + pos);
-			pos += ext4_rec_len_from_disk(de->rec_len, inline_size);
+			de_len = ext4_rec_len_from_disk(de->rec_len, inline_size);
+			/* reports rec_len below the minimum and overruns */
 			if (ext4_check_dir_entry(inode, dir_file, de,
 					 iloc.bh, dir_buf,
 					 inline_size, pos)) {
 				ret = count;
 				goto out;
 			}
+			pos += de_len;
 		}
 
 		if (ext4_hash_in_dirent(dir)) {
diff --git a/fs/ext4/namei.c b/fs/ext4/namei.c
index 6050dbfd9f78..12ffd34cf46d 100644
--- a/fs/ext4/namei.c
+++ b/fs/ext4/namei.c
@@ -329,23 +329,33 @@ static struct dx_countlimit *get_dx_countlimit(struct inode *inode,
 {
 	struct ext4_dir_entry_2 *de;
 	struct dx_root_info *root;
-	int count_offset;
+	int count_offset, dotdot_rec_len;
 	int blocksize = EXT4_BLOCK_SIZE(inode->i_sb);
 	unsigned int rlen = ext4_rec_len_from_disk(dirent->rec_len, blocksize);
 
-	if (rlen == blocksize)
+	if (rlen == blocksize) {
 		count_offset = sizeof(struct dx_node);
-	else if (rlen == 12) {
-		de = (struct ext4_dir_entry_2 *)(((void *)dirent) + 12);
-		if (ext4_rec_len_from_disk(de->rec_len, blocksize) != blocksize - 12)
+	} else {
+		if (rlen < EXT4_BASE_DIR_LEN ||
+		    rlen + EXT4_BASE_DIR_LEN > blocksize)
+			return NULL;
+		de = (struct ext4_dir_entry_2 *)(((char *)dirent) + rlen);
+		if (ext4_rec_len_from_disk(de->rec_len, blocksize) !=
+		    (unsigned int)(blocksize - rlen))
+			return NULL;
+		/* de->rec_len covers whole dx_root block, calculate actual length.
+		 * This is the '..' entry, which never carries the casefold+fscrypt
+		 * hash, so pass NULL for dir regardless of the directory's flags */
+		dotdot_rec_len = ext4_dir_entry_len(de, blocksize, NULL);
+		if (rlen + dotdot_rec_len + sizeof(struct dx_root_info) +
+		    sizeof(struct dx_countlimit) > blocksize)
 			return NULL;
-		root = (struct dx_root_info *)(((void *)de + 12));
+		root = (struct dx_root_info *)(((char *)de + dotdot_rec_len));
 		if (root->reserved_zero ||
 		    root->info_length != sizeof(struct dx_root_info))
 			return NULL;
-		count_offset = 32;
-	} else
-		return NULL;
+		count_offset = root->info_length + rlen + dotdot_rec_len;
+	}
 
 	if (offset)
 		*offset = count_offset;
@@ -463,6 +473,7 @@ static struct dx_root_info *dx_get_dx_info(struct inode *dir, void *de_buf)
 
 	rlen = ext4_rec_len_from_disk(de->rec_len, blocksize);
 	if (rlen < EXT4_BASE_DIR_LEN || rlen + EXT4_BASE_DIR_LEN > blocksize ||
+	    ext4_dirent_data_corrupt(dir->i_sb, de, rlen) ||
 	    ext4_dir_entry_len(de, blocksize, NULL) > rlen)
 		return ERR_PTR(-EFSCORRUPTED);
 	off = rlen;
@@ -470,6 +481,7 @@ static struct dx_root_info *dx_get_dx_info(struct inode *dir, void *de_buf)
 	de = (struct ext4_dir_entry_2 *)((char *)de_buf + off);
 	rlen = ext4_rec_len_from_disk(de->rec_len, blocksize);
 	if (rlen < EXT4_BASE_DIR_LEN || off + rlen > blocksize ||
+	    ext4_dirent_data_corrupt(dir->i_sb, de, rlen) ||
 	    ext4_dir_entry_len(de, blocksize, NULL) > rlen)
 		return ERR_PTR(-EFSCORRUPTED);
 	off += ext4_dir_entry_len(de, blocksize, NULL);
@@ -586,7 +598,9 @@ static struct stats dx_show_leaf(struct inode *dir,
 				       (unsigned) ((char *) de - base));
 #endif
 			}
-			space += ext4_dirent_rec_len(de->name_len, dir);
+			if ((char *)de + EXT4_BASE_DIR_LEN > base + size)
+				break;
+			space += ext4_dir_entry_len(de, size, dir);
 			names++;
 		}
 		de = ext4_next_entry(de, size);
@@ -1953,7 +1967,8 @@ int ext4_find_dest_de(struct inode *dir, struct buffer_head *bh,
 		      int dlen)
 {
 	struct ext4_dir_entry_2 *de;
-	unsigned short reclen = ext4_dirent_rec_len(fname_len(fname) + dlen, dir);
+	unsigned short reclen = ext4_dirent_new_rec_len(dir, fname_len(fname),
+							dlen);
 	int nlen, rlen;
 	unsigned int offset = 0;
 	char *top;
@@ -1981,13 +1996,10 @@ int ext4_find_dest_de(struct inode *dir, struct buffer_head *bh,
 }
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_find_dest_de);
 
-void ext4_insert_dentry(struct inode *dir,
-			struct inode *inode,
-			struct ext4_dir_entry_2 *de,
-			int buf_size,
-			struct ext4_filename *fname)
+void ext4_insert_dentry_data(struct inode *dir, struct inode *inode,
+			     struct ext4_dir_entry_2 *de, int buf_size,
+			     struct ext4_filename *fname, void *data)
 {
-
 	int nlen, rlen;
 
 	nlen = ext4_dir_entry_len(de, buf_size, dir);
@@ -2004,6 +2016,10 @@ void ext4_insert_dentry(struct inode *dir,
 	ext4_set_de_type(inode->i_sb, de, inode->i_mode);
 	de->name_len = fname_len(fname);
 	memcpy(de->name, fname_name(fname), fname_len(fname));
+	/* 'data' (the LUFID payload) and the CFHASH are written by
+	 * ext4_dirdata_set(), which is introduced in the next patch that adds
+	 * the dirdata set/get helpers.  Until then, only the casefold hash is
+	 * stored at the legacy fixed offset for encrypted+casefolded dirs. */
 	if (ext4_hash_in_dirent(dir)) {
 		struct dx_hash_info *hinfo = &fname->hinfo;
 
@@ -2012,7 +2028,7 @@ void ext4_insert_dentry(struct inode *dir,
 						cpu_to_le32(hinfo->minor_hash);
 	}
 }
-EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_insert_dentry);
+EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_insert_dentry_data);
 
 /*
  * Add a new entry into a directory (leaf) block.  If de is non-NULL,
@@ -2029,14 +2045,20 @@ static int add_dirent_to_buf(handle_t *handle, struct ext4_filename *fname,
 {
 	unsigned int	blocksize = dir->i_sb->s_blocksize;
 	int		csum_size = 0;
-	int		err, err2;
+	int		err, err2, dlen = 0;
+	struct ext4_dirent_fid *dfid;
 
 	if (ext4_has_feature_metadata_csum(inode->i_sb))
 		csum_size = sizeof(struct ext4_dir_entry_tail);
 
+	/* dfid is resolved once by ext4_add_entry() and stored in fname so
+	 * that all add_dirent_to_buf() calls within the same add operation
+	 * use a consistent value without touching the shared i_dirdata field. */
+	dfid = fname->dfid;
+	dlen = ext4_dirent_new_data_len(dir, dfid);
 	if (!de) {
 		err = ext4_find_dest_de(dir, bh, bh->b_data,
-					blocksize - csum_size, fname, &de, 0);
+					blocksize - csum_size, fname, &de, dlen);
 		if (err)
 			return err;
 	} else {
@@ -2051,8 +2073,8 @@ static int add_dirent_to_buf(handle_t *handle, struct ext4_filename *fname,
 		unsigned int rlen = ext4_rec_len_from_disk(de->rec_len,
 							   blocksize);
 
-		if (nlen > rlen ||
-		    rlen - nlen < ext4_dirent_rec_len(fname_len(fname), dir)) {
+		if (nlen > rlen || rlen - nlen <
+		    ext4_dirent_new_rec_len(dir, fname_len(fname), dlen)) {
 			EXT4_ERROR_INODE(dir,
 				"no room for new entry in split block %llu",
 				(unsigned long long)bh->b_blocknr);
@@ -2069,7 +2091,7 @@ static int add_dirent_to_buf(handle_t *handle, struct ext4_filename *fname,
 	}
 
 	/* By now the buffer is marked for journaling */
-	ext4_insert_dentry(dir, inode, de, blocksize, fname);
+	ext4_insert_dentry_data(dir, inode, de, blocksize, fname, dfid);
 
 	/*
 	 * XXX shouldn't update any times until successful
@@ -2311,7 +2333,8 @@ static int make_indexed_dir(handle_t *handle, struct ext4_filename *fname,
  */
 static int __ext4_add_entry(handle_t *handle, struct inode *dir,
 			  const struct qstr *d_name,
-			  struct inode *inode)
+			  struct inode *inode,
+			  struct ext4_dentry_param *edp)
 {
 	struct buffer_head *bh = NULL;
 	struct ext4_dir_entry_2 *de;
@@ -2336,6 +2359,13 @@ static int __ext4_add_entry(handle_t *handle, struct inode *dir,
 	if (retval)
 		return retval;
 
+	/* Resolve the LUFID payload once here and store it in fname so every
+	 * add_dirent_to_buf() call in this add operation uses the same value
+	 * without touching the shared EXT4_I(inode)->i_dirdata field. */
+	fname.dfid = ext4_dentry_get_fid(sb, edp);
+	if (fname.dfid)
+		ext4_fc_mark_ineligible(sb, EXT4_FC_REASON_DIRDATA, handle);
+
 	if (ext4_has_inline_data(dir)) {
 		retval = ext4_try_add_inline_entry(handle, &fname, dir, inode);
 		if (retval < 0)
@@ -2420,7 +2450,8 @@ static int ext4_add_entry(handle_t *handle, struct dentry *dentry,
 
 	if (fscrypt_is_nokey_name(dentry))
 		return -ENOKEY;
-	return __ext4_add_entry(handle, dir, &dentry->d_name, inode);
+	return __ext4_add_entry(handle, dir, &dentry->d_name, inode,
+				dentry->d_fsdata);
 }
 
 /*
@@ -2930,8 +2961,9 @@ int ext4_init_dirblock(handle_t *handle, struct inode *inode,
 }
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_init_dirblock);
 
-int ext4_init_new_dir(handle_t *handle, struct inode *dir,
-			     struct inode *inode)
+int ext4_init_new_dir_data(handle_t *handle, struct inode *dir,
+			   struct inode *inode,
+			   const void *data1, const void *data2)
 {
 	struct buffer_head *dir_block = NULL;
 	ext4_lblk_t block = 0;
@@ -2955,7 +2987,7 @@ int ext4_init_new_dir(handle_t *handle, struct inode *dir,
 	brelse(dir_block);
 	return err;
 }
-EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_init_new_dir);
+EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_init_new_dir_data);
 
 static struct dentry *ext4_mkdir(const struct mnt_idmap *idmap, struct inode *dir,
 				 struct dentry *dentry, umode_t mode)
@@ -3435,10 +3467,16 @@ int __ext4_link(struct inode *dir, struct inode *inode,
 	if (IS_DIRSYNC(dir))
 		ext4_handle_sync(handle);
 
+	/* Fast-commit does not record dirdata in its journal format; force a
+	 * full journal commit so the LUFID survives crash+replay. */
+	if (ext4_dentry_get_fid(dir->i_sb, dentry ? dentry->d_fsdata : NULL))
+		ext4_fc_mark_ineligible(dir->i_sb, EXT4_FC_REASON_DIRDATA, handle);
+
 	inode_set_ctime_current(inode);
 	ext4_inc_count(inode);
 
-	err = __ext4_add_entry(handle, dir, d_name, inode);
+	err = __ext4_add_entry(handle, dir, d_name, inode,
+			       dentry ? dentry->d_fsdata : NULL);
 	if (!err) {
 		err = ext4_mark_inode_dirty(handle, inode);
 		/* this can happen only for tmpfile being
diff --git a/fs/ext4/sysfs.c b/fs/ext4/sysfs.c
index faa76f021099..a433418a8182 100644
--- a/fs/ext4/sysfs.c
+++ b/fs/ext4/sysfs.c
@@ -362,6 +362,7 @@ EXT4_ATTR_FEATURE(verity);
 #endif
 EXT4_ATTR_FEATURE(metadata_csum_seed);
 EXT4_ATTR_FEATURE(fast_commit);
+EXT4_ATTR_FEATURE(dirdata);
 #if IS_ENABLED(CONFIG_UNICODE) && defined(CONFIG_FS_ENCRYPTION)
 EXT4_ATTR_FEATURE(encrypted_casefold);
 #endif
@@ -385,6 +386,7 @@ static struct attribute *ext4_feat_attrs[] = {
 #endif
 	ATTR_LIST(metadata_csum_seed),
 	ATTR_LIST(fast_commit),
+	ATTR_LIST(dirdata),
 #if IS_ENABLED(CONFIG_UNICODE) && defined(CONFIG_FS_ENCRYPTION)
 	ATTR_LIST(encrypted_casefold),
 #endif
-- 
2.52.0

