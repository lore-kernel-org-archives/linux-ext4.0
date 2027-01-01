Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798821793;
	b=bagewDQfqraNpqlGh0TD+HceczO6yg7TH62qBV/UiHBWQujR13AuhPkxniShn2OSaLpK
	 WoTIrr2F12Rb3o2mr8ShNYMHBd56Qx0+bve7PdzG0iM4RYqQkWLOUUoybGlssbgkbIeN8
	 eBQ2zZeRsNvwR5236gPdbjXDWh5HMBQHbIsJRLmOz1S/5fyq/mpeg7ilapRPZQeAYm5N6
	 QszUlwKgaHRSguvlFxQ42CVmPGgKlaMgO5a0B23qf5KSkmi6yMxSuvTD829NMkpc9V+eR
	 7CaG55fQIXJ9d0wdxzkT7mCJLKWxeVa9sbLXRYtoFme3j6/24M/4IVPfqYOmickp0eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798821793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/fltn5fVR7gFNytGw3PQkIF8c3vbPADET0opWqaO53U=;
	b=pSsqopAdlCvPjL4wBkWcUmyse3t+WKInnrGAX+6Au/Qv+NzYaSL53Sn4ptkc29Jw2YLi
	 ACW0GiMdKW+7V2A9h+HVYwYTvN5kllII7X/cH3Nn+kIXVx/e8FC7yM8ssiP3lEg8w03zC
	 3qN2qRlsu3TC8b3pfZgkTqVLWnpLFyaRownKK/IVtNTc9vy7hOHbRg4keLCwugIF1Cy0/
	 i80jI0+3T08WthwVPV2aHHblNIJDDORiaXbji85oFHxtYLwxrUgVE5NQ2+PS+zA4yqnA1
	 zrN/31NA9JJMsjYNO36CFso6ZotoGt3qmTWDW2i1Eod6yz2LF1KCAkkgH0+xz5/w7eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yyVbE6CL;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C06F606A692
	for <linux-ext4@vger.kernel.org>; Fri,  1 Jan 2027 16:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C06F606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yyVbE6CL
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f152bd44b5so4649252f8f.1
        for <linux-ext4@vger.kernel.org>; Fri, 01 Jan 2027 08:43:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798821790; x=1799426590; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/fltn5fVR7gFNytGw3PQkIF8c3vbPADET0opWqaO53U=;
        b=yyVbE6CL4Y+mh0BnZpAWk7GNV1j+yLeGebrpFNbKBzhbzBb0l40Cn8/j4PelXGvoVS
         cmSb768wN+/a6llPxY7IyfV4IxTp6rKAM5wpgoeQiPRN/iUQN2INdXiTDRRc/oLTvmyz
         BW1ZzqXDbdr9qDwuFekzyWFcZXChKilM5h1bIR5JbRBIe+lFDiOIB3nJH0n+ve1u5xDp
         RtqmiRr77GdZGTnwoZ0RatoBYUgQLc0e/bYGlQEUVJIesT/uFF+EGJSskzMKKMl+zrvI
         MDvNvkgUOv5dKnhQ80Qg3ggb5o5AJzHGbv7OhGiEWp2rGjKth5LAkacqaVCSBh4EeqIh
         BMOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798821790; x=1799426590;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/fltn5fVR7gFNytGw3PQkIF8c3vbPADET0opWqaO53U=;
        b=VWl5Eq5+uc5R1CBbmETVqU7ZXoqJThIWgmofO28j4oXivpIxMXC3JN083bLAwPD2zS
         crC2HqZxSobfszrLcAh3A0P9XxEzh+dAkROHjjB8BLyzBjQTAwYmbYv21/IfOTFh0yIF
         3+adPixpoWP4u8L1rtBdKXbTlmngqUCk0cYALDWKEdwiQOqrCz9xpDYZPU/UYHn54aM7
         vVBZGKXAXx5o+NbTXUy9sWIrABUK3Y5h1iZ6HrRB4oBaY4jdjhtWNGV5xMrmnLYcfUu6
         rID9bI7AbxHl4fDFhBoQBJ9cQ/O0Xc7FlpkJ1mqk4Us+NQEZJZOpMPfWSfiNlboZYtAl
         a+2g==
