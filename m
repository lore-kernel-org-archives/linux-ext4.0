Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928151;
	b=ur49DGiW2T+HUVxJ+qyfgDMQsLJF5QOjz0DhMA56EcpZdPo4Cj5ma5C0rcT3Je4z7Lfh
	 qprX//lS+RJ4vnXDFfcRp0b87p20hfpuQmoaXlddIFmBHgy+RZBTjYL7kh93HW+YpwsJy
	 3Fi/oZp4z+X/vKmBSGV/vlVeTmoqIGA2Z/73d0I6iEU+lDiSeDAf/W3jLQGkhnejAC/jS
	 IsWuOvQzVUXHGGYmp0whFQrASFq2qqP3p/1x5eBMSEXX61VLugfIweNDaiXuAB+47xugg
	 AqRCtSRWbwFqh1phTQ+bRKD7VR0By0My7XIlwL/LnhVZ0UjSKMJE6hLCa8ZZzdv69/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=gGQr0PbYGX3wmkGvpCJ5+W9TrYYjIHiwYFO6zjz9WwA=;
	b=aReRqBi52NY1wJNjOB9z9bZI8T6t7I0M5WA6fytnKQbKhtRmyqECV+6yNZ5tU9/oEYYd
	 PYGh9P9Wwvp9XoUc4vEWeNSvQZzvih4PMrXB89LBOmCR+63/B3n7OQOfUSsaK7TqolT0N
	 fpeh5QczRCMGmbr2EReb46cX4JxnA+qJ6ob/wea0rAuQcUKWYVUhvvCF7ppjt3pj7pL5r
	 biI+F/LFSQVsqJn69aKnknBgwcVF/hwxAOrf1ymVYC9IckOnNRSP/iZFnG7iCcMzWZ2AU
	 E1ElqnqAiC9lE4rb8OLkfYSc6MDJro/LHDWZT1V3W1YohA4JlIAln4lg+v15DbFNHsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=GpHAo6su;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F45606A338
	for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 08:29:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65F45606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=GpHAo6su
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so2560575e9.1
        for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 00:29:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1797928150; x=1798532950; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gGQr0PbYGX3wmkGvpCJ5+W9TrYYjIHiwYFO6zjz9WwA=;
        b=GpHAo6suFwqYU8TjbJnXm5Pirjtya9iA4djxA2pL0IQYmE/0iXdRoWf48lpfAxCQXq
         ojB+3rlF3kLNmwQzebesR3RkGeuTNpuINpKeY3bPHJs25I0DaLCk474+gkXga9vSvORF
         IZlM7QajH8RHfekm5iegpV/5ltBfqSpT3itCfOwTWJmvKkPYheTPK7Z4A4CrGNuh1kcN
         X6bm9fdQ4/sqLbZBsS7T8LZmHEHgGyscv00bPf3ynPNy2yuAAzr5MX3a/haD4TQxm3j9
         SmrGLo09RVxj3LshIZGA104ZfGDRbKOh5VLFkM9TYqtjR+nzixYrG2ioT+RN5yqBENxz
         Famg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797928150; x=1798532950;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gGQr0PbYGX3wmkGvpCJ5+W9TrYYjIHiwYFO6zjz9WwA=;
        b=JaH7LijSNQtOFUFB1x9fgFI5x42u56uOPxDZsH0a3zDR6CGwQ7ZZloo6fCT4TwSTBt
         iG/ZEBaLIDCKRpe460w7adlPVhlKdj57CpKBAAu33SX2YpurhvHNLPJiQcPMwkseuEbI
         3yjehR5O3Jfw/2URA7+Bhp4c5C89egcIgeib7dnGwVC8oWbQr5EToNEyZ3JYrODWF9ab
         Qgn6bOsLERWMxxDbCK84+I1D7DuYr6mcRgxBc9AA/k16xTVzfIEE1xJk3l0npNQgwT74
         mgbJ84NwjB9Z8DLjvDQzVB871Mf29yRw54DjKiinPcqCQ6wnM3eEEvexmtb8wIPTXfFB
         zOag==
X-Forwarded-Encrypted: i=1; AL+hErGkX+Kn6i5oGGfq6z7tlPVgxHNPQI/20gufkRc2b0JDMAPukfIa7/gm/gQM6GOqy1YHIncw5Im9IXwp@vger.kernel.org
X-Gm-Message-State: AB4q+uEgOyhgIwk36MnzGX7bltXd88E9XcONZKD4SjJa4cqjBJJxpstS
	BeHvtKYrZlRwdBh4NcjGpi8UXDv/CJVxeYhP6YcPaVxIHcac4eeLWH/Z9iS8ePG7WqU=
