Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928157;
	b=2f732MHZRuvWJ8ZyrukhCiiGwaHnbyTQNKmVjIUn1yxSdXpCpTHM5LV+xPocaN1a9gFk
	 Q4ye9yWIdcCPIyQfVK56m+lZLnPtB9v6L0quBtjKlnjUF/kvS8yyB0oUZBs7Lmd5vA3h5
	 79QJxfOSdMwBfQEUUGfdaL5D65LAiqnJc6W6RW4iWChilR4f7X8X1y9V4frrpo6PGUCv0
	 V9aebadLyYVbQ8xNZio8oM1ytPk5uu5Jgdo57gJOp1viXv6UP+wg7ChpB/hZlkMgXSrrz
	 +hruHKvR2Atj527zrubNQnlCJYM3mStkqPSMvqPlrtnZQ54Nsq+lsqru82c7fDkzdPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zBWVsIhNJd+JU7qDpSxEUEeMKn2oQWKBEPu/MqsFS24=;
	b=1w117E3OQ9QpwgnI+k18adGFIsGBXUxNQn+wxKhu0ZWsuBFe7Vn7W+XRretYz2Yezx1d
	 h8FiN0eVwD+7xSCeJ/Qkr/3dczDUGWiwC2mMNUbqfL/Xh3XaHm6v4DOxj6qOByq2qCQEb
	 dCVrm2OsBDFlyJ+rHqslBXMYAa4bmtW+Nt6ZEY0wWSZ54Lpj7AVvOb0Pe7/1b1Fi8+DTf
	 3HQRjIFTVH20fkMqY8ceX424NtbG8gwmHUxsVQ3vHTWzG9iWBGHZXYqmuf0r5tSg68rhL
	 tS02Vdbi9LaY8xuIqEUvj+aRFFHNqqVxiBK8S5MgUWkmb08P4tjoL3s7/iyxaR8KmgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=DMmh2NnI;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F7FD606A337
	for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 08:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F7FD606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=DMmh2NnI
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso205606f8f.1
        for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 00:29:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1797928156; x=1798532956; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zBWVsIhNJd+JU7qDpSxEUEeMKn2oQWKBEPu/MqsFS24=;
        b=DMmh2NnIgqraoFGBYz3uesRGfKfBFmAKm1qFpjym7qril3jDLaShPbCvslBNnoyVb1
         AFKxGyIph9jdW7I4e3j3oQz3u5Sl3V5EZY4AQ84Cm22bvxkVSx3fEhDJbfCyFbvETjkB
         5wMmvxQZ2ap0vdXfJIFqtwmERieZSvpemD3n2ZEQyT1uR7LSsYP7AG0Yi9p/T6iyyFmd
         oV7ceQ8ECgtrW8mZ10CsVrQ+bZwdQe3ma4yTALwajjOyLJFmz7L078FibohykY4VMGSS
         joPPFsllI3SlI7eec+6Mi+sGS+Y864C5lgPeCTut6GgRDkQqo2MeS8nv41AvwREAGYU/
         EV5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797928156; x=1798532956;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zBWVsIhNJd+JU7qDpSxEUEeMKn2oQWKBEPu/MqsFS24=;
        b=QC0mhuOUw0qDHzzq7SS5DKoBiPcC12QNrRJQsvhjPfvPyRpsVLQoWwFB7nwypsZEsk
         k6oBDQA85Ne0XaMWPUhsPgOyueaNB4ZTpE0sX0b5NdrtKwqA1Vv+yLND+TRbuMb5tfl+
         YRde/ec9CTJSE8jCgSBp2YRq9fMYiSy2rpzaQwDfxVoxalAkivutkE9Xh44i3hdJyTXv
         C03NepzDoKxO/raG2dKVbsoW+cLii3DPVyPcHSb9egvPpn46mGQVDmP94ONNSMVRN+zQ
         wu8uNLSrb+YcEsjzpcYfwwD38GvBtTOaiNmlnI7oMppKQ8jxAGfkN2ANKDZqZ+euq7U3
         bbrQ==
X-Forwarded-Encrypted: i=1; AL+hErG6rrb2sPdBvxlHDfPHpp7QqayzCs8ZlsriOzKC/grJU/jcB5zZyu+37+Ir04k8v/2hKMspODLfJTle@vger.kernel.org
X-Gm-Message-State: AB4q+uF9CVx+6WbPhZi3olgydTJoRChCtWxISxb2D21VVfghh0xf7raG
	8ClbXtDEBhf8TdBE2f0rx8vtfTbVzlLTFMNztiCSFUjeBukoAtCHNGU9peA8hHr9kh8=
