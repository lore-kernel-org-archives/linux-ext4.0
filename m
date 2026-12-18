Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617407;
	b=ka8nZgPUog9elJevhcbODB8Zsc8pjk6Kxri1T8E6W6g3LUdblFDNpHefuk1tCa9StUD1
	 aG8fFPi5s/oo807LviVsK0HSQsuHbXnxffSuTB39xJ9s0ROQpFaIihyJroBQ6PXKihZMx
	 sv90T/lex22rzul1SGMxegiuflqRg3BaJm7l2oqvF2Nfx2o8EptibMZ1pgKIBa8RUMAvv
	 yGuu9143ib6KWyAGwIc5XglZqHDkOYDPHvyk2jmUp0HOmS6uEYIqMjwcrdU9Uo1ltjULp
	 kwan9aID8U3ISAKK7zmmQegXzgDX/jZvrj5b9GEH09VSk3iWDJdDiQ/t/2SIH+ibatA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GnnnRg0kD6zxIphxiKX6eHx0VIKNKe9mHQt4afZZcj8=;
	b=ELkaD4dnwlI2HVF7qMUbL8JNjZNqrsVBiu/ZKnaxOgtRr7co/LzAuXMXQVKBUN08cyQi
	 454OovnZZ1lBM3kYsqC5Qp7c44FKZzk3PZ3ddxEHgN2LItfqEq7FXKW7S53S1UNs7kSUw
	 MY9GeUBIIRXw8jSjgNKGDPyMyoK5AJuNHXxsScgS9HnfTKvDGuJH6bjRV96+f0FsVtjiT
	 NVps1X2Pks1mJFgfsNNsMO+hYESbMF9FZn4x2wzYElvvyBvUAmWEpGX+6v8AhIyNe2hj4
	 npnf2f9H6L1R2vifMUO7IoCx5Fd6c2/pbMz1wfcnLBNqbFMiHJSYl9uUdLCkKJ8J5Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FaXzgQ2C;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D05C6606A33F
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 18:10:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D05C6606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FaXzgQ2C
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-943e8d35f74so237657485a.0
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 10:10:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617406; x=1798222206; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GnnnRg0kD6zxIphxiKX6eHx0VIKNKe9mHQt4afZZcj8=;
        b=FaXzgQ2CL7Sahd9neDUMgMZW8QDGcLdpKwYM/OnAJtQOdvsLSl4X70nusT2vyG4edW
         urkgvEqB4lS8EzFvqnWMl8jTxwYb4zkZrhc3nJpLeWjVUowY3sFWO7ULNxS19yo5gZUF
         3yOe4EWbABo2Dx5NBQmEWXqEKw1VTIoQNYqkSugGeqVlr2qXwBOO/G3nsDibZmS4Fwa7
         Ml78JP1FQYri4HPUem7UKHfeysai40VMxGYRv/UToOJEixjAfqxpLj0tooi+mTNEL97C
         MrU4xfADJuOYcQtglSSYm8IaiEK4Ct+hnFcMdNgeOWG9czmGZEi5QXXQSGfRf6lXOz48
         4enw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617406; x=1798222206;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GnnnRg0kD6zxIphxiKX6eHx0VIKNKe9mHQt4afZZcj8=;
        b=Swky7mMYY6Rq/0Ix5c9Pxr1x/9+l/Exojo0QhArD5swSQdhQWnu9zcISJpXvlRHuTL
         MspjoWTYbVsH3eqHOzV0BM9Vs7s/pnnQq5r7ua40NVRfFsRQFDfm9d3q6qhPksFDzO6U
         8qk8EJXwYyZ3a4CvFPrJWKNUqGSPZc2/xU7+bgV8hiSm1Xeeod+nFshspvVWDU2HinCA
         leeYHLIEX9xC9EMLgqcfYUri7rZ+9gqz57vI0MrapI30sqLs9Jt9Y1qfKHEg7Ud9f7a9
         aniKaFlMKHGRwfuJQfRuV+gQtJ1FHmutWE4DyDLhghid5I+Am8OwOwVVHiPJFPlgLF5b
         BwHg==
X-Forwarded-Encrypted: i=1; AL+hErG5GBkJrOOd0D0ybSTkQSkK/e5Hr6+oa++PmBpFLP2LAipqoP8CvBBPuOa6IFa4lCp3iU63fm/huFhi@vger.kernel.org
X-Gm-Message-State: AB4q+uFI2Sn0XnhtyiUUaxdaCxQ7SaXfVR8jG3GS96ZryYqczJTs88ix
	Jmpms8d7ABVYFXIQpOoJbSV5yJfL4UEzj0hvHGBfivm+X6tGAkIYeBBF
