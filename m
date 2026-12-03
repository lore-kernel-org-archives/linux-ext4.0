Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323837;
	b=39A8lA6mDI+OS074f4fNmBo4tFUkZ/Rp26Cx5JPPUbuQZ4bBbsWmoCacjMVVOnWwailW
	 Kk6+/r6xqHm7aTX6QRDVvNuTCft1KyUr6hDlOQ6lepxhWcn/E3CFFMBFYtsqTwT7+dtEq
	 XMzeoexpY1GDd3QbEUli0XJFhG7BbiaQ+QkBKoOw6x56fvFf4I+5pk3IMWkvP45ziocOg
	 x7UNIKfJxlSfPQhsNqbiPsSbJEge4hMw/fObW9IEDffF+jdaZzNvvJlqh4wZANC1JV74B
	 B57gA6E5QoXYt8oSjkA3sjJ6M6cL0xf6QB84s0RDGE0cc2bc3+4WrUu1JoEQSNEkdnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ak8BKccvnuvgohBzmnbhTgZf+CtjyMsHS2nzIQx9FP4=;
	b=zhYlNvlZSu+3ncAWS9q3DJh1lM3+RKzvtUROSOQMgI/HlPx+5RVgYrw16ObdRaL5JZCp
	 t0aP5yI9X/tA8e7u5VEXtJUvXFOj20iBSvNiYfBDhiNQgIkOj3oedyWMOTWdPRhoUO4hr
	 Mh+tvHmtcpRY4eGb/yjlidGAo90/Vgo8I8apGLuuCm1O/Gs4fDk79SUQFCOgbLUoKd8c4
	 ezXK6YqybQTBcpb6XAD3wB0775kaqjJZrdyz8ggstF4jDeZJlfJDDihbuguXKu3esEkgs
	 51xoEKdXzPyxwIklCDcx2k9+tIqQVxrBctfiK4P49xzksRIN3FAkkYMxkDgSJFxeCVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VG86xgJs;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 416EB606A32C
	for <linux-ext4@vger.kernel.org>; Thu,  3 Dec 2026 18:50:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 416EB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VG86xgJs
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-492690dd5daso145610f8f.1
        for <linux-ext4@vger.kernel.org>; Thu, 03 Dec 2026 10:50:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796323835; x=1796928635; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ak8BKccvnuvgohBzmnbhTgZf+CtjyMsHS2nzIQx9FP4=;
        b=VG86xgJsizW6c3tmYkv9ir5LfqwVsClXNgzhXj7bVsryJdJHPEdB+dYqyQ64T6oN2I
         QAGNypVU5PmJEy3FQJFKfB5Rmx9FKrrBoQ2XScUsz/ml3V2HhM0WHpqA+mxVInqi+5Kd
         Tg6v/VGwDpTHgBZDL0wNpyBS91swqa+nh/oBGULF5p65PdRYBigEcxCmhDUz9YR3Hhne
         MYjEKuYNKyDSu33b7XP3gjUaAmVnW3E9xkDait4yonLYr6tKMlDMKea+Wt2ziGQIOGvO
         M0FLlxDuN1u6MYyePOIFdFBbe5eoz1qZ4CNHHL9+h+N/VdjvTaHnlvbpe+7LhYcpB2SH
         Xr9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796323835; x=1796928635;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ak8BKccvnuvgohBzmnbhTgZf+CtjyMsHS2nzIQx9FP4=;
        b=oLTnhGqDgin88Ms+iEsiBMnJ+YzELK+O3dYbnWGAfm44qviirL4exh9yFRiGIlMIrL
         uaIAJSZMt6dmfRxvUNZrupu/RD4RKTirEvbSjmj2fkzgyCzamhVAoU+DP4xnlIff7kQk
         IjVoTCh6vpHSoRw4QC8IGsb1MN49+sWrI0QeAi1dFlA/9+i4psQCRdDGd/+0Sgu/yFHh
         Z33Ip5Gs7fkIoL+TQH3e07BWgE6mSi6OOyrnvVWryQtfJ4Tojy1t3zCgTD64DztBeKwq
         p2b+m6v8UOMTluuR7t2xP3cCj31OYdpc5H1GXNvr5akryWayOJmakw4zpBKu0JGO+GzA
         CaQw==
