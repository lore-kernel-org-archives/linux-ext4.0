Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031655;
	b=jDhpkjqUrvE9c24Ow7+FgMxqI24kQ6iMN7rkHdQDBQP43kSq1gqqdnWG2WkEMDmPw870
	 R0H1viwc/7l2N6w6XwfW6cptDUaEkHzDXMHexiCblSP2PS2SjjJaNYsHTFhCz2diFP1YT
	 /Sav3u7kpQvZoLVnDUP1CPb4w0KCtVBin8Mc1FtoP3b52GYRRsKXYsd2JhwXY3dx8W4IY
	 LyAYd9J/DQ65nLjOiOVZvPWJVim0WR3rABy/T+8PRgCryeysF1u0qADcq+b0BqYCgniL8
	 6gRH/OlEw69ZhQFdxGXS4A2R9bdqLi8pnPGh9gomQ7Tivn6nYa9fGBZooJJLcSxKxBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QP2hfkHIeBmxe2HuIWbiNf2dF05+/oNX+Pm1nCIb5Fk=;
	b=4AMC+vM8tTdynePLGM7ooYUeAd8GFtVfaCptRLAS5+R2+w2tWv4g/M+DwH6nnQmmH3aA
	 0+6aOaj8pD3lxzhoa3o8Dz65vh6jMtGfBtkao/e0aMkZCbZ+frc1MzgXJHX1YM09K5zl1
	 pTAdlx/Ysq+h6Li0E+BkfAox+sVRLk6bztbvVFUKOuCC+5y67ISLBRTu+Db3Vlxym1sfa
	 BpBWmrscqx6ur+7y2AsLnWG6hIOBwp2UT8mlS0URx31EhZvdSDWQ7cSg03ykQ0Xe2UPAl
	 A+QIJxeLlcO2nyxFbW6iA2XO9LBcoAZqXXY885RSMchRkk0dRLfJRPlvFr8j1EGIUTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=RGOAzLk3;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA57D606A32F
	for <linux-ext4@vger.kernel.org>; Mon, 30 Nov 2026 09:40:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA57D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=RGOAzLk3
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso102071695e9.1
        for <linux-ext4@vger.kernel.org>; Mon, 30 Nov 2026 01:40:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1796031653; x=1796636453; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QP2hfkHIeBmxe2HuIWbiNf2dF05+/oNX+Pm1nCIb5Fk=;
        b=RGOAzLk37tiVU7GSNbjXVo7SgTjj9KSyYSQOD0HLLEiBMg1c6xKv5fpsnkzhMlBy+P
         nPqJ9NT3y3OsuumcbT1kqPXyHecZ5pcud5xemzpGdGhSpnVQo6Cj1/0HfItJaWTp0qyr
         Vzz9PsCDYAt4wr2gpqfBWErloe2/I/KV7ds2k8LxWd3Ni93Uo8h2NcRhUc21uS3vIgLC
         bqdaoUzCSS+qTLwRGpFK9q+CVId+WUMcBx+IjYfoTibeL5Cw/nu0ulkRisk4XzoGDWyg
         gYkXaOCp/e0ogwAhzQWNEcE7eW5prpRO2wB6TzXtF6WbfgMU24coqORcdF7upPOVvao0
         XL3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796031653; x=1796636453;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QP2hfkHIeBmxe2HuIWbiNf2dF05+/oNX+Pm1nCIb5Fk=;
        b=fo7XICJ1ECYtqP5TOlPSIIYzZ3Rfbl+DIuocBGbBHzn1F7QR4AEjY1X4+hIYS+mKXq
         zdkBVEn9PfM41P02nB42+5TNlhHJoZtQFQY+HOft3W3KawDSURtf95wGeNPhpgAo5Hpr
         W2Kbve9MvOI7lei6R05tiX6sW7f5+KfTkEcOs8JNSpHRNC2DCguBrqRpR9im/ZeY/Iy/
         61xLcUBwvw8HQ0wztsOmCIOGsoCy0b3ewjk94r/dlPCnZLX7EHcsXKPFxVHOAJoo6crb
         VnmRJUXCpmjt0vu1K0XJ3WOWU5FlHqU3pgpZSUSHpSNbCgppUr7tsAlo4MEph8f09GLH
         E5yA==
X-Forwarded-Encrypted: i=1; AL+hErHksOGC//QpytSnamhzmbNKDL04ilTCeAj7b2yFiUTxe1qumDLZtMh5UahtlG8ZPUQ/UUlL5P7jFL2l@vger.kernel.org
X-Gm-Message-State: APuU4Z+eSJFP3geP7kD2lm4TgcHc+5uaXec0GGGX9ogRSZRaUPsYsJ/u
	w2w4WLyllHHOX5Awq7z2ACBETVq/9E7BgrX3dFlNfAmQ0bMPOllNKKyZ/W4uSuc5q/0=