X-Gm-Gg: AZFdTZeRh1FhTb8sIJyR6LKgLQshahVLKP7htHLjzBbahB67joy4HPLq0ycdi7Cewpv
	5n/lD+4+C6fDrp9PrP15cwWnqhDxbfIdS9l4cpjunhh3OaL8yGnauuF12+WWVROSTiZzMkVjUIU
	MyS3hjiQyAfr2QiQlsMeWh4L8NvFZSkkl+RGncfI8KzAnP2nIWetTujPvuxDGtFTAhHUru3SEXV
	/5o0ZifUyybr3xPuP79zL9HPxuOB70UnFQNRo9q2o06VbvMn3Ab7KojHrQDdp3mRHm9L1dJZ7W9
	sjaae6C48ZUuScQ+iR2jYmopYiUgICJ6cI8ztJSc7c4peBSHbvhLNxq6MwNq4Z1bQrtESevC1Ad
	fHX85c6JgmQCFxbwd9sihd8r9k0seTQeUnIBoDuYhaG15p7eV2QdIBkR86TlutGdADQJ49v1DH3
	K7SBp0KBpTJ8BReoR58zG0sL7Gxxjw3fqeT7qExGfPC6SUOehbSE9dyOqNnhMaWXgNu5Z7iCpsd
	JfB55mf2M8GzIkN4ibP4EGzaArBwyWZxg1hoVj3Gl5SNP+sJgaI8sd1IQmPYuNK01hi4wTkpsOq
	JSHy93Z/Vo2l5L+8cHmQUgr4TOVP30LaH+OzK8nw7wTX08S7W/vQ9KUXorx+3Me5gcE6rstMdPc
	4YxSw4/OE/YXg4zRXFElopSAJag==
X-Received: by 2002:a05:620a:3186:b0:94c:6567:1f8f with SMTP id af79cd13be357-9504b60b435mr624713285a.4.1797617405659;
        Fri, 18 Dec 2026 10:10:05 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f174353sm709182285a.41.2026.12.18.10.10.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:10:05 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Jan Kara <jack@suse.cz>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Al Viro <viro@zeniv.linux.org.uk>,
	Matthew Wilcox <willy@infradead.org>
Cc: linux-nilfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 5/6] qnx6: fix 32-bit directory page offset arithmetic
Date: Fri, 18 Dec 2026 21:09:45 +0300
Message-ID: <20261218180946.77-6-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218180946.77-1-ndokutovich@gmail.com>
References: <20261218180946.77-1-ndokutovich@gmail.com>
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

Use loff_t for the last-entry calculation with a 64-bit page offset and
cast n before shifting the readdir position.

Fixes: 5d026c724220 ("fs: initial qnx6fs addition")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/qnx6/dir.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/fs/qnx6/dir.c b/fs/qnx6/dir.c
index 56bbaffe4b44..165a41351d55 100644
--- a/fs/qnx6/dir.c
+++ b/fs/qnx6/dir.c
@@ -38,8 +38,11 @@ static void *qnx6_get_folio(struct inode *dir, unsigned long n,
 
 static unsigned last_entry(struct inode *inode, unsigned long page_nr)
 {
-	unsigned long last_byte = inode->i_size;
-	last_byte -= page_nr << PAGE_SHIFT;
+	loff_t last_byte = inode->i_size;
+
+	last_byte -= (loff_t)page_nr << PAGE_SHIFT;
+	if (last_byte <= 0)
+		return 0;
 	if (last_byte > PAGE_SIZE)
 		last_byte = PAGE_SIZE;
 	return last_byte / QNX6_DIR_ENTRY_SIZE;
@@ -136,7 +139,7 @@ static int qnx6_readdir(struct file *file, struct dir_context *ctx)
 
 		if (IS_ERR(kaddr)) {
 			pr_err("%s(): read failed\n", __func__);
-			ctx->pos = (n + 1) << PAGE_SHIFT;
+			ctx->pos = ((loff_t)n + 1) << PAGE_SHIFT;
 			return PTR_ERR(kaddr);
 		}
 		de = (struct qnx6_dir_entry *)kaddr + offset;
-- 
2.43.0

