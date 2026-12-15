Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322375;
	b=xC0AcQHcF8QndFnOtSbKNLjf4hbiqbCDsOGfmr/UY8CFqz8b8gD9XwvOjNIqNc+MuMoB
	 KxgQ715p+2bH81R5xyU83u6oKplNSnsLJ8Ndt4DG1HpsOvi6bsM0NkJVFRNhRpJLj5n71
	 WwG60BzbNnj2mEnfZZeVftBaLO10I/q9B1uYehBiNLE0ZBZtNa+wA+KZp+Rbqyiyqk/fY
	 fj9zWHTSxwQrD61wqXexKG3hx3mObGuaVqgupXtHHFx7tbWm5s+LoTzXaTkTx/nHGItDB
	 Ts0THdtqMu4L5laaPVZ2ihANjOu9cSaIDSLQrqi7fTJqWbB5OJjZvruHX3jLn6MHSFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
	b=RsDZMFhQBL7JSAaOMii/GyI1aKqzv0cjpBfnIdaefdFglCQ4RE9dDH37ejobETFTmq8a
	 3A7iO86jVuQMZpIz5aISyEIIYtYUCTgFahct9lSHKJGNV3lBrXCXUPuggbhTqfiHozaOR
	 YPg0H8bPitg3Sbf0th5yRZhxFVfi4mqkyiHrfbq1gSMO5LwNXZVAbVpVDm1pJ+JYF3p4X
	 w0A1qDD4qY0Ljx9r9s8VzQHpVHROP7u0/8JqJvwPIGeyj6e9DqGYwbNas6RO/Zar7kA1J
	 g6GDxVRnJ9OEvccUG1BLVLcSZQYekTq8EHeu2KHKXqr7rB3BSJ73M+HpMSPVSIRdKHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G3Ie06mi;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B104660A2621
	for <linux-ext4@vger.kernel.org>; Tue, 15 Dec 2026 08:12:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B104660A2621
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G3Ie06mi
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-389adbf7965so16860eec.1
        for <linux-ext4@vger.kernel.org>; Tue, 15 Dec 2026 00:12:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322374; x=1797927174; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
        b=G3Ie06miD8Bc9OdwsJ3OsoBbOTXw4wB5rbIDr223Xz6O6OVhDDttbXcidqMEq/6F3Y
         CGVDoEdgUaPqVkjwc7Y325wJPjofssWD1PS0Ri0ypKEgPcjcAnsXZjy6ZmonycylFxoy
         covjaVJe+WSZmJNQxAvaQFoKWYMzkMYv8NLzPhSrcqJrpeTb+ib5xd0Udo44OYPzQmIJ
         j4L3nohrctB38exEw3sVUp/dJNXWExI4RX9JlvTtFZ81ZDH8q41WQDn6Xq2f23sI7Mt9
         XBXeKExgqGN1kGuCUCJQgPlUVfy0JXppibUf+hiVgI2UkAu9V/UtsXP383+PCo70Ar35
         Sk/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322374; x=1797927174;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
        b=UTfZhtv+lqQi5/TjSzCkSr7Yh9+lTOH84e79s8d+j+8KvS3jSGgUR/pGrQU/6xdGGw
         57H6A3xRcdx15yS00/V7BK+EFsQ/oRPJzdP7KVS5OoWvhukynsAObOygnVQkAP6H+KNd
         W1rZ/GTTZ3tiLzAT8WItVzrF+doo/NHL3VebWsmU9iHy/coA/lAuhOXfFCHRX15+yHOP
         EyAfPFV06EELAxTez/5SaijLWDhoFiFAPV9gtfXu7UU1R/8urysaJdVF9eXn1JMcf69Y
         x4PVpQVvXhe5R4F2RuOVIJBKrKSJ3i9VnrJwwYfhLMouRTlbcIUI+z9keVXCJ7Yps4KH
         54lg==
