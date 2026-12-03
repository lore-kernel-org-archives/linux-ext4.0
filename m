Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323836;
	b=4f++32Lmh1WSrCB85pWVFXLamVC3P6e8nbr/TrUgMssX19TInJOp+NAVj89zQH8fnJrU
	 SeZuaV5VfCnf2xVMvnHEdqgahBfxiVAtu5w4AKAydlMPmPORf6ze8EZR4uadOtOHgcTQt
	 PF0buYzbDfy7PxVFLb3cCg5lgl1WhzgL1kjRkug/ncJGEDHUTI+X6VCNaZm7WnjZykT7M
	 E0vo6dXZryMYPAsRmW7RT7ua9cI4mB8wWVPquzO17sprQilBkL0lTlWtCCbgWFSySXjJq
	 l31FB+l8UjOJ092D0lcrQWltOIqalHEXc7zsD2nJosHT8vnfwivt5GRebvZBMJY15/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KlLKiy8idFa3gjbBFPJYLKddakLT7UXzuvM26H34Io4=;
	b=z05T+DiBUEtrT9DCtP41WlKq9tAfD3NDPXsLwTwH1A4pmItFC3XterA2oc12V9zWA+b2
	 PplKkou3TBWLK+fIem4Auc2olpc3qCOk9JrxpKkJKUkWI16XSpSkJ1I+teyYeDO6xVZW1
	 tTPTnmZX8oEv4Cx3I6zAN6Vgb7zHklE4smGMthj6X84zEIe5CvE4MxwqcDCLnRIVnrj/g
	 pSgAvFaxrGlWbt3pwQ/NbOe3RoKzRLnyczcn+KkkAnVCr7vmAGjxsks/mW03dyenzNYzF
	 muAPkU3W8fnT6ghllKWHjMGBpcz3aKNCCHuWYaka604bKrskM/thxh9W6TQ4oD5uVaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Avvmy/So";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE407606A336
	for <linux-ext4@vger.kernel.org>; Thu,  3 Dec 2026 18:50:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE407606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Avvmy/So
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so175039f8f.0
        for <linux-ext4@vger.kernel.org>; Thu, 03 Dec 2026 10:50:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796323834; x=1796928634; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KlLKiy8idFa3gjbBFPJYLKddakLT7UXzuvM26H34Io4=;
        b=Avvmy/Sozp5aLbw7TgzN30nU17aHtHeQKG6m9ci+KJ6k7RHRJm4qpN2Q9G/RbfDgXP
         U91CtgxK7s/Oa/jWT479BV07m+SFVmsRc2tghphdJiwJHVo1NvHm6MBmXd+Gdp/02Qwb
         bG4TCYz0wFyxVdLpekGNyTpf8y6rGukdP3H5+hHs6V21ZLojh6fbLrYmQiAPu3senjWJ
         VFfKBNu2Ne5evBPS95jKxD5iVDPDs1mx65KbPgUtuIoXCsPLz8Pl6MDJ9F5aw3qdl2cu
         W22/2B/jrP5pZ1Unq3qUZjjSMQClLFjddp+Sh3NAmDLXhwX/bKT8KailldVedvFjduir
         gulg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796323834; x=1796928634;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KlLKiy8idFa3gjbBFPJYLKddakLT7UXzuvM26H34Io4=;
        b=WKHzyg528lXhuUVYTIim32adNJ0D6OMaxQwA11tgpoeSrHhFv0a0fRdGOMAzlc/611
         UHfZljzOAfugFvl9MEGsitL7ivGK6I0zC8SS+6BBLs4vYEoCMBrDAMdjTQvJg7DIUY6y
         TwsuGt948P+S04J5QdHK43/BeuEkkhZfEekb8L75Dfv5Z1okA96dS1ylT0YYomfKnhm3
         xkKfYGRXCC5iIPORxKzr+A6hHbhY8EQMJWWo4XIK1T5oEueVHGnMNyo2KAObsGrjEJO9
         UFpC3wDv1PCLHW+b/ioyY7RlCo6ModVA2CuqAOFMxE79ngOZ5hijk8DQaYftZAECsb2V
         dbpw==