X-Gm-Gg: AZFdTZcZhi1u9qLFUUkhXlDtpHIwNucdO2ejJ4RVGh8XzKJP2x+iiYgBJV7ieEJIY2V
	9U6zb47Y5+N9jn92UWHh/fxuWF+Cn4iBaSK5a2+GtsHK3kZOFJkQVUJ2ZKKZ+ZLuaBlr/GGQrPg
	uJw+ulmlk4KU73c8yKUrCa6ugJcZaXGKXzcVRKoa01P4JNO/qeL5qjLCcP4Rw/viYgC+kxkpRZF
	ODauOVLEcbS3v0qFPqUbH2iMZsTfl9+adnJDkQouYxJfDbzj4t81jZkFdMIGaHB7F56URofY1Kr
	aIXL5K392iT0jeuOSQf/PNa+JMMS+KyQjD2FdJozxkNjVBq91r5CKXbXo3Xw7rEIvfCwy/S7pXz
	r3nZFLgRq9CNHTYt6dM5VJPdQiW6JdYCf0kuYDI9o2GmwvpgmnCOleohVkvaIsfXTS4VFYmMpkI
	GqJq3aXdX7SM/SfIHgTnLAuPY/HdRU06xC0+bpEiQOzEmXypLNntMdWVc9jLhcWq38DMdUHFuSl
	CuDKhKNxJ4EGq4pp+x6eyJyHiuKstjpzzWNbqU6ZCy3pCn+twTsIAnc8tP6C8SH6L5pxGP4SUMJ
	OEO/oOLTIDgrPjvxYzlVR3K96GWw36ePdHJ6P1L8BM1yCWmDqyy9QbVwSZU09+NYE1V9gA==
X-Received: by 2002:a05:600d:830c:20b0:4bc:366c:3a34 with SMTP id 5b1f17b1804b1-4bdcf8a1aa7mr13714385e9.14.1797928149244;
        Tue, 22 Dec 2026 00:29:09 -0800 (PST)
Received: from fedora.sphynx-tuna.ts.net ([2a02:8308:397:e200:f9e9:8bad:f8cc:87a3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm23186865f8f.57.2026.12.22.00.29.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:29:08 -0800 (PST)
From: =?UTF-8?q?Petr=20Van=C4=9Bk?= <petr.vanek@e2b.dev>
To: Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>
Cc: Deepanshu Kartikey <kartikey406@gmail.com>,
	Arbab Haider <arbabhaider649@gmail.com>,
	Qing Zhang <diasyzhangqing@gmail.com>,
	Lingxing Guo <lingxing.guo@linux.dev>,
	linux-ext4@vger.kernel.org,
	=?UTF-8?q?Petr=20Van=C4=9Bk?= <petr.vanek@e2b.dev>,
	stable@vger.kernel.org
Subject: [PATCH v3 1/8] ext4: recompute the inode checksum after restoring inline data
Date: Tue, 22 Dec 2026 09:28:50 +0100
Message-ID: <20261222082857.734341-2-petr.vanek@e2b.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222082857.734341-1-petr.vanek@e2b.dev>
References: <20261222082857.734341-1-petr.vanek@e2b.dev>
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

ext4_restore_inline_data() recreates the system.data xattr with
ext4_create_inline_data(), which marks the inode dirty and so sets its
checksum, and only then copies the saved bytes into the raw inode with
ext4_write_inline_data().  Unless something dirties the inode again
before it is written out, the inode reaches the disk with a checksum
that does not match its contents.

Failed inline data conversions take this path, for example an mmap write
to a small inline file on a full filesystem:

  mkfs.ext4 -O inline_data /dev/vdb 64M
  mount /dev/vdb /mnt
  xfs_io -f -c "pwrite -S 0x61 0 42" /mnt/small
  xfs_io -f -c "falloc 0 64m" /mnt/fill                # ENOSPC, fs is full
  xfs_io -c "mmap -rw 0 42" -c "mwrite 0 1" /mnt/small # SIGBUS
  umount /mnt; mount /dev/vdb /mnt
  cat /mnt/small                                       # EBADMSG

The read after the remount fails with:

  [    1.203967] EXT4-fs error (device vdb): ext4_lookup:1635: inode #4097: comm cat: iget: checksum invalid

Mark the inode dirty again after ext4_write_inline_data(), so the
checksum written to disk covers the restored data.

The Fixes tag is based on code analysis: ext4_restore_inline_data() has
called ext4_create_inline_data() before ext4_write_inline_data() since
that commit.  The failure reproduces on v5.19 and later; older kernels
were not tested.

Fixes: 3c47d54170b6 ("ext4: let add_dir_entry handle inline data properly")
Cc: stable@vger.kernel.org
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Petr Vaněk <petr.vanek@e2b.dev>
---
 fs/ext4/inline.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
index acdc65ce4796..360c06441c8f 100644
--- a/fs/ext4/inline.c
+++ b/fs/ext4/inline.c
@@ -1111,6 +1111,8 @@ static void ext4_restore_inline_data(handle_t *handle, struct inode *inode,
 	}
 	ext4_write_inline_data(inode, iloc, buf, 0, inline_size);
 	ext4_set_inode_state(inode, EXT4_STATE_MAY_INLINE_DATA);
+	/* Update the inode checksum to cover the restored data. */
+	ext4_mark_inode_dirty(handle, inode);
 }
 
 struct buffer_head *ext4_inline_getblk(struct super_block *sb,
-- 
2.56.1

