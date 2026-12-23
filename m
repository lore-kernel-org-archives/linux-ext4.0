Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798066290;
	b=K0l4RhpcTjxyIpGNYPgjooiZJY5Hv6CyrYG+mGQ4i1m5QeKk5WZUWms3BNKn7pXbGMZe
	 ca0sHH6owHzLq5IPkJF5XyavzkC238VG5Tpqe15OGL31Pl5zOTvVtY++YLjB5Wm5/4uYP
	 XO+gfmBnJ8t1rwJ7vYddlwgR9NU8w9Tu5W+vYTvAMlr43x8UrZOsKxjP2pBQEwAHp7WaA
	 vEYCuUbHf+76qafoFiD1v75DO+FUNBATrU/mSGq0OSz1VzTfj/QUmuoOgNpgSGaWG5MAc
	 fEctb8ONam+CKG9FmhUPdJYZYucSzy7fc4OkRzbyDlAdIYGMF4fxMBF/uzjWhZzHD7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q6GE/wBw4Vv4vBY53rnE4W3bKpu3YrhZyBxEDrDMBbg=;
	b=E4JX/BWT3hr/dZOKEA2AWlQ8aBUw+0W6rYUOUKVblvObTvhofiwKAR0UQ//IgYISSwBy
	 Qv/u771DAcWZieMDq8oWdcdy5HjRDSIeSIuFz1I2FB2gpO+gnuw6oJHLbo9mXUPLVqA1/
	 Ushd2gSUzThgWWy1LZBMWVpbB4BJSFgT4OdwUybOXL3nvQPWw10GxOSfazvYuZql0r0e+
	 4JEeaohb4vdXRCsALPs78vxITm1P9yB95O10hx4ei1FFkt9RzyDP5pm0Sv7gy5TWf7MUj
	 RsjsnHYEl++EW5g71lJTeV9jev/LEPn1LqV0OGWL1OQ9lhRx3Qt/V/XHvhI6xme9xOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GASEm0Yt;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 914D8606A338
	for <linux-ext4@vger.kernel.org>; Wed, 23 Dec 2026 22:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 914D8606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GASEm0Yt
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-95460a4e78cso250637285a.0
        for <linux-ext4@vger.kernel.org>; Wed, 23 Dec 2026 14:51:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798066289; x=1798671089; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q6GE/wBw4Vv4vBY53rnE4W3bKpu3YrhZyBxEDrDMBbg=;
        b=GASEm0YtYgADdy+GKiGOg3kJ4EW2LWxZQS8WU9ed4VotQaHsJj6Fq9g7LKhLLq+f19
         1eyPYiCC6G9Pr7E96OwTiPhJw0AYJGjzVQsvSwGpVZLYnIQflfOVzlrYMRvzWktNQU4/
         WFM+krkTmBd2FxF1gL4Ukb2iAcgjUgD36qy/Fpt2L6hgLZlN5+yr2+bHaD2VD7z7n7dH
         EiRAaon75HYbOELUorE8q/14Fpu7qrP5/coSNDgclzm3ugABzWQhjSU4bwxknsDzZ7qr
         tgCsvccbsy6/CtQJkNLHiH0Vv1L/k+a1E0K9Rryxk1WYgXd72yqgUdzv8wPbqHxFXjCB
         OvJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798066289; x=1798671089;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q6GE/wBw4Vv4vBY53rnE4W3bKpu3YrhZyBxEDrDMBbg=;
        b=A5nflOt8tNKI/msJhRx3lgkheZK8+YZOuVpypQuM+nHkxip9bk/977/zDTXSIVuAKW
         5vxV1EdTwJlF8WG4Sya334zx7ISHSDE9ko6ievWRhgfWvOJc75nIcOUiEAlPeSpyQECb
         v2rj5YU4AJjjSo6h2ja580SoNEJSDYyIrdOdKb9d22cDU6IDaX186cV1dK12/Em0S3HB
         vSX+G8UVU7b/y+0ss/JZxyoWQm97PeyfWA7eyxhfHP9sL5Jrh35sT8jNG9TFrHu4rV13
         7ihM9LGVzpwHriA8gs/ch25PXUfknGiXgelylb0BhtSgBq4uygCeS73wXIJ/UBTRWatM
         3SzQ==
