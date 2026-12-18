Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590654;
	b=nrmQuDnBAHKfdvuYny1Mr4EMMMHQhOaVk+OY72Ye9YTfebxsTmiy89ciUr7EwMb1upXn
	 sSYij2992QIC5QUaeJ4kFMUPVO/OhTbigEaolg8iZtTph/1O2rgYB+KY/QM5SpfVxCSl5
	 F/ITIzQTbzGVq7roi+Z1s+HSwREWUIsnA1JvBhlbKSgZnbbHdq35XM1Mwub4NSip66yb7
	 HHgiBjgMe+6s72eqdg6b8uciRj2qPi5nRLLhKMf5RPLEmcJqqjEVW2gYOA84LQ05ZKkFn
	 Ijvh7gbixiJCPrKm7x0yHUxXyZAzBWy7eFse5Q6LaIqCE3PPzTU7fbWpRudbLMhuJJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
	b=OQ5sJpSNIgqoRqFr2z5MmCt6cDgg7XtkI3M+HgZISusDrZWHDAEM212u4cqO3IL+gxxQ
	 2BUyybmzCIK+1/fw7g9ybGDQcMrHgLrgIB8PxALhbZVLNdWq/N0Oi0XCcmrhn4RtAvXEq
	 wq4JzvJsYSBRwerU1VBN+cClAC5uOd+rTwh07QwROJL0CYPNo+tt6CrR5TN1jbaDhj1vp
	 biq0x2+iRdA/wz+Q7JDs8+S9fglKKmAOBv8+M/XI4ezxOr0wUisyzq7SbE9W22Qrjl/Up
	 Ii+aysKUP4PhlOjyxXsMiCVA2TULmgoeTOwDKat0dpaeox6+2K5vleYG2sS1MonZgZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oFFxBuwf;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3847360A3817
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 10:44:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3847360A3817
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oFFxBuwf
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-38753d0732aso454968eec.1
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 02:44:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590653; x=1798195453; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
        b=oFFxBuwfffRcK8NGR2C9pYHwfSL/uAzAwPI73UEtdZvcWuQUuBBI4cfFIy+lS0sxUS
         Ih4p5m+X2qnpS246moHOBmN3P25V/i9qanhRr6ifjALYHMIVIury6G8dz9VG/a8UTE5y
         w2cylheOTx+pzP84ILzV0NGcXj/y4n4+R/amil8Z9SCV5pZSrE3GJMotkIjMj0+sj7zr
         nIU4In6KvKWczTJ4VhUmHaI90npfZo0wd2G9fH/1d5bpk3vkwk48ZegUMKhgp6WkWme5
         53dhIeUxsf3yiOLh4RlIQsH7joVNQsOpCuSY0jyD1dYfJ1TlSgU07HvAsyChdJYgbIRw
         VjlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590653; x=1798195453;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
        b=sTGaUDcoswZPdEkQsmi0zzcfFaJrlg0uqn1KS5zgPLVGx3XXN9pZAvFmEFpU6h1Vkg
         4681IUEr4bjrLL1DoD4usx9z9Y/XYBQpXQKHZvghJ3Or40VE/1QjnBScCVSTKP9dnDk7
         WWzvSsDhVPRdzIRoXUebF7IbE8atE7Zsl0cE+cfgK9Fwzc4si4rpcQd1HVkpDP4hr4M2
         jWayM5p1HNDBSnGxtc8zpa1ClTMg4LI5zoZK2eMym+ORFtAOrB4ruoBsMcBXe2+lA6Xj
         ow7WtNQqlcUbcmJTyOBt7SEc1vxQygwRpXrMpbuk9FNQe9aNJGRsph/bHI5PT3mWNAV2
         ayVg==
