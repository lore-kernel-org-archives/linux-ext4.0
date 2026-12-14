Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253539;
	b=NdWH2lFCpUwDefo28UE2s/t9TfUc64UzizVOBiyOGPjQS+FeP/2czxru76OkQCj2KS3f
	 rFdO7ziTCssw0mEba63vrfA7aa4NNCRX+jX/G9gara57mhdymZ6jCAoszhULvFI2RR2Ka
	 T+8LpV8Ncgdl+mDa/R6UVCzk7cCgxYmmNxrsBRO0THiOH3ziVQ9uTd8YCZ0lVxnEnH7BX
	 7PiF3lhwjivWHg851X/AeS6/2x28wQslLU6rTiCJ9ryUKfbiSiIR/TQWGNLLzvh846Ke9
	 jcI34cK8IVs7lcGw2Z2me0ktGmhzdyLcoHF1GplHGOYI0DybsbNXjIgD19Ajz+efh2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=oFbOCM4uV4BLdXXnSdQJ6Fj+R51IPTd66wuah6w+jww=;
	b=osvrgKkb1St8f/AzcnA7boIqWz92cU1WFFZXrDFY/7Khk19NYUrViDUQaXw5mWFESesE
	 kf8Qfhafm0mAAUtqH338IqoevqNF3GecZmr+JS9GHnQa6wLqchuYxOYqlQyDGoo9uJLvg
	 CUkUeO+0lRVfLYwWDae31eeNkEIvlXPsXM1FpLJ8gD0BMu9aV5+uMUmL8xjo2yibXKTAh
	 o5iwzNvpKBKSrQK/Ll7f9B2v+NKEc+5xPuypqKY+GqZQCA4CPpu7ZFOvZES8BsJyUS60u
	 t8fEoOT+dUHBHj6z4sHl/YYqIe+5eSiM5UGgFtvCEGaAty1FsN3HSRpHKkIV9djxhpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=R+4cNRfR;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E52DC606A31D
	for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 13:05:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E52DC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=R+4cNRfR
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so17935825e9.1
        for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 05:05:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1797253537; x=1797858337; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oFbOCM4uV4BLdXXnSdQJ6Fj+R51IPTd66wuah6w+jww=;
        b=R+4cNRfRi5HbZgtzyL43408pDu9okIxPEKZ18HGrl2hkUSzEdCIP/JRBjsNacV+fr9
         tBG/dp1WTUqocx2ZyXZIrYf1UJECNJtl/0KQHjW/UVxudHI04DOZpwdmyi0Tvn02qdk6
         lpECos6U5tVBRSvMCT+8opQGBY3A90bWBERwDafjQsKDasrPXgrBPtyOs0xthPJVH+XP
         aPQwgHBQHErOsNp0trYlMZCPoGZ9vxNTD+eY3ruufBxrto7u5yIQ4LCP+ChzVYUVjXbp
         s4cOo6fH3y0jjQ/r29t1Bwb1cuV+4O43LLkpgxsSN4IEFAhMc4g7MI5I8Gz0KPsGnnYo
         LWkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253537; x=1797858337;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oFbOCM4uV4BLdXXnSdQJ6Fj+R51IPTd66wuah6w+jww=;
        b=qaKn4d0Xg+HlSV061IcghzyoHvFw3YeHBA8gqfS4b0q8QxBxzHYfvnK2Hs6WJv+ZkA
         XTca2qfobEwKHFArg2uRxbfCobd19A2CS5sg4LkIBIVlZiUwA3i/yTipUpsGNQ27WpWs
         D+VfXRYMkksiTCvwoYZ4mFBoMRtRSOlblB4rKvEhe1AfcK/QI3hWH5ym+dEg2NgNMant
         nnFSiKIdW9FV1QKAo7lXoSINQuI+h4kX21eIRjXuN4mScVkY3MBEe1vwRRBjT9j8cQDq
         2k1vEJn9Fx9WMCuDSPWDyjg8Va3w3iwRd935KDnGK04bF64qGI7R8d+4mZsFQp+JMkkq
         TOxw==
X-Forwarded-Encrypted: i=1; AL+hErG0jHapRsWES9oJJiK17td4WFEVbS5i8xz8zIRdyfLvJ3OswhUngAsrgLsHmocCmcS6Au+yB2TFAJXW@vger.kernel.org
X-Gm-Message-State: APuU4Z+3Fbf5t8+cSj00+FfZYoIoh75xvH3ZojMNb/9YIv1xKoHlYt61
	GU68zt7g01qDIfB04LWtVRlirMBRLeJVPrF5ubcjuTdDnQ7KlDMwA+MQuaoaYSI/o7k=
