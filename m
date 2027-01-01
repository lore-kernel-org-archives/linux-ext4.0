Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798816257;
	b=j0Pwzt1DWxj73Po+o6pmGSNn1EhgBgKf2T7tyeOunh8GicGoI/5CwHSt/Yp2CwGfkamA
	 9M1qPsR/DgS8DBOkVwkP8ZUslWcD36r26kxbSKJMiz3BvMFEVNKcjW2wFOSoLoY+K1+o/
	 UIlw2h2gYsi4b7azt3yNpSZNlM4w5Cu7LAZSlbvf0HDrE2/84NfrL/gbOJ7KcbhbbYD+M
	 tdBQFN2F47eAOANN2UZIKxlZXDeyZve3Ubt0KcYcRyNu5+7fJwA2zO68bbFwX13JlqTAi
	 6tEpJNNrvYcL2oSRzcuCsE9RXiFho4v5t2XHI+j5PUwD8XlIgOY3Yx5LWfLco6vqtpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798816257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=izWmNRNTYbufLXKKEOVdvZiMKy4ghtaYzyWRDb1rWSI=;
	b=CwFh9xNSVqP9jeF0tUZmDzG83Nyy5bEA8XVtlr3qjlyT1CmykV1ybij4c7Z5w9ZLYdYW
	 hjA1SPmmYxqNzpKtXuKhg9NE+AjGhzt8dOjbgll3Zk3b4kUWs5eo3bqkhEc/1s/4ik0TX
	 RbRoYIQaW3CaTIUlLKRJba2FxSyhC8ZCOtRS6g/oq5ra99zxF95Rt/8FzUaeIPC5LhttG
	 9ma4ZEvTpAW86T7v3LCp36MWU4Vg8ePT4vBFpnAlZqvIHaeeETwKzRfv7G29WiVIsHwoI
	 vzPQ9He4MKrKdskBfIz/cAl4vXUxxxjxC8tS2Mm7IJVdrnpb98Ga+I8Fs5/bUD0RxdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=E4cEYVnz;
	arc=none smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 590D8606A683
	for <linux-ext4@vger.kernel.org>; Fri,  1 Jan 2027 15:10:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 590D8606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=E4cEYVnz
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3c3d40272a4so62471791fa.1
        for <linux-ext4@vger.kernel.org>; Fri, 01 Jan 2027 07:10:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1798816255; x=1799421055; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=izWmNRNTYbufLXKKEOVdvZiMKy4ghtaYzyWRDb1rWSI=;
        b=E4cEYVnztKxxbBw0Jvj42Fg5+VyxZYTIAAjJQjupzevzKgAcYicNoSLVVJZyZDMj/n
         h02VsVTurBbPOm8kUoqHeldfmkWCB5vG1YZRYlvRp9QbEb2zIMto3T4uZ4RO8/CpCbIe
         U3xtsgk/hz42cTIe3S3fas0M3rS+AVGsxK+5pZXaFDpcUsJFQ+TQ8Ft+u6NJmgmIhLBo
         NNlMpStR4KgS2iLpwZ7mmSIQtuPUWhoB5MOohuOFSViROsNoQCfhx0PBVe9tsvIAAwYB
         OT5fI+pKmfqn+7zJxR9CYpMyN+Qo78Ik+AUlNyQt17cDK5FwVrKDtIjQfbnwNsRd/njv
         tW8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798816255; x=1799421055;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=izWmNRNTYbufLXKKEOVdvZiMKy4ghtaYzyWRDb1rWSI=;
        b=v93BHD04My25+y7UHSrZOmimO+xz0izo5sa1SWKWDTORBg4OwgvFHvb3i7XxRo0NsX
         0EwbkzRYGKwJbi5Jpj+Lf6UGONjGjbS2Ruqteh0PT9A9Bqjk9Q2Y1HY2WajAfnsuFmgP
         O2ulWlrPEYa685fZ3ZBZNM/c0NG/oLqdePGxVowResGCtC7UW1g2yktp+tQDJhedYOY0
         dZ/GX3P19Nr3pNLj3ncFvFL9wcuCGOYnoz6sF+CrW68O9zsU4tRPU2iCR/W2XFgj0OqF
         SjEZQFZmWD7s7yEEdJyzEpJml6PkgPjVgWUBwVPhSsoe0aZKvJ2jVOgAaK9DrmmGFHAo
         OIJg==
