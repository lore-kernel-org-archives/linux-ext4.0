Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617404;
	b=E7yq12iRLMtLATERhzGvTyv2LRmgk0C770QsUTB3nrzCN4ODl57BBKZjhF1tzCUkQbWv
	 FPKY9peP1MNhARaTOZBNCqe0k0bKJfSh21XqeWEcK/hNan7VC3JHPq/lmXeE9Vrv/kEJg
	 NrNaAcGtRGG2VxXKq1HeTuWg14dPPHAyC2oXQNxYswSq2jZAxCi0481XEeeqnPG1X1Bab
	 0GB2YZlBStAKsc9ZRzMdYRH6p9PgxvnNsbb+Gt6qioLKMNxiyRsl9Ps7wyjLwSczsN4Eu
	 XH0Yvfk9O8QfnZihxumMCafpXaeXnVKthEY6ZsGX+CTmG3eON3T4iy7GvrefTlDN88g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HNpR4cQ+SfalxcmjI7xYwdzjilhLMfo25QZpyApIBjA=;
	b=cDAOZAfy4lskNf2r9d+NPKsurPsm8LSbEaK9yDur1Vm2F2n6HJIufnGXhxGhv/Clkrrc
	 BCnZIvIhxYmRSeYLUF/qyTy4AG0uuKE+xJJpfaqS1lCd2KRdPayQFhP7fx28MCd139IMt
	 DelhOSjS2WBjSM9TWdEAnfNaxl3oAXtvcnuD0sFZRPTVA2+sqWtoHsMSFM6s6O3JlFpzU
	 xetNYYWdbkx+A/RMcR5zySShTq6va1RFw7ghKyuCxoKDSLWMnZc8wt6to+FmmUzNx3SCc
	 3zqWzpIW79Ymmhr2ZipJGq4ZMITYLdnPTTFjZDURMffQ8bkmB43ff1jLXqqtNKLi9BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vRdf22Y/";
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33E2F606A33A
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 18:10:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33E2F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vRdf22Y/
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-56026665960so28583101cf.2
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 10:10:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617402; x=1798222202; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HNpR4cQ+SfalxcmjI7xYwdzjilhLMfo25QZpyApIBjA=;
        b=vRdf22Y/VIoNVZszBBdsKgrSN/TnLGxd7PW1b1iqtGVt+Kyb+iqBH3eufbSz/wdITj
         xrUa1iEn1ZsaRsr60yRdaGA/n2RO+hB7zaCtdG5UB0wJD6HPkTptzeZ2InCbiFctwnsD
         mn+Yt4G3xD5K3Y4iaKRL/lkAM7L+NFIWacbgZfCN1mkvui3zmzQ3fng28IOJQN4YXnFX
         L9BXyU5Y/UPfBjW47kr5l5FynQYiuYZc+J77ZJ3U8tmbsIpdr6oBhJJXB9ZGQpwN88Ky
         9NdB9AogNNaPOJnwTTXKH85maqSGGIXf3A/ATDOURwhAAyWAeuphAiY91VPtT7rmLc+k
         h9fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617402; x=1798222202;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HNpR4cQ+SfalxcmjI7xYwdzjilhLMfo25QZpyApIBjA=;
        b=uJaR8G9xMflaltLSNe1n8RmLXShiMAauCmH8i237F3L9YBDQzfqc/9oByaZ/S75Seg
         3NOfh0U7Psf8FBRATraXt3RbqtJqoVG5OHdZYp/CXesjbzS8YmWDS3ZISFxRuLXy/p1A
         uYWL3lDNAREugRi0M8pxRMQL0LzWOEfAqOczNHWsAZag5olONykXjc4K9Y6JH6XPtF1j
         zDJkROGzqQ/MYPJvxltX1LExlfX+sNq+JgDITIFLtacOD+QypF/h/z3CsM8xDWN6dvrD
         khWruVMOcSRA2joqm6ZMwlkEzUmZaF1sYD7JzZjewFTktJc9SHllxiF/hsT2jXg+C+BY
         FjLw==