X-Gm-Gg: AZFdTZe5dOWJcu1r3aNRrKb7AVaTZhw1Z7GMGmDGmqBynw6iywVEYQyDM446tlOJK4a
	v09JyJXWvWhJyUS/4s8UemxQE4yRrrZ4LNXgFK+UJfOQ3M9BUDwMghSPGP+/dPodYHPdGWP7L+E
	txKaa7Cge6vk3qkSiP+srVHRdqD27IFESHC+PSSntzkk9l2DriX4sWfBhBMyGVjgEJwHbH3udo4
	vMXnz6hL8Ah5xKDWgCjOxxSrrI3szzlgGx7sk+K4MkAGaibY150raPre55yEPgbANWblwL7tbOL
	Az6V/vsi6wvtbggJSyZnT3iW10owO4tPJeKtTW5G2blIyQ53k4ZBxfKmtTjgnWV+RQ9zS5c38Dv
	JCrE/by1hwB1oxzAZ0/FZEcMpZzHmOCrfY4ZwWPRuinxclUu39D1RIJZJRJPg7A3CSCaoLcSmyC
	dG2RXeloF5PSYBY5TanrIeskrAPr5GMSo5EejmNbGRSeKDfgVR+LoTOkk4jLZOq/4kngXLLUFh6
	kkqxLdYTteS0SnmJZ2bE86BP8fCd4HYU6kxjh2YqsGdFp6EhbqkUCGyF6dEBcyozeXkV3S39sle
	96BQ9P1N4Y59hMGbKUH6JCEw
X-Received: by 2002:a05:600d:82f1:b0:4bc:2434:ccba with SMTP id 5b1f17b1804b1-4bc36876038mr112048455e9.5.1797253536968;
        Mon, 14 Dec 2026 05:05:36 -0800 (PST)
Received: from fedora ([2001:1ae9:6617:a200:4752:c78a:bea5:1bc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd819962f1sm74423195e9.4.2026.12.14.05.05.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:05:36 -0800 (PST)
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
	linux-ext4@vger.kernel.org,
	=?UTF-8?q?Petr=20Van=C4=9Bk?= <petr.vanek@e2b.dev>,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH v2 4/8] ext4: retry inline data conversion on -EAGAIN
Date: Mon, 14 Dec 2026 14:05:22 +0100
Message-ID: <20261214130526.1892040-5-petr.vanek@e2b.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214130526.1892040-1-petr.vanek@e2b.dev>
References: <20261214130526.1892040-1-petr.vanek@e2b.dev>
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

Commit e2c4c49dee64 ("ext4: restart handle if credits are insufficient
during allocating blocks") made ext4_block_write_begin() return -EAGAIN
when it cannot extend the handle, and taught its callers in inode.c to
retry.  ext4_convert_inline_data_to_extent() was missed and passes the
error to write(2).  It always needs the extension, because its handle is
sized before the inode has an extent tree, so with nodelalloc a write
that converts inline data fails with EAGAIN when a commit starts.

Retry on -EAGAIN like the other callers.  The previous patch restores
the inline data when mapping block 0 fails, so the retry converts it
again.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/linux-ext4/sashiko-outbox-236164@kernel.org/
Fixes: e2c4c49dee64 ("ext4: restart handle if credits are insufficient during allocating blocks")
Cc: stable@vger.kernel.org
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Petr Vaněk <petr.vanek@e2b.dev>
---
The diff is unchanged from the standalone posting that Jan reviewed;
the changelog gains the sentence about the previous patch.
https://lore.kernel.org/linux-ext4/20261130094048.1869586-1-petr.vanek@e2b.dev/

 fs/ext4/inline.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
index c94bfebdb877..7a0a18efb753 100644
--- a/fs/ext4/inline.c
+++ b/fs/ext4/inline.c
@@ -704,7 +704,8 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
 		buf = NULL;
 	}
 
-	if (ret == -ENOSPC && ext4_should_retry_alloc(inode->i_sb, &retries))
+	if (ret == -EAGAIN ||
+	    (ret == -ENOSPC && ext4_should_retry_alloc(inode->i_sb, &retries)))
 		goto retry;
 
 	if (folio)
-- 
2.56.1