X-Forwarded-Encrypted: i=1; AL+hErFHgUt9ZHXODM9PkB9Mt9RdyuDgnEp8T+8iSxmm25JahEDbhz4hcXyCq+hNOoSx7boOXZoE9/RLhsom@vger.kernel.org
X-Gm-Message-State: AB4q+uHNh30/5Iscy7Vz/RfX0wAbY00vPoDHvULlAAFGxzqZq5LZO76P
	dAcd3Tku79+xCQlkApUIAIl/+B/b9MCrQdY7Qj08Q46Pd9BFoGUkvRke
X-Gm-Gg: AZFdTZeMIZVXSphIm/OvpG150tcNJzurD1/fb2U+slJyuckMkFXQkGjSHKSgDll+3/x
	eiXSq1FcsMK74UFRCFvjLMs63zDOTQ0NmiyxU18mwWoCISxYFDNTzqGHL3zciIQR10tEcuta67a
	UbVih0mn5NV+U7ESY+7fWlC/oNktRPJNv8mkabjCd0x6C6ZkAV5KHOVSGLICqdIABCrcN4LA25a
	2RKWqS5PKUPohv5Ec0ZKkeQbQkz9474DCvXc8y1fFE3dQvbRFbWFOMmoA8DzdTAz5I8t8v/jY/G
	ILSGpNUO685veiLRvu06YS08UQXd7CILyLHYOjTF+pXxLJ93LKI+8ntgJxNT2a3XumAadgZmguK
	36eE3VBzbPeTT3EAScO+P8KUg8JZftBpfiWcHzh+BsAwY3zyYGJE7M+HuCj6jlBPVt20E0u72XZ
	CK1mL8QVl2gBc5f0PkK8/d3367Pk2byrP0hnhp8eKI5aeGC/JuwfpEP5LssiDGP+i8FbT98GjBb
	KUMxqgr4019HF1HEOeV8t+tgj49DXmiZSIDgArktLdE5HOFdrhWFFEf9i1YUTHGdXUXoGIWxiAc
	wdaXkujiY5WXkipAvFPjQDNUGzxlAbA1htssGwLuci5Smakv+cGqZH6ctCKODA0=
X-Received: by 2002:a5d:588d:0:b0:4ef:c756:a418 with SMTP id ffacd0b85a97d-4effe8ba4a6mr50384235f8f.19.1798821790443;
        Fri, 01 Jan 2027 08:43:10 -0800 (PST)
Received: from LENOVO.localdomain ([185.81.140.122])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134463fdesm59811226f8f.18.2027.01.01.08.43.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 08:43:10 -0800 (PST)
From: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>
To: Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>
Cc: Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Jingbo Fan <fanjingbo1@gmail.com>,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] ext4: fix stale data and lost mmap writes after direct write beyond EOF
Date: Fri,  1 Jan 2027 18:43:03 +0200
Message-ID: <20270101164304.472307-2-karimjobeily@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101164304.472307-1-karimjobeily@gmail.com>
References: <20270101164304.472307-1-karimjobeily@gmail.com>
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

A buffered write that starts beyond EOF zeroes the part of the old EOF
block that lies beyond EOF (ext4_block_zero_eof() in
ext4_write_checks()) and calls pagecache_isize_extended() once i_size
has been raised. A direct write that starts beyond EOF does neither.
iomap_dio_rw() writes back and invalidates the page cache only over
the range being written, which does not reach the folio straddling the
old EOF.

This has two user-visible effects.

