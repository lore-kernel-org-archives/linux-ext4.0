Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928154;
	b=YuHe0vKEjaUFtJkJupGEXdkFQ/GGFB4F43DbQS9jr646Kq95xQo/tDRvST7eM55TXiPE
	 8FxO94SHpm9QgT7awntKsKVZ9VeZNpjLBgAiG2ZR7NbLO+6l1OLc4244epfjqvole5Iym
	 dPyscTuvF/mKlxtgkcWWVDFD0gtdai1RrgP9E4VBOnGBuI8mdIct/ANgolNzBLaWy4TcK
	 95p84MJ5bgQ8j9l5cs1OGGN6ZfE+eNcyX1A6NzL6iQHtroEZGzg3P8EXyhBgKR7KXUbMZ
	 MMwPvmjD7073J0YTIpv9tnjVVHCovbffQY+ISa5TZiS3g5fPbubMP+eD+k3hnvoXEDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cschV6And1ixLxL1xoAoierB/pL02RjarKV54nZjTcE=;
	b=Y1ZdwPhSp8zsW9Y0tIj3D8ujjlUMue62lrvaqkfXaX9AEgrXHMnyPekwDLlO0rnb/b6x
	 B3MilK4rMPu7ZkIQuVADH3ZtWZmGNUt4/GHz+GRv7PflJp93/SroxmFesRtmu6CuFldeJ
	 F2q7SNHHxQ18UVd66Fc8nwII2PhP7yAH/odkLMX9OnL+YLVC3fQlChGG4uAde94N6do2R
	 seinqf6ua6uwEWIjqb32q8KbtZlXWwndWvyTLdewQwqaNNmUyv0/XOzDbmoXAonpc5FCN
	 2VoFuZ+Ut0yoaLpLo6ebVJMttvhFQbnSL5AMocpp3zjIKkdhj9ye9VLaahXti1amTUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=BrF71h9T;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64D3B606A334
	for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 08:29:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64D3B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=BrF71h9T
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so257469f8f.1
        for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 00:29:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1797928152; x=1798532952; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cschV6And1ixLxL1xoAoierB/pL02RjarKV54nZjTcE=;
        b=BrF71h9TlUBg7OIz/H2it6qiXSrAdLfhaoxhJLIRLw1mq2B3NU6EeRRmeftjxQ2KX2
         NKKK/wi5fg4yCsUNr3yy7QEbEFaTbEwz41whxLGthgCmDEnt7SRDherjOWvrqD9DThl1
         h475FcDhvgVeCo6SUMKLeX3yBjF+fz0HzGV/0AKiI9P830gclnEAPnubv8s+ynjP8TKm
         RyYxCAqpoNDdCNgpnplQUerOhms2F3p9uy8BzeDD7DmW2TcBvchYZu8aK1V+2NSmnYwj
         7QIB8QQBy7HEfNHptniF3gsLeyofzjj4ljqIZ7GIMEQVDVBCsbl4e5mysD02uOsen9+w
         Asgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797928152; x=1798532952;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cschV6And1ixLxL1xoAoierB/pL02RjarKV54nZjTcE=;
        b=p6JPvi4+PnwUnlWHQZHlpoJ1UA7wCX9AJOlzFOM3knqXvXKa7mEj6LbJwaWp9RDJod
         V2DSdHsROiqEWFjM6OD2Cpqc+CvVnEJBndFPq7PwsT4RbD8J1S5bwzNrpLwFzp0UJ4L0
         chfe25ZBzcr8gjrxrQjkSTkBUrOGA1bjOIA7jyBcmFW9SuLS9oZP8DjYy2Crp5ZaI+nL
         5QkPLe9gUlIjzjvYq8xCKnE6YFPAnyrhYU3LcYGhAwBagl8cx41qPamrvdvgEeHoVCN/
         1/YInSx1K5fkrxzzmOM1oZJRg7laoCMDGwin18bte5JEGeEQCp3YkkDuW/XA0K0O7bLc
         wlmA==
X-Forwarded-Encrypted: i=1; AL+hErF/1fK2XPihN9ro9W6v00Ro9lCunhtxr2402QXzLGR5qnTw/u6VAJkqwJktUOV0HPCbv7aROJYXtSAn@vger.kernel.org
X-Gm-Message-State: AB4q+uEle5F55IF9AFb2zqRALg/2Au/sfKPO7oMsjG2ryXbE2dsGYbPh
	YJ1hUsMlSvs79rpDpw5WHiLGn1jHT0u/hU7KVbsqLUYSMkhsEsIkRrgHf6mDCQYCUHY=
X-Gm-Gg: AZFdTZevSONE4JaHtS16wjLcSwNVWua0wCT18H2/pKp9iMOzD0bjP/TpnXLYHvc/WdU
	htxAVZ4w9AY/TuQq2H101/1W1nwZHipdQ3HgNj+EpUHyF1HnSbKAPrTW8gqWbRf/BHPyhH2c1Ei
	lqQ6rVlSSKN0uO7PbDnQ0Ly0dER8wEpuwsWHTxUCAKCkFHh2xy707DxRCrodVTDXtmnFvhtXbaD
	4KZsFvcBQ84zYFPKo5juOBzZ9Gqpbk0CnP/16CPXpAKAGim57mSM7vXtHeNAOk9RWzjKOnx/Ipm
	fYwgQdyxiGl8stCnJzxYYahCxupOT9o0xrLGin+bJu3gmP0aJ9yKt6VoWJMd/di8JbbuissQaNC
	iNNK/4Y2c+3qPDRrkV+jj/MrHi/+ZJemts/PiRCZxpdBN+zY8G1sSqHofhyId5j2sNUtnTT/VNm
	aHWRDRx9T1DQBAd1Szgzmg4X7pl6Bh5uupueQ0BH9XIowObV5MD/e/HtujoHDBdDdKb0iFoiyWq
	6CAK4axLp75qcmqdkdXBXFnqBRpqEQpMMLPUNlK+IY2FUYHpLHIdA/N//OLk8EbD+inn32udLt/
	ujkn/fsnCqg53vSwGBYMj8l4n4buhzh1MLq3cZgVxlsK5qTloZlGt2xpWFvh1rYceKfQqQ==
X-Received: by 2002:a05:6000:2489:b0:4ee:48b6:c0b6 with SMTP id ffacd0b85a97d-4effe7bca8fmr2059477f8f.36.1797928151792;
        Tue, 22 Dec 2026 00:29:11 -0800 (PST)
Received: from fedora.sphynx-tuna.ts.net ([2a02:8308:397:e200:f9e9:8bad:f8cc:87a3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm23186865f8f.57.2026.12.22.00.29.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:29:11 -0800 (PST)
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
Subject: [PATCH v3 3/8] ext4: restore inline data when converting it to an extent fails
Date: Tue, 22 Dec 2026 09:28:52 +0100
Message-ID: <20261222082857.734341-4-petr.vanek@e2b.dev>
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
index 360c06441c8f..29ddd1654d07 100644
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
@@ -654,6 +657,17 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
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

