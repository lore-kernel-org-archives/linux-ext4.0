Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796275497;
	b=Amos3pTQDnsmquxhUxbpXdulY5s3MCM80TzeGfK8gK7xum8QKKdumub5PVeQJKK/p6p5
	 JpGhUMqKvzGjpHK3DcETaC81ats1XMKgDZM7ekvDPJbHinwIKKnuKWafvvqIs/2zJ/JL7
	 yMwlT9KtntRhxgrOSxhQPpyeX26wNDcnJ9VJ+nv+visHEeDCHFBiBHAQEi6GZeiFO3mb1
	 TyDR4ehR2x1XIQHJoSZygwevDAQGEj2tinL6KMYZQqHzX2Y5NF1PNsUuqTib6nPxuIq0R
	 2+22rjnehZkZyzGeDEFwNERrySLsLw8+N7pDvJ7VsD2NUuY0mtvXdPW3MkYGy5HUQRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796275497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1ZMrKUT07XBMlO5yBHCsJx5Sfj8KaYSyJWLzhIs2m/U=;
	b=zliUoy6TavAVVDaSIhNRT+p109VlkyiV9EhRs3svlVrJuMaxJAlKESZorQ6NkRaWGnn8
	 AzGmN24g04I96JR9DGlsTuFEBM2tOUhYQVwpPVjTuEtR6TlgJFKzzEg259LwjpkBif7O5
	 nIDCbG1sPmQrr6liCRbp2fcWChLD9SMU2wM2Zy4fzvBFShphUMWsQW2okjMZqdnaXULRM
	 v+cM8Zc6n/MbwlBOOfOAumYcZxxX6xtQRAs440HoJ1XJgICrbhEM7a9tuM2JvmqB9Lcqc
	 vFiRkujIzPN8JW/vhAU6pul3c0yWzBnKydQFnOCL/xdHcKs0YmjJPicp6VTAY48eGdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t5Ybjbtk;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CB13606A32D
	for <linux-ext4@vger.kernel.org>; Thu,  3 Dec 2026 05:24:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CB13606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t5Ybjbtk
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f04e3bf46dso104658115ad.2
        for <linux-ext4@vger.kernel.org>; Wed, 02 Dec 2026 21:24:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796275496; x=1796880296; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1ZMrKUT07XBMlO5yBHCsJx5Sfj8KaYSyJWLzhIs2m/U=;
        b=t5Ybjbtk4Tg9Qo9mEhyN3u4Xz8qlPlIkm5Eh/xxQtsSUWSJRFD0dycC0LSa/breF3d
         LlwfXpfjmBhAyjF1NtCR3+ejg3fHvhSykAQBJnkh18yv4f+oeXdjkHy6mpAs4XmCIHS3
         2vc3xXYPFk90kyewohU93IN5nAYm+9LkWKnzINDctcrCrBwjrn7koai3PD5dqe195Rd1
         cX6+VjMy5tTxMFg/AP6yUzNxWfdaST+i+mCQKXjy/jJPzi2kcDISIlarpnKE5s3CkVIF
         ERukFERQybexZvFUuJEEs6gF/mWvGzURE7LHIYsI3l3YPu2cT2ivQR3e6phFEq08ls2C
         G8AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796275496; x=1796880296;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1ZMrKUT07XBMlO5yBHCsJx5Sfj8KaYSyJWLzhIs2m/U=;
        b=CmNBGdVn8CKdmB4EGK/iYMxGiKpzwtKPrBL973ooKRhYKOd7w7vNRmnOvOSnmdpYrT
         o7TZSPDuEhd/igzRoCBpn/92hmTBYOoT2b8GCho/Xe1cN5L2rGQ3rSk8+ukteWbmrs3R
         j8WZ4Ir74PfqsUJL2i2Yx5fxz7mZjysq6I5H1MvnQPflhuyM3KErJvyYunumN0Ek8hsQ
         1YyYy0W1uqZgJKCAyJ9pejlLOYKKKtkPZGcXesJOt2FEAkBpjJMrHGF7Pof6B1v5h8Me
         L9uwbbuDcKhQbniJFZXt503RlB7fQDbCmgShu179m7GHAr7QyZF4BqSrGBSpcbozhgGT
         yskw==
X-Forwarded-Encrypted: i=1; AL+hErH0j2VkyiVBx8cvYYi0357gjlzJ7u0KEe6LXlF2OAfAdN45k482aHa9dv019MAHzemuKnP2eheJ6vkT@vger.kernel.org
X-Gm-Message-State: APuU4Z9haJasyECdniAheKNbxnxbHd1O/5DYEwdbNlA+QuVxSKKxgiGb
	nYC89uRRbxIF1r//IKtjlbhuyY99JwwgR/E6AOYPvds8dUPhq1/tttsyxnIBgw==
