Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181363;
	b=Q8GqFPbgpbQ3/o0jToTYi9A1rJDZpndvBadhoLsPQefvV4d5faj27Nz40v90D5W/T/ZV
	 BEV3BZ9Cq0//q31/qye3TLmlecZFn8QXyMxya7HluqFXodQlIU5+mxwe+TDP6ymh1k62h
	 7q/USDauaSQLQbPNA5qkYXt9cuVLo3dVK6Ncdzhk9OdoTJDTe89emN6ETCwvbxfuFoExY
	 T94bsZBXL50qMchERQB6uh1xLO/6Vpgdc0yFWqSFzV2ilMTou+ymtNL7phBXIRytJhric
	 2fjfMHFLay4Yfsryv8f4dSBPcaI4OcxAAIXUsNs6nG9G8nlT13SZUBF91cFz2cmzRhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Fs0Cp+eYtFmROJrmtmN1df21ze7zNbYZoXfHHAhf8ts=;
	b=bk5EwMbn6fOYmu2i9Yg3HkjVeiL+PWJ/uC6uEFAR6KHjpuscgtRSDfeP/ZizpwbFXgKP
	 SW8u5lWVmV0Pnwl0M3wAqJQDhmt2I/z7XUV570pwsR8JZWVj0TE+qbjrH+430r+IdgVIY
	 NiZO6Cpelpay4338gGbxPbiaxg6z77RHZrtRPtZfiLdHALjKD38Ze1xU6JF7OzvY81EHD
	 ZMbt39Qfbw94Iv0Dd1bu+2dOeMs/Sbkyv7XWcllXz/DcSkNwh++O97MQB3Ele9kJJ8L2C
	 K3roNo6q9Sjl62XkV8bb1SzxHQCcmxqJ95f24S3fycyIq/ekHIeD/uYthA1AW4lzHlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qtI/9paw";
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D10606A323
	for <linux-ext4@vger.kernel.org>; Wed,  2 Dec 2026 03:16:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50D10606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qtI/9paw
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a9be758734so7948843f8f.1
        for <linux-ext4@vger.kernel.org>; Tue, 01 Dec 2026 19:16:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181362; x=1796786162; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fs0Cp+eYtFmROJrmtmN1df21ze7zNbYZoXfHHAhf8ts=;
        b=qtI/9pawXDyEO8BMSypei55JEHFXCINkw5HZfHqoQRZR0BYH+P7iUKu8PS1bB/cKPu
         OPqbDTtOVoQQfQBUXtLKeyuVzaPHBbwjZVfCkN3TjOIF/1GFe79rAuvEtdHfrlDEMQzM
         C2yMkZ83thogsMoudD/ZNo6y+GwRQ4oVngMo4in/udVFH0EmH+YONYn/JuL+JYaPgRV7
         c7o4JperDUrfDZ3SnnlnDeFaYGm3YlGsp8Lmr1qQYmGuUjWtYojEoXedzsIxVgVq1NmV
         OnTfqPii/9pP0UAWLXodYrHsvrYnO+BBRc6ZtjGBXNzEDY9FPKA/+mprlby7kpPFJnQm
         q+Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181362; x=1796786162;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fs0Cp+eYtFmROJrmtmN1df21ze7zNbYZoXfHHAhf8ts=;
        b=gOQ8WlikGkunE8Gy3IIkI7NHcxPJ0CoweVUBxBb0bc1NNVCdGfQ0Pmdu2sa/QqSpHF
         DtJg4+TYlw5ZduuXUYDtJmPeErRNxoN/MXVdtk8i90LdNkpe64muvL8Cx9ihBtdH0Pmw
         5gqW5RSrW+uXpDAIBNqJWwr2vjVBzLValGxSBTaFfiUyH1HBUHY8nZDSsWVdlQ6EygEz
         RDKPUlu6QxM/u0z9CIFRTwL0i6Py8lXmQSRVuCZtwaHRcC2N8t4qrtzt1ctXiHaQSTME
         oKvl7R1/MANsA60dWmJZmX8ntW3b8saAxqgghDlS9msoOx/izuhcb6DRe86OnXf/f240
         ZhJg==