1) Data stored through a shared mapping beyond EOF, in the folio
   straddling EOF, becomes file content when a direct write extends
   the file past it, and is written to disk later:

	pwrite(fd, buf, 1000, 0);
	p = mmap(NULL, 4096, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
	memset(p + 1000, 0xee, 3096);
	munmap(p, 4096);
	pwrite(dfd, abuf, 4096, 8192);		/* O_DIRECT */
	pread(fd, buf, 4096, 0);

   Bytes 1000..4095 read back as 0xee instead of zeroes, also after a
   remount. With a buffered write at offset 8192 they are zeroes.

2) With blocksize < PAGE_SIZE, the folio straddling the old EOF stays
   writably mapped, so page_mkwrite() is not called for stores to the
   blocks of that folio that are now inside i_size. No blocks are
   allocated for them and the stores are lost:

	pwrite(fd, buf, 1000, 0);		/* 1k blocksize */
	p = mmap(NULL, 4096, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
	p[0] = 1;
	pwrite(dfd, abuf, 4096, 8192);		/* O_DIRECT */
	memset(p + 1500, 0x44, 2000);
	msync(p, 4096, MS_SYNC);

   Once the page cache is dropped, bytes 1500..3499 read back as
   zeroes.

Do for an extending direct write that starts beyond EOF what the
buffered write path does: zero the partial block beyond the old EOF
before the write, and call pagecache_isize_extended() after i_size has
been updated. The exclusive i_rwsem is already held for an extending
write and such a write is always completed synchronously, so i_size is
up to date when iomap_dio_rw() returns.

On the iomap buffered I/O path ext4_block_zero_eof() can leave the
inode in the DISKSIZE_GROW_PENDING state, in which the size update at
I/O completion would not advance i_disksize while the inode is still
removed from the orphan list. Wait for the zeroed block there.

Found with a randomized file operation tester that compares every read
with an in-memory model and stores data beyond EOF through mmap, run
on User Mode Linux; the two sequences above were reduced from its
failures. An AI coding assistant (Claude) was used to write the
tester, to analyse the failures and to prepare this patch.

Signed-off-by: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>
---
No Fixes tag: as far as I can tell the direct write path never did
this. The first sequence also fails on a 6.6 kernel.

This overlaps with "ext4: sync pending zeroed EOF block before extending
direct I/O" from Jingbo Fan (20261219031419.24008-1-fanjingbo1@gmail.com),
which adds the same ext4_iomap_sync_zeroed_eof() call at the top of the
extend branch. If that one goes in first, the ext4_block_zero_eof() call
has to sit in front of it and the call added here goes away. I can
rebase on whichever order you prefer.

"[PATCH v11] ext4: keep disksize grow blocked on failed zeroed EOF
writeback" (20261224115958.92752-1-zhuruofan.zrf@alibaba-inc.com) moves
that call into ext4_dio_write_checks(), so the same applies there.

 fs/ext4/file.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/fs/ext4/file.c b/fs/ext4/file.c
index 1957311b5..1cc468a2d 100644
--- a/fs/ext4/file.c
+++ b/fs/ext4/file.c
@@ -639,6 +639,7 @@ static ssize_t ext4_dio_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	handle_t *handle;
 	struct inode *inode = file_inode(iocb->ki_filp);
 	loff_t offset = iocb->ki_pos;
+	loff_t old_size = 0;
 	size_t count = iov_iter_count(from);
 	bool extend = false;
 	bool ilock_shared = true;
@@ -694,6 +695,23 @@ static ssize_t ext4_dio_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	count = ret;
 
 	if (extend) {
+		/*
+		 * If the write starts beyond EOF, zero out the partial block
+		 * beyond the existing EOF, as it may contain stale data
+		 * written through mmap. iomap_dio_rw() writes back and
+		 * invalidates the page cache only over the range being
+		 * written, which does not reach the old EOF block here.
+		 */
+		old_size = i_size_read(inode);
+		if (offset > old_size) {
+			ret = ext4_block_zero_eof(inode, old_size, offset);
+			if (!ret)
+				ret = ext4_iomap_sync_zeroed_eof(inode, 0,
+								 LLONG_MAX);
+			if (ret)
+				goto out;
+		}
+
 		handle = ext4_journal_start(inode, EXT4_HT_INODE, 2);
 		if (IS_ERR(handle)) {
 			ret = PTR_ERR(handle);
@@ -719,6 +737,13 @@ static ssize_t ext4_dio_write_iter(struct kiocb *iocb, struct iov_iter *from)
 		 */
 		WARN_ON_ONCE(ret == -EIOCBQUEUED);
 		ext4_inode_extension_cleanup(inode, ret < 0);
+		/*
+		 * i_size now covers the gap between the old EOF and the start
+		 * of the write, so do for the folio straddling the old EOF
+		 * what the buffered write path does.
+		 */
+		if (ret > 0 && offset > old_size)
+			pagecache_isize_extended(inode, old_size, offset);
 	}
 
 out:
-- 
2.43.0

