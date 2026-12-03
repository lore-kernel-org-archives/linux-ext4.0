Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323839;
	b=A1ZvxwSenQkVvKrHbnjnL272IuSRH/xxQTfOQQuDNA0uMQdvZy7fFItIwFNmShhjjXpF
	 gP40GhTUqb1tDQg/Q9NWpmL4CzbTdXVk2G62+OHI/N7sctW+4bAAOKTibx0mXzKcbG3rW
	 vkdvaZN2vDbgQ3Qg8ywx4bL0lFBt5SZjJ3xshAA4ttdbAUortzmqA+VlFjhMaWNdyc5KR
	 sDVY8F2XPzpVkoxqSUFyurAMu/XnY+5I/9ru/6VYYm+g5OIhJhbpJKncWKvgRt5Z1DiQp
	 mGXCQTwzF4L/JuwU2NzzpZEQi+GNZIE4p9vY+Xjxrhp7mTEW4qFkP6NVzTY+5SfzqiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=LeW331JgDKAZKsAncYSy4r7ijueL8clEafLV8r4AEOE=;
	b=yNtd9E2FdSwm6SzjiUK1283+fgsQ1ExqVKbig1f+BW4pnsMsdntkJz44mOiHmmoaO+Im
	 4Gyb2CGsJZmNvgG5kitQv2kJ3cKwlGFWziiZ5lBSPjm7uStokE+0dBSctDsu6bxtVqGl9
	 sDCjzHoQcHA03js06JYN9Q4hnHk2ATQaxAOGjEsfyc5F8JYUGoNiTvix/I1ZuxqvghEfe
	 XryhT68bkCYlp2QuLA4x+Y2ukb2uOK2401CQBzvjyibboo+kz/jiO2qinxNLdqVXC48a/
	 tCWGfsU1IdcA+vzeMT3El1IWjooS5dZPirKIhYiSWE40Wltrt1Cu8urGuRBflkLI2Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rXt3uVmE;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D17C8606A32D
	for <linux-ext4@vger.kernel.org>; Thu,  3 Dec 2026 18:50:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D17C8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rXt3uVmE
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso166824f8f.2
        for <linux-ext4@vger.kernel.org>; Thu, 03 Dec 2026 10:50:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796323837; x=1796928637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LeW331JgDKAZKsAncYSy4r7ijueL8clEafLV8r4AEOE=;
        b=rXt3uVmEmkLZlSIMTBKzQSgnwbxVGo9KQMMrNiXm5x0jARAgcaQ/1d1aJdm4lD2qY7
         fKCZlYUU8TOLfvpGBQcUgFTABzJ1NmdIVAKu5wwf2U2me4N0itofr7X3rlifayJYCBjV
         fna0ngTPGPnT+/Obw9vznbRkWJbvGCTZiAX493wJ/ntay8i1pIpTg3cV78oCqA0Ii9Y0
         zQmG5WrdJVl0b4v7hwYNfOcl/GSXETvdvfVUjYmvutCtbka3yMDaMFapQvBuUJag0jj5
         7xYgnC7yK274ONtYucZFR5T2nY6LsFHOl0KzNymCNdyUoq/8n+lDaMuIcnoNDV95WlMt
         FH2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796323837; x=1796928637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LeW331JgDKAZKsAncYSy4r7ijueL8clEafLV8r4AEOE=;
        b=OmV/eTsEB04C0fVj2UgvM9Pkm8DRMgSxz4bEbLdc6GckPrM/Ww5H9rRgn2VeEXmZfb
         BUL8ZfzNqtyaDhpV5QVhstYEA3W46nvIa/n3LCJMYD+LXOsXefwkLGNejFnBUoh7AJ5H
         1rNn84xyiwScbx1bggqlDxR11mJa8KlTV8CM8bjxa/iYKFZAkVlt2zHLIglPwGcwE7ov
         df14/1xhidNRJeZ+39E1CE3kQ4GWGFgC8Ojdb+8MJ7tWzEmTc7bUIVK+OWupR/ktH0Jd
         GkFkTz0Xha73czLaIvpjXTvCbp9MCyqwXot0AZOTZOl7LExWAuMWzqwqOg6min8kuDyG
         TOTQ==
X-Gm-Message-State: APuU4Z+wqg6rkMIrpRtuRfYUSn4GxxnVpVmyyFAOrZ8yJKWqlQWrrUcg
	lGr9zwGQPnXYoL4li8bAnGGIVtE8zoatMwN8UhioRl8mn8DG6alDcDhj5HNIpXc/zZA=
X-Gm-Gg: AZFdTZf4PnUjhn9C6S5RsgAo+316AOr3zH7KGJQYA6qf6VC5eQ2QuRoq5JNGz0Ivq2c
	EuLgTPtSaP/gcB200rdehr+h1MlkcLVQ//pm+rDIl6C8DO1JL3ObrHnOhOFI/+VFbQaXM57ZOIH
	rjWbt2JplqoHRYarwlBZShUEPZ9SL3ghYaVib8jbcB18kbxU2ZIjjMrCunnPOMP9L4EJidCgfkJ
	Ux08AA67QSt3jP6dm9nu4W3a35HOTtjlcHZrYU1OhUf4H0t7Avz169+TfY18g/e6YuUkiGKP+0V
	bOcZo8GK7G92Aki+nozqdpCEbt5gCRqfpJTUPoLFl69bb/mvT/CR2+iRATV4FIrZ90uZp7dwrTw
	we/CgAPjAG2cnxOsONqjxgx+W6X4JfExvQ+lsQFNL7AkrxjCrxNswZiyjDLl8WtnYcal8QI8Ui5
	ONdJdV1sZuibphmSREjSrFmuhrFUFSTEi5xbzSJSQ8MPmP2VkzvTMr84CNrZP9x1ebLMevqM5nx
	siGJl+aPUmCxdF50k1fbxp27IUOE2YXf6KOnuUqRJHK4sNyWraF3mtV/Gvw2x9kIDSMF6mGu6r7
	DsEVZv+40xcz7iKTzL3jibbMz1uxSZUFyU0dfNYPvmJf8G3w4mkOj2UEcSE=
