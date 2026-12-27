Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798361619;
	b=wZfERcA/4IHjWE1HNadtrRyW+n1RZ2ZOXQUWmEcHJwTUCToHHs5ay8hBgKtT4o5gINK0
	 9GCI6p4DF6Px7SqNFFMw9tw7S4JBRU8Fxdq16enYvIKJM3LYym1+lige/Wj06ahQp2nMp
	 MAUgeTDuoheoG7vaE3c7WUGHXZA0rSyyur+toL0yPrurLmwzE4MbexBVPfyXjXP/PJMiV
	 wNEOd+vjz9p/zd0+Y3s0qp5rLTEiHQOALFeYaNfvUpeLxn4I+p+upt0R9PPIhFGVaWlD5
	 4gyDXIsVrfKABYjhXCLiXDU8y4bGQOQ7FoPaeD8H1uqP5cs+dnyHXxUWq68CwF0Mogw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798361619;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=sCKjjOizfNlHBxeghqRmQQTDLoZ+rVAqr1PgLCpqICw=;
	b=AZ2QGV1kS1mdoNvtdBgkux+xhMXhSIevj1R1nhKSienlCUaudPzhRS7TmLLnAlvJE+QD
	 eyBp0MQoy0ZzRh3lnmbxCg5afbkkbiMkCx3F7PMcmBjYWgn66aCZoj06dlNyQCAeniw3Y
	 ZSxgWaBtUf89+pJMkORdN3LByKy7mqyeaSigi3FTEitEVyrZPb+IGIgRWCXU3OT72lc2F
	 a2ykseFMgpKkybD5XI/U2bjR8aKFOHQUUrJEjzwYWCWtxcgsqFTcKDZnoqlDksBTu1KEe
	 0ZhHP1safScFv7QNevDhvuP2/DelCh8+En//HdZzp3gSu/bpHlm2dFU0ceAODubc6lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44382606A31A
	for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 08:53:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44382606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pj2-f6.google.com with SMTP id d9443c01a7336-2f7c86c0c7aso9461105ad.0
        for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 00:53:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798361618; x=1798966418;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sCKjjOizfNlHBxeghqRmQQTDLoZ+rVAqr1PgLCpqICw=;
        b=Ej/GeP9FmcTJ1vWsyasx93pSggCHZGL5gwxSHrN+R2YffUWNcd3FHmiOFqOQnyJa3L
         jvYhvktdlbl80ImJb0Ggp3HYx/bE1q3XRc4DVsfsRTK0A52rHT1TCTmE8pISLGq1gkjn
         02SnPiye1XVFoKPzJdDMWES9EfLwo9TBMt7n6dHZEsxSwgZMX7OfLFjP9/BDgaclvGEu
         OKSXA9jSXBCUw8IDUKQ7/9SFBvlG3i8Wk2JPblH7eJcj1RR2HzJYUKloTWuwXpFBC+Xv
         uXneJKbAg92M+IMbIiBk9DDjX6baIDbsz1Kyt0xdpLMvAJnZICUQR09CzuIlkOenEHvQ
         5N/A==
X-Gm-Message-State: AB4q+uE3jE1epQtLmVk5PLhpWvkLj0MK1f9jsr6cIBC5ZhOAULl3Mbvy
	VHoPs2dMIrJ9LV6nYvqCndBcVe/4E0J4exZcGchxZm9KOIzm+EfNm/k+