X-Gm-Message-State: APuU4Z+e72hymDwHRCT71DO3P+GBMqu9FX95WWlsOBqR4+fechCQglw7
	/gV4nXUr2rQdXVZXhbi0/BmNsqGfSdrdHruaWBBcfOpvnuexyXqhhye1bPi7PvTRNMs=
X-Gm-Gg: AZFdTZcrtVsfrtq7i9p6gcf7AMt1WsHtOMS+UOQmbvzwwaWRofwFLaVkXlqfcVYIgyc
	xMlLnlWcwck5QVNO/FzItod0PTfMWRrRjBJVLIhXypxaG1SPW6G7jvsqferaAv8hZqM9FpvyKeW
	V/4clRjorJPTMuIO7MuTu3BGRQZo/OX71WkXEG3IuRMRCT1w+mA4QQirDRWgp/HPBt5x8XceAkf
	OrMRzbX/iGqaovCiayK0NLJ3geXnLevLco4+fTDtDXhM4lrQrBj/n3JtLqDl2+9JRloQi4FpLrh
	NAdUCttSYPEkfJUEUxprZ5KAKXet1vfaa/sMwIHAAbbb+PqYUllQr5HFtIFDSsddG9HfpdKKiw7
	TwlCy5bPaECmvLookT6R91JypNoMihTHCYc9PSLYI6PwIptnHzTC1ivxe1q+MsILmmLualdl66j
	Cp70lmtBZsmCynpy+ZjSRLQtiYCWzQznc1JjezDD8C9jovszic2QRdzkb2IMepfpKL0urxUor6w
	eSBL9punUmaYitqPn3QczIA3IpexWAKg7fGWnh38hdfVCP3VG2oS+mxXO9C927DS5WCsFLTw1Ou
	QpU89Mh5HO2KCynm6V01zTvhnZWpWBqzl42l4QBeCRkoTZ5C9fY/U+hP2I0=
X-Received: by 2002:a5d:5888:0:b0:48e:60ed:b012 with SMTP id ffacd0b85a97d-4abb514607bmr84682431f8f.57.1796323835520;
        Thu, 03 Dec 2026 10:50:35 -0800 (PST)
Received: from Cluster2.powerhub ([2a0a:ef40:979:8501:225:90ff:fefc:9ffe])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm753124f8f.41.2026.12.03.10.50.34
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
Subject: [PATCH v15 10/13] ext4: add dirdata LUFID support for directory entry rename
Date: Thu,  3 Dec 2026 18:49:32 +0000
Message-ID: <20261203184938.422849-11-ablagodarenko@thelustrecollective.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ext4_setent() updates the inode number and file_type in an existing
directory entry but did not handle the dirdata extension payload.
Extend it with a src_fid parameter so that the source LUFID travels
with the inode through rename.

When the destination entry has a LUFID record of the same size, the
source record is copied over it.  Otherwise the LUFID record of the
destination is removed, moving any records that follow it down, and
the source record is added in place if the entry has room for it.  If
it has not, the entry is left without a LUFID.

CFHASH is a property of the destination name, not of the inode, so it
is kept.

Both ext4_rename() and ext4_cross_rename() snapshot the source LUFID
into a stack buffer before any setent() call, so that a cross-directory
swap reads both sides before either is overwritten.  When a
RENAME_WHITEOUT rename fails after the old entry became the whiteout,
ext4_resetent() puts the snapshot back into the old entry.

Signed-off-by: Artem Blagodarenko <artem.blagodarenko@gmail.com>
Assisted-by: Claude:claude-opus-5-5
---
 fs/ext4/namei.c | 261 ++++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 243 insertions(+), 18 deletions(-)

