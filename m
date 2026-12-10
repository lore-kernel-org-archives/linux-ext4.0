Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904965;
	b=KKGuBs+4J9NCIxLkYEWkrYpC8lQAfIoTqhyAiinUAvgZPJjX9hkST4/3d3xi/Bne05EG
	 tWui5TXsS7112L7jQx36/6YeV7+YHnyqgQy9kRN5VVxuwBCAerR3uUiigAKp8Ue7eWyO0
	 F6nrmUVJV7O4JIweDaSPb+os6VbfjEP5gA1ykN6Qlj7BA0VteW3d43unDn4WMqWn8zC0w
	 +e4bAs28CYPLHpBX4SPbMhp+dGimXoZqvuUrmzij8BZnyKWCqlgkIAQpMb2D74PTclRKG
	 bHKk1qRwHqcnDOdg1bOahgOExoJM4CvGq5E6RpnMDjX6nohzJDLHPREFxzip5Xh8OPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gvyjh5M/wa2MJmT0Bq6eBF83s1j0Vlzttx/Im1slQgc=;
	b=OLPi2/KSB2bqUNfX23wtzj61fcWUXXPhZDJdk8GcEWuU7MZoJYLlLgySvUC2vvQrlwaJ
	 bgR2SpRu7oXI8UDNhRb+xuQKToS7RxFNOZtcGMaZpoGemCadINrDKqqtKDJQZ1x1qXHtz
	 3zpC2NIQ8BC+5fXrOylrG4yhsqbodQdGcM46ZbkNBi6jwi1SDucrNniMrm9x7Mk0f/Jt/
	 eRma3sbKLv5sHBwNc9g860i7IfCfyw+4l7qf1WSiTnnvRzffYGU9E2nuUfU3Aodg/Tup5
	 vL5fV+kU3cgZgk4j5xH553sdIo7/JexXrYg3jPk4Nq0qdIO3cpylOAGcJf2o/VPGOtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=LaZhj9g5;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68EA6606A31A
	for <linux-ext4@vger.kernel.org>; Thu, 10 Dec 2026 12:16:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68EA6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=LaZhj9g5
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f04ad2c46dso13979525ad.2
        for <linux-ext4@vger.kernel.org>; Thu, 10 Dec 2026 04:16:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796904965; x=1797509765; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gvyjh5M/wa2MJmT0Bq6eBF83s1j0Vlzttx/Im1slQgc=;
        b=LaZhj9g59NkMKZ5MDy3YigwfcXvUvhjBY1tCtvmGcjYRc2Uako8X/IYL9p88CAliCx
         cW/gtvUoWE3pt7mq8fs0OlILxbA7DEodCB7L/Vgmzez5UJslhM4+VYlMqL9QQjlNW6qf
         /No9nQU0CtETNuIny2vNQ47rJYdey0xNlwqiHxCPc46IyCo77zYiyvN35hs+zjh9sKet
         0nCe3TopSBgTxtImvN3LESSG8sC41qAjoru6FPn9wTcF2TD6X5kSLs2+Ow/7m+NWIOnN
         kxpowWw/nN0l465V2Dv5krwd+BRJe6K1Homero4V1OYng+EsvHlq+blFY1Txv0eZslIR
         dufg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796904965; x=1797509765;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gvyjh5M/wa2MJmT0Bq6eBF83s1j0Vlzttx/Im1slQgc=;
        b=eiVVv1zG48rHKqBhlRkRn6B6m2/936gCFOWXO2a11Wk63dKjYwSBoulq6OBxoyXuxh
         3T2OlNXYpt9jHfG0h2XW3Zih8z9TzDYOyFkwD8aPSP3+m1f8Phv4d69UZcPMEN97E0J1
         Bdp2esWpD47loN91WDQS6GY/xna6wLfnBE+zGRIaK5L442EgHpHjlfWxatrW83RK4PPS
         M/QdkNqWeGoKFWd7RZP0ff+hbMEdTU2kiJHoCZzmJhieTWyzAWaax82U8YVXfju4n3xv
         mpP8a58G/VT6Zcw8jg0UHDvuNOGrggYx9GJX7WEbFhbTCrhtkEz382/DgxUcKb/iO6DX
         YFNg==