X-Received: by 2002:a05:600c:3b8c:b0:4b7:6c16:7b43 with SMTP id 5b1f17b1804b1-4bb8881d019mr870821805e9.10.1796323837071;
        Thu, 03 Dec 2026 10:50:37 -0800 (PST)
Received: from Cluster2.powerhub ([2a0a:ef40:979:8501:225:90ff:fefc:9ffe])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm753124f8f.41.2026.12.03.10.50.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:50:36 -0800 (PST)
From: Artem Blagodarenko <artem.blagodarenko@gmail.com>
X-Google-Original-From: Artem Blagodarenko <ablagodarenko@thelustrecollective.com>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	jack@suse.cz,
	adilger.kernel@dilger.ca,
	ablagodarenko@thelustrecollective.com,
	Artem Blagodarenko <artem.blagodarenko@gmail.com>
Subject: [PATCH v15 12/13] ext4: Add EXT4_IOC_SET_LUFID ioctl for setting LUFID on directory entries
Date: Thu,  3 Dec 2026 18:49:34 +0000
Message-ID: <20261203184938.422849-13-ablagodarenko@thelustrecollective.com>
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

Add a new ioctl command that allows setting LUFID (Locally Unique File ID)
data on existing directory entries. This includes:

- ext4_ioctl_set_lufid(): ioctl handler that validates parameters and
  calls the underlying implementation
- ext4_dirdata_set_lufid(): Core function that performs the operation by:
  * Looking up the target directory entry
  * Retrieving the associated inode
  * Deleting the old entry and re-creating it with LUFID data attached

The LUFID payload is limited to 48 bytes (three FIDs), so that a
directory block split always has room for the new entry, even with
1k blocks, a 255-byte name and a CFHASH record.

The entry is re-created under the name it is stored with, which in a
casefolded directory may differ in case from the name passed in; in an
encrypted directory that name is decrypted first, so the key is needed.
Both names are set up before the old entry is deleted, so a failed
re-add can put the old entry back without allocating memory.  The
directory is locked for the whole operation, its quota is initialized
before the transaction starts, and DIRSYNC is honoured.

This implementation requires the dirdata feature to be enabled on the
filesystem.

Signed-off-by: Artem Blagodarenko <artem.blagodarenko@gmail.com>
Assisted-by: Claude:claude-opus-5-5
---
 fs/ext4/ext4.h            |  36 +++-
 fs/ext4/inline.c          |   4 +-
 fs/ext4/ioctl.c           |  87 +++++++++
 fs/ext4/namei.c           | 393 +++++++++++++++++++++++++++++++++-----
 include/uapi/linux/ext4.h |  14 ++
 5 files changed, 480 insertions(+), 54 deletions(-)

diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
index 0083606e99d0..1eaf22b4b1f0 100644
--- a/fs/ext4/ext4.h
+++ b/fs/ext4/ext4.h
@@ -2640,6 +2640,14 @@ struct ext4_dirent_fid {
 };
 
 #define EXT4_LUFID_MAGIC    0xAD200907UL
