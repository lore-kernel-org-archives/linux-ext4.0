Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134715;
	b=l0/+s7Gl3LxDcFmCZ1/QTwMY5ZlIlG3Wqilq5OA9jHteNw7Uhf5mmqwAIEgJRUX2+o1m
	 HrudjAR+8bCqGRWmzQT6hLAGaNrg2XGgIWu6s8t8givb6jkzuUMsK5QiasOxlXio/gDV+
	 NqxrHokKm/cWoG28S2LlO3PD1YzeLgOu6Dsn1BSHLVhML8lv1XIcGDluuwjQRYtnjF9dg
	 mPI0EX+uEbA5KLq6xaivBY6x6c0wlhc9nEAkLEGYQgoK0nSo9gOg+pjL6WD6Nd0hc3awr
	 PY9R8iftitjILx+Na0AGPnOiZlVJNw7LvaLwgd+Ty0lW7ci33Cv0PH/s/AAdp9iam2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134715;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=OlYyqWYKBPKMPF58g/5iocKhSaNRUZr333W4yCRIw4w=;
	b=eh8oqPx3zwdY2iVNGNbk/kAcagu0l9VkD098uZn/0H8QDvbOsNBKJDE9zOysxtLWU2BC
	 fJSAAVlJZb9+IFbnHoZrQL5qDoBdcb30Gl82DGHEpDqIUYjEP/19CssOfesEVeu6X5L+9
	 7PjlPwxToLKYBWm2+nr3HeQu1pqEK2eV8e6VGLNba0WQJ8wxzHs6y59Y1rSRRguLJrGkb
	 9l9VH4pjCz3sGswPjG/x1OrkWBK726LeAPmRvTS9d2i24Lsgqo4EsT2Ts8gizq2pcu1M+
	 aH+PhpccwoBpu7QO1j6a7ZsI/NWJ8lVyBq5dlsJDVmP78ZzsROUHulUCrVLcCVcoEyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=coxonQcK;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA874606A320
	for <linux-ext4@vger.kernel.org>; Tue,  1 Dec 2026 14:18:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA874606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=coxonQcK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID; bh=OlYyqWYKBPKMPF5
	8g/5iocKhSaNRUZr333W4yCRIw4w=; b=coxonQcKOrX13FF/dCwt8Buag03zVPl
	3CiqeLHXJ5ENFkGHHRVRQiWBHQJ04WYsmxPznciXiIbVAGsi5XrfsDpCBefz0NWV
	zxXvsKnSZhRG4n5aaE35OW3LXzjO4/WYLiRx/z46+pRMGfzaEWzCwspYMM4SUg64
	iwuRVCu8HQI0=
From: Shawn Shao <shawnq1@163.com>
To: Jan Kara <jack@suse.cz>
Cc: linux-ext4@vger.kernel.org
Subject: [PATCH v2] ext2: validate directory entries before rename
In-Reply-To: <4bwzyxnv3vfqbbkdrdx4bz3u2fahssmxnjvfh6t2jwc25zvd7n@utyjr2gpy7fd>
References: <20261128045214.2649994-1-shawnq1@163.com>
	<4bwzyxnv3vfqbbkdrdx4bz3u2fahssmxnjvfh6t2jwc25zvd7n@utyjr2gpy7fd>
Date: Tue, 01 Dec 2026 14:18:15 -0000
Message-ID:
 <179613469562.187341.6558824516172704292.1796134695.4-1-shawnq1@163.com>
X-CM-TRANSID:PigvCgB3nS4n1w5rXnmRJQ--.9687S5
X-Coremail-Antispam: 1Uf129KBjvJXoWxWw43Wr17ZryDZr4UGrWfZrb_yoW5tFy5pF
	s0kFZxt3ySva47urnaqF15Xryjg3s2gr4UtFy7C3Wakayagas0g3Wfta4jqF17Gr95J3WI
	qan8Za4UZF18W3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jymhwUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8QpebGsO1yqjaAAA3a
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list

Hello Jan,

Thanks for the suggestion. I moved validation of the `.` and `..` records
to `ext2_check_folio()` for the first directory folio, after the existing
record-boundary checks. `ext2_get_folio()` runs this validation before a
caller can use a directory-entry pointer. The `..` inode comparison stays
in `ext2_rename()`, where `old_dir` is available.