X-Forwarded-Encrypted: i=1; AL+hErG4iUhT+qXEyPQ6lqg4pdINJR6GG13dZ3wEpBVQbp5sN1cniVa2sHcnDcghzYPh8DEXAxFGftGme9fg@vger.kernel.org
X-Gm-Message-State: AB4q+uFohuVKApHeUdGGXFKS9Ork4mZrX8MlktC74UmAtp3yY+BCuCEN
	tpTLee/ETpHafjDqdUz3Yf4Yb4eJ5qTmIEQYVuWpbQMaPMDLS54x3Orv
X-Gm-Gg: AZFdTZetxoMmwqua98M5dLpqM286uwS+uzMJHqUHmEGDSajIKulReIVVEZn9UqSUjzJ
	MBgnxKHEUdFg5hFW5kJM3pEAxBjUDIm13JQXOk2cXps846wwFlCSAeVSeroowrAZbXIenPM1ia9
	c1S9wdVjO8T4OQMwjkm1LMpfIPakY95/RkOV/V4pj5pQeYe+M1fSHs+t4GhEgK0hQ0cOSgXlHcv
	p/IeaZgqv85LKEeo7inf3sTyGC5gXtAXWJuo2SA5SSMcKYtSTAqZey4XbkdEdT90TaEYJiEcYqm
	6E181J6WvmpTQWF3sl28fmxJEMZjuBTpt4vdNPAF8+RasO2l0005TnrrbfeAt7BIQBUQgLXkcl3
	R91er3RQm5iOUcEGO/ac1ux2c9AYLrwwGnec1Rzx2iOecjaO3sC2F/j8t+j+DmJN/FjY2aOA8Vz
	HK/XtP4CRaJ0WhP72ET/MJhi6Pljnwk0JiO7ZWN1xxDhDwY6uCZxVHAqLuKQTXBGH3GSw8bVZYc
	04tgcDNZLTGhg0ySar2Y7KzyErerTW/K4oNUHRnuWgAjhfYFGquBncjWAOQISgSfT18E6r6HftJ
	YReo2hBii5ItFEB+0I/MawvpLGRN74J7SI7nzp2LmXIJ8IdnzRzItnxkN1sWSlK2jEMLOwgbu/L
	C6zNQ2ru8m4pvLbqM/M2jglLp4cSGZ5uuoLCLLq0DmEmUY0Umx5gxnOUOduo=
X-Received: by 2002:a05:7300:cd93:b0:389:9662:df38 with SMTP id 5a478bee46e88-38a725a0768mr6730100eec.5.1797590653293;
        Fri, 18 Dec 2026 02:44:13 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm21884803eec.18.2026.12.18.02.44.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:44:13 -0800 (PST)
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
Subject: [PATCH v7 08/10] ext4: use inode_set_generation() for EXT4_IOC_SETVERSION
Date: Fri, 18 Dec 2026 10:43:53 +0000
Message-ID: <20261218104355.47010-9-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218104355.47010-1-dennylin0707@gmail.com>
References: <20261218104355.47010-1-dennylin0707@gmail.com>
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

Without metadata_csum, EXT4_IOC_SETVERSION lets the owner of a file
change i_generation, which is part of the key of the delegation bloom
filters. Set it with inode_set_generation(), so that an inode that is
blocked from new delegations after a recall stays blocked under its new
generation.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/ext4/ioctl.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/ioctl.c b/fs/ext4/ioctl.c
index 83630cd40712..86870fbcd216 100644
--- a/fs/ext4/ioctl.c
+++ b/fs/ext4/ioctl.c
@@ -14,6 +14,7 @@
 #include <linux/compat.h>
 #include <linux/mount.h>
 #include <linux/file.h>
+#include <linux/filelock.h>
 #include <linux/quotaops.h>
 #include <linux/random.h>
 #include <linux/uaccess.h>
@@ -1611,7 +1612,7 @@ static long __ext4_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
 		if (err == 0) {
 			inode_set_ctime_current(inode);
 			inode_inc_iversion(inode);
-			inode->i_generation = generation;
+			inode_set_generation(inode, generation);
 			err = ext4_mark_iloc_dirty(handle, inode, &iloc);
 		}
 		ext4_journal_stop(handle);
-- 
2.43.0

