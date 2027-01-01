Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798816251;
	b=LJTR6XyvIlcXeVQnZv/Mk4i37WTNQWLfGPARjrKp+62H4akyxCLDr6Y4UAT4pMA5MbL6
	 CPiEX5TYVVCQ/OazxMHkw7/hMsWHwhe+xs0KPQ/ubsGrE33Y4+7q9ftlCpw4xx6YN1WhR
	 3QmgnGyXDSJw5UGnYGWnyxqNOzqiX2/AZ5atmgdLwkfyf8Ruo/7j1eoerOZ7FmuzEbIb5
	 shqfTNr0cczGXb89bmZtwxNbBIvU1CUbfLNtqWcM8LiBR6YG7t//1oxgbevEd735iffs8
	 DCcVGeUSaOKMUI7h0UgHbXk/J3UWf+Z3iRwCixrMuTsyb8BwXiD2eXBzasajLt23oag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798816251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=YZMT1naIMfWOs2T9uqExioJ608DCSshat67tSdlIO10=;
	b=rUMynLMm/dfifhgstwl/QEdT6BGiu4/9MKdmITDcvdxaUzm88FPgAFRxd6E7ycYFXnIX
	 Pf9tkUYV0oW1sr70hFgxtAMCgwB2BVnCQz2xDS8UEED4GHDiHxlm/J9e+r87tGAiH6GTe
	 jCeYWZ/ST2K/mCzNThLKEMlkroNN2VZfejCGtr+UYHeMJi8MATzK3CKP7DRgTnIMURV9O
	 gYb2rja+p5FOEeoD0lGwaNm2PcxX/Nvz0it3AWookjDQSsIuFIXE20GvH1ej+dKwDahfK
	 X1xUsRr9fjOucjMo+J8bWywHOiHjK1hEPLtKLJOXAc+LH5rTiAEIZ+ZRPCQG9TAZQjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=DXvDscrM;
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FF00606A68A
	for <linux-ext4@vger.kernel.org>; Fri,  1 Jan 2027 15:10:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FF00606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=DXvDscrM
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c5c2755cafso6212336e87.1
        for <linux-ext4@vger.kernel.org>; Fri, 01 Jan 2027 07:10:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1798816249; x=1799421049; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YZMT1naIMfWOs2T9uqExioJ608DCSshat67tSdlIO10=;
        b=DXvDscrMkHKQiQk+IbnOHZlRqIifDxCQjcWpccB/MDiRdo8fGYOGNEwCBZPkfpDYY0
         +w4lDiRAQKaHf5TiBdtPfyZZxcXXeinm+Iimw5g04Rut4YfFmxdZwAZwmXPC2hvVDefp
         9oBxYhTjhfzA3TuCOGEc33cDweDNohw8ueFwRyM49ewq/Aj5kv8GM1anPG/TpAdo50+f
         E5ms5TjUAILu0bQpTgAdoYCYCKz95OvA5YxdUR9Ckn+m3GNFbZw8WuFxEo/dwhlK8+zI
         UHk4mUFCJpzoKK0GMb6wjnZzzPe2eK5i7honz0rXIHhlh2KEWc5ebozln43gx2UiDy4a
         /2yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798816249; x=1799421049;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YZMT1naIMfWOs2T9uqExioJ608DCSshat67tSdlIO10=;
        b=j7in1bt+zrAspcykJgpSEml3XyoMkpfvZEqf4JaNSIjmKOzy1aILzSEdq0jO82wAZc
         vbl32kIcvd1wFwKbvMgYKv7YUiJdPQIcJ2/wqy1Y46F88qKxKRPRuy+w3DYd280ULqbt
         vxxSPIEM1FH/TW5mXKDC39SSaAgJsl+nQty4SWmtzFRbUoBaffdIj6XcrB6ccA4Jql8h
         9dbl9oU6nn6sZS+VRwYgA1jpfvTXwFtLSGgTjgu2ngp7Z0aq0cQV6mYws+W7OcNtNv5S
         ZwO32fuSzltTFZjUApEINRfVavdIYvhYwZpuXpCxDgSLC/ao4rReafKi+0HWhDrr/+lC
         lWNQ==
X-Forwarded-Encrypted: i=1; AL+hErHfSV5ZgS6qNdxANEF2KtSOM4gi0vZYNFvYCP8MOskSiga7rE1DKZmY2X+ru3C4i/I0scr1YI2HmUv8@vger.kernel.org
X-Gm-Message-State: AB4q+uFyRcmngjdDUAbqvAnM+4yfu3ZMNPTr/epQWEsYGWJ1REfmlKWM
	IZIs5eB4doUSe0YQNajnmxgQPpQkJqLQ/dKYZpklVhyte7V2weDTB2+mfnOw8aSYmyY=
