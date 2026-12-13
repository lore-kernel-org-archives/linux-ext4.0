Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797175744;
	b=Duksgr0MNHDNPZIWyWZLxXypXaLR5n577M7qdhr1OW3L0OWPScUdqc0Fuxw1aP7TCINU
	 ithDKzzUAueeYmrP6PnW3mdTk7eYFJcfKP6qRLkGmbpEOe87jghPTMeAcudkWKLLniWLb
	 P4WnFctwOu79cqQ8MWy44xUIMfy09jVmMjg05mnmSrqBkaQDGPJhJNfLcbQLiHPOmzN+e
	 pejxOuHvvD8DZUScoqlD735we7vuDMdmCRk3ZIlrmlT177OC8W/KCSCdL7xWPIU5l5F/V
	 bnHbrfrZkruVMS8XLz6m/IO3uyuoBM85FjEcSku8mmbps/2i2jqok79kLe6/YdPgpZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XPeiJ8Sb9N8pj1OM9NQcZCCLDZz1rO0RQrqMlJ9OEf4=;
	b=GsnKsFg+MRMYAHYC28MOICr/N4qGp/RcKRn8WY22YnWzV8JiZ9RCRgMyFyAsYlv5zH1D
	 Pz6T82enK8ZhqTdmn1c6c0lehhPdOLdg6qpLpM3V8h9jUD2s+1gDG0E3BqNenkxeYlj8B
	 jn+acawZ8HV/flQPgIFLSgE9IDfmX0uolMeBvOQ8QcPwY7+du+saEVRAPEHdZhZD39rRW
	 2HCpdvxXetQPrj8K4xCMY3m16fXJeMgA8ivhftC1WVXekEIoidJPimYviWp6Ldmx+Zsbg
	 cc2b2Ii4Ign7BEjomdylXgaarj4Lwoe/R30pkZh685zbFU+2/QrvKipxwMsf33nbIGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GJMU/uLC";
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6406606A31D
	for <linux-ext4@vger.kernel.org>; Sun, 13 Dec 2026 15:29:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6406606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GJMU/uLC
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce1af1d8f9cso430646a12.1
        for <linux-ext4@vger.kernel.org>; Sun, 13 Dec 2026 07:29:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797175743; x=1797780543; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XPeiJ8Sb9N8pj1OM9NQcZCCLDZz1rO0RQrqMlJ9OEf4=;
        b=GJMU/uLCBA42SqvTw4k7Ldo1qi8DmUp2/Mvw8+ZazO0mLW+JjMdatIFccdDZV3jchW
         cWL1DXzxRq9mu2kiigtFGb13zzNxuGFsG9m/RxuZc/xoQoeuxQ6XqlH3xKK1j8QtE1Pb
         W0F9M/dV5qHugf9C8g6xSXl2V7KCS0UHi95JFgLR0WInlOmvN1nwhpB+k1w2kgf2j0XC
         YYvbXLAbowNU0vuRuQxBtoQJGpa2ZO+CUbPmQkiNaQ6FStoqFaKIIlJmoB22VZLvQ9Y7
         Dn/zRE6gCdzFSxOZ873gdxMkAa2PDW87AbG6SYoNkbgie22AqAfgAB4vRkzJbWtLv8/7
         O72Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797175743; x=1797780543;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XPeiJ8Sb9N8pj1OM9NQcZCCLDZz1rO0RQrqMlJ9OEf4=;
        b=hweCnnwvBvSWNXLJ+A7aaGXIAQ4le3Ltti9RJpJ8onqqEFLu1cS8Pcq7Kbp7PMHqCK
         /OdgxmsQ0HmRbhVrQIqK1bABPwCBIBCVTK2cuOtWnpjiaNf9EfNuZ8mHz0r7VKpJbkVp
         NDlt+nv1nfjLHnVYJxuc/5twT+7nBI9HJmUpQ5C7C2MN1bY+ywCOdwQawCtBRPymEO7T
         K+6bVZjc0alT3ZphoTzzOG3PPB8VYSkfdEWPqkCH5UffFVwqyNJV2R8r0OMPNJcPCO2x
         dtegz5NVMAo+OQG3Ey9TxDOeI36NUnHrvjkb7YTn4hPl8eCw2R34568lf4hv0S/7IDRa
         O20Q==
