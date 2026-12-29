Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798543424;
	b=A/ZTNrzHZsNFTE5A8+kCFZKlyD+uty7diEYfP6gHZAd1F1d44gNp5To9ZZa/WHPfgo9t
	 YHDDfAL33zg+IRWup31SWW6L+8GKpLqS2kXrGhO66iBXc4u0E06iCUheNj7habUG4On59
	 iIB3W+wMUjui1FNiUcQcKPOjuEH+CT8QWz1TtYu0NzKCZIHz5SWkERbC+iFcGtEluJzMw
	 ap0V+HKHK2cT6IMUQlUR/3GG8Of4NI34ZV7czufLD+msBkOkH+qfE7yqavh/5rjCB2mnY
	 BI2ezp+hV5DO4e6AaWPNDzUB7MBnOAWNfQKp32pjmuOmkqeli2wMYEXM8WxfBFqSgSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543424;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qUlmMBmW7Br82MKFE8ghnN6a1DkbzYSS80TQrOCMVVk=;
	b=ULrX0v7u3NVeK33fr8iASNUXgLH1GslJJuIpw5nah9PKqmMbhrOiFBEMCmZdXXzcpadT
	 MjVzPMpRbgC+saLBqYweR5xN0UxsAdSX9Zth6xp+p+f3MSI9yhTZujqoLGe9EObe6humC
	 AmPneOaj3jhEoPuFiWAJiO1+ps5Zr0+iShGTRhaPAWT8/nxpo5olHS9cmIBoVvEVt4gC0
	 QsC+yXEfiWH0M6CstWLITTrzCC91aDWp/CLiwnsXJvbyfmFI7EFjkBytcjK83jMM+edXo
	 6JQFUqCISGrYO5/vY/GhaCsbuYKrqIy/4rZrUpACqCv6Ii158P2OUUr53JxN2xR3rCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.227.194
Received: from mail-pi2-f2.google.com (mail-pi2-f2.google.com [74.125.227.194])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CE2B606A330
	for <linux-ext4@vger.kernel.org>; Tue, 29 Dec 2026 11:23:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CE2B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pi2-f2.google.com with SMTP id 41be03b00d2f7-ce465f05a2aso1119521a12.0
        for <linux-ext4@vger.kernel.org>; Tue, 29 Dec 2026 03:23:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798543423; x=1799148223;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qUlmMBmW7Br82MKFE8ghnN6a1DkbzYSS80TQrOCMVVk=;
        b=wo8vnVZHPp2y60rjwlZAcdWUx1ZjHhd3oXtav4D6OtUs2R56c4r5Hqyk16dxHf9Lyi
         RMO06SPN8o37hD65VceG42eYSNuA7di5SyfSssRp1G0rxEXskuF5W7mNoTkJqZJ/xyDJ
         lkoXpBqoQT4mDanL1gTT/MLnJS6ee4zd7gIM0M16+AFzs2wu1EL/pZhrf7tD4Syqiro0
         Ngo/o3GcAJ6+Zuqem4LYDE+QpaVja0dqkHO70k4yhXyoHIj8D+eawmIt/baxQ4gs/p9r
         aWoexgHGB0CyRpmqrBXRozB3wEzCICAqB+vjqHvJyjFz5mF4klpoQLooFkuyVzjxCBeO
         4R1A==
X-Gm-Message-State: AB4q+uG/aaJUdjnwlQKiTnp7lMYRGsOQ101AxWtbOBWE13Oa8hnHrUoe
	TQTuFSMjTTGrMIpDLielI0/njH/xJGXSzY6oeANlcJlagCFNyKhnRn3U
