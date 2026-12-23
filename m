Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798066289;
	b=dFXnmgq6048MFZvNxV+bEVgoAzMmsSNfMK7nfhJV2IMIrUBQYkP3HMNGmOMQd8Ek6d4N
	 Hq/oU5XjIPlwTiphPy9XMFnex/ohLbFf4uLnXs+6gff19bZmOyYbmUAOB0OmzmfwYbezF
	 BjtoA5O0uSFUkQ3FmggEyPmM2YYm0A1uL3l522QE/WoMBgbnyA9orqipQ16PzMpi2q9O+
	 Wz7BFK/8Ti5opAghuJK4cZMsQjIHHk/7xBCfPWC6YWjhjPKGm5n1af4l6xLUZhE0Hedns
	 BDQ3R/MSCoMyarKM6es6k/EGBbGQADEvaEuM1v6CcsOgVDhBY+0lb1F9Yuno44AeGlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066289;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4TIyBdf08ZhHtO8LsEXtf8Z2mbDb2lPUaO67gXsoln8=;
	b=U3ovIbnLBZZFUi/mWrA5lJAQfB8DwOHk5zrz1sBybosl3w6GpJs9BXfXjnlHU0E7JWx1
	 giUetv9vuHaV9E937PnIcsGTdvox3DabMfyIZoZvhDvJCz5kIHy/6ujCqhalT+x86KWII
	 Fox31kw/3byOSVA7djRXTyq+s5wklzVE8z/lLUOYgzoJ4qbbsAUKVHvH/d4ml1I0F6ONu
	 hyqjQaxRlhlJuOuQcZHIZH/DU77H972HELzGsgi55JhiU4F2ps8gL6IIK2mKrk0TP1WzR
	 2QMUd4ZNF4/wV/Bi+tR0wECHulOJxPzrL0/vwFkKWptr4TichW3NF5QeiEqQC1Ft6zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mMmUcoJC;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CE7D606A31F
	for <linux-ext4@vger.kernel.org>; Wed, 23 Dec 2026 22:51:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CE7D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mMmUcoJC
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-9247e3a4c23so16644036d6.0
        for <linux-ext4@vger.kernel.org>; Wed, 23 Dec 2026 14:51:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798066287; x=1798671087; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4TIyBdf08ZhHtO8LsEXtf8Z2mbDb2lPUaO67gXsoln8=;
        b=mMmUcoJCc74g8uG54e5jVCxrZwHXOD8piYfboN/npcdgn0EXzEeTpra7PdKs5DCY4g
         5nNnMi5RBlBZ3V0P56rrSQIKSILFNvmbcCI64L9V03800pLqN9gxpGI8F2FxOjRkIsdf
         AWSbtJ3S82b2VSP4S94Q0aPVV4OIRbTo4ehKX2xQbg9tbWjGyOusUeh+h7U5/wkJi4AH
         lDBNW5ZEw5PMsG078r1CrtrAopyTZIa3y3jsPbYJeGeiC9/bYriVR9q1ujq+0LBjWTvD
         /vGQKjV9fXZWw/VIorLWVBkZSYPsI8NwTlLqzvjPaUf2Xn9ifJTngm6MD9VeOvOQCaBC
         EHWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798066287; x=1798671087;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4TIyBdf08ZhHtO8LsEXtf8Z2mbDb2lPUaO67gXsoln8=;
        b=l1OFFeKCQFf3SaF6Piia0XzmQ9vL0U9yHLQs9aOytB70XDd4eaMeaBL2CbJfOVzAJF
         rFTGry+JR1RBMowhON8q7V9sooRosgmbNzup9x/uQsH/EYVMFfWoxDIGEYCX9pGyVPQS
         OmFPVNmmPfqWo2HKBjFfriDXOTaJc6B3cVqepIRF8quBA/kO735968RN2tugMzptoDPd
         Is3wpoH24Q6mBNngHg8UfW+7yofKJAR14hbocm53r9LPl+MkKSeg7R9LdXziA/sCubKW
         Ozc+gwJJvmpHX6rKBCMdnFI0y9/ddQD84r5ub9FTX1rV1z6KsPgwGwKM8/edBAep2d5L
         nVFA==
X-Forwarded-Encrypted: i=1; AL+hErFT9GT5+eEN0zg6xy6i3HnHjprIYkFu6rTBkOIhJD1EPAAFzzyKnpvP5f0u3QBETVuu/pziFUdCSj7Z@vger.kernel.org
X-Gm-Message-State: AB4q+uF+gQCKnRvPfHRc5etcBeuJkrD1KlKoFETwSG3AiHnYQiQNm2iv
	Zlimc/Nvamru+OkQMEyqJk0Aiz19UIqqP7EAlvPyLp4qPLEKdKWJxs0/