X-Forwarded-Encrypted: i=1; AL+hErHcz0GUqqcO27ff9G6Wup5kVtgEXKGs1VaIONwImy/EmdIR3fl8hTO8zoe2kbO/tUDaqo6XBRAlZ1pl@vger.kernel.org
X-Gm-Message-State: AB4q+uEWvNv20lBIOP8ZdUcnexxxDGl27eB83XZ9QEmm3cSMGBe1hq3H
	dAtOlJST7veufe+cOBHZ7qCmLRTI9VYwhe3epD7tDm+ejODnRp7OQqXXM22Ki2C6E1A=
X-Gm-Gg: AZFdTZfpAdK/e8yKq/r9UQVV6bnH508E3FUgg3ZMVXoit/gI+92XyY+Rb8kBhYbzxq8
	L+YLIHaWFP0JmLV9qh18ql7Ac1XvrYev9tRrspZW5jGaSu4igxXfp5IyuvURAsrkujfERDEEUap
	e6P6fGkyX4RhanLmNbyZLX3e+uOdmNtEBxk5bAT+DPPVqyqMPwydIS1uPA4EVCEsVoh/N4ujJ42
	OFa0pKomSZsyFQ0Ar9O4q5/W/gnfYAFTSJX31WBNYKWpesmnNjrBWBjqE7pMCc+Qe4wZZ+s2WZN
	M5an+NS2Qe2R/pK5Ea8A7c01sPnRagrR8WuNKNHqkltAlZ51NyabaPyl4dwGDDegenTMKPfoFl3
	flQraaR8FgZIF0bY/m0qeP81U8Byq8xes98YsuPAZjggH7VaBj1SWd3hejVkxu1yDGX9IJsdfvM
	c5PMbzXlJGiVDLQW5G+6V89it7TJFvWqtyI+URVLZuziHdUgT3n3iuN0z3YDryDYAkIax5kzb5u
	4//g1y9RP5KipYPm8evvHEEMPaI7ftX5AS4obPREU02qpj/s88pgOXUIOnGSK17T26z+zHdfQUn
	Fh6vEi3VPZqKulrvvOGc8L3AopAf9sMrkiXWTvwmSnXN6nXGWoWH0h8ZW3cW3MJl6R740sS497H
	0a0klq/fKfJSbAKoy4F6n0uufFy+6Gd4vHpoyqRIL0sfBcNFhMPNtgINlDBg=
X-Received: by 2002:a05:7301:410c:b0:385:5ea7:73f with SMTP id 5a478bee46e88-38a44914403mr1273478eec.7.1797322373564;
        Tue, 15 Dec 2026 00:12:53 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm3340554eec.8.2026.12.15.00.12.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:12:53 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jlayton@kernel.org
Cc: cel@kernel.org,
	alex.aring@gmail.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	neil@brown.name,
	okorniev@redhat.com,
	dai.ngo@oracle.com,
	tom@talpey.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	mjguzik@gmail.com,
	zhaogongyi@bytedance.com,
	hi@tychen.cc,
	linux-fsdevel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v5 7/9] ext2: use inode_set_generation() for EXT2_IOC_SETVERSION
Date: Tue, 15 Dec 2026 08:12:29 +0000
Message-ID: <20261215081231.96219-8-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215081231.96219-1-dennylin0707@gmail.com>
References: <20261215081231.96219-1-dennylin0707@gmail.com>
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

EXT2_IOC_SETVERSION lets the owner of a file change i_generation, which
is part of the key of the delegation bloom filters. Set it with
inode_set_generation(), so that an inode that is blocked from new
delegations after a recall stays blocked under its new generation.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/ext2/ioctl.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ext2/ioctl.c b/fs/ext2/ioctl.c
index f2218455fa47..13011533399e 100644
--- a/fs/ext2/ioctl.c
+++ b/fs/ext2/ioctl.c
@@ -17,6 +17,7 @@
 #include <asm/current.h>
 #include <linux/uaccess.h>
 #include <linux/fileattr.h>
+#include <linux/filelock.h>
 
 int ext2_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 {
@@ -78,7 +79,7 @@ long ext2_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
 
 		inode_lock(inode);
 		inode_set_ctime_current(inode);
-		inode->i_generation = generation;
+		inode_set_generation(inode, generation);
 		inode_unlock(inode);
 
 		mark_inode_dirty(inode);
-- 
2.43.0