X-Gm-Gg: AZFdTZcNgIqhflTQCBL0cau8NXbX+D+hIaVaReM1htc3WbNMof+CPb+dRmFIloQH2tG
	2OKMgqV/ySVNxxj8/a7VCeehAJCWyTTk7jLeEnO+n1CEQOz6QJrKZhLcgbAWWcQdXEK4MjYWMdK
	k+5iNDsK8RjROgP/9Xzi0oaEJc1yukbyGIgelDTjYUDrkH/o4db5E4EcfWuEh3QvugvsDUBXMur
	hny0yJQARCuJiAyDExhR47aziXNGaXnGyYKFhAck74SakZcjlR4V468b/JzaJMPLWjsO2ETgZ2b
	8EcezfGlRnNThPdy4XRZHuQJax/W0hV+XQaN1GP9nTq4Pm8uythGuy18jZ8kVn7Azxx9jDLsPrp
	nwa8Uwi+ItoawhZMaHizh3bWU6bjKq6+QHduCKeG3YhJ77jUExn40zLREBcRHooZhc8E3OT/+s/
	ucxzbTun4/P5QQKGRl6IUeaTr6kuVOmxGivl5UvF89Ji3tG0i/GUWsFY36RaBbea7GTf3ROWG8v
	OHrj3bf+CWR5R6M877RSo8S9iaQCQqExTpiew1bVhKu6Bg53OrsCXn17EMeBl8xVb012WHZRIUE
	X9kEzVop7PR7FQ7oHcV6loVyj3T4ndIGT+o1rN2UbHtzCoBxK0I=
X-Received: by 2002:a05:6a00:801a:b0:8f2:2b71:6da2 with SMTP id d2e1a72fcca58-8f274daff3emr17945083b3a.10.1798543422905;
        Tue, 29 Dec 2026 03:23:42 -0800 (PST)
Received: from [127.0.1.1] ([103.142.140.133])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fba4sm22613532b3a.55.2026.12.29.03.23.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:23:42 -0800 (PST)
From: Y.f Chu <yifeichu24@gmail.com>
To: tytso@mit.edu, adilger.kernel@dilger.ca, libaokun@linux.alibaba.com, jack@suse.cz, ojaswin@linux.ibm.com, ritesh.list@gmail.com, yi.zhang@huawei.com, boyu.mt@taobao.com, mszeredi@suse.cz
Cc: linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] ext4: relookup inline dirents after rename updates
Date: Tue, 29 Dec 2026 19:23:36 +0800
Message-ID: <20261229112336.3425054-1-yifeichu24@gmail.com>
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

Inline directory entries are stored in the inode's i_block area or in its
system.data ibody xattr.  ext4_find_inline_entry() returns a pointer into
the inode-table buffer after dropping xattr_sem, so a later change to the
directory's ibody xattrs can move the entry while leaving the saved
pointer stale.

ext4_setent() updates a dirent and then dirties the directory inode.
If i_extra_isize is smaller than s_want_extra_isize, marking the inode
dirty can attempt to expand the extra-isize area and move ibody xattrs,
including system.data.  Even if the expansion fails partway with -ENOSPC
and leaves i_extra_isize unchanged, moving earlier xattrs out of the
ibody already shifts system.data inside the inode buffer.
Consequently, updating one entry can invalidate a pointer to another
entry in the same inline directory.  Reusing that pointer in
RENAME_EXCHANGE or RENAME_WHITEOUT can overwrite xattr data or a different
dirent, resulting in duplicate names, dangling references to freed
inodes, or leaked inodes.

Prepare ext4 filenames for post-update lookups before changing the
directory.  Casefolded-name preparation may allocate memory; doing it
after the first dirent changes can fail and leave the rename partially
completed.  Use the prepared filenames to unconditionally relookup entries
after updates while the rename's directory locks remain held, avoiding
both partial-expansion relocation misses and s_want_extra_isize remount
races.  This also refreshes the source before deleting it in
same-directory inline renames, clearing force_reread to avoid a second
lookup, and reuses the prepared source filename when rolling back a
failed whiteout rename.  If a post-update relookup fails after the
destination dirent has already been modified in the transaction, report
the inconsistency via ext4_std_error().

Do not hold xattr_sem across ext4_setent(): inode dirtying can acquire its
write side while expanding i_extra_isize.  This affects only inline-data
renames and leaves block-backed directory operations unchanged.