diff --git a/fs/ext4/namei.c b/fs/ext4/namei.c
index 12ffd34cf46d..8a1c292ddd2f 100644
--- a/fs/ext4/namei.c
+++ b/fs/ext4/namei.c
@@ -3467,11 +3467,6 @@ int __ext4_link(struct inode *dir, struct inode *inode,
 	if (IS_DIRSYNC(dir))
 		ext4_handle_sync(handle);
 
-	/* Fast-commit does not record dirdata in its journal format; force a
-	 * full journal commit so the LUFID survives crash+replay. */
-	if (ext4_dentry_get_fid(dir->i_sb, dentry ? dentry->d_fsdata : NULL))
-		ext4_fc_mark_ineligible(dir->i_sb, EXT4_FC_REASON_DIRDATA, handle);
-
 	inode_set_ctime_current(inode);
 	ext4_inc_count(inode);
 
@@ -3645,8 +3640,81 @@ static int ext4_rename_dir_finish(handle_t *handle, struct ext4_renament *ent,
 	return 0;
 }
 
+/*
+ * ext4_dirent_drop_lufid() - remove the LUFID record from a directory entry
+ * @de:      directory entry
+ * @rec_len: decoded rec_len of @de
+ *
+ * The records that follow LUFID (such as CFHASH) are moved down so they
+ * stay where the parser expects them.  If the records cannot be parsed,
+ * none of them can be trusted and all dirdata flags are cleared.
+ */
+static void ext4_dirent_drop_lufid(struct ext4_dir_entry_2 *de,
+				   unsigned int rec_len)
+{
+	unsigned int off = EXT4_BASE_DIR_LEN + de->name_len + 1;
+	unsigned int dlen, end, llen;
+
+	if (!(de->file_type & EXT4_DIRENT_LUFID))
+		return;
+	dlen = ext4_dirent_get_data_len(de, rec_len);
+	if (!dlen) {
+		de->file_type &= EXT4_FT_MASK;
+		return;
+	}
+	/* ext4_dirent_get_data_len() checked every record against rec_len */
+	llen = *((u8 *)de + off);
+	end = EXT4_BASE_DIR_LEN + de->name_len + dlen;
+	memmove((char *)de + off, (char *)de + off + llen, end - off - llen);
+	de->file_type &= ~EXT4_DIRENT_LUFID;
+}
+
+/*
+ * ext4_dirent_add_lufid() - add a LUFID record to a directory entry in place
+ * @dir:     directory inode
+ * @de:      directory entry without a LUFID record
+ * @rec_len: decoded rec_len of @de
+ * @fid:     LUFID record to add
+ *
+ * LUFID is the first record, so any records already present are moved up.
+ * Returns false, leaving @de untouched, when the entry has no room.
+ */
+static bool ext4_dirent_add_lufid(struct inode *dir,
+				  struct ext4_dir_entry_2 *de,
+				  unsigned int rec_len,
+				  const struct ext4_dirent_fid *fid)
+{
+	unsigned int off = EXT4_BASE_DIR_LEN + de->name_len + 1;
+	unsigned int flen = fid->df_header.ddh_length;
+	unsigned int dlen = ext4_dirent_get_data_len(de, rec_len);
+	unsigned int end;
+
+	if ((de->file_type & ~EXT4_FT_MASK) && !dlen)
+		return false;
+	/* without a CFHASH record the hash sits right after the name */
+	if (ext4_hash_in_dirent(dir) && !(de->file_type & EXT4_DIRENT_CFHASH))
+		return false;
+	end = dlen ? EXT4_BASE_DIR_LEN + de->name_len + dlen : off;
+	if (end + flen > rec_len)
+		return false;
+	memmove((char *)de + off + flen, (char *)de + off, end - off);
+	*((char *)de + EXT4_BASE_DIR_LEN + de->name_len) = 0;
+	memcpy((char *)de + off, fid, flen);
+	de->file_type |= EXT4_DIRENT_LUFID;
+	return true;
+}
+
+/*
+ * ext4_setent() - point a directory entry at another inode
+ * @src_fid: LUFID record of that inode, or NULL
+ *
+ * LUFID is inode-specific, so the record of @ent is replaced by @src_fid.
+ * Other records (CFHASH) belong to the name and are kept.  If the entry
+ * has no room for @src_fid, the entry is left without a LUFID.
+ */
 static int ext4_setent(handle_t *handle, struct ext4_renament *ent,
-		       unsigned ino, unsigned file_type)
+		       unsigned ino, unsigned file_type,
+		       const struct ext4_dirent_fid *src_fid)
 {
 	int retval, retval2;
 
@@ -3656,8 +3724,33 @@ static int ext4_setent(handle_t *handle, struct ext4_renament *ent,
 	if (retval)
 		return retval;
 	ent->de->inode = cpu_to_le32(ino);
-	if (ext4_has_feature_filetype(ent->dir->i_sb))
-		ent->de->file_type = file_type;
+	if (ext4_has_feature_filetype(ent->dir->i_sb)) {
+		if (ext4_has_feature_dirdata(ent->dir->i_sb)) {
+			unsigned int rec_len =
+				ext4_rec_len_from_disk(ent->de->rec_len,
+						ent->dir->i_sb->s_blocksize);
+			unsigned int off =
+				EXT4_BASE_DIR_LEN + ent->de->name_len + 1;
+			struct ext4_dirent_fid *fid =
+				(struct ext4_dirent_fid *)((char *)ent->de + off);
+
+			if (src_fid &&
+			    (ent->de->file_type & EXT4_DIRENT_LUFID) &&
+			    ext4_dirent_get_data_len(ent->de, rec_len) &&
+			    fid->df_header.ddh_length ==
+			    src_fid->df_header.ddh_length) {
+				memcpy(fid, src_fid,
+				       src_fid->df_header.ddh_length);
+			} else {
+				ext4_dirent_drop_lufid(ent->de, rec_len);
+				if (src_fid)
+					ext4_dirent_add_lufid(ent->dir, ent->de,
+							      rec_len, src_fid);
+			}
+		}
+		ent->de->file_type = (file_type & EXT4_FT_MASK) |
+				     (ent->de->file_type & ~EXT4_FT_MASK);
+	}
 	inode_inc_iversion(ent->dir);
 	inode_set_mtime_to_ts(ent->dir, inode_set_ctime_current(ent->dir));
 	retval = ext4_mark_inode_dirty(handle, ent->dir);
@@ -3673,7 +3766,8 @@ static int ext4_setent(handle_t *handle, struct ext4_renament *ent,
 }
 
 static void ext4_resetent(handle_t *handle, struct ext4_renament *ent,
-			  unsigned ino, unsigned file_type)
+			  unsigned ino, unsigned file_type,
+			  const struct ext4_dirent_fid *fid)
 {
 	struct ext4_renament old = *ent;
 	int retval = 0;
@@ -3694,7 +3788,7 @@ static void ext4_resetent(handle_t *handle, struct ext4_renament *ent,
 		return;
 	}
 
-	ext4_setent(handle, &old, ino, file_type);
+	ext4_setent(handle, &old, ino, file_type, fid);
 	brelse(old.bh);
 }
 
@@ -3793,6 +3887,69 @@ static struct inode *ext4_whiteout_for_rename(const struct mnt_idmap *idmap,
 	return wh;
 }
 
+/*
+ * Stack buffer sized for 1-byte header + 4 × 16-byte FIDs, covering virtually
+ * all real-world LUFID payloads without a heap allocation.  ddh_length is u8
+ * so the absolute maximum is 255 bytes; larger payloads fall back to kmalloc.
+ */
+#define EXT4_LUFID_INLINE_SIZE  65
+
+struct ext4_lufid_snap {
+	struct ext4_dirent_fid *fid;	/* NULL or valid; never ERR_PTR */
+	bool on_heap;
+	u8 buf[EXT4_LUFID_INLINE_SIZE];
+};
+
+/*
+ * ext4_lufid_snapshot - copy the LUFID record from a directory entry
+ *
+ * Fills @snap with a copy of the on-disk LUFID record.  For payloads up to
+ * EXT4_LUFID_INLINE_SIZE bytes the inline buffer is used; larger payloads
+ * fall back to a heap allocation.  Returns 0 on success (snap->fid is NULL
+ * when no LUFID is present), or -ENOMEM when a heap allocation fails.
+ * Call ext4_lufid_snap_release() when done.
+ */
+static int ext4_lufid_snapshot(struct ext4_dir_entry_2 *de,
+			       unsigned int blocksize,
+			       struct ext4_lufid_snap *snap)
+{
+	unsigned int ddh_off = EXT4_BASE_DIR_LEN + de->name_len + 1;
+	unsigned int rec_len = ext4_rec_len_from_disk(de->rec_len, blocksize);
+	struct ext4_dirent_fid *disk_fid;
+	unsigned int dlen;
+
+	snap->fid = NULL;
+	snap->on_heap = false;
+
+	if (!(de->file_type & EXT4_DIRENT_LUFID))
+		return 0;
+	if (ddh_off + sizeof(disk_fid->df_header) > rec_len)
+		return 0;
+	disk_fid = (struct ext4_dirent_fid *)((char *)de + ddh_off);
+	dlen = READ_ONCE(disk_fid->df_header.ddh_length);
+	if (dlen < sizeof(disk_fid->df_header) || ddh_off + dlen > rec_len)
+		return 0;
+
+	if (dlen <= sizeof(snap->buf)) {
+		memcpy(snap->buf, disk_fid, dlen);
+		snap->fid = (struct ext4_dirent_fid *)snap->buf;
+	} else {
+		snap->fid = kmemdup(disk_fid, dlen, GFP_NOFS);
+		if (!snap->fid)
+			return -ENOMEM;
+		snap->on_heap = true;
+	}
+	/* the length byte may have changed under us: keep the checked one */
+	snap->fid->df_header.ddh_length = dlen;
+	return 0;
+}
+
+static void ext4_lufid_snap_release(struct ext4_lufid_snap *snap)
+{
+	if (snap->on_heap)
+		kfree(snap->fid);
+}
+
 /*
  * Anybody can rename anything with this: the permission checks are left to the
  * higher-level routines.
@@ -3819,8 +3976,11 @@ static int ext4_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 	int force_reread;
 	int retval;
 	struct inode *whiteout = NULL;
+	struct ext4_dentry_param *edp = NULL;
 	int credits;
 	u8 old_file_type;
+	struct ext4_lufid_snap old_snap = {};
+	bool old_replaced = false;
 
 	if (new.inode && new.inode->i_nlink == 0) {
 		EXT4_ERROR_INODE(new.inode,
@@ -3926,29 +4086,67 @@ static int ext4_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 	force_reread = (new.dir->i_ino == old.dir->i_ino &&
 			ext4_test_inode_flag(new.dir, EXT4_INODE_INLINE_DATA));
 
+	if (ext4_has_feature_dirdata(old.dir->i_sb)) {
+		/* Snapshot before whiteout's ext4_setent() clears the LUFID
+		 * flag in old.de; the snapshot is also needed for the !new.bh
+		 * path below where we must carry the LUFID to the new entry. */
+		retval = ext4_lufid_snapshot(old.de,
+					     old.dir->i_sb->s_blocksize,
+					     &old_snap);
+		if (retval)
+			goto end_rename;
+		if (!old_snap.fid)
+			old_file_type &= ~EXT4_DIRENT_LUFID;
+	}
+
+	/* Allocate the LUFID wrapper for ext4_add_entry() before any
+	 * destructive changes to the old entry.  An OOM failure after
+	 * ext4_setent() has already compacted the extensions would trigger
+	 * the lossy resetent path; pre-allocating here avoids that. */
+	if (!new.bh && old_snap.fid) {
+		unsigned fid_size = old_snap.fid->df_header.ddh_length;
+
+		edp = kmalloc(offsetof(struct ext4_dentry_param,
+				       edp_dfid) + fid_size, GFP_NOFS);
+		if (!edp) {
+			retval = -ENOMEM;
+			goto end_rename;
+		}
+		edp->edp_magic = EXT4_LUFID_MAGIC;
+		memcpy(&edp->edp_dfid, old_snap.fid, fid_size);
+	}
+
 	if (whiteout) {
 		/*
 		 * Do this before adding a new entry, so the old entry is sure
 		 * to be still pointing to the valid old entry.
 		 */
+		/* from here on, a failure must put the old entry back */
+		old_replaced = true;
 		retval = ext4_setent(handle, &old, whiteout->i_ino,
-				     EXT4_FT_CHRDEV);
+				     EXT4_FT_CHRDEV, NULL);
 		if (retval)
 			goto end_rename;
 		retval = ext4_mark_inode_dirty(handle, whiteout);
 		if (unlikely(retval))
 			goto end_rename;