X-Gm-Gg: AZFdTZfld3Irmv/3JRcZZRjJBZbhJKuFoRzANneJnL6HbEQostQaHz041Kqq8ifzVul
	JbVzm309njLXYBHweMy1GD7XIm0iGG/Gt2BjmzY3cs388dDIp2tij6BoCy25hsRgAIYBCRFEJeE
	MUQY1zMT12RstdtlSwqHEcZkS3U9phjBHuNHzsO1Jlzzsunbn2/VGQnVyhnS/PYldT1z1ywMXV/
	m+1HrWLLPA6Y3G0fsrDFuY0I/gxV+k6en3A1yarYjBdh3QE/WcE3TMU2093hKnQIot9lfwrLycu
	5cjTqPe53CGM9aRV8mhsTXUzLoZA4du8a+FRvBBS063Z25d5xITnn56wcXcRRtxXWZ3p2bOlz9M
	AavUmciWEIJKjMYMEBG4GKEvBaFvaAqXdFQcDfy4wGSp60uHYSUrsiDHgG5kkfhRbxjLCaQ51wv
	A0sLU9tlySj32jWDB1tWiR9X7J4AHgRgqixHRvK1zBHt+ErJuncEqE6flEV0vbi2qKymGVMyoXU
	0DgbM5bd7QLy3e6Xu0iV81ha42kvTI92UF1BVFuIhUHlJZOgbKisbqyw1GdnD/0ifuB5R5MjoXW
	2jVog+l2dPtnBZblqwbkqS7tpGAAAXTLvsrtI/21Ya/Q4juyEDWGQH8bCFQz9aVOBRaGUCjIfuZ
	COni29w==
X-Received: by 2002:a05:6512:10d6:b0:5c5:cf2f:8551 with SMTP id 2adb3069b0e04-5c5cf2f861fmr5079815e87.8.1798816249129;
        Fri, 01 Jan 2027 07:10:49 -0800 (PST)
Received: from fedora.sphynx-tuna.ts.net (nat-86g.starnet.cz. [109.164.54.86])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c78d485f23sm78842e87.8.2027.01.01.07.10.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:10:48 -0800 (PST)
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
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH v4 4/9] ext4: restore inline data when converting it to an extent fails
Date: Fri,  1 Jan 2027 16:10:27 +0100
Message-ID: <20270101151032.1913906-5-petr.vanek@e2b.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101151032.1913906-1-petr.vanek@e2b.dev>
References: <20270101151032.1913906-1-petr.vanek@e2b.dev>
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

ext4_convert_inline_data_to_extent() drops the inline data before it
maps block 0.  If mapping fails, it truncates the file, but by then the
old bytes are only in the clean folio 0.  A write that starts past
block 0 never maps or dirties block 0, so once the folio is reclaimed
the file's old data is gone.

On a nodelalloc mount this happens whenever such a write fails with
-ENOSPC on a full filesystem:

  mkfs.ext4 -O inline_data /dev/vdb 64M
  mount -o nodelalloc /dev/vdb /mnt
  xfs_io -f -c "pwrite -S 0x61 0 42" /mnt/small
  xfs_io -f -c "falloc 0 64m" /mnt/fill            # ENOSPC, fs is full
  xfs_io -c "pwrite -S 0x62 4096 4096" /mnt/small  # ENOSPC
  umount /mnt; mount -o nodelalloc /dev/vdb /mnt
  od -c /mnt/small                                 # 42 zero bytes, not 'a'

Restore the inline data from folio 0 when mapping block 0 fails.  The
folio is up to date and locked, and a failed mapping leaves it intact.
The -ENOSPC retry then finds the inline data again and converts it
properly, and the truncate that follows has no block to remove.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/linux-ext4/sashiko-outbox-240817@kernel.org/
Fixes: f19d5870cbf7 ("ext4: add normal write support for inline data")
Cc: stable@vger.kernel.org
Signed-off-by: Petr Vaněk <petr.vanek@e2b.dev>
---
 fs/ext4/inline.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
index 9ea12485d52b1..6d67fe39ab03e 100644
--- a/fs/ext4/inline.c
+++ b/fs/ext4/inline.c
@@ -24,6 +24,9 @@
 
 static int ext4_da_convert_inline_data_to_extent(struct address_space *mapping,
 						 struct inode *inode);
+static void ext4_restore_inline_data(handle_t *handle, struct inode *inode,
+				     struct ext4_iloc *iloc,
+				     void *buf, int inline_size);
 
 static int ext4_get_inline_size(struct inode *inode)
 {
@@ -680,6 +683,17 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
 	} else
 		ret = ext4_block_write_begin(handle, folio, from, to,
 					     ext4_get_block);
+	/*
+	 * Block 0 is not mapped, so put the inline data back from the folio:
+	 * a retry would find nothing to convert, and the data would survive
+	 * only in the clean folio.
+	 */
+	if (ret) {
+		void *kaddr = kmap_local_folio(folio, 0);
+
+		ext4_restore_inline_data(handle, inode, &iloc, kaddr, to);
+		kunmap_local(kaddr);
+	}
 	clear_buffer_new(folio_buffers(folio));
 
 	if (!ret && ext4_should_journal_data(inode)) {
-- 
2.56.1