Fixes: 32f7f22c0b52 ("ext4: let ext4_rename handle inline dir")
Fixes: bd42998a6bcb ("ext4: add cross rename support")
Fixes: cd808deced43 ("ext4: support RENAME_WHITEOUT")
Cc: stable@vger.kernel.org
Signed-off-by: Y.f Chu <yifeichu24@gmail.com>
---
Changes since v1:
- In ext4_cross_rename(), unconditionally prepare old_fname and relookup
  old.de when old.dir == new.dir && old.inlined, fixing both the partial
  ibody xattr relocation case (where system.data moves without changing
  i_extra_isize) and the concurrent s_want_extra_isize remount race.
- Call ext4_std_error() if a post-update ext4_relookup_entry() fails
  after the destination entry has already been modified in the handle.

v1: https://lore.kernel.org/all/20261227085331.3001686-1-yifeichu24@gmail.com/

 fs/ext4/namei.c | 89 ++++++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 84 insertions(+), 5 deletions(-)

diff --git a/fs/ext4/namei.c b/fs/ext4/namei.c
index f4f73fa24281..1653e4ee99e5 100644
--- a/fs/ext4/namei.c
+++ b/fs/ext4/namei.c
@@ -3506,8 +3506,25 @@ static int ext4_setent(handle_t *handle, struct ext4_renament *ent,
 	return retval;
 }
 