X-Gm-Gg: AZFdTZcxtgCXdExSCNzQSs+Sko2op59sh93tF97ixkAlD9DRw0BMXVbP7c3C6ld0KKa
	HVl5qTbeAS+As68LgLCazxlNPKaz191hp8S4GKhNp/I9vTmqbuXaE6kHIto8tZQFdMA152R/V1A
	1ICSNz7L5RC5kmBxKJlr238Veu+1pM8D+HUlT1sj2nGNlu8LNJvmdw8n2S1cfddU8I397XGO+rK
	gbpvEUzh5FDt+pFfvtPqDuFAZWf+iv/mnceSos2lsc4KlAqSt9Uv4NCcuHU9nmOwPynqOSgKsDX
	5ccG3RDSGrLgSYRdMQ+fjIFP80/GBX9zxjtNsAyGSGP8A7AnxHlOpUX2PJHSNC6xd+ZudUoDWYJ
	2jn1uRLyiAqF3Y5PNHKJrIrryLXGkwcrE13aXB1J9yGBqTQ+vztMPR/4yOdmLyEENtGxHFWCfeC
	CDYn6MC4rxntYI/pANgopYXcGqT779ENep0HUcDp5qNZDlfoNfFKxWbpcdRs4N3olGjMpC2usHr
	9WsSc64q4CZthesnZXzrIFSOUKcNdmpY+1vh91vM2idfVJRAM+3ro5/KFNEgk8Hz2pOZkjBMVJx
	/ZoAU69kLS/uLqI/MKoIIqSRIXXibmsXDV5flV4FsAUzbvaqYbE=
X-Received: by 2002:a05:6a00:2ea6:b0:874:705d:f659 with SMTP id d2e1a72fcca58-8f274dfeb9fmr12369197b3a.39.1798361617803;
        Sun, 27 Dec 2026 00:53:37 -0800 (PST)
Received: from [127.0.1.1] ([103.142.140.133])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm17769706b3a.12.2026.12.27.00.53.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:53:37 -0800 (PST)
From: Y.f Chu <yifeichu24@gmail.com>
To: tytso@mit.edu, adilger.kernel@dilger.ca, libaokun@linux.alibaba.com, jack@suse.cz, ojaswin@linux.ibm.com, ritesh.list@gmail.com, yi.zhang@huawei.com, boyu.mt@taobao.com, mszeredi@suse.cz
Cc: linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] ext4: relookup inline dirents after rename updates
Date: Sun, 27 Dec 2026 16:53:31 +0800
Message-ID: <20261227085331.3001686-1-yifeichu24@gmail.com>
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
dirty can expand the extra-isize area and move ibody xattrs, including
system.data.
Consequently, updating one entry can invalidate a pointer to another
entry in the same inline directory.  Reusing that pointer in
RENAME_EXCHANGE or RENAME_WHITEOUT can overwrite xattr data or a different
dirent, resulting in duplicate names, dangling references to freed
inodes, or leaked inodes.

Prepare ext4 filenames for post-update lookups before changing the
directory.
Casefolded-name preparation may allocate memory.  Doing it after the first
dirent changes can fail and leave the rename partially completed.  Use the
prepared filenames to find entries again after updates, with the rename's
directory locks still held.  This refreshes the source before deleting it
in same-directory inline renames; clear force_reread to avoid a
second lookup.
Reuse the prepared source filename when rolling back a failed whiteout
rename.

Do not hold xattr_sem across ext4_setent(): inode dirtying can acquire its
write side while expanding i_extra_isize.  This affects only inline-data
renames and leaves block-backed directory operations unchanged.

Fixes: 32f7f22c0b52 ("ext4: let ext4_rename handle inline dir")
Fixes: bd42998a6bcb ("ext4: add cross rename support")
Fixes: cd808deced43 ("ext4: support RENAME_WHITEOUT")
Cc: stable@vger.kernel.org
Signed-off-by: Y.f Chu <yifeichu24@gmail.com>
---
 fs/ext4/namei.c | 91 ++++++++++++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 86 insertions(+), 5 deletions(-)