+
+/*
+ * Largest LUFID payload accepted from EXT4_IOC_SET_LUFID.  do_split() needs
+ * every entry to fit in the free part of either half of a split block; with
+ * a 255-byte name, the NUL byte, a CFHASH record and 1k blocks that limits a
+ * LUFID record to about 57 bytes.  Three FIDs leave some headroom.
+ */
+#define EXT4_LUFID_MAX_DATA_LEN	(3 * sizeof(struct ext4_fid))
 struct ext4_dentry_param {
 	__u32	edp_magic;	/* EXT4_LUFID_MAGIC */
 	__u8	edp_dfid[];	/* struct ext4_dirent_fid payload */
@@ -2695,6 +2703,11 @@ static inline unsigned int ext4_dirent_rec_len(unsigned int name_len,
 {
 	unsigned int rec_len = (name_len + 8 + EXT4_DIR_ROUND);
 
+	/*
+	 * Reserve the casefold+fscrypt hash at its fixed position after the
+	 * name.  Callers whose length already includes the hash as a CFHASH
+	 * dirdata record pass a NULL @dir (see ext4_dir_entry_len()).
+	 */
 	if (dir && ext4_hash_in_dirent(dir))
 		rec_len += sizeof(struct ext4_dir_entry_hash);
 	return (rec_len & ~EXT4_DIR_ROUND);
@@ -3112,17 +3125,17 @@ extern int ext4_find_dest_de(struct inode *dir, struct buffer_head *bh,
 			     struct ext4_filename *fname,
 			     struct ext4_dir_entry_2 **dest_de,
 			     int dlen);
-void ext4_insert_dentry_data(struct inode *dir, struct inode *inode,
-			     struct ext4_dir_entry_2 *de,
-			     int buf_size,
-			     struct ext4_filename *fname,
-			     void *data);
-static inline void ext4_insert_dentry(struct inode *dir, struct inode *inode,
-				      struct ext4_dir_entry_2 *de,
-				      int buf_size,
-				      struct ext4_filename *fname)
+int ext4_insert_dentry_data(struct inode *dir, struct inode *inode,
+			    struct ext4_dir_entry_2 *de,
+			    int buf_size,
+			    struct ext4_filename *fname,
+			    void *data);
+static inline int ext4_insert_dentry(struct inode *dir, struct inode *inode,
+				     struct ext4_dir_entry_2 *de,
+				     int buf_size,
+				     struct ext4_filename *fname)
 {
-	ext4_insert_dentry_data(dir, inode, de, buf_size, fname, NULL);
+	return ext4_insert_dentry_data(dir, inode, de, buf_size, fname, NULL);
 }
 static inline void ext4_update_dx_flag(struct inode *inode)
 {
@@ -3527,6 +3540,9 @@ static inline int ext4_init_new_dir(handle_t *handle, struct inode *dir,
 }
 extern int ext4_dirblock_csum_verify(struct inode *inode,
 				     struct buffer_head *bh);
+extern int ext4_dirdata_set_lufid(const struct mnt_idmap *idmap, struct inode *dir,
+			   const char *filename, int namelen,
+			   struct ext4_dentry_param *edp);
 extern int ext4_htree_fill_tree(struct file *dir_file, __u32 start_hash,
 				__u32 start_minor_hash, __u32 *next_hash);
 extern int ext4_search_dir(struct buffer_head *bh,
diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
index 13309768528d..5028c81ffdf6 100644
--- a/fs/ext4/inline.c
+++ b/fs/ext4/inline.c
@@ -1015,7 +1015,9 @@ static int ext4_add_dirent_to_inline(handle_t *handle,
 					    EXT4_JTR_NONE);
 	if (err)
 		return err;
-	ext4_insert_dentry_data(dir, inode, de, inline_size, fname, dfid);
+	err = ext4_insert_dentry_data(dir, inode, de, inline_size, fname, dfid);
+	if (err)
+		return err;
 
 	ext4_show_inline_dir(dir, iloc->bh, inline_start, inline_size);
 
diff --git a/fs/ext4/ioctl.c b/fs/ext4/ioctl.c
index 83630cd40712..a6baba5968f4 100644
--- a/fs/ext4/ioctl.c
+++ b/fs/ext4/ioctl.c
@@ -1563,6 +1563,90 @@ static int ext4_ioctl_set_tune_sb(struct file *filp,
 	return ret;
 }
 
+/*
+ * ext4_ioctl_set_lufid() - Set LUFID on a directory entry
+ * @filp:	file pointer (parent directory)
+ * @arg:	pointer to ext4_set_lufid structure with filename and LUFID data
+ *
+ * This ioctl allows setting LUFID data on an existing
+ * directory entry. It is called on the parent directory with a filename and
+ * LUFID data.
+ */
+static long ext4_ioctl_set_lufid(struct file *filp, unsigned long arg)
+{
+	struct inode *dir = file_inode(filp);
+	const struct mnt_idmap *idmap = file_mnt_idmap(filp);
+	struct ext4_set_lufid lufid_args;
+	struct {
+		__u32 edp_magic;
+		struct ext4_dirent_data_header df_header;
+		char df_fid[EXT4_LUFID_MAX_DATA_LEN];
+	} edp;
+	int err;
+
+	/* Check if parent is a directory */
+	if (!S_ISDIR(dir->i_mode))
+		return -ENOTDIR;
+
+	/* This ioctl mutates directory entries; merely having the directory
+	 * open (which only ever requires read access) is not enough.
+	 * MAY_EXEC is required for entry lookup; MAY_WRITE for modification. */
+	err = inode_permission(idmap, dir, MAY_WRITE | MAY_EXEC);
+	if (err)
+		return err;
+
+	/* Copy arguments from user space */
+	if (copy_from_user(&lufid_args, (struct ext4_set_lufid __user *)arg,
+			   sizeof(lufid_args)))
+		return -EFAULT;
+
+	/* Validate parameters.  esl_name_len is NUL-excluded length (1-255). */
+	if (lufid_args.esl_name_len == 0 || lufid_args.esl_name_len > EXT4_NAME_LEN)
+		return -EINVAL;
+
+	/*
+	 * The payload is capped so that a directory block split always has
+	 * room for the new entry, see EXT4_LUFID_MAX_DATA_LEN
+	 */
+	if (lufid_args.esl_data_len == 0 ||
+	    lufid_args.esl_data_len > EXT4_LUFID_MAX_DATA_LEN)
+		return -EINVAL;
+
+	/* Ensure filename is NUL-terminated at exactly esl_name_len */
+	if (lufid_args.esl_name[lufid_args.esl_name_len] != '\0')
+		return -EINVAL;
+
+	/* '.' and '..' are not ordinary entries -- they must stay the first
+	 * two entries in the directory's first block, so they can't go
+	 * through the general delete+re-add path this ioctl uses */
+	if (!strcmp(lufid_args.esl_name, ".") || !strcmp(lufid_args.esl_name, ".."))
+		return -EINVAL;
+
+	/* Prepare the dentry param struct with LUFID data. ddh_length is
+	 * documented (see struct ext4_dirent_data_header) as the length of
+	 * the header plus the whole data blob -- include the header here so
+	 * every dirdata reader/writer that takes ddh_length at face value
+	 * (e.g. ext4_dirdata_set()'s memcpy) copies the full LUFID payload
+	 * instead of silently dropping its last byte. */
+	edp.edp_magic = EXT4_LUFID_MAGIC;
+	edp.df_header.ddh_length = lufid_args.esl_data_len +
+				    sizeof(edp.df_header);
+	memcpy(edp.df_fid, lufid_args.esl_data, lufid_args.esl_data_len);
+
+	/* Want write access */
+	err = mnt_want_write_file(filp);
+	if (err)
+		return err;
+
+	/* Call the helper function to do the actual work */
+	err = ext4_dirdata_set_lufid(idmap, dir, lufid_args.esl_name,
+				    lufid_args.esl_name_len,
+				    (struct ext4_dentry_param *)&edp);
+
+	mnt_drop_write_file(filp);
+	return err;
+}
+
 static long __ext4_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
 {
 	struct inode *inode = file_inode(filp);
@@ -1949,6 +2033,8 @@ static long __ext4_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
 					      (void __user *)arg);
 	case EXT4_IOC_SET_TUNE_SB_PARAM:
 		return ext4_ioctl_set_tune_sb(filp, (void __user *)arg);
+	case EXT4_IOC_SET_LUFID:
+		return ext4_ioctl_set_lufid(filp, arg);
 	default:
 		return -ENOTTY;
 	}
@@ -2029,6 +2115,7 @@ long ext4_compat_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 	case FS_IOC_SETFSLABEL:
 	case EXT4_IOC_GETFSUUID:
 	case EXT4_IOC_SETFSUUID:
+	case EXT4_IOC_SET_LUFID:
 		break;
 	default:
 		return -ENOIOCTLCMD;
diff --git a/fs/ext4/namei.c b/fs/ext4/namei.c
index ae58ce5120e1..f9250407cedb 100644
--- a/fs/ext4/namei.c
+++ b/fs/ext4/namei.c
@@ -1372,9 +1372,9 @@ bool ext4_dirent_hash_get(struct ext4_dir_entry_2 *de, struct inode *dir,
  * directories requires an e2fsck migration pass before tune2fs sets the
  * EXT4_FEATURE_INCOMPAT_DIRDATA superblock flag.
  */
-static void ext4_dirdata_set(struct ext4_dir_entry_2 *de, struct inode *dir,
-			     struct ext4_dirent_fid *dfid,
-			     struct ext4_filename *fname)
+static int ext4_dirdata_set(struct ext4_dir_entry_2 *de, struct inode *dir,
+			    struct ext4_dirent_fid *dfid,
+			    struct ext4_filename *fname)
 {
 	struct dx_hash_info *hinfo = &fname->hinfo;
 	unsigned int data_offset = de->name_len + 1;
@@ -1395,7 +1395,7 @@ static void ext4_dirdata_set(struct ext4_dir_entry_2 *de, struct inode *dir,
 
 		if (EXT4_BASE_DIR_LEN + data_offset + dlen > rec_len) {
 			EXT4_ERROR_INODE(dir, "Can not insert FID");
-			return;
+			return -EIO;
 		}
 
 		memcpy((char *)de + EXT4_BASE_DIR_LEN + data_offset, dfid, dlen);
@@ -1411,7 +1411,7 @@ static void ext4_dirdata_set(struct ext4_dir_entry_2 *de, struct inode *dir,
 
 			if (EXT4_BASE_DIR_LEN + data_offset + sizeof(*dh) > rec_len) {
 				EXT4_ERROR_INODE(dir, "Can not insert dhash dirdata");
-				return;
+				return -EIO;
 			}
 
 			dh->dh_header.ddh_length = sizeof(*dh);
@@ -1419,11 +1419,18 @@ static void ext4_dirdata_set(struct ext4_dir_entry_2 *de, struct inode *dir,
 			dh->dh_minor_hash = cpu_to_le32(hinfo->minor_hash);
 			de->file_type |= EXT4_DIRENT_CFHASH;
 		} else {
-			/* Compatibility: store hash inline after filename */
-			if (EXT4_BASE_DIR_LEN + data_offset +
-			    sizeof(struct ext4_dir_entry_hash) > rec_len) {
+			/* Compatibility: store hash inline after filename.
+			 * EXT4_DIRENT_HASHES places the hash at the
+			 * 4-byte-aligned offset (8 + name_len + 3) & ~3, which
+			 * may be less than EXT4_BASE_DIR_LEN + data_offset when
+			 * name_len is a multiple of 4 (gap byte counted twice).
+			 * Use the same aligned offset for the bounds check. */
+			unsigned int hash_off =
+				(EXT4_BASE_DIR_LEN + de->name_len + 3) & ~3;
+
+			if (hash_off + sizeof(struct ext4_dir_entry_hash) > rec_len) {
 				EXT4_ERROR_INODE(dir, "Can not insert dhash");
-				return;
+				return -EIO;
 			}
 
 			EXT4_DIRENT_HASHES(de)->hash = cpu_to_le32(hinfo->hash);
@@ -1431,6 +1438,7 @@ static void ext4_dirdata_set(struct ext4_dir_entry_2 *de, struct inode *dir,
 						cpu_to_le32(hinfo->minor_hash);
 		}
 	}
+	return 0;
 }
 
 /*
@@ -2243,9 +2251,9 @@ int ext4_find_dest_de(struct inode *dir, struct buffer_head *bh,
 }
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_find_dest_de);
 
-void ext4_insert_dentry_data(struct inode *dir, struct inode *inode,
-			     struct ext4_dir_entry_2 *de, int buf_size,
-			     struct ext4_filename *fname, void *data)
+int ext4_insert_dentry_data(struct inode *dir, struct inode *inode,
+			    struct ext4_dir_entry_2 *de, int buf_size,
+			    struct ext4_filename *fname, void *data)
 {
 	int nlen, rlen;
 
@@ -2263,7 +2271,7 @@ void ext4_insert_dentry_data(struct inode *dir, struct inode *inode,
 	ext4_set_de_type(inode->i_sb, de, inode->i_mode);
 	de->name_len = fname_len(fname);
 	memcpy(de->name, fname_name(fname), fname_len(fname));
-	ext4_dirdata_set(de, dir, data, fname);
+	return ext4_dirdata_set(de, dir, data, fname);
 }
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_insert_dentry_data);
 
@@ -2328,7 +2336,11 @@ static int add_dirent_to_buf(handle_t *handle, struct ext4_filename *fname,
 	}
 
 	/* By now the buffer is marked for journaling */
-	ext4_insert_dentry_data(dir, inode, de, blocksize, fname, dfid);
+	err = ext4_insert_dentry_data(dir, inode, de, blocksize, fname, dfid);
+	if (err) {
+		ext4_std_error(dir->i_sb, err);
+		return err;
+	}
 
 	/*
 	 * XXX shouldn't update any times until successful
@@ -2568,15 +2580,17 @@ static int make_indexed_dir(handle_t *handle, struct ext4_filename *fname,
  * may not sleep between calling this and putting something into
  * the entry, as someone else might have used it while you slept.
  */
-static int __ext4_add_entry(handle_t *handle, struct inode *dir,
-			  const struct qstr *d_name,
-			  struct inode *inode,
-			  struct ext4_dentry_param *edp)
+/*
+ * ext4_add_fname() - add an entry for a name that is already set up
+ *
+ * @fname->dfid is the LUFID record to store with the entry, or NULL.
+ */
+static int ext4_add_fname(handle_t *handle, struct inode *dir,
+			  struct ext4_filename *fname, struct inode *inode)
 {
 	struct buffer_head *bh = NULL;
 	struct ext4_dir_entry_2 *de;
 	struct super_block *sb;
-	struct ext4_filename fname;
 	int	retval;
 	int	dx_fallback=0;
 	unsigned blocksize;
@@ -2589,22 +2603,11 @@ static int __ext4_add_entry(handle_t *handle, struct inode *dir,
 	sb = dir->i_sb;
 	blocksize = sb->s_blocksize;
 
-	if (!generic_ci_validate_strict_name(dir, d_name))
-		return -EINVAL;
-
-	retval = ext4_fname_setup_filename(dir, d_name, 0, &fname);
-	if (retval)
-		return retval;
-
-	/* Resolve the LUFID payload once here and store it in fname so every
-	 * add_dirent_to_buf() call in this add operation uses the same value
-	 * without touching the shared EXT4_I(inode)->i_dirdata field. */
-	fname.dfid = ext4_dentry_get_fid(sb, edp);
-	if (fname.dfid)
+	if (fname->dfid)
 		ext4_fc_mark_ineligible(sb, EXT4_FC_REASON_DIRDATA, handle);
 
 	if (ext4_has_inline_data(dir)) {
-		retval = ext4_try_add_inline_entry(handle, &fname, dir, inode);
+		retval = ext4_try_add_inline_entry(handle, fname, dir, inode);
 		if (retval < 0)
 			goto out;
 		if (retval == 1) {
@@ -2614,7 +2617,7 @@ static int __ext4_add_entry(handle_t *handle, struct inode *dir,
 	}
 
 	if (is_dx(dir)) {
-		retval = ext4_dx_add_entry(handle, &fname, dir, inode);
+		retval = ext4_dx_add_entry(handle, fname, dir, inode);
 		if (!retval || (retval != ERR_BAD_DX_DIR))
 			goto out;
 		/* Can we just ignore htree data? */
@@ -2643,14 +2646,14 @@ static int __ext4_add_entry(handle_t *handle, struct inode *dir,
 			bh = NULL;
 			goto out;
 		}
-		retval = add_dirent_to_buf(handle, &fname, dir, inode,
+		retval = add_dirent_to_buf(handle, fname, dir, inode,
 					   NULL, bh);
 		if (retval != -ENOSPC)
 			goto out;
 
 		if (blocks == 1 && !dx_fallback &&
 		    ext4_has_feature_dir_index(sb)) {
-			retval = make_indexed_dir(handle, &fname, dir,
+			retval = make_indexed_dir(handle, fname, dir,
 						  inode, bh);
 			bh = NULL; /* make_indexed_dir releases bh */
 			goto out;
@@ -2671,15 +2674,39 @@ static int __ext4_add_entry(handle_t *handle, struct inode *dir,
 	if (csum_size)
 		ext4_initialize_dirent_tail(bh, blocksize);
 
-	retval = add_dirent_to_buf(handle, &fname, dir, inode, de, bh);
+	retval = add_dirent_to_buf(handle, fname, dir, inode, de, bh);
 out:
-	ext4_fname_free_filename(&fname);
 	brelse(bh);
 	if (retval == 0)
 		ext4_set_inode_state(inode, EXT4_STATE_NEWENTRY);
 	return retval;
 }
 
+static int __ext4_add_entry(handle_t *handle, struct inode *dir,
+			  const struct qstr *d_name,
+			  struct inode *inode,
+			  struct ext4_dentry_param *edp)
+{
+	struct ext4_filename fname;
+	int retval;
+
+	if (!generic_ci_validate_strict_name(dir, d_name))
+		return -EINVAL;
+
+	retval = ext4_fname_setup_filename(dir, d_name, 0, &fname);
+	if (retval)
+		return retval;
+
+	/* Resolve the LUFID payload once here and store it in fname so every
+	 * add_dirent_to_buf() call in this add operation uses the same value
+	 * without touching the shared EXT4_I(inode)->i_dirdata field.
+	 */
+	fname.dfid = ext4_dentry_get_fid(dir->i_sb, edp);
+	retval = ext4_add_fname(handle, dir, &fname, inode);
+	ext4_fname_free_filename(&fname);
+	return retval;
+}
+
 static int ext4_add_entry(handle_t *handle, struct dentry *dentry,
 			  struct inode *inode)
 {
@@ -3158,14 +3185,15 @@ int ext4_init_dirblock(handle_t *handle, struct inode *inode,
 	struct ext4_dir_entry_2 *de = (struct ext4_dir_entry_2 *) bh->b_data;
 	size_t			blocksize = bh->b_size;
 	int			csum_size = 0, header_size;
+	unsigned int		dot_rec_len;
 
 	if (ext4_has_feature_metadata_csum(inode->i_sb))
 		csum_size = sizeof(struct ext4_dir_entry_tail);
 
 	de->inode = cpu_to_le32(inode->i_ino);
 	de->name_len = 1;
-	de->rec_len = ext4_rec_len_to_disk(ext4_dirent_rec_len(de->name_len, NULL),
-					   blocksize);
+	dot_rec_len = ext4_dirent_rec_len(de->name_len, NULL);
+	de->rec_len = ext4_rec_len_to_disk(dot_rec_len, blocksize);
 	memcpy(de->name, ".", 2);
 	ext4_set_de_type(inode->i_sb, de, S_IFDIR);
 
@@ -3185,7 +3213,7 @@ int ext4_init_dirblock(handle_t *handle, struct inode *inode,
 			blocksize - csum_size);
 	} else {
 		de->rec_len = ext4_rec_len_to_disk(blocksize -
-					(csum_size + ext4_dirent_rec_len(1, NULL)),
+					(csum_size + dot_rec_len),
 					blocksize);
 	}
 
@@ -3219,6 +3247,12 @@ int ext4_init_new_dir_data(handle_t *handle, struct inode *dir,
 	dir_block = ext4_append(handle, inode, &block);
 	if (IS_ERR(dir_block))
 		return PTR_ERR(dir_block);
+	/*
+	 * data1 and data2 are reserved for callers that need to embed
+	 * dirdata into the '.' and '..' entries of a new directory.
+	 * That path is not yet implemented here; a caller requiring it
+	 * must write the dirdata entries after this function returns.
+	 */
 	err = ext4_init_dirblock(handle, inode, dir_block, dir->i_ino, NULL, 0);
 out:
 	brelse(dir_block);
@@ -4343,14 +4377,13 @@ static int ext4_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 	if (!new.bh && old_snap.fid) {
 		unsigned fid_size = old_snap.fid->df_header.ddh_length;
 
-		edp = kmalloc(offsetof(struct ext4_dentry_param,
-				       edp_dfid) + fid_size, GFP_NOFS);
+		edp = kmalloc(sizeof(*edp) + fid_size, GFP_NOFS);
 		if (!edp) {
 			retval = -ENOMEM;
 			goto end_rename;
 		}
 		edp->edp_magic = EXT4_LUFID_MAGIC;
-		memcpy(&edp->edp_dfid, old_snap.fid, fid_size);
+		memcpy(edp->edp_dfid, old_snap.fid, fid_size);
 	}
 
 	if (whiteout) {
@@ -4685,6 +4718,280 @@ static int ext4_rename2(const struct mnt_idmap *idmap,
 	return ext4_rename(idmap, old_dir, old_dentry, new_dir, new_dentry, flags);
 }
 
+/*
+ * ext4_dirdata_set_lufid() - Set LUFID data on an existing directory entry
+ * @dir:        parent directory inode
+ * @filename:   name of the file in the directory
+ * @namelen:    length of filename
+ * @edp:        pointer to initialized dentry param with LUFID data
+ *
+ * This function finds an existing directory entry, deletes it, and re-creates it
+ * with LUFID data attached. Used by the EXT4_IOC_SET_LUFID ioctl.
+ *
+ * Returns 0 on success, negative error code on failure.
+ */
+int ext4_dirdata_set_lufid(const struct mnt_idmap *idmap, struct inode *dir,
+			   const char *filename, int namelen,
+			   struct ext4_dentry_param *edp)
+{
+	struct super_block *sb = dir->i_sb;
+	/* zero-init: safe to free on any path */
+	struct ext4_filename new_fname = {}, old_fname = {};
+	struct ext4_dir_entry_2 *de = NULL;
+	struct buffer_head *bh = NULL;
+	struct inode *inode = NULL;
+	handle_t *handle = NULL;
+	struct ext4_lufid_snap old_snap = {};
+	struct qstr d_name = QSTR_INIT(filename, namelen);
+	/* the name as stored on disk, for casefolded directories */
+	struct fscrypt_str stored = FSTR_INIT(NULL, 0);
+	struct qstr stored_name;
+	const struct qstr *add_name = &d_name;
+	__u32 ino;
+	int inlined = 0;
+	int err, err2;
+
+	if (!ext4_has_feature_dirdata(sb))
+		return -EOPNOTSUPP;
+
+	if (namelen > EXT4_NAME_LEN)
+		return -ENAMETOOLONG;
+	if (namelen != strnlen(filename, namelen + 1))
+		return -EINVAL;
+
+	/* the entry is re-created from its plaintext name */
+	if (IS_ENCRYPTED(dir)) {
+		err = fscrypt_prepare_readdir(dir);
+		if (err)
+			return err;
+		if (!fscrypt_has_encryption_key(dir))
+			return -ENOKEY;
+	}
+
+	err = dquot_initialize(dir);
+	if (err)
+		return err;
+
+	/*
+	 * The lookup and the change must both be under the directory lock.
+	 * The entry is deleted and re-added in the same directory, so the
+	 * target inode itself is not changed and is not locked.
+	 */
+	inode_lock_nested(dir, I_MUTEX_PARENT);
+
+	/*
+	 * Look up the entry first to get the inode for the permission
+	 * checks, without holding a journal handle.
+	 */
+	bh = ext4_find_entry(dir, &d_name, &de, NULL);
+	if (IS_ERR(bh)) {
+		err = PTR_ERR(bh);
+		bh = NULL;
+		goto out_unlock_dir;
+	}
+	if (!bh) {
+		err = -ENOENT;
+		goto out_unlock_dir;
+	}
+	ino = le32_to_cpu(de->inode);
+	brelse(bh);
+	bh = NULL;
+	de = NULL;
+
+	/* the same checks as ext4_lookup() */
+	if (!ext4_valid_inum(sb, ino)) {
+		EXT4_ERROR_INODE(dir, "bad inode number: %u", ino);
+		err = -EFSCORRUPTED;
+		goto out_unlock_dir;
+	}
+	if (unlikely(ino == dir->i_ino)) {
+		EXT4_ERROR_INODE(dir, "'%.*s' linked to parent dir",
+				 namelen, filename);
+		err = -EFSCORRUPTED;
+		goto out_unlock_dir;
+	}
+	inode = ext4_iget(sb, ino, EXT4_IGET_NORMAL);
+	if (IS_ERR(inode)) {
+		err = PTR_ERR(inode);
+		inode = NULL;
+		if (err == -ESTALE) {
+			EXT4_ERROR_INODE(dir, "deleted inode referenced: %u",
+					 ino);
+			err = -EFSCORRUPTED;
+		}
+		goto out_unlock_dir;
+	}
+	if (IS_ENCRYPTED(dir) &&
+	    (S_ISDIR(inode->i_mode) || S_ISLNK(inode->i_mode)) &&
+	    !fscrypt_has_permitted_context(dir, inode)) {
+		ext4_warning(sb, "Inconsistent encryption contexts: %llu/%llu",
+			     dir->i_ino, inode->i_ino);
+		err = -EPERM;
+		goto out_iput;
+	}
+
+	/* Enforce sticky-bit restriction: on a sticky directory only the
+	 * directory owner, the file owner, or a privileged process may
+	 * modify entries.  inode_permission(MAY_WRITE) alone does not cover
+	 * this, so check it explicitly here as may_delete() does. */
+	if (check_sticky(idmap, dir, inode)) {
+		err = -EPERM;
+		goto out_iput;
+	}
+
+	/* The ioctl calls ext4_delete_entry() on the parent directory, which
+	 * bypasses the VFS may_delete() path.  inode_permission(MAY_WRITE)
+	 * above blocks IS_IMMUTABLE(dir) but does NOT block IS_APPEND(dir):
+	 * append-only directories allow new entries but forbid deletion, and
+	 * that restriction lives only in may_delete(), not in
+	 * inode_permission().  Enforce it explicitly here. */
+	if (IS_APPEND(dir)) {
+		err = -EPERM;
+		goto out_iput;
+	}
+
+	/* The ioctl deletes and re-creates the directory entry, which
+	 * effectively modifies the target file's namespace presence.
+	 * Refuse if the target itself is immutable or append-only. */
+	if (IS_IMMUTABLE(inode) || IS_APPEND(inode)) {
+		err = -EPERM;
+		goto out_iput;
+	}
+
+	handle = ext4_journal_start(dir, EXT4_HT_DIR,
+				    3 * EXT4_DATA_TRANS_BLOCKS(sb) +
+				    2 * EXT4_INDEX_EXTRA_TRANS_BLOCKS);
+	if (IS_ERR(handle)) {
+		err = PTR_ERR(handle);
+		handle = NULL;
+		goto out_iput;
+	}
+	if (IS_DIRSYNC(dir))
+		ext4_handle_sync(handle);
+
+	/*
+	 * Look up the entry again inside the handle and check that it still
+	 * refers to the same inode (an unlink and create could have run in
+	 * between).
+	 */
+	bh = ext4_find_entry(dir, &d_name, &de, &inlined);
+	if (IS_ERR(bh)) {
+		err = PTR_ERR(bh);
+		bh = NULL;
+		goto out_journal;
+	}
+	if (!bh) {
+		err = -ENOENT;
+		goto out_journal;
+	}
+	if (le32_to_cpu(de->inode) != ino) {
+		err = -ENOENT;
+		goto out_brelse;
+	}
+
+	/*
+	 * In a casefolded directory the lookup ignores case, so the caller's
+	 * name may differ from the stored one.  Re-add the stored name, or
+	 * the entry would be renamed.  In an encrypted directory the stored
+	 * name is ciphertext, so decrypt it.  Elsewhere the names match.
+	 */
+	if (IS_CASEFOLDED(dir)) {
+		if (IS_ENCRYPTED(dir)) {
+			struct fscrypt_str disk = FSTR_INIT(de->name,
+							    de->name_len);
+
+			err = fscrypt_fname_alloc_buffer(EXT4_NAME_LEN, &stored);
+			if (err)
+				goto out_brelse;
+			err = fscrypt_fname_disk_to_usr(dir, 0, 0, &disk,
+							&stored);
+			if (err)
+				goto out_brelse;
+		} else {
+			stored.name = kmemdup(de->name, de->name_len, GFP_NOFS);
+			if (!stored.name) {
+				err = -ENOMEM;
+				goto out_brelse;
+			}
+			stored.len = de->name_len;
+		}
+		stored_name = (struct qstr)QSTR_INIT(stored.name, stored.len);
+		add_name = &stored_name;
+	}
+
+	/* The add checks this too, but only after the entry is gone */
+	if (!generic_ci_validate_strict_name(dir, add_name)) {
+		err = -EINVAL;
+		goto out_brelse;
+	}
+
+	/* Copy the old LUFID so a failed re-add can restore it */
+	err = ext4_lufid_snapshot(de, sb->s_blocksize, &old_snap);
+	if (err)
+		goto out_brelse;
+
+	/*
+	 * Set up both names before the entry is deleted, so neither the
+	 * re-add nor the rollback has to allocate memory afterwards.
+	 */
+	err = ext4_fname_setup_filename(dir, add_name, 0, &new_fname);
+	if (err)
+		goto out_brelse;
+	new_fname.dfid = ext4_dentry_get_fid(sb, edp);
+	err = ext4_fname_setup_filename(dir, add_name, 0, &old_fname);
+	if (err)
+		goto out_brelse;
+	old_fname.dfid = old_snap.fid;
+
+	err = ext4_delete_entry(handle, dir, de, bh);
+	if (err)
+		goto out_brelse;
+
+	err = ext4_add_fname(handle, dir, &new_fname, inode);
+	if (err) {
+		/*
+		 * Put the old entry back into the space it was deleted from.
+		 * A new lookup by name could pick another block of the same
+		 * hash, which may be full.  An inline directory has only the
+		 * one buffer, and the space is there.
+		 */
+		if (inlined)
+			err2 = ext4_add_fname(handle, dir, &old_fname, inode);
+		else
+			err2 = add_dirent_to_buf(handle, &old_fname, dir,
+						 inode, NULL, bh);
+		if (err2)
+			EXT4_ERROR_INODE(dir,
+				"Failed to set LUFID on '%.*s' (err=%d) and failed to restore the original directory entry (err=%d); inode %llu may be orphaned",
+				namelen, filename, err, err2,
+				(unsigned long long)inode->i_ino);
+		goto out_brelse;
+	}
+
+	inode_set_ctime_current(dir);
+	inode_inc_iversion(dir);
+	ext4_mark_inode_dirty(handle, dir);
+
+out_brelse:
+	brelse(bh);
+out_journal:
+	ext4_fname_free_filename(&new_fname);
+	ext4_fname_free_filename(&old_fname);
+	kfree(stored.name);
+	ext4_lufid_snap_release(&old_snap);
+	if (handle) {
+		err2 = ext4_journal_stop(handle);
+		if (!err)
+			err = err2;
+	}
+out_iput:
+	iput(inode);
+out_unlock_dir:
+	inode_unlock(dir);
+
+	return err;
+}
+
 /*
  * directories can handle most operations...
  */
diff --git a/include/uapi/linux/ext4.h b/include/uapi/linux/ext4.h
index 9c683991c32f..5d5c8c3df2a4 100644
--- a/include/uapi/linux/ext4.h
+++ b/include/uapi/linux/ext4.h
@@ -35,6 +35,7 @@
 #define EXT4_IOC_SETFSUUID		_IOW('f', 44, struct fsuuid)
 #define EXT4_IOC_GET_TUNE_SB_PARAM	_IOR('f', 45, struct ext4_tune_sb_params)
 #define EXT4_IOC_SET_TUNE_SB_PARAM	_IOW('f', 46, struct ext4_tune_sb_params)
+#define EXT4_IOC_SET_LUFID		_IOW('f', 47, struct ext4_set_lufid)
 
 #define EXT4_IOC_SHUTDOWN _IOR('X', 125, __u32)
 
@@ -92,6 +93,19 @@ struct move_extent {
 	__u64 moved_len;	/* moved block length */
 };
 
+/*
+ * Structure for EXT4_IOC_SET_LUFID
+ * Sets LUFID on a directory entry
+ * Called on parent directory with filename and LUFID data as arguments
+ */
+struct ext4_set_lufid {
+	__u8 esl_name_len;	/* length of filename, NOT including NUL terminator
+				 * (valid range: 1-255, matching EXT4_NAME_LEN) */
+	char  esl_name[255 + 1]; /* filename (NUL-terminated) */
+	__u8 esl_data_len;	/* length of LUFID data (1-48) */
+	char  esl_data[255]; /* LUFID data (raw bytes) */
+};
+
 /*
  * Flags used by EXT4_IOC_SHUTDOWN
  */
-- 
2.52.0