+static int ext4_relookup_entry(struct ext4_renament *ent,
+			       struct ext4_filename *fname)
+{
+	struct buffer_head *bh;
+
+	bh = __ext4_find_entry(ent->dir, fname, &ent->de, &ent->inlined);
+	if (IS_ERR(bh))
+		return PTR_ERR(bh);
+	if (!bh)
+		return -ENOENT;
+
+	brelse(ent->bh);
+	ent->bh = bh;
+	return 0;
+}
+
 static void ext4_resetent(handle_t *handle, struct ext4_renament *ent,
-			  unsigned ino, unsigned file_type)
+			  unsigned int ino, unsigned int file_type,
+			  struct ext4_filename *fname)
 {
 	struct ext4_renament old = *ent;
 	int retval = 0;
@@ -3517,8 +3534,11 @@ static void ext4_resetent(handle_t *handle, struct ext4_renament *ent,
 	 * so the old->de may no longer valid and need to find it again
 	 * before reset old inode info.
 	 */
-	old.bh = ext4_find_entry(old.dir, &old.dentry->d_name, &old.de,
-				 &old.inlined);
+	if (fname)
+		old.bh = __ext4_find_entry(old.dir, fname, &old.de, &old.inlined);
+	else
+		old.bh = ext4_find_entry(old.dir, &old.dentry->d_name, &old.de,
+					 &old.inlined);
 	if (IS_ERR(old.bh))
 		retval = PTR_ERR(old.bh);
 	if (!old.bh)
@@ -3655,6 +3675,9 @@ static int ext4_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 	struct inode *whiteout = NULL;
 	int credits;
 	u8 old_file_type;
+	struct ext4_filename old_fname, new_fname;
+	bool old_fname_prepared = false;
+	bool new_fname_prepared = false;
 
 	if (new.inode && new.inode->i_nlink == 0) {
 		EXT4_ERROR_INODE(new.inode,
@@ -3713,6 +3736,23 @@ static int ext4_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 			new.bh = NULL;
 		}
 	}
+	if (old.inlined && ((flags & RENAME_WHITEOUT) ||
+			    old.dir == new.dir)) {
+		retval = ext4_fname_setup_filename(old.dir,
+						   &old.dentry->d_name, 1,
+						   &old_fname);
+		if (retval)
+			goto release_bh;
+		old_fname_prepared = true;
+		if ((flags & RENAME_WHITEOUT) && old.dir == new.dir && new.bh) {
+			retval = ext4_fname_setup_filename(new.dir,
+							   &new.dentry->d_name, 1,
+							   &new_fname);
+			if (retval)
+				goto release_bh;
+			new_fname_prepared = true;
+		}
+	}
 	if (new.inode && !test_opt(new.dir->i_sb, NO_AUTO_DA_ALLOC))
 		ext4_alloc_da_blocks(old.inode);
 
@@ -3774,6 +3814,11 @@ static int ext4_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 			goto end_rename;
 
 	}
+	if (new_fname_prepared) {
+		retval = ext4_relookup_entry(&new, &new_fname);
+		if (retval)
+			goto end_rename;
+	}
 	if (!new.bh) {
 		retval = ext4_add_entry(handle, new.dentry, old.inode);
 		if (retval)
@@ -3784,6 +3829,15 @@ static int ext4_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 		if (retval)
 			goto end_rename;
 	}
+	if (old_fname_prepared && !(flags & RENAME_WHITEOUT)) {
+		retval = ext4_relookup_entry(&old, &old_fname);
+		if (retval) {
+			ext4_std_error(old.dir->i_sb, retval);
+			goto end_rename;
+		}
+		/* The source entry now points at the current directory data. */
+		force_reread = 0;
+	}
 	if (force_reread)
 		force_reread = !ext4_test_inode_flag(new.dir,
 						     EXT4_INODE_INLINE_DATA);
@@ -3869,8 +3923,9 @@ static int ext4_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 end_rename:
 	if (whiteout) {
 		if (retval) {
-			ext4_resetent(handle, &old,
-				      old.inode->i_ino, old_file_type);
+			ext4_resetent(handle, &old, old.inode->i_ino,
+				      old_file_type,
+				      old_fname_prepared ? &old_fname : NULL);
 			drop_nlink(whiteout);
 			ext4_mark_inode_dirty(handle, whiteout);
 			ext4_orphan_add(handle, whiteout);
@@ -3882,6 +3937,10 @@ static int ext4_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 		ext4_journal_stop(handle);
 	}
 release_bh:
+	if (old_fname_prepared)
+		ext4_fname_free_filename(&old_fname);
+	if (new_fname_prepared)
+		ext4_fname_free_filename(&new_fname);
 	brelse(old.dir_bh);
 	brelse(old.bh);
 	brelse(new.bh);
@@ -3905,6 +3964,8 @@ static int ext4_cross_rename(struct inode *old_dir, struct dentry *old_dentry,
 	};
 	u8 new_file_type;
 	int retval;
+	struct ext4_filename old_fname;
+	bool old_fname_prepared = false;
 
 	if ((ext4_test_inode_flag(new_dir, EXT4_INODE_PROJINHERIT) &&
 	     !projid_eq(EXT4_I(new_dir)->i_projid,
@@ -3947,6 +4008,15 @@ static int ext4_cross_rename(struct inode *old_dir, struct dentry *old_dentry,
 	if (!new.bh || le32_to_cpu(new.de->inode) != new.inode->i_ino)
 		goto end_rename;
 
+	if (old.dir == new.dir && old.inlined) {
+		retval = ext4_fname_setup_filename(old.dir,
+						   &old.dentry->d_name, 1,
+						   &old_fname);
+		if (retval)
+			goto end_rename;
+		old_fname_prepared = true;
+	}
+
 	handle = ext4_journal_start(old.dir, EXT4_HT_DIR,
 		(2 * EXT4_DATA_TRANS_BLOCKS(old.dir->i_sb) +
 		 2 * EXT4_INDEX_EXTRA_TRANS_BLOCKS + 2));
@@ -3987,6 +4057,13 @@ static int ext4_cross_rename(struct inode *old_dir, struct dentry *old_dentry,
 	retval = ext4_setent(handle, &new, old.inode->i_ino, old.de->file_type);
 	if (retval)
 		goto end_rename;
+	if (old_fname_prepared) {
+		retval = ext4_relookup_entry(&old, &old_fname);
+		if (retval) {
+			ext4_std_error(old.dir->i_sb, retval);
+			goto end_rename;
+		}
+	}
 
 	retval = ext4_setent(handle, &old, new.inode->i_ino, new_file_type);
 	if (retval)
@@ -4027,6 +4104,8 @@ static int ext4_cross_rename(struct inode *old_dir, struct dentry *old_dentry,
 	brelse(new.bh);
 	if (handle)
 		ext4_journal_stop(handle);
+	if (old_fname_prepared)
+		ext4_fname_free_filename(&old_fname);
 	return retval;
 }
 
-- 
2.45.2