X-Forwarded-Encrypted: i=1; AL+hErGzkECN3YsYHGTPHIKg9y7D7JMZkLNOGV4mmXHV4F08s3JLOQFkUB8D2plc5KbByCpxuPlrpAZisNi3@vger.kernel.org
X-Gm-Message-State: AB4q+uHpZLeT9Y29Of1fksAcIP+hqIcmtJgAu7L7otqnkdSPOcBZ5A5J
	VMPL2AZkXq+Gc4XMPLYtWTYbDHVFBSTXt4s51+8yPnb8jQ6k2/jgPcp1
X-Gm-Gg: AZFdTZf2f9Up9A8GRo8b2QF4BXaAX28xBm2FQ74t1etDACO28nf2cm2LpbIxppMww6s
	y8PWGJbN+Gq7fvmGQamakwhK6wrEhRsABCi7CuoU5znXrqgYoFr4npuusHWG0m/GAvfAotF9Im/
	D3mD+7XddxWZqM6kaeCQHW+VQtHMQvIV7UQRjS1XqPlpFz25kXrZrSTKnc8jxsQ+DyppJf+9Cyw
	fft3fyYxX9AOD2PH5hZsGnZ1pZB/c306NwE3mbS+eeWMVJU9iKg9NyMmRVOl/OgYyd98ZFdYzdo
	fIngmyIaNEgUjiH39+h2G6qhUI9q2Rh11pExlqZ2olKsT7GBVKm4JY5S0pIiAcKwGN9I6NxJ6Xq
	KsbX3ruBy57+8YCcpAvfAlvDzg/N/tfsaeTEjRjY7oTfBHvQ0NxnrAA7zSFRaCNfdWRvvmQpjfv
	pVDC3Gt9AmXVfM27PuA8P1gwa42/iAxuGYI4kx4JfCJtPJ783tdTN5l9oaCN1P5THzStER3F0Nl
	O5o44ZaiS4qmjSIn6OtrrccLZNQOdc+l7Vm/USjj4C02LDPMW5ZUxHPbqLuKytLWXQ3wSd7kuIP
	YLN8OPILv9J+KQbDJ5+/6VTbCGrZnIRudIs107bboDkpnL59
X-Received: by 2002:a17:90b:3901:b0:3b3:ab75:c940 with SMTP id 98e67ed59e1d1-3b8e9fe1be9mr2867355a91.18.1797175742948;
        Sun, 13 Dec 2026 07:29:02 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac5:55f0:18be::277:27])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bea50206sm12285815a91.0.2026.12.13.07.28.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 07:29:02 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: Theodore Ts'o <tytso@mit.edu>,
	Zhang Yi <yi.zhang@huawei.com>
Cc: Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Hugh Dickins <hughd@google.com>,
	linux-ext4@vger.kernel.org
Subject: [PATCH v5 1/2] ext4: fix the fast commit range of a punched hole
Date: Sun, 13 Dec 2026 23:28:41 +0800
Message-ID: <20261213152842.56121-2-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213152842.56121-1-dingf3ng@gmail.com>
References: <20261213152842.56121-1-dingf3ng@gmail.com>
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

ext4_fc_track_range() takes an inclusive end block: __track_range()
records end - start + 1 blocks. ext4_punch_hole() passes end_lblk, the
first block after the hole, so fast commit tracks one block more than
the punch removed, and it is called even when the hole covers no whole
block.

The extra block also wraps the length: with huge_file, s_maxbytes is
0xffffffff blocks, so a hole from block 0 to s_maxbytes records a
length of 0, which ext4_fc_snapshot_inode_data() reads as no change to
the file's blocks. Today the hole stops at the block that holds i_size,
so only a file that large gets there; the next patch lets the hole run
to s_maxbytes on any file.

Track [start_lblk, end_lblk - 1], and only when blocks were removed.

Fixes: aa75f4d3daae ("ext4: main fast-commit commit path")
Reviewed-by: Zhang Yi <yi.zhang@huawei.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Ding Feng <dingf3ng@gmail.com>
---
 fs/ext4/inode.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 07a62d8..866c1d9 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -5450,8 +5450,8 @@ int ext4_punch_hole(struct file *file, loff_t offset, loff_t length)
 		ext4_es_insert_extent(inode, start_lblk, hole_len, ~0,
 				      EXTENT_STATUS_HOLE, 0);
 		up_write(&EXT4_I(inode)->i_data_sem);
+		ext4_fc_track_range(handle, inode, start_lblk, end_lblk - 1);
 	}
-	ext4_fc_track_range(handle, inode, start_lblk, end_lblk);
 
 	ret = ext4_mark_inode_dirty(handle, inode);
 	if (unlikely(ret))
-- 
2.56.1