X-Gm-Gg: AZFdTZe77vdomGRvSteyPXWyaLo5vOj6lUezKssxTHFql89J6hC0qKH7igi2vK7GDEU
	es8wNinXDrtTdGU2J1k+ahQOCDSDO4KxQWHU3wKC0waxEKzUaziTgYLMzxAyjLRxmFcPQFvdFPn
	ILVvWwZyX9qSnJ2ncGMZW/zrHQFWBJ/kIaFdZoDUx/CZMm+LwZBw/IEODkyJou4um/6tLoL9q3j
	Wq+ioC3JIywmoEGPIS/+Q7Tw7jRH4IkYsqp9t7ia0S6aHrwfRH5ZwFLCYffyksE1fu+h4p2iym0
	ospbUG1x7UmARb1AVgsKUgsku+14JMgPtiLtyRkh9VJKr6OlWOgsxaZcY8RY9XCtBQgTNS5qfzw
	MGU5F2wINjhDVcg+RGGX0TYZYZ9HayJE3XVIqRCQg2N9qnuiU5whrSl/H4viVtrUb0XI6czyV7+
	BIFlC7nHqvevD4hu2lTpHZMOaOv+jYqOZ8+e1VU+jrEX98oHLjVf21rAvoWJTQNwgQuKQMmhf18
	VAq0u8eYx/o1/Pgyv2qQJNyiCjFY2B85y146mFq+uETX3TDoPnWnUi/mLlKlmgnCIYVg3E6xaui
	XluSXPnR7v4AoIIrBrB9rHQ2Qkc0PQG+hCV7PwqOplWplEG9mewy141f3lRaorOczXWZuD0lZkn
	2BhMSO/trerOm91OH5zGGsLC2vA==
X-Received: by 2002:a05:6214:c4c:b0:921:f099:cc93 with SMTP id 6a1803df08f44-9249fcc182fmr137002476d6.35.1798066287082;
        Wed, 23 Dec 2026 14:51:27 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc5bc8sm119433146d6.6.2026.12.23.14.51.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:51:26 -0800 (PST)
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
Subject: [PATCH v2 01/10] ufs: fix 32-bit truncation of directory page offsets
Date: Thu, 24 Dec 2026 01:51:12 +0300
Message-ID: <20261223225121.304-2-ndokutovich@gmail.com>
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

ufs_last_byte() computes the valid byte count in a directory page as:

    u64 last_byte = inode->i_size;

    last_byte -= page_nr << PAGE_SHIFT;

On 32-bit kernels the shift is evaluated in 32-bit unsigned long and
truncates modulo 4 GiB before subtracting from 64-bit last_byte.  Also
ufs_readdir() computes the directory position as
ctx->pos = (n << PAGE_SHIFT) + offset, which truncates when the page index
reaches 2^(32 - PAGE_SHIFT).  These become reachable for directories of
4 GiB or larger when dir_pages() is fixed; fix them first so bisection
never exposes the shift overflow.

Compute the last-byte offset in u64 from one i_size_read() snapshot,
returning zero for a page at or past EOF; the ext2 fix later in this
series adds the same check.  Use i_size_read() in ufs_check_folio() as
well, since exportfs lookup can run without inode_lock while a directory
is truncated.  Make ufs_readdir() and ufs_empty_dir() skip pages whose
last_byte is smaller than the minimum entry size, give ufs_find_entry()
the same last_byte check, and release the kmap with the original mapped
kaddr.  Use i_size_write() when ufs_rmdir() clears the directory size so
the lockless exportfs lookup path sees a consistent value.  Reject
directory sizes that are negative or exceed sb->s_maxbytes in
ufs_iget().  Use ((loff_t)n << PAGE_SHIFT) + offset for ctx->pos.

Bound the UFSD debug name prints (filldir and delete_entry) by the
validated name length so a record name without a NUL terminator cannot
read past the folio, and drop the unused record pointer store in the
ufs_check_folio() Eend diagnostic.

Fixes: b71034e5e67d ("[PATCH] ufs: directory and page cache: from blocks to pages")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/ufs/dir.c   | 73 +++++++++++++++++++++++++++++++++++---------------
 fs/ufs/inode.c |  6 +++++
 fs/ufs/namei.c |  2 +-
 3 files changed, 58 insertions(+), 23 deletions(-)

diff --git a/fs/ufs/dir.c b/fs/ufs/dir.c
index e96174b738b4..f23e607a3b2c 100644
--- a/fs/ufs/dir.c
+++ b/fs/ufs/dir.c
@@ -116,9 +116,13 @@ static bool ufs_check_folio(struct folio *folio, char *kaddr)
 	const unsigned chunk_mask = UFS_SB(sb)->s_uspi->s_dirblksize - 1;
 	struct ufs_dir_entry *p;
 	char *error;