X-Forwarded-Encrypted: i=1; AL+hErEqTogu6sawXgjLBw09Mc4x5o3bazgtwCSn88j+yzyDMvrC5j83bTGxd2v3ObcVOCN35f9q4hMTdLx9@vger.kernel.org
X-Gm-Message-State: AB4q+uGDkEWSxrIty9b6nJVaV8JagekLoZApNSmoCLogMKHwhF7P8rLI
	tB9Uina1CZaYgEHdV/eRmFimDbb3pAwSdkwIsijSnh1tFPw2gZb5VD1y
X-Gm-Gg: AZFdTZfnVkMYs4H2fGDwHcnL8n78FT8KrBmJECwqJsowNvdiPc7riZiaGjEVbH/vLQ8
	MN0FuudGruqYCOpP+QqGG4aUrOCMUbwcAS/zbMra1xEpjpDPgbclsw2rmAQBJUpq1mn7BpofaK/
	CMNljlq9N4ceGEHgZHkG8jrCznEOHlQ8EtANrBjNB1rAAAhhroIeqBX/ywOrk9ima4Zd+oWFmb2
	OIFQzQQVMlr8J2I06rh1Li9EjrXMwUDGZ+d/juO5AAsVrzHwu7RzbAxuIowvp3ptXUu5d2ScfS/
	mt+qLO/Hzz8qkG6/ibzAumUO2kR9nmEZMAyijgvtcoVnr0wv9QHvFq5R/8S9G/u86jEuJnm7iLT
	NBVQ0A2Xm07uLcSkfyNiYOu/gdaV+qfthcjh2nehN03MZ0HKEywo+M6fe4Wp5MdSHMjmOk/h1yX
	pUg4vFl0Q+UGSzag2WqUe+zqcPW4uhKtI1CYXSIGmjjbKyg97hfqrYXL8lQ4i30lJl3Ko5AEu6B
	djHoxQMZ6FUUNv3b8PeavZymrFEqur/N34rQ8mp9L0ENv8gOiABcL/9Q2YuMIfdzoP5X9J0RJrA
	7co9nCr3/HNe81sY6m2Zchl7Su/WVtwt4nVZ7taQzHDD2OSa510qs2mSmrk3cghtbkmQJfmC7Vf
	FHobeViRPPEXAZD3zTxP//76Yvw==
X-Received: by 2002:a05:622a:413:b0:560:2e99:1d92 with SMTP id d75a77b69052e-560508e452bmr117358141cf.1.1797617402178;
        Fri, 18 Dec 2026 10:10:02 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09cb26sm75726571cf.13.2026.12.18.10.10.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:10:01 -0800 (PST)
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
Subject: [PATCH 4/6] ext2: reject directory growth beyond 32-bit size limit
Date: Fri, 18 Dec 2026 21:09:44 +0300
Message-ID: <20261218180946.77-5-ndokutovich@gmail.com>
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

ext2 directory inodes store i_size in the 32-bit raw_inode->i_size
field; the high 32 bits (i_size_high) are only used for regular files.
Growing a directory to 4 GiB sets the in-memory i_size to 4 GiB, but
writing the inode back stores zero and the directory appears empty after
eviction or remount.

This is already reachable on 64-bit kernels, and on 32-bit kernels with
page-sized blocks.  The fixed directory page arithmetic also lets 32-bit
kernels with sub-page blocks grow a directory up to 4 GiB.  Refuse to
append a new chunk when it would make the directory size exceed U32_MAX
and return -ENOSPC.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/ext2/dir.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/ext2/dir.c b/fs/ext2/dir.c
index 7bb97035a895..a20522ade0b3 100644
--- a/fs/ext2/dir.c
+++ b/fs/ext2/dir.c
@@ -511,6 +511,10 @@ int ext2_add_link (struct dentry *dentry, struct inode *inode)
 		kaddr += folio_size(folio) - reclen;
 		while ((char *)de <= kaddr) {
 			if ((char *)de == dir_end) {
+				if (dir->i_size + chunk_size > U32_MAX) {
+					err = -ENOSPC;
+					goto out_unlock;
+				}
 				/* We hit i_size */
 				name_len = 0;
 				rec_len = chunk_size;
-- 
2.43.0

