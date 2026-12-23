Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798066304;
	b=tHdkMqgqwwzv7IU7KiA8KMoHGUgzBGlyRX5VsNCutD+ovVNiQ+gobHbx+Hkg6p+R7Nla
	 bd7+d8sJJD9r+l9ukUC4S7qEib6kWay9McS1avIItsvum7pCsMj48z9hSu4ojZcGWKeng
	 LqG2X19lruo7yWrot6DIs8e1GjwPMfADs4OJzs6rFI75y7dgNt7/xfx96c6X+y4mBPV63
	 j9DMe7EvpLOnqHGyM0yVkyx4XkQ2BU2CeEs9gv5gkqk/HC9oK789n5B8BFmHGzEC/HfE4
	 LbguQbVldd/0eJetOf6VkIF4ebbjuFPFOSONGK02ze3+t0eGXNVOip7S+0p2JGVd3Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BuubxigLNgmViMMwguEFyP/cgJ2X1lfZNOBQ/zv/h+s=;
	b=e08Mxs5170dHL8zZYFqxbfBofnWzxnGOPsAkaJwz06ua9+VE+JK6WXN8sXfIYjnlGjOQ
	 URyE3g9sioq1viwo9DQN8KXPBK7jlZzXnhR6M2XdvfQ7EeyoqoQA5lNiwIl8vJF5+0yiP
	 hfmNE77EVL1+BShdPWEncM+3Q9Nvb5TlVUswZZE2zz9ZQI5tVPLanWJ5CrCyfbjFiSFqH
	 RaIiV3MxcL5VBCOhB17Dl5Y6lS12y8tBLT07KQJtaHN1hYuSXodJTod1ly8ZoHB4jgmeb
	 26yIaKatQpwI0jxHwGvH3FIvXWtrHoUW8pN43D/d2fwJ8arHPmdGt5iU5keggU2rHoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+eI0IYn;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB3ED606A336
	for <linux-ext4@vger.kernel.org>; Wed, 23 Dec 2026 22:51:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB3ED606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+eI0IYn
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-954564905e3so251738085a.3
        for <linux-ext4@vger.kernel.org>; Wed, 23 Dec 2026 14:51:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798066303; x=1798671103; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BuubxigLNgmViMMwguEFyP/cgJ2X1lfZNOBQ/zv/h+s=;
        b=C+eI0IYndY3fhcNwKgv+wzncoVTUd6sYAKbTQMi2aQAWXGE+9izd/aivV42ZMNxKwe
         C/+2TTvoHcYBV1RFFNAdcRxgo29dZkuPo5IgHa6olj6H9YsFJzMWAiELrqE1YMDR+Z0/
         CZPZvKyav+CV7+69k/Bh/b8vZEApA17VGY2EhaNvPopoA6ICLMJiDCcv0iw55gByUWFX
         00oQUpR3Mj2W9qbRYWTm0sZqFf6fHrJMr5XtcAnhe1j/WrZLCghuyb9kXhuOJTJphF3s
         lKOg8hC63d13zHl26XVS6ejkYFthquyC6+8ijxyaHMSHFbiTWgb3y/Gt4tktrqIzVxZB
         +Gdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798066303; x=1798671103;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BuubxigLNgmViMMwguEFyP/cgJ2X1lfZNOBQ/zv/h+s=;
        b=rBq+a+N1yekqO0pQOaOyr83nik6A+vdHrSKMyp+KcYP8NSMznPMSeBkwnc6wFWviZM
         /mjm2UnnDzgEkPMM6Q+/oickFRpRDeIU7uqWxOkncX5gMR/ZPq7WN+RsilP/74qtegf5
         pvppQX/T4AHeesD8bjLcdSkz6QYKl2SA7n4KMlcBJRaoPiyJBGqb8QXT1V69aIHiun/R
         O86DjTRYZUj2cXaN5IzjFsWUzLAN40fOU2WkleTBSlkNu6FX13FPh3K0W8cFFypTcK+n
         C+4dDw7hBoqA8j3e0VEB/NKv7QifM1eWhQL0Yoo9ok/mpmyN9V4JHa9ARBz7E3uD1GbZ
         yPtQ==
