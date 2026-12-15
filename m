Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322376;
	b=wPHcB4fCdkzAmijOoMWXq+Jl2AyvLMkn2IVyjoWqQOccHzTSI8WvuGtWokwjmRy2mQFD
	 d+TCbHkRFuTvQFGX412kDumwehOX2Z12mpazNwSxPNk3xGNcZdvSN84AVywUfoLRXNsVe
	 YVi3Dcm1KApu92rvheu2Crmi5Qq0g8wI5IdazustOjoF0m4mH7LQoKQG32yJIJPNU11Fm
	 /ngkugQ6Ah8EUkXmLa+u5xcgrPNOTrST5v+VjKcwdXUybcX/X7oMkV6EUhEI2uytbW+2H
	 sL1QbpHdE7HVGvPWWbH/uMDl+6abdpLeOiDjPg4tt5Dg2h+EHWmGcYmsJFPvx+rQrXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
	b=vs95pFiC2flem0livYwjMOPN4hfz/825a93fVJspcCqGiqVjjxsTlBt8kJqn4geU3TvW
	 BKp9EZmAYzNOo/PNVAe47Td0j0dBUxPIf1inC8E4xGfWMgOBihXw8kJqCZYc8sBF1w8nY
	 1Xm+ZbjKBbrOQNJjEud6HHt1S5Fk/vXxa2g87bQlO/+fPLnx1GdqqQYxaNTUXAVKs38F3
	 /GCPh3jl84q3TGai6V1jWSFaRx0DlZsW3t3lf5tBQdg558XNKqOrIrv+0abSMR02XUrZg
	 ZTBLr5qEYtoEhJyGaVW3vp1jd/ykPnmvtnBUxffKOCPhO2K4xNRWwuhXj9zfDq6ttVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sNPImUIc;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B758960A381D
	for <linux-ext4@vger.kernel.org>; Tue, 15 Dec 2026 08:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B758960A381D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sNPImUIc
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-382afece6d8so89332eec.1
        for <linux-ext4@vger.kernel.org>; Tue, 15 Dec 2026 00:12:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322375; x=1797927175; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
        b=sNPImUIc2g/UoUWfdQdst6puw53VYrpL0/XhDQ2OMvOk5E+aj37VQwfECiSo+l2zzs
         kCilgLKXvcEfY0RZawfZMlT7VJB06v8/bvfbrmIrPI0BBSJ63H+vA/31sAneKFsbvfAH
         7jY5KM/YmLgOHj9PrSpWxi2kzSwOiYDFEgcr0oEaNgOE9MLPpCAFllfC8yyG34+0AF+w
         IXAPvOgbmjJV0Dx59WaUM7No2IHvPHAkMKeqS2ghXNI+kRZPiIyY5aDGYXidB4MaextG
         u3nd6bJpTTKqHjQcrZHHNcxQA1j5V3rntdPgsw874hn2g8KVXCQniDqvBYSnxg6VgzgP
         Nn6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322375; x=1797927175;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
        b=XqzvLNbMWY9TgPfPEc+Hue/ahiCkge2tOOrZGm7qAwACcSmBE/4jOYBQW8ZhzZjfJt
         qGCAc7WAMJja/4xrzLnrw9eZmDfGmpOEyqEp59Gjg7sHEychoLqsVt5x6/wqRkCeBeGg
         QHlgyE8pakIcAgwtVo/Yr7a65NS1BE0l5cnYyK7/PJErftpudU2GAEwtRAMxvcRU6p0i
         1uBvAXNYAASE5NAas51vhd1cgcofU+6k4WJ2qUBi+FhGdpuH/c2NOU64LPp4Jpu+atFT
         kWbAHV56R9IRKFmqlWQuqO30F+PaonpnyfIEkJFNMlUszabn8/WiG/s/Z7gHtRVzszSk
         QcYQ==
X-Forwarded-Encrypted: i=1; AL+hErHr7j4WP8FQMWSTOma/MYHbMQFi407VkQQYW5G6y39G4CfguwxRPLGHyYu4CAp/PB8anABqSydtI9zc@vger.kernel.org
X-Gm-Message-State: AB4q+uGs4r4dYexlG7EZJxdy45L8DYYJPHI2lAe83TfFvbwTNwE8Z1p0
	vMSwMyEe1HYHZ4Q/OSf9Lsc4xOzgjj0aALdKzV6ilnj85WdxRSsdOq/9
X-Gm-Gg: AZFdTZeaRfsj1P9BCBI+Kh9z2KMHppqjEEG7q/WXGXZ7LX6Kj0JlkSZi8k/VPXlzXgv
	3dsmTSMudGSydKA44sUUdXqbgALQ6IyYhf3iVgrgTwqFJh2AkMB3Xbmnz+P/Sx4aVuLl9c/ZCa3
	OZM4xrWJEB/iv2XWM1PGeS+xS6moWnBmad+KKgqbjgFIzUKkPZ3oB/TuXrKMxxUWSUVuSmx6FzW
	msRlg7+51pv1/7cYbPi+99sdHXuujs6bIKUuLNwKAs/NjExHxj+luRxxhMnKnRlKMSccOL+EXVj
	8w/G2ZhE3+mxg7qkE/Fm/zXu9Mgjb2lodEO5fnz15WeaNznpzX6Rhn0FI/TZCFeVn3L5/HvKoYg
	U9YcewnaIE8CPe5w9mpBrnzTPJemO2wtOzDL0NgqNZxnNCH6VDidYr4t69ENis9rctlx8KdcLQX
	mgdaiH16KFPJ9/Q/mI7w6ziLB1IZOP96rDe8+CHL6UoMI5HcMuzllTdUdUNWtEIHVRBCNyEHAbN
	JFGwZsuLQaepnc2J0S11pXzag4f0rjguNFe86v4GR81ILiGz8jggc0w1YdonegpRHpeAzHoBMSY
	CGiX0bOCVAEqxnuXTcEc/vZFdwW0c36LAANPXCgN/9oeF2Xs09aOGEcgkgO05o5/f2Z1eeA1lQ+
	RAlHEMDeOZMCAuXrIiHZcozOVn36q/tdHYcsan3qQfr4dnceKhl1cqpDnaww=
X-Received: by 2002:a05:7300:ec0c:b0:389:ad60:9c8e with SMTP id 5a478bee46e88-38a40adea6emr2103262eec.9.1797322374823;
        Tue, 15 Dec 2026 00:12:54 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm3340554eec.8.2026.12.15.00.12.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:12:54 -0800 (PST)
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
Subject: [PATCH v5 8/9] ext4: use inode_set_generation() for EXT4_IOC_SETVERSION
Date: Tue, 15 Dec 2026 08:12:30 +0000
Message-ID: <20261215081231.96219-9-dennylin0707@gmail.com>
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