X-Forwarded-Encrypted: i=1; AL+hErG1U+gBD+AEEdtojV+sYsLRo6f/vbRX3WvnqXREFQ+CUleMQSQnuDQA8Da6kco7egDPwS/drOxLw6db@vger.kernel.org
X-Gm-Message-State: AB4q+uGnCOuagjPOl2RVPip+G154nbo3z7TraizSyISoM7Zr49OqGyW0
	4KEBsKbYOedF6OPBqk7+87mJQWMJRB/ZYQtktP9AQh3Onqz65/8WVWbuVazJuIuBwXrDy59syu/
	JnfgPGsE=
X-Gm-Gg: AZFdTZcmvtjQTwDHQljdhATeKpzLwhziJt/vEFORQDLzo15Zx4Z0bhV9RWzOjsIgpm/
	McDmy1eVK3WqAlkd2WWBtB1iXtUlZaimzMO7LZfi7bsVSeD7XgBazludNrHZ4+aGUDe1vcYaCQ1
	dCoEdE7MSPLsBHkhfacriO0JQfGicC27tpLsroNuXhKLz1OS2h86jbepWeRyzTZE7mdT8o+Q9s+
	Y19TUaKmgMD9TCe6Hk6pKMlRs5Xy+mUk4BHLfZOJHQk/ISPoGf3oxSJMsh74fw1j11BagQTEMDu
	nPGfn8otaxKdi1PWmD3EVTjZ8OBjT+lCnAwSlQVVt5HlckKWHR/kRT/kEOeZHWfk5Gi0ZsrMZJc
	+48codlPqDgnhm7cncNmxR79i7D5tvhcz3XgTSptTmt8MD39Dqx38i8SbKGOt3muu6iCXmFrhel
	xKqlwVtfluwE09JTO3GfR12FXawDlOkeHTaFoi7HEWG73SU2zqXcvn4D29PuQNq2DbvHniUipCj
	JadEC92MnVy94OcGlrFkFnPDklhdpDYMo7paec9I5vludT3fi5epmQEWQxURwEDynNtsD+DNKdP
	MqFJY5wN2lmFskKNBwuqrnsl3UnYe1Bv8g==
X-Received: by 2002:a17:903:41cc:b0:2ed:b7bc:d2a4 with SMTP id d9443c01a7336-2f42c5835e4mr66923085ad.62.1796904964683;
        Thu, 10 Dec 2026 04:16:04 -0800 (PST)
Received: from localhost ([116.132.239.83])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c33859bsm39945595ad.9.2026.12.10.04.16.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:16:03 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Jan Kara <jack@suse.cz>
Cc: Baokun Li <libaokun@linux.alibaba.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	linux-ext4@vger.kernel.org
Subject: [PATCH] ext4: reject page_mkwrite() in emergency state
Date: Thu, 10 Dec 2026 20:15:59 +0800
Message-Id: <20261210121559.1589248-1-sunjunchao@bytedance.com>
X-Mailer: git-send-email 2.39.5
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

ext4_file_mmap_prepare() already rejects new writable mappings once the
filesystem enters an emergency state (EXT4_FLAGS_SHUTDOWN or
EXT4_FLAGS_EMERGENCY_RO), but ext4_page_mkwrite() does not check
ext4_emergency_state().

If a process already holds a writable MAP_SHARED mapping before the
filesystem enters an emergency state, subsequent write faults can still
dirty folios: under delalloc, block_page_mkwrite() with
ext4_da_get_block_prep() neither checks ext4_emergency_state() nor
starts a journal handle; under nodelalloc, the fast path for already
mapped buffers returns VM_FAULT_LOCKED directly without starting a
journal handle.

Check ext4_emergency_state() at the start of ext4_page_mkwrite() and
return VM_FAULT_SIGBUS.

Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
---
 fs/ext4/inode.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 07a62d8569d3..0069592f75c4 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -7985,7 +7985,7 @@ vm_fault_t ext4_page_mkwrite(struct vm_fault *vmf)
 	get_block_t *get_block = ext4_get_block;
 	int retries = 0;
 
-	if (unlikely(IS_IMMUTABLE(inode)))
+	if (unlikely(IS_IMMUTABLE(inode) || ext4_emergency_state(inode->i_sb)))
 		return VM_FAULT_SIGBUS;
 
 	sb_start_pagefault(inode->i_sb);
-- 
2.39.5