X-Forwarded-Encrypted: i=1; AL+hErEaXIEi6BzvZK7sPtqY9ZqWgJrdnvPbw61uKGXAyRbeK00hUjJcisiY6jKoWQ2d51kt2fWsIzJAJjzE@vger.kernel.org
X-Gm-Message-State: AB4q+uHaEaROLw1viUA2rzpJgBpCkklRoHYfzs/yD/BlpMtsNW8iuQ5X
	2/SuyB6uCJFKjsVVcoPCFu9iFX6BKP9DBHHJB8h0HXIw0UxkpzLXJMTf
X-Gm-Gg: AZFdTZf+CvvnnkUshOhMtPouyUgo4aIqmt+/NNS808c77r7d2I+55Jna08FtZj1APwm
	2lcgvSHfVfxuYQS07Kx0TUTvVXgPAydqGPOK8kDya3ljBSPaDxJjG8iDGXb0YYt6raM4ly/r4zA
	NG/DylSSQzpFyDjVWfFLa1NFMRUSX4XXL8bIA1r5xRQZscUdFvQ/T1PP+i6uLHou696tt5ZX3rF
	Jf1EBV1CGGGooagG1WCnvnGAgoAUlE3kHMwN8zwjseChPLekEosWCfFYNeID7DnSyzMirbJ9ita
	YeU9YQp6ntJlEqiy2TRT1iYawZUPzFCqNKc9IWqtOQWVnLK+F/KQeDnDX/tD81rofw6bWnQea0s
	8WrcgYRCz5lo/7su6btzXXUPTFoaAoKU4AGUJyJm15yjwXw+ax0+frI2FMDSIo3x08yQveuI9eY
	AS/W6N0Cshnr3A894Yw8uG7z/N8e/uam6zFKRuaL3kleHarQyomcbraAZRELfTSQMQLZBbbIr4t
	sQIfShnfEfrWTMl4THQQMpYmf0kqtWFw3C0d8G17bvCnR2Hx7uQxJoa15Rz+FzsDgPFc5gruPW4
	4X4kJ41ouZhxUFkw8Ne3+Om+R+M6PXl/SuVdmGnoVLBNnwpOkfTmXGGdTRpMdhxbOSd3QCNqgZe
	wDEYRI2pWG27VtbooOJ4mL2KfPg==
X-Received: by 2002:a05:620a:c41:b0:93e:c12c:9dc4 with SMTP id af79cd13be357-9562c5d1a25mr1341406685a.68.1798066302776;
        Wed, 23 Dec 2026 14:51:42 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-954c98c3c34sm755890785a.0.2026.12.23.14.51.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:51:42 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: jack@suse.cz,
	konishi.ryusuke@gmail.com,
	brauner@kernel.org,
	viro@zeniv.linux.org.uk,
	willy@infradead.org
Cc: linux-nilfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 07/10] qnx6: fix 32-bit directory page offset arithmetic
Date: Thu, 24 Dec 2026 01:51:18 +0300
Message-ID: <20261223225121.304-8-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223225121.304-1-ndokutovich@gmail.com>
References: <20261223225121.304-1-ndokutovich@gmail.com>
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

last_entry() stores inode->i_size in unsigned long and computes the
page offset with a 32-bit shift, so the last valid byte count truncates
once a directory reaches 4 GiB on 32-bit kernels.  qnx6_readdir() also
computes ctx->pos = (n + 1) << PAGE_SHIFT in 32-bit arithmetic.

qnx6_iget() assigns the unsigned 64-bit on-disk di_size directly to
loff_t i_size, so a crafted inode can make i_size negative.  A positive
directory size above the 32-bit page-cache limit also makes dir_pages()
truncate the page count, and the block mapper takes a sector_t logical
block number through an unsigned parameter.  Validate the tree depth
before shifting, widen qnx6_block_map() to u64, and bound directory sizes
by both MAX_LFS_FILESIZE and the block-tree capacity in qnx6_iget().