-
 	}
 	if (!new.bh) {
+		new.dentry->d_fsdata = edp;
 		retval = ext4_add_entry(handle, new.dentry, old.inode);
+		new.dentry->d_fsdata = NULL;
 		if (retval)
 			goto end_rename;
 	} else {
 		retval = ext4_setent(handle, &new,
-				     old.inode->i_ino, old_file_type);
+				     old.inode->i_ino, old_file_type, old_snap.fid);
 		if (retval)
 			goto end_rename;
+		/* ext4_setent() writes the LUFID in-place without going through
+		 * __ext4_add_entry(), so mark ineligible here if needed. */
+		if (old_snap.fid)
+			ext4_fc_mark_ineligible(old.dir->i_sb,
+						EXT4_FC_REASON_DIRDATA, handle);
 	}
 	if (force_reread)
 		force_reread = !ext4_test_inode_flag(new.dir,
@@ -4033,10 +4231,12 @@ static int ext4_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 	retval = 0;
 
 end_rename:
+	kfree(edp);
 	if (whiteout) {
 		if (retval) {
-			ext4_resetent(handle, &old,
-				      old.inode->i_ino, old_file_type);
+			if (old_replaced)
+				ext4_resetent(handle, &old, old.inode->i_ino,
+					      old_file_type, old_snap.fid);
 			drop_nlink(whiteout);
 			ext4_mark_inode_dirty(handle, whiteout);
 			ext4_orphan_add(handle, whiteout);
@@ -4048,6 +4248,7 @@ static int ext4_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 		ext4_journal_stop(handle);
 	}
 release_bh:
+	ext4_lufid_snap_release(&old_snap);
 	brelse(old.dir_bh);
 	brelse(old.bh);
 	brelse(new.bh);
@@ -4069,8 +4270,9 @@ static int ext4_cross_rename(struct inode *old_dir, struct dentry *old_dentry,
 		.dentry = new_dentry,
 		.inode = d_inode(new_dentry),
 	};
-	u8 new_file_type;
+	u8 new_file_type, old_de_file_type;
 	int retval;
+	struct ext4_lufid_snap old_snap = {}, new_snap = {};
 
 	if ((ext4_test_inode_flag(new_dir, EXT4_INODE_PROJINHERIT) &&
 	     !projid_eq(EXT4_I(new_dir)->i_projid,
@@ -4149,12 +4351,33 @@ static int ext4_cross_rename(struct inode *old_dir, struct dentry *old_dentry,
 			goto end_rename;
 	}
 
+	if (ext4_has_feature_dirdata(old.dir->i_sb)) {
+		retval = ext4_lufid_snapshot(old.de, old.dir->i_sb->s_blocksize,
+					     &old_snap);
+		if (retval)
+			goto end_rename;
+		retval = ext4_lufid_snapshot(new.de, new.dir->i_sb->s_blocksize,
+					     &new_snap);
+		if (retval)
+			goto end_rename;
+		if (old_snap.fid || new_snap.fid)
+			ext4_fc_mark_ineligible(old.dir->i_sb,
+						EXT4_FC_REASON_DIRDATA, handle);
+	}
+
+	old_de_file_type = old.de->file_type;
+	if (!old_snap.fid)
+		old_de_file_type &= ~EXT4_DIRENT_LUFID;
 	new_file_type = new.de->file_type;
-	retval = ext4_setent(handle, &new, old.inode->i_ino, old.de->file_type);
+	if (!new_snap.fid)
+		new_file_type &= ~EXT4_DIRENT_LUFID;
+	retval = ext4_setent(handle, &new, old.inode->i_ino, old_de_file_type,
+			     old_snap.fid);
 	if (retval)
 		goto end_rename;
 
-	retval = ext4_setent(handle, &old, new.inode->i_ino, new_file_type);
+	retval = ext4_setent(handle, &old, new.inode->i_ino, new_file_type,
+			     new_snap.fid);
 	if (retval)
 		goto end_rename;
 
@@ -4187,6 +4410,8 @@ static int ext4_cross_rename(struct inode *old_dir, struct dentry *old_dentry,
 	retval = 0;
 
 end_rename:
+	ext4_lufid_snap_release(&old_snap);
+	ext4_lufid_snap_release(&new_snap);
 	brelse(old.dir_bh);
 	brelse(new.dir_bh);
 	brelse(old.bh);
-- 
2.52.0