+	loff_t i_size = i_size_read(dir);
 
-	if (dir->i_size < folio_pos(folio) + limit) {
-		limit = offset_in_folio(folio, dir->i_size);
+	if (i_size < folio_pos(folio) + limit) {
+		if (i_size <= folio_pos(folio))
+			limit = 0;
+		else
+			limit = offset_in_folio(folio, i_size);
 		if (limit & chunk_mask)
 			goto Ebadsize;
 		if (!limit)
@@ -175,7 +179,6 @@ static bool ufs_check_folio(struct folio *folio, char *kaddr)
 		   rec_len, ufs_get_de_namlen(sb, p));
 	goto fail;
 Eend:
-	p = (struct ufs_dir_entry *)(kaddr + offs);
 	ufs_error(sb, __func__,
 		   "entry in directory #%llu spans the page boundary"
 		   "offset=%llu",
@@ -213,9 +216,13 @@ static void *ufs_get_folio(struct inode *dir, unsigned long n,
 static unsigned
 ufs_last_byte(struct inode *inode, unsigned long page_nr)
 {
-	u64 last_byte = inode->i_size;
+	loff_t size = i_size_read(inode);
+	u64 last_byte;
 
-	last_byte -= page_nr << PAGE_SHIFT;
+	if (size <= 0 ||
+	    page_nr >= ((u64)size + PAGE_SIZE - 1) >> PAGE_SHIFT)
+		return 0;
+	last_byte = (u64)size - ((u64)page_nr << PAGE_SHIFT);
 	if (last_byte > PAGE_SIZE)
 		last_byte = PAGE_SIZE;
 	return last_byte;
@@ -272,12 +279,18 @@ struct ufs_dir_entry *ufs_find_entry(struct inode *dir, const struct qstr *qstr,
 		char *kaddr = ufs_get_folio(dir, n, foliop);
 
 		if (!IS_ERR(kaddr)) {
+			char *limit;
+			unsigned int last_byte;
+
 			de = (struct ufs_dir_entry *)kaddr;
-			kaddr += ufs_last_byte(dir, n) - reclen;
-			while ((char *) de <= kaddr) {
-				if (ufs_match(sb, namelen, name, de))
-					goto found;
-				de = ufs_next_entry(sb, de);
+			last_byte = ufs_last_byte(dir, n);
+			if (last_byte >= reclen) {
+				limit = kaddr + last_byte - reclen;
+				while ((char *)de <= limit) {
+					if (ufs_match(sb, namelen, name, de))
+						goto found;
+					de = ufs_next_entry(sb, de);
+				}
 			}
 			folio_release_kmap(*foliop, kaddr);
 		}
@@ -414,6 +427,7 @@ ufs_readdir(struct file *file, struct dir_context *ctx)
 	loff_t pos = ctx->pos;
 	struct inode *inode = file_inode(file);
 	struct super_block *sb = inode->i_sb;
+	loff_t i_size = i_size_read(inode);
 	unsigned int offset = pos & ~PAGE_MASK;
 	unsigned long n = pos >> PAGE_SHIFT;
 	unsigned long npages = dir_pages(inode);
@@ -423,7 +437,7 @@ ufs_readdir(struct file *file, struct dir_context *ctx)
 
 	UFSD("BEGIN\n");
 
-	if (pos > inode->i_size - UFS_DIR_REC_LEN(1))
+	if (pos > i_size - UFS_DIR_REC_LEN(1))
 		return 0;
 
 	for ( ; n < npages; n++, offset = 0) {
@@ -431,6 +445,7 @@ ufs_readdir(struct file *file, struct dir_context *ctx)
 		struct folio *folio;
 		char *kaddr = ufs_get_folio(inode, n, &folio);
 		char *limit;
+		unsigned int last_byte;
 
 		if (IS_ERR(kaddr)) {
 			ufs_error(sb, __func__,
@@ -442,19 +457,25 @@ ufs_readdir(struct file *file, struct dir_context *ctx)
 		if (unlikely(need_revalidate)) {
 			if (offset) {
 				offset = ufs_validate_entry(sb, kaddr, offset, chunk_mask);
-				ctx->pos = (n<<PAGE_SHIFT) + offset;
+				ctx->pos = ((loff_t)n << PAGE_SHIFT) + offset;
 			}
 			*(u64 *)file->private_data = inode_query_iversion(inode);
 			need_revalidate = false;
 		}
 		de = (struct ufs_dir_entry *)(kaddr+offset);
-		limit = kaddr + ufs_last_byte(inode, n) - UFS_DIR_REC_LEN(1);
+		last_byte = ufs_last_byte(inode, n);
+		if (last_byte < UFS_DIR_REC_LEN(1)) {
+			folio_release_kmap(folio, kaddr);
+			continue;
+		}
+		limit = kaddr + last_byte - UFS_DIR_REC_LEN(1);
 		for ( ;(char*)de <= limit; de = ufs_next_entry(sb, de)) {
 			if (de->d_ino) {
 				unsigned char d_type = DT_UNKNOWN;
 
-				UFSD("filldir(%s,%u)\n", de->d_name,
-				      fs32_to_cpu(sb, de->d_ino));
+				UFSD("filldir(%.*s,%u)\n",
+				     (int)ufs_get_de_namlen(sb, de), de->d_name,
+				     fs32_to_cpu(sb, de->d_ino));
 				UFSD("namlen %u\n", ufs_get_de_namlen(sb, de));
 
 				if ((flags & UFS_DE_MASK) == UFS_DE_44BSD)
@@ -464,7 +485,7 @@ ufs_readdir(struct file *file, struct dir_context *ctx)
 					       ufs_get_de_namlen(sb, de),
 					       fs32_to_cpu(sb, de->d_ino),
 					       d_type)) {
-					folio_release_kmap(folio, de);
+					folio_release_kmap(folio, kaddr);
 					return 0;
 				}
 			}
@@ -498,10 +519,11 @@ int ufs_delete_entry(struct inode *inode, struct ufs_dir_entry *dir,
 	from &= ~(UFS_SB(sb)->s_uspi->s_dirblksize - 1);
 	de = (struct ufs_dir_entry *) (kaddr + from);
 
-	UFSD("ino %u, reclen %u, namlen %u, name %s\n",
-	      fs32_to_cpu(sb, de->d_ino),
-	      fs16_to_cpu(sb, de->d_reclen),
-	      ufs_get_de_namlen(sb, de), de->d_name);
+	UFSD("ino %u, reclen %u, namlen %u, name %.*s\n",
+	     fs32_to_cpu(sb, de->d_ino),
+	     fs16_to_cpu(sb, de->d_reclen),
+	     ufs_get_de_namlen(sb, de), (int)ufs_get_de_namlen(sb, de),
+	     de->d_name);
 
 	while ((char*)de < (char*)dir) {
 		if (de->d_reclen == 0) {
@@ -587,15 +609,22 @@ int ufs_empty_dir(struct inode * inode)
 
 	for (i = 0; i < npages; i++) {
 		struct ufs_dir_entry *de;
+		char *limit;
+		unsigned int last_byte;
 
 		kaddr = ufs_get_folio(inode, i, &folio);
 		if (IS_ERR(kaddr))
 			return 0;
 
 		de = (struct ufs_dir_entry *)kaddr;
-		kaddr += ufs_last_byte(inode, i) - UFS_DIR_REC_LEN(1);
+		last_byte = ufs_last_byte(inode, i);
+		if (last_byte < UFS_DIR_REC_LEN(1)) {
+			folio_release_kmap(folio, kaddr);
+			continue;
+		}
+		limit = kaddr + last_byte - UFS_DIR_REC_LEN(1);
 
-		while ((char *)de <= kaddr) {
+		while ((char *)de <= limit) {
 			if (de->d_reclen == 0) {
 				ufs_error(inode->i_sb, __func__,
 					"zero-length directory entry: "
diff --git a/fs/ufs/inode.c b/fs/ufs/inode.c
index fec701330d67..e653f0485135 100644
--- a/fs/ufs/inode.c
+++ b/fs/ufs/inode.c
@@ -681,6 +681,12 @@ struct inode *ufs_iget(struct super_block *sb, unsigned long ino)
 	if (err)
 		goto bad_inode;
 
+	if (S_ISDIR(inode->i_mode) &&
+	    (inode->i_size < 0 || inode->i_size > sb->s_maxbytes)) {
+		err = -EIO;
+		goto bad_inode;
+	}
+
 	inode_inc_iversion(inode);
 	ufsi->i_lastfrag =
 		(inode->i_size + uspi->s_fsize - 1) >> uspi->s_fshift;
diff --git a/fs/ufs/namei.c b/fs/ufs/namei.c
index d45347a25741..3d71e4273f93 100644
--- a/fs/ufs/namei.c
+++ b/fs/ufs/namei.c
@@ -232,7 +232,7 @@ static int ufs_rmdir (struct inode * dir, struct dentry *dentry)
 	if (ufs_empty_dir (inode)) {
 		err = ufs_unlink(dir, dentry);
 		if (!err) {
-			inode->i_size = 0;
+			i_size_write(inode, 0);
 			inode_dec_link_count(inode);
 			inode_dec_link_count(dir);
 		}
-- 
2.43.0