X-Gm-Message-State: APuU4Z/iy6nWe2jfmdtouch0/gInnIBd+CFFIjrLHlVNj4xdMfzFGvNi
	nH7XlFNwoTJKoQcdEDzin6vxO9WtZrcQ4JTdOeWQDOxV+kZvbV/aLvbQ30OU8qzSaAM=
X-Gm-Gg: AZFdTZfl9rdenCEjRgP9Sdc4YjKBM0p/oVubtqDv4VVm8IwMTpueWgNvGYJcmzzf7SO
	b9XeqQcCm9wZoUjB45iWFvVS1UOLrNgl6GuoLuC8i3LxNxS7f1x/RGOgf7+RfIUDYviASzXPXmN
	KUmymLvAbTdq1LnJK5xTA/7O4Vr4mD8cxqpQM52mp3qQ5qcFGIVbhvNDHOG/y/+mZAP09McsOSb
	ggS6dXfPjfn4fgRJhDZHhnhtuO918x1+31QPMyFjRXAa1vbQsDPsXskmDxmG2+XevdJ3I461atJ
	7z16zFB3Dc1LzMzx9T7P6eCPWEE6iOEBQzK7KQ1NJFEJDc1alYyZBsc7FK8mwkNkLSBs/imB33B
	PBceGBVrZm3Ff+MekGl3ymospj0rf062/bwU0yaFqBOZjCIMnlS+AG0EQIVhg4MoXQiF+VVjRZx
	BGRJZxJYMGI6Wfi3TimvJXM972V0xNp8WzRr25b+jS1V4RFEbMshpkY7qjkAJ8uubdu5R9JAU9O
	gOtMy4ws98gWsr+8RPxp+0k1z1XykyFhpO8bphOxTVSVyS3/bIoyxRnjmOpIMyBhxYiabtw/Knx
	KpI8BCz1JSPAS39jmq38hJV5T2+H1hWSDH9cVuorBx5pi+AmxpYwaQKFb6Y=
X-Received: by 2002:a05:6000:4009:b0:4ab:7c3:101 with SMTP id ffacd0b85a97d-4abb514617emr88713916f8f.22.1796323834014;
        Thu, 03 Dec 2026 10:50:34 -0800 (PST)
Received: from Cluster2.powerhub ([2a0a:ef40:979:8501:225:90ff:fefc:9ffe])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm753124f8f.41.2026.12.03.10.50.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:50:33 -0800 (PST)
From: Artem Blagodarenko <artem.blagodarenko@gmail.com>
X-Google-Original-From: Artem Blagodarenko <ablagodarenko@thelustrecollective.com>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	jack@suse.cz,
	adilger.kernel@dilger.ca,
	ablagodarenko@thelustrecollective.com,
	Artem Blagodarenko <artem.blagodarenko@gmail.com>
Subject: [PATCH v15 08/13] ext4: rename ext4_dir_rec_len() and clarify dirdata usage
Date: Thu,  3 Dec 2026 18:49:30 +0000
Message-ID: <20261203184938.422849-9-ablagodarenko@thelustrecollective.com>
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

Rename ext4_dir_rec_len() to ext4_dirent_rec_len() to better
reflect that it computes the record length for a directory
entry based on the provided name length.

Update the comment to clarify handling of dirdata-enabled
directories and document the use of ext4_dir_entry_len()
when dirdata is present.

ext4_dir_entry_len() reads the dirdata of an entry, so the length of
the entry that do_split() hands to add_dirent_to_buf() now depends on
on-disk data.  add_dirent_to_buf() checks that this entry has room for
the new one before anything is written, instead of overrunning the
block when the directory is corrupted.