X-Forwarded-Encrypted: i=1; AL+hErHj30zNqbRGscMRVSYvR+OAfBHD5iue1fOqtgjBW4ex0s/481pZW72WBwW9nR8lcc6JlY3g4fzDc619@vger.kernel.org
X-Gm-Message-State: AB4q+uHzEr9k7T9q73qF8iqEdIATnW0MnVeCucgtatzBIa3szOIycbxY
	EnXmhPjoibh76s4mj6+m9a40YNweJv6b43Ujoia1+tjbAMShPT/WR+Rd
X-Gm-Gg: AZFdTZfWSZLpuGnX8lBzYtp6vcDQoE9cjomOnyP8caWMG1n9tbX/kYB8ZyhlBjRzHB1
	tp0t7vvB7mQBvjrCXSMoel1Xo63V0oAAw+4Bdwgec44wRMImTQXfn4R+GfyhgqBWEwnZyP4Uewh
	d9Qov0MJB6i09oAhtesC6nAQ/tj6ycDruO9xDlay6VItEugpJ+UwWhSoAnlR/a92+vyU8PHkfw/
	yWLLi1hlW/R/Ljxjalw3qP7w2XDHKFBLdKqrOSjY6yY7MPZHZGs9ff5dIdddIm+l161E7AW7WLD
	Ec7BFchlt4ZvQoF/EdNFxesCm2CtjeV0+SY1qnSbG6Hesw19SU5zFnKxm2+ZrYdEQreanoZls6b
	xVhPRyTLOsMEI0eOC/G+zVYO6wmK6pPHUvEDqDxQzEd1wgR+56Zy/LibwWtBPgaRkRX5DasheIE
	j+0Ni7/7BYORgH5kfwB2LSnnk0kPCnCYUEKG6a9NF8JBuahEvpgxs5aepQ5n1NS6WLOFFScAwKL
	RS0u9v9vgET2jNK+OmPjRZCx55z+9ExdFbWUMXsF0DneolCZNVQFTDDDGZQ6dKASwtnXZSzR5Lu
	dnRGth9AN/k+6JQ9aVQ8QHOqRDRHWPqnVriFceENROB+zBQET/Btsk8MCh/ToahYU3DOnHOih2F
	tzk8K/9EXttTHKW54dQCaHAR9DQ==
X-Received: by 2002:a05:620a:4542:b0:939:5cd5:e243 with SMTP id af79cd13be357-95627842368mr1263202285a.6.1798066289586;
        Wed, 23 Dec 2026 14:51:29 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95246e95293sm1132335185a.12.2026.12.23.14.51.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:51:29 -0800 (PST)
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
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v2 02/10] ufs: reject directory growth beyond max file size
Date: Thu, 24 Dec 2026 01:51:13 +0300
Message-ID: <20261223225121.304-3-ndokutovich@gmail.com>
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

ufs_add_link() appends a new chunk at dir_end without checking
s_maxbytes.  With the fixed dir_pages(), at MAX_LFS_FILESIZE on 32-bit
kernels dir_pages() returns ULONG_MAX, so the "for (n = 0; n <= npages;
n++)" loop can reach the page at EOF (n == npages) and append a chunk
there.  That extends i_size past the limit; on the next call dir_pages()
wraps to 0, so the grown directory is treated as empty.

Refuse to append a chunk when it would make the directory exceed
s_maxbytes and return -ENOSPC.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/ufs/dir.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/ufs/dir.c b/fs/ufs/dir.c
index f23e607a3b2c..0d73fa9d3415 100644
--- a/fs/ufs/dir.c
+++ b/fs/ufs/dir.c
@@ -343,6 +343,10 @@ int ufs_add_link(struct dentry *dentry, struct inode *inode)
 		kaddr += folio_size(folio) - reclen;
 		while ((char *)de <= kaddr) {
 			if ((char *)de == dir_end) {
+				if (dir->i_size > dir->i_sb->s_maxbytes - chunk_size) {
+					err = -ENOSPC;
+					goto out_unlock;
+				}
 				/* We hit i_size */
 				name_len = 0;
 				rec_len = chunk_size;
-- 
2.43.0