X-Gm-Gg: AZFdTZe6o/sOEgN4X+8Mc0wzk0NktAo0IZ/iOsyaVtAlxjvBqKefLUclUQ7Lp9Wt/v8
	o3h/QN6pXaBYIBUJlT+YriHudhM4973obZbviyTSgZuH3IjXa04i6BWExpbat0v+MTob/lRQVUi
	W5ILcQ89/0cM+Ini6T5YYsnQHx+ZQv4HHkZ3+aLXzKSNBgNO6O368JFdJi5FyDQmzfZo6TMcu2I
	SOGXV6ejDSXqrl2hsakDUamV7Myx12p+igUPxoPmaJrP4sFIfoM64b1uwO8c21jg5veKNMV+j+k
	7PhRehAKPB8DxVVNlUEuKke6GVm+4ltyXxmLMYOMj4HPaRUziMVLliGC3Kl5HJTfYIb2yGeTNHx
	y5KKQW7pAxMjZ5baN0J0e7yQfLl13NA+b2aKLJTOzyiHhIfGpAy8sKbBGrz3mRc0q3wdtuQgsjp
	tFA88P0P9SYWcQCQ02NdV2pMpu2BOlFuqlpLz6paA64XIxblG0oUE8A44Kh1UAp0v5dB7N1CALm
	EnWJIo4XVY4ZIec80vSPB3iCwiYVoixQTMsrvbho7NeXMNBn7cJ+WDRkXy+qVdtQqKkd4ZoAZUQ
	nPITNOCR2nczDf7daQxqnWjNMQ==
X-Received: by 2002:a17:90b:5287:b0:3b4:d22:8601 with SMTP id 98e67ed59e1d1-3b41c8fa9c8mr40935872a91.23.1796275495711;
        Wed, 02 Dec 2026 21:24:55 -0800 (PST)
Received: from localhost.localdomain ([2404:c140:2100:6::1b:9648])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm2376754a91.12.2026.12.02.21.24.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 21:24:55 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: "Theodore Ts'o" <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>
Cc: Ding Feng <dingf3ng@gmail.com>,
	Jan Kara <jack@suse.cz>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	linux-ext4@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ext4: apply RLIMIT_FSIZE to FALLOC_FL_INSERT_RANGE
Date: Thu,  3 Dec 2026 13:24:48 +0800
Message-ID: <20261203052448.53714-1-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.55.0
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

ext4_insert_range() grows i_size by len but checks the new size only
against s_maxbytes, so an insert can take a file past the caller's
RLIMIT_FSIZE. On the same file, ftruncate() and an extending fallocate()
fail with EFBIG and SIGXFSZ, and XFS refuses the insert.

With a 4096-byte file and RLIMIT_FSIZE 4096, on v7.4-rc5 (x86_64, QEMU):

  ext4  FALLOC_FL_INSERT_RANGE(0, 4096)  ->  0, size 8192
  xfs   FALLOC_FL_INSERT_RANGE(0, 4096)  ->  EFBIG, size 4096

The same gap in the SMB client was fixed as CVE-2026-98127 ("smb/client:
validate new EOF for insert range").

Check the new size with inode_newsize_ok(), which sends SIGXFSZ and
returns -EFBIG when it exceeds RLIMIT_FSIZE.

Fixes: 331573febb6a ("ext4: Add support FALLOC_FL_INSERT_RANGE for fallocate")
Cc: stable@vger.kernel.org
Signed-off-by: Ding Feng <dingf3ng@gmail.com>
---
Reproducer, run as ./insert_range /mnt/ext4/file. With this patch ext4
gives EFBIG and keeps the size at 4096, like XFS; an insert with no
limit still succeeds.

	/* A 4096-byte file under RLIMIT_FSIZE 4096: FALLOC_FL_INSERT_RANGE of 4096 bytes at 0. */
	#define _GNU_SOURCE
	#include <fcntl.h>
	#include <signal.h>
	#include <stdio.h>
	#include <string.h>
	#include <sys/resource.h>
	#include <sys/stat.h>
	#include <unistd.h>
	
	int main(int argc, char **argv)
	{
		struct rlimit rl = { 4096, RLIM_INFINITY };
		char buf[4096];
		struct stat st;
		int fd;
	
		fd = open(argc > 1 ? argv[1] : "file", O_CREAT | O_RDWR | O_TRUNC, 0644);
		memset(buf, 'a', sizeof(buf));
		pwrite(fd, buf, sizeof(buf), 0);
		signal(SIGXFSZ, SIG_IGN);
		setrlimit(RLIMIT_FSIZE, &rl);
		if (fallocate(fd, FALLOC_FL_INSERT_RANGE, 0, 4096))
			perror("INSERT_RANGE");
		fstat(fd, &st);
		printf("%s: size %lld\n", argv[1], (long long)st.st_size);
		return 0;
	}

 fs/ext4/extents.c | 4 ++++
 1 file changed, 4 insertions(+)

--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -5875,6 +5875,10 @@ static int ext4_insert_range(struct file
 	/* Check whether the maximum file size would be exceeded */
 	if (len > inode->i_sb->s_maxbytes - inode->i_size)
 		return -EFBIG;
+	/* The insert grows the file by len, so RLIMIT_FSIZE applies */
+	ret = inode_newsize_ok(inode, inode->i_size + len);
+	if (ret)
+		return ret;
 
 	/*
 	 * Persist the pending zeroed EOF block to ensure i_disksize