The malformed image still makes cross-directory rename return `-EIO`; the
valid-image rename control succeeds. I also rebuilt the full x86-64 kernel
and ran both cases in QEMU.

Tested on Linux 7.4-rc4, commit
7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046, tree
194227446ae61b4971eea1b7bed06856fe3cc477, with gcc 11.4.0 and QEMU 6.2.0.
The reproducer, image builder, kernel configuration, and updated console
logs are collected here:
https://gist.github.com/shaos26/afcee45e1ee5b8da6bbfdb8b642093a8

Changes in v2:
- Validate the first two directory entries in `ext2_check_folio()`.
- Keep the expected-parent check in `ext2_rename()`.

Thanks,
Shawn Shao

Signed-off-by: Shawn Shao <shawnq1@163.com>

---
 fs/ext2/dir.c   | 28 +++++++++++++++++++++++++++-
 fs/ext2/namei.c |  6 ++++++
 2 files changed, 33 insertions(+), 1 deletion(-)

diff --git a/fs/ext2/dir.c b/fs/ext2/dir.c
index 5de32c221a83b..10f33a2de0acc 100644
--- a/fs/ext2/dir.c
+++ b/fs/ext2/dir.c
@@ -112,9 +112,11 @@ static bool ext2_check_folio(struct folio *folio, int quiet, char *kaddr)
 		limit = offset_in_folio(folio, dir->i_size);
 		if (limit & (chunk_size - 1))
 			goto Ebadsize;
-		if (!limit)
+		if (!limit && folio_pos(folio))
 			goto out;
 	}
+	if (!limit)
+		goto bad_dot;
 	for (offs = 0; offs <= limit - EXT2_DIR_REC_LEN(1); offs += rec_len) {
 		p = (ext2_dirent *)(kaddr + offs);
 		rec_len = ext2_rec_len_from_disk(p->rec_len);
@@ -132,6 +134,24 @@ static bool ext2_check_folio(struct folio *folio, int quiet, char *kaddr)
 	}
 	if (offs != limit)
 		goto Eend;
+	if (!folio_pos(folio)) {
+		unsigned int dot_len, dotdot_len;
+
+		p = (ext2_dirent *)kaddr;
+		dot_len = ext2_rec_len_from_disk(p->rec_len);
+		if (p->name_len != 1 || p->name[0] != '.' ||
+		    le32_to_cpu(p->inode) != dir->i_ino ||
+		    dot_len > chunk_size - EXT2_DIR_REC_LEN(2))
+			goto bad_dot;
+
+		p = (ext2_dirent *)(kaddr + dot_len);
+		dotdot_len = ext2_rec_len_from_disk(p->rec_len);
+		if (p->name_len != 2 || p->name[0] != '.' || p->name[1] != '.' ||
+		    !le32_to_cpu(p->inode) ||
+		    dotdot_len < EXT2_DIR_REC_LEN(2) ||
+		    dotdot_len > chunk_size - dot_len)
+			goto bad_dot;
+	}
 out:
 	folio_set_checked(folio);
 	return true;
@@ -175,6 +195,12 @@ static bool ext2_check_folio(struct folio *folio, int quiet, char *kaddr)
 			dir->i_ino, folio_pos(folio) + offs,
 			(unsigned long) le32_to_cpu(p->inode));
 	}
+	goto fail;
+bad_dot:
+	if (!quiet)
+		ext2_error(sb, __func__,
+			   "directory #%llu has invalid '.' or '..' entry",
+			   dir->i_ino);
 fail:
 	return false;
 }
diff --git a/fs/ext2/namei.c b/fs/ext2/namei.c
index bfb6a463a95e0..a5b5aff1cfb45 100644
--- a/fs/ext2/namei.c
+++ b/fs/ext2/namei.c
@@ -350,6 +350,12 @@ static int ext2_rename (const struct mnt_idmap * idmap,
 		dir_de = ext2_dotdot(old_inode, &dir_folio);
 		if (!dir_de)
 			goto out_old;
+		if (le32_to_cpu(dir_de->inode) != old_dir->i_ino) {
+			ext2_error(old_inode->i_sb, __func__,
+				   "directory #%llu has incorrect '..' entry",
+				   (unsigned long long)old_inode->i_ino);
+			goto out_dir;
+		}
 	}
 
 	if (new_inode) {