In qnx6_readdir(), check the unrounded ctx->pos against i_size before
aligning it down so a failed last-page read cannot make the next call
retry the same page.  Use u64 for the page offset, reject non-positive
directory sizes before the subtraction, and bound page_nr so the shift
cannot overflow.  Check for a non-positive size in qnx6_find_ino()
before computing dir_pages(), and clamp the readdir error position to
i_size.  Cast n to loff_t before shifting ctx->pos in qnx6_readdir().
Set s_maxbytes to MAX_LFS_FILESIZE so large directory offsets remain
seekable, and release the active superblock buffer through sbi->sb_buf
on qnx6_fill_super() error paths so a rejected root directory inode
cannot release the inactive buffer twice or leak the active one.

The oversized-name diagnostic in qnx6_dir_longfilename() printed
lf->lf_fname with an unbounded %s before validating its length; drop
the name from that debug message and keep the numeric error.

Fixes: 5d026c724220 ("fs: initial qnx6fs addition")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/qnx6/dir.c   | 25 +++++++++++++++------
 fs/qnx6/inode.c | 60 ++++++++++++++++++++++++++++++++++++++++++++-----
 2 files changed, 72 insertions(+), 13 deletions(-)

diff --git a/fs/qnx6/dir.c b/fs/qnx6/dir.c
index 56bbaffe4b44..4c3e1d15d0f5 100644
--- a/fs/qnx6/dir.c
+++ b/fs/qnx6/dir.c
@@ -38,8 +38,13 @@ static void *qnx6_get_folio(struct inode *dir, unsigned long n,
 
 static unsigned last_entry(struct inode *inode, unsigned long page_nr)
 {
-	unsigned long last_byte = inode->i_size;
-	last_byte -= page_nr << PAGE_SHIFT;
+	u64 last_byte;
+
+	if (inode->i_size <= 0)
+		return 0;
+	if (page_nr >= ((u64)inode->i_size + PAGE_SIZE - 1) >> PAGE_SHIFT)
+		return 0;
+	last_byte = (u64)inode->i_size - ((u64)page_nr << PAGE_SHIFT);
 	if (last_byte > PAGE_SIZE)
 		last_byte = PAGE_SIZE;
 	return last_byte / QNX6_DIR_ENTRY_SIZE;
@@ -89,7 +94,6 @@ static int qnx6_dir_longfilename(struct inode *inode,
 	lf_size = fs16_to_cpu(sbi, lf->lf_size);
 
 	if (lf_size > QNX6_LONG_NAME_MAX) {
-		pr_debug("file %s\n", lf->lf_fname);
 		pr_err("Filename too long (%i)\n", lf_size);
 		folio_release_kmap(folio, lf);
 		return 0;
@@ -119,14 +123,15 @@ static int qnx6_readdir(struct file *file, struct dir_context *ctx)
 	struct super_block *s = inode->i_sb;
 	struct qnx6_sb_info *sbi = QNX6_SB(s);
 	loff_t pos = ctx->pos & ~(QNX6_DIR_ENTRY_SIZE - 1);
-	unsigned long npages = dir_pages(inode);
+	unsigned long npages;
 	unsigned long n = pos >> PAGE_SHIFT;
 	unsigned offset = (pos & ~PAGE_MASK) / QNX6_DIR_ENTRY_SIZE;
 	bool done = false;
 
-	ctx->pos = pos;
 	if (ctx->pos >= inode->i_size)
 		return 0;
+	ctx->pos = pos;
+	npages = dir_pages(inode);
 
 	for ( ; !done && n < npages; n++, offset = 0) {
 		struct qnx6_dir_entry *de;
@@ -136,7 +141,10 @@ static int qnx6_readdir(struct file *file, struct dir_context *ctx)
 
 		if (IS_ERR(kaddr)) {
 			pr_err("%s(): read failed\n", __func__);
-			ctx->pos = (n + 1) << PAGE_SHIFT;
+			if (n + 1 < npages)
+				ctx->pos = ((loff_t)n + 1) << PAGE_SHIFT;
+			else
+				ctx->pos = inode->i_size;
 			return PTR_ERR(kaddr);
 		}
 		de = (struct qnx6_dir_entry *)kaddr + offset;
@@ -221,11 +229,14 @@ unsigned qnx6_find_ino(int len, struct inode *dir, const char *name)
 	struct qnx6_inode_info *ei = QNX6_I(dir);
 	struct folio *folio;
 	unsigned long start, n;
-	unsigned long npages = dir_pages(dir);
+	unsigned long npages;
 	unsigned ino;
 	struct qnx6_dir_entry *de;
 	struct qnx6_long_dir_entry *lde;
 
+	if (dir->i_size <= 0)
+		return 0;
+	npages = dir_pages(dir);
 	if (npages == 0)
 		return 0;
 	start = ei->i_dir_start_lookup;
diff --git a/fs/qnx6/inode.c b/fs/qnx6/inode.c
index 7df3eed5142d..bb72d3b0064f 100644
--- a/fs/qnx6/inode.c
+++ b/fs/qnx6/inode.c
@@ -68,7 +68,7 @@ static unsigned qnx6_get_devblock(struct super_block *sb, __fs32 block)
 	return fs32_to_cpu(sbi, block) + sbi->s_blks_off;
 }
 
-static unsigned qnx6_block_map(struct inode *inode, unsigned iblock);
+static unsigned int qnx6_block_map(struct inode *inode, u64 iblock);
 
 static int qnx6_get_block(struct inode *inode, sector_t iblock,
 			struct buffer_head *bh, int create)
@@ -109,7 +109,7 @@ static void qnx6_readahead(struct readahead_control *rac)
  * returns the block number for the no-th element in the tree
  * inodebits requred as there are multiple inodes in one inode block
  */
-static unsigned qnx6_block_map(struct inode *inode, unsigned no)
+static unsigned int qnx6_block_map(struct inode *inode, u64 no)
 {
 	struct super_block *s = inode->i_sb;
 	struct qnx6_sb_info *sbi = QNX6_SB(s);
@@ -117,18 +117,26 @@ static unsigned qnx6_block_map(struct inode *inode, unsigned no)
 	unsigned block = 0;
 	struct buffer_head *bh;
 	__fs32 ptr;
-	unsigned int levelptr;
+	u64 levelptr;
 	int ptrbits = sbi->s_ptrbits;
 	int bitdelta;
-	u32 mask = (1 << ptrbits) - 1;
+	u32 mask;
 	int depth = ei->di_filelevels;
 	int i;
 
+	if (ptrbits <= 0 || ptrbits >= sizeof(u32) * BITS_PER_BYTE ||
+	    depth > QNX6_PTR_MAX_LEVELS ||
+	    ptrbits * depth >= sizeof(u64) * BITS_PER_BYTE) {
+		pr_err("bad file levels %d\n", depth);
+		return 0;
+	}
+	mask = (1U << ptrbits) - 1;
 	bitdelta = ptrbits * depth;
 	levelptr = no >> bitdelta;
 
-	if (levelptr > QNX6_NO_DIRECT_POINTERS - 1) {
-		pr_err("Requested file block number (%u) too big.", no);
+	if (levelptr >= QNX6_NO_DIRECT_POINTERS) {
+		pr_err("Requested file block number (%llu) too big.",
+		       (unsigned long long)no);
 		return 0;
 	}
 
@@ -397,15 +405,20 @@ static int qnx6_fill_super(struct super_block *s, struct fs_context *fc)
 		sbi->sb_buf = bh1;
 		sbi->sb = (struct qnx6_super_block *)bh1->b_data;
 		brelse(bh2);
+		bh1 = NULL;
+		bh2 = NULL;
 		pr_info("superblock #1 active\n");
 	} else {
 		/* superblock #2 active */
 		sbi->sb_buf = bh2;
 		sbi->sb = (struct qnx6_super_block *)bh2->b_data;
 		brelse(bh1);
+		bh1 = NULL;
+		bh2 = NULL;
 		pr_info("superblock #2 active\n");
 	}
 mmi_success:
+	sbi = QNX6_SB(s);
 	/* sanity check - limit maximum indirect pointer levels */
 	if (sb1->Inode.levels > QNX6_PTR_MAX_LEVELS) {
 		pr_err("too many inode levels (max %i, sb %i)\n",
@@ -422,6 +435,7 @@ static int qnx6_fill_super(struct super_block *s, struct fs_context *fc)
 	s->s_flags |= SB_RDONLY;        /* Yup, read-only yet */
 	s->s_time_min = 0;
 	s->s_time_max = U32_MAX;
+	s->s_maxbytes = MAX_LFS_FILESIZE;
 
 	/* ease the later tree level calculations */
 	sbi = QNX6_SB(s);
@@ -465,6 +479,8 @@ static int qnx6_fill_super(struct super_block *s, struct fs_context *fc)
 out:
 	brelse(bh1);
 	brelse(bh2);
+	brelse(sbi->sb_buf);
+	sbi->sb_buf = NULL;
 outnobh:
 	kfree(qs);
 	s->s_fs_info = NULL;
@@ -550,6 +566,33 @@ struct inode *qnx6_iget(struct super_block *sb, unsigned ino)
 	i_uid_write(inode, (uid_t)fs32_to_cpu(sbi, raw_inode->di_uid));
 	i_gid_write(inode, (gid_t)fs32_to_cpu(sbi, raw_inode->di_gid));
 	inode->i_size    = fs64_to_cpu(sbi, raw_inode->di_size);
+	if (S_ISDIR(inode->i_mode)) {
+		int depth = raw_inode->di_filelevels;
+		int ptrbits = sbi->s_ptrbits;
+		int shift = ptrbits * depth;
+		int max_shift = sizeof(u64) * BITS_PER_BYTE - 4;
+		u64 max_size, limit;
+
+		if (depth > QNX6_PTR_MAX_LEVELS ||
+		    ptrbits <= 0 || ptrbits >= sizeof(u32) * BITS_PER_BYTE ||
+		    shift >= sizeof(u64) * BITS_PER_BYTE) {
+			pr_err("bad directory tree depth on dev %s: %d\n",
+			       sb->s_id, depth);
+			goto bad_size;
+		}
+		if (shift + sb->s_blocksize_bits >= max_shift)
+			max_size = U64_MAX;
+		else
+			max_size = (u64)QNX6_NO_DIRECT_POINTERS <<
+				   (shift + sb->s_blocksize_bits);
+		/* Leave room for the (i_size + 511) i_blocks rounding below. */
+		limit = min_t(u64, max_size, (u64)MAX_LFS_FILESIZE - 511);
+		if (inode->i_size < 0 || (u64)inode->i_size > limit) {
+			pr_err("bad directory size on dev %s: %lld\n",
+			       sb->s_id, inode->i_size);
+			goto bad_size;
+		}
+	}
 	inode_set_mtime(inode, fs32_to_cpu(sbi, raw_inode->di_mtime), 0);
 	inode_set_atime(inode, fs32_to_cpu(sbi, raw_inode->di_atime), 0);
 	inode_set_ctime(inode, fs32_to_cpu(sbi, raw_inode->di_ctime), 0);
@@ -577,6 +620,11 @@ struct inode *qnx6_iget(struct super_block *sb, unsigned ino)
 	folio_release_kmap(folio, raw_inode);
 	unlock_new_inode(inode);
 	return inode;
+
+bad_size:
+	folio_release_kmap(folio, raw_inode);
+	iget_failed(inode);
+	return ERR_PTR(-EIO);
 }
 
 static struct kmem_cache *qnx6_inode_cachep;
-- 
2.43.0