X-Forwarded-Encrypted: i=1; AL+hErFDRw50z6gUVze65b7O6i3E4wa+uqor5BfMVdwji2BhQWDZnXC5BH07VXKnG5xaxGV9ZXO944RJ5u4B@vger.kernel.org
X-Gm-Message-State: APuU4Z82z5blK3TYNH8yWpqTXza3cZLH+DPFNiuBPOdny4bUHu2kHHk3
	kwRqW4bZPR5CiiA/4OLAHizepWgXP861y7ZplWpKX8DlfrcRrDIpJ/PT
X-Gm-Gg: AZFdTZdti6dOx8wjsZmBgMovYR+XW8l2tIWH1yg+MKpiB/vI7bUtjkjRFTJVZn4dl1X
	XLSRUmA6EebHVosHWyD0S1ns92a49pMovKPitVwPVvaAVyD3uPf5kYO3JrOY4lnIu0YsQ1amFM9
	XvsQeNSxTyxo8gGY8jV2JztlifskohyENhxuT+LTP1E9cVPGztBQPeyD4ka2mA9Kn6JhIo0n4og
	/2ZmhG42wrndWhWFCVspnQXvafExzq2KLfneFqDR7O3p7UABSE2m7gpeaDk5SY2VGSl8fDM8N2B
	2Udhwobao01zlNuuHy3pjiCP2HXXli6KoVlIO16h91QfMvz+27Nt4RP5SbbGTKWU/AP/g5tKOyI
	jez27Rfjlp+dYm9H2vpBgm76tHzo72u7itK1MiXgsqmNnsPI/Nq/oKkhd9J0IiOaS3ggMkQt2DE
	MNVmUzAbGeWSJbE0cnNFIJQ5w/ubQfH+G6Pqgt1O3fIDcFc07vLeKjE43L9GKIXfV27WBjJtH7N
	SmtSnIN3LKI/ibqVovL7tpG2i9422aLj7fnwU1c9Fdlpl4fFWL0QHwViFM/+UP4ZdIqzqhVebAO
	gvxM1s4nzDK0KkjvdDLbce6gPglrYhuP8hyktg==
X-Received: by 2002:a5d:5f93:0:b0:48d:fd4b:cdd6 with SMTP id ffacd0b85a97d-4abb0a70fabmr73215385f8f.25.1796181361811;
        Tue, 01 Dec 2026 19:16:01 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm73334766f8f.4.2026.12.01.19.15.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:16:00 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	"Theodore Ts'o" <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	linux-ext4@vger.kernel.org
Subject: [RFC PATCH v2 09/22] ext4: Use PAGE_SIZE_MAX for the inline KUnit test data buffer
Date: Wed,  2 Dec 2026 03:15:12 +0000
Message-ID: <20261202031533.1665444-10-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031533.1665444-1-ericcurtin17@gmail.com>
References: <20261202031533.1665444-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE is not a compile-time
constant, so it cannot size the data_block_buf[] member of struct
inline_test_ctx.

Size data_block_buf[] with PAGE_SIZE_MAX so that the buffer is large
enough for every supported page size.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 fs/ext4/inline-test.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/ext4/inline-test.c b/fs/ext4/inline-test.c
index b3d7c51ad216..5d9302e2a572 100644
--- a/fs/ext4/inline-test.c
+++ b/fs/ext4/inline-test.c
@@ -52,7 +52,7 @@ struct inline_test_ctx {
 	struct buffer_head iloc_bh;
 	u8 raw_inode_buf[TEST_BLOCK_SIZE];
 	struct buffer_head data_bh;
-	u8 data_block_buf[PAGE_SIZE];
+	u8 data_block_buf[PAGE_SIZE_MAX];
 	int get_inode_loc_err;
 	int map_blocks_ret;
 	ext4_fsblk_t map_pblk;
