Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590653;
	b=KHOBKX1LWQL4QqAAh95BAEJl3gR3wR4Wa94xr9xbY8rqljYF1bzK87pzUKzZ63Pgetix
	 US0NjqGBuKYpZBeoLhppSCxXYfL754jwhuQ+AcGNHeaMQA8VQQ4F+EFdsPgJvEZlSKCzH
	 kzmN1fQLrQGiD32azPRH94db8tSMyrN6yd+4yqGD2Dcgnz3Wtj3nmO93nN0LWtDT1jz9S
	 5LxxcGWpXlkHACUlvybImJp6wu8o2wlijQToMZtP0f4f0P/qji6bDaYvvt8jIYAgSQDnn
	 yyXLPw9lpWFzbk7Db04IC4X927/K+FR+wMnpRtYcCrt8QLDT/NjWa/LvZ/hRj6mG6VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
	b=OIyL1B142J94ctDG1042RhwhQu1FHKwkV1svy9bViWhbIhEVgWfYDIJjWUAtFlKKPzdM
	 EzN0lmUdFFCtGjSq7hJWunNfQgcs0r8QqlzyZqBgb5sldNSDV7PeIpPRJ5Zbqz9scxHIv
	 JENVPouuaFuLKfN8GM24iIlmEtur8mIHvqNe+TEwhocrWEpYYOPjz3PfVpY56RQLKy1KJ
	 z3PFApFJG/EWMPakOJbyjPLp2BGbvXs/big6dBEzMy3eXlQSPAfANj+7wGlMpMjQ30dh7
	 FOlPBX/jq4iVtwi/7sNBf/uJhj+Kicv3nL3jmPx2EzOhMGczk7diFTmMPrkew4YhLrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uBrSeVhD;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3492D60A3804
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 10:44:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3492D60A3804
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uBrSeVhD
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38741546de9so472027eec.0
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 02:44:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590652; x=1798195452; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
        b=uBrSeVhDzADdoPnaoIBjnGqkWwbhkWGsniChQoyTLVeHv5XXJRDXQ1IW6J11jdJeVC
         DKYH4u01eLq2vwSrJnTL3qwZLD5Ew+P2y1f9+OAbF/pDVCGTbXfOJqxg2d5nhVOdoABH
         hpcLPrs6O4SWR4NHvb3BYBjNEvB9y3aaFkzgOlX0MwuCcog+CNtoqwGM7S13QXq5okGG
         mZtd5CmIlrF4whpgPBzyETxVPDWQnGr5r5cp6e53DQ0WSufzVoSaD2DM1kRf9TyLWY0M
         7UgQuiCLo8djxyHWvBDn7LpKGci7qdKti11eUmT2cp3hYV5Tj8YsJwDvIlE1ebiT1tFv
         irHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590652; x=1798195452;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kk4AlEeRppLG7JLK2DoE/0nYoMbOoMro/7VtVvdMCAA=;
        b=zYLLYy+9fHeOnWxg1Chrcnt4LQT0bF6UiQ6YCswEGwhI6+V4ofdA3ie5HMcYX6itC2
         8+nhTgXplqoyUjpfSl2s76bFQKKC9TEbqphCu9DTHYw/ae9O7eCJIy50nF/+ShIaRUxJ
         Mp3qBBt2tWWVvQtaGN0O1WLgJ7a9J7qU7PS1YkXsN6qAymQoH/Hg3gepqqgIQzn5JoNs
         COa/BxFv0DMWn7cF9I2eXQkhDrUlWqvaaHmkkNHciOnC2LJq/S5e2A+/7vbKTjbff/2Z
         gCpUXG9Xx+7IOib4fdqlZvU/0/ydXMexny1YuSYnsKtzYrDWPERLf6kqoYkZFaGutldM
         k4CA==
X-Forwarded-Encrypted: i=1; AL+hErEu8kZ3aFX3OtItUonahH4otfftZZiZP9fADOcGWk5NZNAq67KhCNFhJolWWTqcVhzQjI5ReCCNfya/@vger.kernel.org
X-Gm-Message-State: AB4q+uFg1uztbKAi/Icz9mB0/CtntZgc/TGS7q/OSScLRD/LnqepH5nI
	BhBFQYfFXOLaYGIR+qRjCf5xvU4Zqzpwn0S1kPfXzDwVkibSG8hioeep
X-Gm-Gg: AZFdTZcsil7Ac9e9VeCw9xOenn1+NI9SttOxFYAfo4PW5ImA/0Y+uU8WNGGwDS/Cg5d
	4WdVOouZTEDKjj+7Jnvx1qAdh9baWM+qrHcSuK9l4jl78vCL3dQ/x5tRrg9jSBvEusLLjRUqG5Z
	GWcsYrWwLoZMS8jGSmpCl8BfdY31PFQvhqgnbFBVgPd2grt9HGjCIg4wfJoUDfuJ90VVkEzJ4cH
	X8NOiY5KUEdJFTZ+sjWMYalNoMdVH9Bn6Lujp++56eFw7rAEFCvpV1tMaL81vPOld1xAgyF03Uo
	jzXfgJ7mjLjF/y4l4jkenKRxB0Fg8Mu356EfaUui6qc5x6+RKAUyVnHKreeP5DYLlz+jW8vm4tE
	rgQUUgcaQwRkJRsoNOkrlyCFf16xqZ5r/yRuEY7rnBPVvKDajpNcwQJkUYkNDhBEK/pfLojvCou
	/1kcCKyR+uOvMtURbU3B1FVHCeeNDPj6UybkR5U5fvzsL090pp3pMIVIMGyvLOnUdUNGtMx09HB
	bp68qlrX8ueafxv+3ExXZN4vJqnNmOIaFwTgKEEovIufvXXiLdrGmXIqmUu1B/qb7KBPws2thZg
	BpoPO3iReGxjgs3F47OLkxYxWevZTgBPtZBGDIbLogAiozaBWY2c1FjOoYPveUgCZDyK1E991iA
	/qw7+0BtUsNXZSmQ2YOG8H/S1UW6MR5TBWue2gRFoW7RT6Ay1tdRAXYcbsh4=
X-Received: by 2002:a05:7300:a59a:b0:386:b26b:d67a with SMTP id 5a478bee46e88-38a725ca4c7mr5505992eec.12.1797590652096;
        Fri, 18 Dec 2026 02:44:12 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm21884803eec.18.2026.12.18.02.44.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:44:11 -0800 (PST)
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
Subject: [PATCH v7 07/10] ext2: use inode_set_generation() for EXT2_IOC_SETVERSION
Date: Fri, 18 Dec 2026 10:43:52 +0000
Message-ID: <20261218104355.47010-8-dennylin0707@gmail.com>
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