X-Gm-Gg: AZFdTZfa5yxq944ultMlXbGstttYrNeYo8yRe4iSBXpbRDPaRT86Nra/8uLJAR4oUbZ
	pz4ywudY4S3dxp8VLqkd3qrIHJBrDNYFRSnTeyiTk7DoqQm6YkGk6JklIn6U2w5wqr49WkR0M72
	qF4CYSe2pvoUE+aMmlFK+/bE/LbE3Mj/nDIvJYDOPKjRrGVNp370Lab6QwDwxXNmO3Se5nMe22z
	qy1rSOs58Eodv5MC7DRcNbNQgw3Im4fCVbrHTz4yYpSD0KFh/c86UfgIJfHFPqUlrGL3jQLILl2
	v+UdyTN8pq1dnUC7FKH2KEQ7ZMDTLyq1iswoTLQUf+xiJo8KxTKBPkdJlpfl4p6nxuyFFsUCUJT
	Zy7ZnOFX6eNJ8O6IyyeRBQemJazciHrx0BlNNmVfdhkinViUf405p1xHkW10EWwx3iw6tTv8vOd
	se4n8A3zfqwt12oc3Pnfdjfd/YYMJLUbOpRGQrDvv0YFcOhfszUsjfLzdAdjp6Crl+d2/c0Cehj
	yeLDUnFX99e/RDhEvU0OdLvYQ1yYII3E5WuZz1yJS2wyTKzN5N6YuxsJE+l2DViYnDK9+6qzUbm
	23UlocXkgFbuuNV8aWdNSX8+q7KE7aGkKnDmbVbnS3u2Oxhtsvilq3AOIancYjdg9vHiIvo3X1Y
	jjbzJKno7OdV8adU=
X-Received: by 2002:a05:6000:178a:b0:4f1:3630:f725 with SMTP id ffacd0b85a97d-4f13630f810mr852068f8f.47.1797928155657;
        Tue, 22 Dec 2026 00:29:15 -0800 (PST)
Received: from fedora.sphynx-tuna.ts.net ([2a02:8308:397:e200:f9e9:8bad:f8cc:87a3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm23186865f8f.57.2026.12.22.00.29.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:29:15 -0800 (PST)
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
	=?UTF-8?q?Petr=20Van=C4=9Bk?= <petr.vanek@e2b.dev>
Subject: [PATCH v3 6/8] ext4: test that a failed inline data conversion keeps the inline data
Date: Tue, 22 Dec 2026 09:28:55 +0100
Message-ID: <20261222082857.734341-7-petr.vanek@e2b.dev>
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

A buffered write whose conversion of inline data fails with -ENOSPC
must leave the inline data in place, since no block was mapped to hold
it.  Check that test_write_triggers_inline_to_extent_conversion() finds
the inline data still there after the failure.

Signed-off-by: Petr Vaněk <petr.vanek@e2b.dev>
---
 fs/ext4/inline-test.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/inline-test.c b/fs/ext4/inline-test.c
index 6566617f5ef7..679c83d96a90 100644
--- a/fs/ext4/inline-test.c
+++ b/fs/ext4/inline-test.c
@@ -1250,7 +1250,7 @@ static void test_write_triggers_inline_to_extent_conversion(struct kunit *test)
 	/*
 	 * 3. Error paths in ext4_convert_inline_data_to_extent when
 	 * ext4_get_block fails during ext4_block_write_begin (-EIO and -ENOSPC):
-	 * propagates the error and leaves no orphan.
+	 * propagates the error, restores the inline data and leaves no orphan.
 	 */
 	reset_inode_state(ctx, S_IFREG | 0644);
 	ret = create_inline_file(inode, buf, sizeof(buf));
@@ -1277,6 +1277,8 @@ static void test_write_triggers_inline_to_extent_conversion(struct kunit *test)
 					    &folio);
 	inode_unlock(inode);
 	KUNIT_EXPECT_EQ(test, ret, -ENOSPC);
+	KUNIT_EXPECT_TRUE(test, ext4_has_inline_data(inode));
+	KUNIT_EXPECT_MEMEQ(test, raw_inline_i_block(ctx), buf, sizeof(buf));
 	KUNIT_EXPECT_TRUE(test, list_empty(&ctx->ei.i_orphan));
 	ctx->map_blocks_ret = 1;
 
-- 
2.56.1