Signed-off-by: Artem Blagodarenko <artem.blagodarenko@gmail.com>
Assisted-by: Claude:claude-opus-5-5
---
 fs/ext4/dir.c        | 15 ++++++-------
 fs/ext4/ext4.h       | 16 +++++++++-----
 fs/ext4/inline.c     | 21 ++++++++++--------
 fs/ext4/namei-test.c | 12 +++++------
 fs/ext4/namei.c      | 51 +++++++++++++++++++++++++++++++-------------
 fs/ext4/namei.h      |  2 +-
 6 files changed, 73 insertions(+), 44 deletions(-)

diff --git a/fs/ext4/dir.c b/fs/ext4/dir.c
index 43f4f2d451aa..06d8d2eb52ea 100644
--- a/fs/ext4/dir.c
+++ b/fs/ext4/dir.c
@@ -89,16 +89,15 @@ int __ext4_check_dir_entry(const char *function, unsigned int line,
 	bool fake = is_fake_dir_entry(de);
 	bool has_csum = ext4_has_feature_metadata_csum(dir->i_sb);
 
-	if (unlikely(rlen < ext4_dir_rec_len(1, fake ? NULL : dir)))
+	if (unlikely(rlen < ext4_dirent_rec_len(1, fake ? NULL : dir)))
 		error_msg = "rec_len is smaller than minimal";
 	else if (unlikely(rlen % 4 != 0))
 		error_msg = "rec_len % 4 != 0";
-	else if (unlikely(rlen < ext4_dir_rec_len(de->name_len,
-							fake ? NULL : dir)))
-		error_msg = "rec_len is too small for name_len";
 	else if (unlikely(next_offset > size))
 		error_msg = "directory entry overrun";
-	else if (unlikely(next_offset > size - ext4_dir_rec_len(1,
+	else if (unlikely(rlen < ext4_dir_entry_len(de, size, fake ? NULL : dir)))
+		error_msg = "rec_len is too small for name_len";
+	else if (unlikely(next_offset > size - ext4_dirent_rec_len(1,
 						  has_csum ? NULL : dir) &&
 			  next_offset != size))
 		error_msg = "directory entry too close to block end";
@@ -239,7 +238,7 @@ static int ext4_readdir(struct file *file, struct dir_context *ctx)
 		if (!inode_eq_iversion(inode, info->cookie)) {
 			for (i = 0;
 			     i <= sb->s_blocksize -
-				  ext4_dir_rec_len(1, has_csum ? NULL : inode) &&
+				  ext4_dirent_rec_len(1, has_csum ? NULL : inode) &&
 			     i < offset;) {
 				de = (struct ext4_dir_entry_2 *)
 					(bh->b_data + i);
@@ -250,7 +249,7 @@ static int ext4_readdir(struct file *file, struct dir_context *ctx)
 				 * failure will be detected in the
 				 * dirent test below. */
 				if (ext4_rec_len_from_disk(de->rec_len,
-					sb->s_blocksize) < ext4_dir_rec_len(1,
+					sb->s_blocksize) < ext4_dirent_rec_len(1,
 									inode))
 					break;
 				i += ext4_rec_len_from_disk(de->rec_len,
@@ -264,7 +263,7 @@ static int ext4_readdir(struct file *file, struct dir_context *ctx)
 
 		if (unlikely(offset < sb->s_blocksize &&
 			     offset > sb->s_blocksize -
-			     ext4_dir_rec_len(1, has_csum ? NULL : inode))) {
+			     ext4_dirent_rec_len(1, has_csum ? NULL : inode))) {
 			EXT4_ERROR_FILE(file, bh->b_blocknr,
 					"bad entry in directory: %s - offset=%u, size=%lu",
 					"directory entry too close to block end",
diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
index 32401150503e..e34d91cd63ec 100644
--- a/fs/ext4/ext4.h
+++ b/fs/ext4/ext4.h
@@ -2671,11 +2671,16 @@ struct ext4_dirent_hash {
  * casefolded and encrypted need to store the hash as well, so we add room for
  * ext4_extended_dir_entry_2. For all entries related to '.' or '..' you should
  * pass NULL for dir, as those entries do not use the extra fields.
+ *
+ * For directories with the dirdata feature, extra data may follow the filename.
+ * Use ext4_dir_entry_len() to compute the length of a directory entry
+ * including any dirdata, or ext4_dirent_rec_len() directly when the total
+ * name_len (including dirdata length) is already known.
  */
-static inline unsigned int ext4_dir_rec_len(__u8 name_len,
+static inline unsigned int ext4_dirent_rec_len(unsigned int name_len,
 						const struct inode *dir)
 {
-	int rec_len = (name_len + 8 + EXT4_DIR_ROUND);
+	unsigned int rec_len = (name_len + 8 + EXT4_DIR_ROUND);
 
 	if (dir && ext4_hash_in_dirent(dir))
 		rec_len += sizeof(struct ext4_dir_entry_hash);
@@ -3090,7 +3095,8 @@ extern void ext4_htree_free_dir_info(struct dir_private_info *p);
 extern int ext4_find_dest_de(struct inode *dir, struct buffer_head *bh,
 			     void *buf, int buf_size,
 			     struct ext4_filename *fname,
-			     struct ext4_dir_entry_2 **dest_de);
+			     struct ext4_dir_entry_2 **dest_de,
+			     int dlen);
 void ext4_insert_dentry(struct inode *dir, struct inode *inode,
 			struct ext4_dir_entry_2 *de,
 			int buf_size,
@@ -4529,8 +4535,8 @@ static inline unsigned int ext4_dir_entry_len(struct ext4_dir_entry_2 *de,
 	unsigned int rec_len = ext4_rec_len_from_disk(de->rec_len, blocksize);
 	unsigned int dirdata = ext4_dirent_get_data_len(de, rec_len);
 
-	return max(ext4_dir_rec_len(de->name_len + dirdata, NULL),
-		   ext4_dir_rec_len(de->name_len, dir));
+	return max(ext4_dirent_rec_len(de->name_len + dirdata, NULL),
+		   ext4_dirent_rec_len(de->name_len, dir));
 }
 
 
diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
index acdc65ce4796..e3d3853f6f27 100644
--- a/fs/ext4/inline.c
+++ b/fs/ext4/inline.c
@@ -1002,8 +1002,11 @@ static int ext4_add_dirent_to_inline(handle_t *handle,
 	int		err;
 	struct ext4_dir_entry_2 *de;
 
+	/* 'dlen' reserves space for dirdata extensions (LUFID, CFHASH) in the
+	 * slot.  The dirdata types are defined in the next patch; until then
+	 * dlen stays 0 and ext4_find_dest_de() ignores dirdata overhead. */
 	err = ext4_find_dest_de(dir, iloc->bh, inline_start,
-				inline_size, fname, &de);
+				inline_size, fname, &de, 0);
 	if (err)
 		return err;
 
@@ -1081,7 +1084,7 @@ static int ext4_update_inline_dir(handle_t *handle, struct inode *dir,
 	int old_size = EXT4_I(dir)->i_inline_size - EXT4_MIN_INLINE_DATA_SIZE;
 	int new_size = get_max_inline_xattr_value_size(dir, iloc);
 
-	if (new_size - old_size <= ext4_dir_rec_len(1, NULL))
+	if (new_size - old_size <= ext4_dirent_rec_len(1, NULL))
 		return -ENOSPC;
 
 	ret = ext4_update_inline_data(handle, dir,
@@ -1342,7 +1345,7 @@ int ext4_inlinedir_to_tree(struct file *dir_file,
 			fake.name_len = 1;
 			memcpy(fake.name, ".", 2);
 			fake.rec_len = ext4_rec_len_to_disk(
-					  ext4_dir_rec_len(fake.name_len, NULL),
+					  ext4_dirent_rec_len(fake.name_len, NULL),
 					  inline_size);
 			ext4_set_de_type(inode->i_sb, &fake, S_IFDIR);
 			de = &fake;
@@ -1352,7 +1355,7 @@ int ext4_inlinedir_to_tree(struct file *dir_file,
 			fake.name_len = 2;
 			memcpy(fake.name, "..", 3);
 			fake.rec_len = ext4_rec_len_to_disk(
-					  ext4_dir_rec_len(fake.name_len, NULL),
+					  ext4_dirent_rec_len(fake.name_len, NULL),
 					  inline_size);
 			ext4_set_de_type(inode->i_sb, &fake, S_IFDIR);
 			de = &fake;
@@ -1460,8 +1463,8 @@ int ext4_read_inline_dir(struct file *file,
 	 * So we will use extra_offset and extra_size to indicate them
 	 * during the inline dir iteration.
 	 */
-	dotdot_offset = ext4_dir_rec_len(1, NULL);
-	dotdot_size = dotdot_offset + ext4_dir_rec_len(2, NULL);
+	dotdot_offset = ext4_dirent_rec_len(1, NULL);
+	dotdot_size = dotdot_offset + ext4_dirent_rec_len(2, NULL);
 	extra_offset = dotdot_size - EXT4_INLINE_DOTDOT_SIZE;
 	extra_size = extra_offset + inline_size;
 
@@ -1487,7 +1490,7 @@ int ext4_read_inline_dir(struct file *file,
 			/* for other entry, the real offset in
 			 * the buf has to be tuned accordingly.
 			 */
-			if (i + ext4_dir_rec_len(1, NULL) > extra_size)
+			if (i + ext4_dirent_rec_len(1, NULL) > extra_size)
 				break;
 			de = (struct ext4_dir_entry_2 *)
 				(dir_buf + i - extra_offset);
@@ -1498,7 +1501,7 @@ int ext4_read_inline_dir(struct file *file,
 			 * failure will be detected in the
 			 * dirent test below. */
 			if (ext4_rec_len_from_disk(de->rec_len, extra_size)
-				< ext4_dir_rec_len(1, NULL))
+				< ext4_dirent_rec_len(1, NULL))
 				break;
 			i += ext4_rec_len_from_disk(de->rec_len,
 						    extra_size);
@@ -1528,7 +1531,7 @@ int ext4_read_inline_dir(struct file *file,
 		 * kmalloc(inline_size) buffer.  Make sure its header fits before
 		 * ext4_check_dir_entry() dereferences de->rec_len.
 		 */
-		if (ctx->pos + ext4_dir_rec_len(1, NULL) > extra_size)
+		if (ctx->pos + ext4_dirent_rec_len(1, NULL) > extra_size)
 			goto out;
 		de = (struct ext4_dir_entry_2 *)
 			(dir_buf + ctx->pos - extra_offset);
diff --git a/fs/ext4/namei-test.c b/fs/ext4/namei-test.c
index bc10fdb13928..b45f5ad3b7af 100644
--- a/fs/ext4/namei-test.c
+++ b/fs/ext4/namei-test.c
@@ -1015,18 +1015,18 @@ static void test_namei_search_insert_delete_dentry(struct kunit *test)
 	KUNIT_ASSERT_EQ(test, ext4_fname_setup_filename(dir, &q2, 0, &fname2), 0);
 
 	/* Find space and insert alpha.txt */
-	err = ext4_find_dest_de(dir, bh, bh->b_data, buf_size, &fname1, &de);
+	err = ext4_find_dest_de(dir, bh, bh->b_data, buf_size, &fname1, &de, 0);
 	KUNIT_ASSERT_EQ(test, err, 0);
 	KUNIT_ASSERT_NOT_NULL(test, de);
 	ext4_insert_dentry(dir, file1, de, TEST_BLK_SIZE, &fname1);
 	KUNIT_ASSERT_EQ(test, ext4_handle_dirty_dirblock(NULL, dir, bh), 0);
 
 	/* Duplicate insert of alpha.txt must return -EEXIST */
-	err = ext4_find_dest_de(dir, bh, bh->b_data, buf_size, &fname1, &de);
+	err = ext4_find_dest_de(dir, bh, bh->b_data, buf_size, &fname1, &de, 0);
 	KUNIT_EXPECT_EQ(test, err, -EEXIST);
 
 	/* Insert beta.txt */
-	err = ext4_find_dest_de(dir, bh, bh->b_data, buf_size, &fname2, &de);
+	err = ext4_find_dest_de(dir, bh, bh->b_data, buf_size, &fname2, &de, 0);
 	KUNIT_ASSERT_EQ(test, err, 0);
 	ext4_insert_dentry(dir, file2, de, TEST_BLK_SIZE, &fname2);
 	KUNIT_ASSERT_EQ(test, ext4_handle_dirty_dirblock(NULL, dir, bh), 0);
@@ -1181,7 +1181,7 @@ static void test_namei_dx_map_pack_and_move(struct kunit *test)
 			ext4_fname_setup_filename(dir, &q, 0, &fname), 0);
 		KUNIT_ASSERT_EQ(test,
 			ext4_find_dest_de(dir, bh, bh->b_data, TEST_BLK_SIZE,
-					  &fname, &de), 0);
+					  &fname, &de, 0), 0);
 		ext4_insert_dentry(dir, file1, de, TEST_BLK_SIZE, &fname);
 		ext4_fname_free_filename(&fname);
 	}
@@ -1653,7 +1653,7 @@ static void test_namei_dx_index_level_growth_and_fallback(struct kunit *test)
 		err = ext4_find_dest_de(dir, bh1, bh1->b_data,
 					TEST_BLK_SIZE -
 					sizeof(struct ext4_dir_entry_tail),
-					&fname, &de);
+					&fname, &de, 0);
 		if (err == 0)
 			ext4_insert_dentry(dir, file1, de, TEST_BLK_SIZE,
 					   &fname);
@@ -1720,7 +1720,7 @@ static void test_namei_dx_index_level_growth_and_fallback(struct kunit *test)
 			err = ext4_find_dest_de(dir, bh1, bh1->b_data,
 						TEST_BLK_SIZE -
 						sizeof(struct ext4_dir_entry_tail),
-						&fname, &de);
+						&fname, &de, 0);
 			if (err == 0)
 				ext4_insert_dentry(dir, file1, de,
 						   TEST_BLK_SIZE, &fname);
diff --git a/fs/ext4/namei.c b/fs/ext4/namei.c
index 78ee4936e6cc..6050dbfd9f78 100644
--- a/fs/ext4/namei.c
+++ b/fs/ext4/namei.c
@@ -586,7 +586,7 @@ static struct stats dx_show_leaf(struct inode *dir,
 				       (unsigned) ((char *) de - base));
 #endif
 			}
-			space += ext4_dir_rec_len(de->name_len, dir);
+			space += ext4_dirent_rec_len(de->name_len, dir);
 			names++;
 		}
 		de = ext4_next_entry(de, size);
@@ -961,7 +961,7 @@ static int htree_dirblock_to_tree(struct file *dir_file,
 	/* csum entries are not larger in the casefolded encrypted case */
 	top = (struct ext4_dir_entry_2 *) ((char *) de +
 					   dir->i_sb->s_blocksize -
-					   ext4_dir_rec_len(0,
+					   ext4_dirent_rec_len(0,
 							   csum ? NULL : dir));
 	/* Check if the directory is encrypted */
 	if (IS_ENCRYPTED(dir)) {
@@ -1378,7 +1378,7 @@ int ext4_search_dir(struct buffer_head *bh, char *search_buf, int buf_size,
 		/* do minimal checking `by hand' */
 		if (de->name + de->name_len <= dlimit &&
 		    (!ext4_hash_in_dirent(dir) ||
-		     (char *)de + ext4_dir_rec_len(de->name_len, dir) <= dlimit) &&
+		     (char *)de + ext4_dirent_rec_len(de->name_len, dir) <= dlimit) &&
 		    ext4_match(dir, fname, de)) {
 			/* found a match - just to be sure, do
 			 * a full check */
@@ -1764,7 +1764,7 @@ dx_move_dirents(struct inode *dir, char *from, char *to,
 	while (count--) {
 		struct ext4_dir_entry_2 *de = (struct ext4_dir_entry_2 *)
 						(from + (map->offs<<2));
-		rec_len = ext4_dir_rec_len(de->name_len, dir);
+		rec_len = ext4_dir_entry_len(de, blocksize, dir);
 
 		memcpy (to, de, rec_len);
 		((struct ext4_dir_entry_2 *) to)->rec_len =
@@ -1797,7 +1797,7 @@ static struct ext4_dir_entry_2 *dx_pack_dirents(struct inode *dir, char *base,
 	while ((char*)de < base + blocksize) {
 		next = ext4_next_entry(de, blocksize);
 		if (de->inode && de->name_len) {
-			rec_len = ext4_dir_rec_len(de->name_len, dir);
+			rec_len = ext4_dir_entry_len(de, blocksize, dir);
 			if (de > to)
 				memmove(to, de, rec_len);
 			to->rec_len = ext4_rec_len_to_disk(rec_len, blocksize);
@@ -1949,10 +1949,11 @@ static struct ext4_dir_entry_2 *do_split(handle_t *handle, struct inode *dir,
 int ext4_find_dest_de(struct inode *dir, struct buffer_head *bh,
 		      void *buf, int buf_size,
 		      struct ext4_filename *fname,
-		      struct ext4_dir_entry_2 **dest_de)
+		      struct ext4_dir_entry_2 **dest_de,
+		      int dlen)
 {
 	struct ext4_dir_entry_2 *de;
-	unsigned short reclen = ext4_dir_rec_len(fname_len(fname), dir);
+	unsigned short reclen = ext4_dirent_rec_len(fname_len(fname) + dlen, dir);
 	int nlen, rlen;
 	unsigned int offset = 0;
 	char *top;
@@ -1965,7 +1966,7 @@ int ext4_find_dest_de(struct inode *dir, struct buffer_head *bh,
 			return -EFSCORRUPTED;
 		if (ext4_match(dir, fname, de))
 			return -EEXIST;
-		nlen = ext4_dir_rec_len(de->name_len, dir);
+		nlen = ext4_dir_entry_len(de, buf_size, dir);
 		rlen = ext4_rec_len_from_disk(de->rec_len, buf_size);
 		if ((de->inode ? rlen - nlen : rlen) >= reclen)
 			break;
@@ -1989,7 +1990,7 @@ void ext4_insert_dentry(struct inode *dir,
 
 	int nlen, rlen;
 
-	nlen = ext4_dir_rec_len(de->name_len, dir);
+	nlen = ext4_dir_entry_len(de, buf_size, dir);
 	rlen = ext4_rec_len_from_disk(de->rec_len, buf_size);
 	if (de->inode) {
 		struct ext4_dir_entry_2 *de1 =
@@ -2035,9 +2036,29 @@ static int add_dirent_to_buf(handle_t *handle, struct ext4_filename *fname,
 
 	if (!de) {
 		err = ext4_find_dest_de(dir, bh, bh->b_data,
-					blocksize - csum_size, fname, &de);
+					blocksize - csum_size, fname, &de, 0);
 		if (err)
 			return err;
+	} else {
+		/*
+		 * do_split() hands over the last entry of a half.  Its length
+		 * comes from on-disk dirdata, so check that the new entry fits
+		 * before it is written.  do_split() has already packed this
+		 * half and left it to us to dirty, so dirty it on failure too.
+		 */
+		unsigned int nlen = de->inode ?
+			ext4_dir_entry_len(de, blocksize, dir) : 0;
+		unsigned int rlen = ext4_rec_len_from_disk(de->rec_len,
+							   blocksize);
+
+		if (nlen > rlen ||
+		    rlen - nlen < ext4_dirent_rec_len(fname_len(fname), dir)) {
+			EXT4_ERROR_INODE(dir,
+				"no room for new entry in split block %llu",
+				(unsigned long long)bh->b_blocknr);
+			ext4_handle_dirty_dirblock(handle, dir, bh);
+			return -EFSCORRUPTED;
+		}
 	}
 	BUFFER_TRACE(bh, "get_write_access");
 	err = ext4_journal_get_write_access(handle, dir->i_sb, bh,
@@ -2875,7 +2896,7 @@ int ext4_init_dirblock(handle_t *handle, struct inode *inode,
 
 	de->inode = cpu_to_le32(inode->i_ino);
 	de->name_len = 1;
-	de->rec_len = ext4_rec_len_to_disk(ext4_dir_rec_len(de->name_len, NULL),
+	de->rec_len = ext4_rec_len_to_disk(ext4_dirent_rec_len(de->name_len, NULL),
 					   blocksize);
 	memcpy(de->name, ".", 2);
 	ext4_set_de_type(inode->i_sb, de, S_IFDIR);
@@ -2887,7 +2908,7 @@ int ext4_init_dirblock(handle_t *handle, struct inode *inode,
 	ext4_set_de_type(inode->i_sb, de, S_IFDIR);
 	if (inline_buf) {
 		de->rec_len = ext4_rec_len_to_disk(
-					ext4_dir_rec_len(de->name_len, NULL),
+					ext4_dirent_rec_len(de->name_len, NULL),
 					blocksize);
 		de = ext4_next_entry(de, blocksize);
 		header_size = (char *)de - bh->b_data;
@@ -2896,7 +2917,7 @@ int ext4_init_dirblock(handle_t *handle, struct inode *inode,
 			blocksize - csum_size);
 	} else {
 		de->rec_len = ext4_rec_len_to_disk(blocksize -
-					(csum_size + ext4_dir_rec_len(1, NULL)),
+					(csum_size + ext4_dirent_rec_len(1, NULL)),
 					blocksize);
 	}
 
@@ -3021,8 +3042,8 @@ bool ext4_empty_dir(struct inode *inode)
 	}
 
 	sb = inode->i_sb;
-	if (inode->i_size < ext4_dir_rec_len(1, NULL) +
-					ext4_dir_rec_len(2, NULL)) {
+	if (inode->i_size < ext4_dirent_rec_len(1, NULL) +
+					ext4_dirent_rec_len(2, NULL)) {
 		EXT4_ERROR_INODE(inode, "invalid size");
 		return false;
 	}
diff --git a/fs/ext4/namei.h b/fs/ext4/namei.h
index 569409c52f58..946a5f705f4d 100644
--- a/fs/ext4/namei.h
+++ b/fs/ext4/namei.h
@@ -167,7 +167,7 @@ static inline unsigned int __dx_node_limit(struct inode *dir,
 					   const struct inode *hash_dir)
 {
 	unsigned int entry_space = dir->i_sb->s_blocksize -
-			ext4_dir_rec_len(0, hash_dir);
+			ext4_dirent_rec_len(0, hash_dir);
 
 	if (ext4_has_feature_metadata_csum(dir->i_sb))
 		entry_space -= sizeof(struct dx_tail);
-- 
2.52.0