X-Forwarded-Encrypted: i=1; AL+hErENzoUyACzUnAVVBVOckHX6lbh3MFBCJ14FwvZ2ROLH4NQY2lnLWY8M+N4PDngLvxNUUw8zqfdz6IRw@vger.kernel.org
X-Gm-Message-State: AB4q+uG845vaMfy1bELTQ0WKidDJ7Nl9zhoUlEztE5JvPKlqiE0Sa2jD
	3GkcIg+q3KxtTgr8kqz8bt+OKLEguTcMQ/guGNrrOHAIZdNBF75eZw8eXRzti2ZZb10=
X-Gm-Gg: AZFdTZfOTFaw2ihyH7mI26yIA201NKscaAt67+L+bczVMh2Z7ndX3KK1AV+vRRn4ckx
	KPhAJGEIxkRZaSorwF8jwsJ5p5vNzarv/SvrSYGG9IU9FbhDhd68jZy+7AqpObocagWFm+F2gJz
	nI81eo4L0yVJgE2mb3IkY0xVaJChwEje87VDz0frLgspYpb4jJAQyjoVSmXj0itjlFtqJT9NG8X
	1WhHG6kvNUs04FbEqplj5EyDsFnC0Tj5cz9bY7HGnXcQsfHQFcgpUQ7eRkFZ0rzvf4TwFOE9KaC
	FIPRHm0xrjMpV6d0hSBE+OzObmTvjXMKMvkVinEHpSEwzCmko2uVPW9Pe15A237MhHu5jxu+ggK
	jHcE/B4+7yfFBZw3kqBWwizoo3HZXm22Mcd2zVSpe0KXpGMjdVV3GZ+ecvDeF1WjwHJlsBe5SU7
	vBHCK8g2EgOXdJBU4gkOK4wXquGIMOnxDqEZtVy3XKdRJhkdO4m61IUKgL5kxRDxOFBefllrXls
	TvzTH7R96Y5LSfACNYnbCXoL8WxMkxFudIA02xDdLwiU9Rd/1Cq+csXw2IiM2c2PkUZWEPfVKlP
	4lH7+YbJW2FqmCZXmnYQOJq/rBhjvu1b7AzcPSIrOsY3qn2z/QBBts2FiNzBQaQN0E8EYNdiSlr
	iO8Vp7g==
X-Received: by 2002:a05:6512:124a:b0:5c5:80b8:cf25 with SMTP id 2adb3069b0e04-5c5a3d075cfmr7020439e87.32.1798816255441;
        Fri, 01 Jan 2027 07:10:55 -0800 (PST)
Received: from fedora.sphynx-tuna.ts.net (nat-86g.starnet.cz. [109.164.54.86])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c78d485f23sm78842e87.8.2027.01.01.07.10.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:10:55 -0800 (PST)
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
Subject: [PATCH v4 7/9] ext4: test that a failed inline data conversion keeps the inline data
Date: Fri,  1 Jan 2027 16:10:30 +0100
Message-ID: <20270101151032.1913906-8-petr.vanek@e2b.dev>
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

A buffered write whose conversion of inline data fails with -ENOSPC
must leave the inline data in place, since no block was mapped to hold
it.  Check that test_write_triggers_inline_to_extent_conversion() finds
the inline data still there after the failure.

Signed-off-by: Petr Vaněk <petr.vanek@e2b.dev>
---
 fs/ext4/inline-test.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/inline-test.c b/fs/ext4/inline-test.c
index 6566617f5ef76..679c83d96a90b 100644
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