diff --git a/fs/ext4/namei.c b/fs/ext4/namei.c
--- a/fs/ext4/namei.c
+++ b/fs/ext4/namei.c
@@ -3535,6 +3535,23 @@ static int ext4_setent(handle_t *handle, struct ext4_renament *ent,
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
@@ -3544,8 +3561,11 @@ static void ext4_resetent(handle_t *handle, struct ext4_renament *ent,
 	/*
 	 * old->de could have moved from under us during make indexed dir,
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
@@ -3685,5 +3705,8 @@ static int ext4_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 	int credits;
 	u8 old_file_type;
+	struct ext4_filename old_fname, new_fname;
+	bool old_fname_prepared = false;
+	bool new_fname_prepared = false;
 
 	if (new.inode && new.inode->i_nlink == 0) {
 		EXT4_ERROR_INODE(new.inode,
@@ -3739,8 +3762,25 @@ static int ext4_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 	if (new.bh) {
 		if (!new.inode) {
 			brelse(new.bh);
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
@@ -3801,6 +3841,11 @@ static int ext4_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 		retval = ext4_mark_inode_dirty(handle, whiteout);
 		if (unlikely(retval))
 			goto end_rename;
 
 	}
+	if (new_fname_prepared) {
+		retval = ext4_relookup_entry(&new, &new_fname);
+		if (retval)
+			goto end_rename;
+	}
 	if (!new.bh) {
@@ -3812,6 +3857,13 @@ static int ext4_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 		if (retval)
 			goto end_rename;
 	}
+	if (old_fname_prepared && !(flags & RENAME_WHITEOUT)) {
+		retval = ext4_relookup_entry(&old, &old_fname);
+		if (retval)
+			goto end_rename;
+		/* The source entry now points at the current directory data. */
+		force_reread = 0;
+	}
 	if (force_reread)
 		force_reread = !ext4_test_inode_flag(new.dir,
 						     EXT4_INODE_INLINE_DATA);
@@ -3900,4 +3952,5 @@ end_rename:
 		if (retval) {
-			ext4_resetent(handle, &old,
-				      old.inode->i_ino, old_file_type);
+			ext4_resetent(handle, &old, old.inode->i_ino,
+				      old_file_type,
+				      old_fname_prepared ? &old_fname : NULL);
 			drop_nlink(whiteout);
@@ -3908,5 +3961,9 @@ end_rename:
 	} else {
 		ext4_journal_stop(handle);
 	}
 release_bh:
+	if (old_fname_prepared)
+		ext4_fname_free_filename(&old_fname);
+	if (new_fname_prepared)
+		ext4_fname_free_filename(&new_fname);
 	brelse(old.dir_bh);
@@ -3936,6 +3993,9 @@ static int ext4_cross_rename(struct inode *old_dir, struct dentry *old_dentry,
 	};
 	u8 new_file_type;
 	int retval;
+	struct ext4_filename old_fname;
+	unsigned int old_extra_isize;
+	bool old_fname_prepared = false;
 
 	if ((ext4_test_inode_flag(new_dir, EXT4_INODE_PROJINHERIT) &&
 	     !projid_eq(EXT4_I(new_dir)->i_projid,
@@ -3974,6 +4033,17 @@ static int ext4_cross_rename(struct inode *old_dir, struct dentry *old_dentry,
 	if (!new.bh || le32_to_cpu(new.de->inode) != new.inode->i_ino)
 		goto end_rename;
 
+	if (old.dir == new.dir && old.inlined &&
+	    EXT4_I(old.dir)->i_extra_isize <
+			EXT4_SB(old.dir->i_sb)->s_want_extra_isize) {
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
@@ -4015,8 +4083,16 @@ static int ext4_cross_rename(struct inode *old_dir, struct dentry *old_dentry,
 	new_file_type = new.de->file_type;
+	if (old_fname_prepared)
+		old_extra_isize = EXT4_I(old.dir)->i_extra_isize;
 	retval = ext4_setent(handle, &new, old.inode->i_ino, old.de->file_type);
 	if (retval)
 		goto end_rename;
+	if (old_fname_prepared &&
+	    EXT4_I(old.dir)->i_extra_isize != old_extra_isize) {
+		retval = ext4_relookup_entry(&old, &old_fname);
+		if (retval)
+			goto end_rename;
+	}
 
 	retval = ext4_setent(handle, &old, new.inode->i_ino, new_file_type);
 	if (retval)
 		goto end_rename;
@@ -4055,6 +4128,8 @@ end_rename:
 	brelse(old.bh);
 	brelse(new.bh);
 	if (handle)
 		ext4_journal_stop(handle);
+	if (old_fname_prepared)
+		ext4_fname_free_filename(&old_fname);
 	return retval;
 }
-- 
2.39.2