X-Gm-Gg: AZFdTZdOfWCXmdcQuwQ5hkzYnpnNW44dbTXZ4GZWwytjRq1R3svLNhJl9o1upD70jkC
	nRtzXi/kefJil1nAGBmBCna+xJ1Ch2rNq1DpDZZBY95EuMCUnbR159fE5I7BUOYKINtajUGLON3
	iQgND2fj2+6Suu3xs6WvhKj674bq8kPizxIyNqGsOCiRRKjLyK3gZOnxI7sUOZB27frzWuJgwe7
	I3Bx+FnfhMqptzI1Oq1JKGLRijhpSUuCkVysw09U/42vhYeUZY1OnPbvucux7IDLaO7rPOCJx4E
	k5SXib/1TkqSbxgOr2KxSEpxq1MM05hRSwjHi3Zcs70e4c/JGhaKMSv/evDd9deUtQooSc7XSkh
	PflLxS+OAnc8gVc/3aJJisW1bfF/tKBO58gqhIshzI6R35/u3yDoJSUWl7exl8LmeIuFTScSik6
	43M8BmTbhnAcecHTwRq2+cNp6BBOnPOJB9UPO+Q+1OfgNccIzqYrM62ofROgefjuV5swhWyqa0r
	AQtclSpjpfaFlfn2pNH8SBkS2nKoTvwZf1nTSBKL8b3rlb7axm3n8hkoDscX3Rx8KWAeRYW3s75
	6C0TeIsh4phd0UwMIZ1KgU3kqaLNFZK7KQ+hfEw3vKRV7yAH6A==
X-Received: by 2002:a05:600d:6504:10b0:4bb:b378:a003 with SMTP id 5b1f17b1804b1-4bbb378a00bmr152219025e9.2.1796031653162;
        Mon, 30 Nov 2026 01:40:53 -0800 (PST)
Received: from fedora.sphynx-tuna.ts.net ([2001:1ae9:6617:a200:4752:c78a:bea5:1bc3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b10b2c9sm65726477f8f.31.2026.11.30.01.40.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:40:52 -0800 (PST)
From: =?UTF-8?q?Petr=20Van=C4=9Bk?= <petr.vanek@e2b.dev>
To: "Theodore Ts'o" <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>
Cc: =?UTF-8?q?Petr=20Van=C4=9Bk?= <petr.vanek@e2b.dev>,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org,
	linux-ext4@vger.kernel.org
Subject: [PATCH] ext4: retry inline data conversion on -EAGAIN
Date: Mon, 30 Nov 2026 10:40:48 +0100
Message-ID: <20261130094048.1869586-1-petr.vanek@e2b.dev>
X-Mailer: git-send-email 2.56.1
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

Commit e2c4c49dee64 ("ext4: restart handle if credits are insufficient
during allocating blocks") made ext4_block_write_begin() return -EAGAIN
when it cannot extend the handle, and taught its callers in inode.c to
retry.  ext4_convert_inline_data_to_extent() was missed and passes the
error to write(2).  It always needs the extension, because its handle is
sized before the inode has an extent tree, so with nodelalloc a write
that converts inline data fails with EAGAIN when a commit starts.

Retry on -EAGAIN like the other callers.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/linux-ext4/sashiko-outbox-236164@kernel.org/
Fixes: e2c4c49dee64 ("ext4: restart handle if credits are insufficient during allocating blocks")
Cc: stable@vger.kernel.org
---
Found while checking a review comment on "ext4: convert regular file
inline data through the page cache", which has the same gap.

Reproduced in QEMU (x86_64, 4 CPUs) on a 1k-block filesystem with a
1 MiB journal, mounted with nodelalloc: 8 threads create a file, write
42 bytes and then 300 bytes at offset 100, while another thread loops on
sync().  In each of three 20-second runs, write() failed with EAGAIN
about 300 times on e2c4c49dee64 and never on its parent.  With this
patch it never failed, and every file read back intact.  The ext4 KUnit
suite passes.

After a failed attempt the error path has already dropped the inline
data, so the retry continues from the data in folio 0, as the existing
ENOSPC retry does.

This patch was developed with the help of an AI coding assistant
(Claude Opus via OpenCode).  It analysed the bug, wrote the fix, the
changelog and the reproducer; I reviewed the change and the test
results.

 fs/ext4/inline.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
index acdc65ce4796..274cc96daec7 100644
--- a/fs/ext4/inline.c
+++ b/fs/ext4/inline.c
@@ -682,7 +682,8 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
 			ext4_orphan_del(NULL, inode);
 	}
 
-	if (ret == -ENOSPC && ext4_should_retry_alloc(inode->i_sb, &retries))
+	if (ret == -EAGAIN ||
+	    (ret == -ENOSPC && ext4_should_retry_alloc(inode->i_sb, &retries)))
 		goto retry;
 
 	if (folio)
-- 
2.56.1

