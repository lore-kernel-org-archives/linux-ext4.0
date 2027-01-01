Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798816244;
	b=Wi8Fuj99OIOCsqD2UCL9OnBCJs7hwTD3yteWpCgYyttIQTV1FaHBBIrP6536FEfK8oxI
	 0lXbSIHdttByBX4J7UzhdYfrO4Umb2v92V0J0AX4GhbhZy9LpQBebn/DLqn4mnsCmGy2n
	 wGKLWzOKOQdyOQFRyniYjzdU5Cokvj9RIFpD76EX2ZUbMquCCxB4iEzPvPY+1HKc3p+uw
	 wg5lVB5RkFSczJlUGBQoEIKSSYoqNflzWdLJ+GEBAozqc6xCgojIVV1nI+nTt2zRnobvl
	 kabC/4L/MMQ8zOwbCsNMwhN8orLoo8cl4PVmktAEsbAYUBmeoX9iBkIf0YSB5V5hbZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798816244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=wQAtHedPgRmb3eRf+hYNlxRCU6HyDTEHICjUzSQtEf8=;
	b=C4+SbMnkGBKzt+mntg/0rWJph9r7YmSPWckFR8r6+l+IZSIwVMlFGYivemtRQ5ybV57O
	 EjuubSEYaBKNCW187M7EWxdMw49a9E0uLLtK+gp6fdbViTfuStdHTwApHUquNuiRcnc+C
	 xrspvNOkVvgx/2PuhZx0nd7m9hIlFJbYEwlOndDT0V/mMfVHIFR0yjAttRX+bRn6aRi7K
	 8j+E7nUEzUHxN4Kgvisy67LEH9qT486lrPnfUo3ddzSdVj2W7SMCuBzM5igSrZhsLUeVk
	 SLL3avYqRaL/lqf8i8krtZLYa7kQ8njaUaF6s6yv8WvW7yjh9UbPcezkheknpYpgpkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b="Ey8Y/4O4";
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9369606A31F
	for <linux-ext4@vger.kernel.org>; Fri,  1 Jan 2027 15:10:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9369606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=Ey8Y/4O4
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c5c2c93c16so5921143e87.0
        for <linux-ext4@vger.kernel.org>; Fri, 01 Jan 2027 07:10:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1798816242; x=1799421042; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wQAtHedPgRmb3eRf+hYNlxRCU6HyDTEHICjUzSQtEf8=;
        b=Ey8Y/4O4lJKqqFK5SmbGWOsFLDdwtS4O4dTVOh4WaIH7wT3nJWbXo4gYrC/1bK+G+N
         ONyNahph8AnjOmC/i/hOZ+7HZoRkXG4Rlmimv1InLgdwsQS3+n5CIPSVrhDNjFrBFfzd
         ICvkXz0qckr29hefpTSGbdz6VZ3DvXS8lQ7WKbjfstwkKpWfcFr8WdoM+hoSTVax6zYU
         /XhBXcsaVHl4+S+oLnLwttSwQUAnXRaCHP1gsCdZHZ0VMUVi2yTKP46AHnRti8R09Zac
         C7hw8FuIHIUcmiPZ6q3kHTUyQTkeOMlnetzOcFtbca4Syai//dk8/ipd1pCcvshfUcAB
         fKfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798816242; x=1799421042;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wQAtHedPgRmb3eRf+hYNlxRCU6HyDTEHICjUzSQtEf8=;
        b=Bid/Nk1Kp0V3kHnFNERppB91gKOddmUk0myrYT8nsi0fHhhv4MNOXtcroWs+18io8U
         Kp9sRoc1QNw0/NsVB6Z7NmL9KgDvuk2JVLCtUAqsWT3wR45rTeNZ07W8EHT5nhpoMy4e
         quw2nqQbrv3Ll7KJhWJzQdopSo7tSByvymHLUOnLW3FzrGIWykgbFqreuK5vVkoANqHF
         bbz4Hg9ZOjP+xVFOyamdvzJ6aPjPEfYo7ZhMmZNNJvqsniTD2PO+tVTJHpfA1CdzpOkL
         V19mpdKAB8ULrjrR8SJd81t6c6LM0aH27OAmD0zCGWBPFJtryfnsUws/4KEC/x9F25F4
         SxgA==
X-Forwarded-Encrypted: i=1; AL+hErHdfVhlGS0FNjFKP/FAGBTNTsa8rqIoTWmnPD/4x3HT3hc9hPu1zl4Uk+/Wsl8hjm9dBilLsR9fhO7U@vger.kernel.org
X-Gm-Message-State: AB4q+uH1ac5H1DnxymKVTk1/5k3Lkm4MfR+Tqr1Qg8PRkqjSO8w/PazL
	vkPr+miq1Yi3j4R0E8+UQUd+v7up6dSB9bqG/ga3g/rqQ44w1PHsa1lAIRKwUfi+j5s=
X-Gm-Gg: AZFdTZc8w7MV1tSwKzJwsWZUPIOskMHVr595dCslv/M3IkUreQUNbNyLqF+8hyHwvxQ
	NKVIdS+zDxj51oxzXhJJ8AW+ISMfwWDNYr66eAR1SFdVhOyXYQTEzG0CzrRTr/p9GcTgm8UDcGo
	zCtXdTz6IEOR1DLAHWFm2op+MWxv+Le4LPA9Wvka/snc9s0vqXft/NcDFUXbLpteMRj5sF3ZkMQ
	aeVVMbq8IWGEi8vq6gG29zCJH49iJ99jJ+FyBesf4DP8AlA6H103aapEMdx822zhFHYMxKKlMuN
	DN6YybM+3/7K/Ya2VitaQMVzOJwW6PghShc172EpGx3RYHm081CUy8mpYQI0aHHYW09uunJmFa2
	nKv4dDKmSakn38QoSvDDRKaQobY98BiBLbfBoUVjsdp3193ob6UK5Wyfox+/xCD92W65nU6pxSu
	WUlsmfvyzo0Lj29Z0ibvdV+ruI27Js8y8R1+GCauhIWhqTefYcYax4/hMet/sxgHeGWfs5m5C9A
	dYYuO2LgN8Db5af7KguOhMNsZ4vs46RkO8oTa0JxYeYgtjTxFD87bExTNhb6OfjDqcjIrrSs3Md
	PLWPaO+7CIkRdt0x1CuBUNugesE+Snrcmyf6eixmhOHWv2WQw8ZA/9E+iFigq+AXlXmt2oDmgJb
	GziqCvg==
X-Received: by 2002:ac2:5696:0:b0:5c3:98d3:242c with SMTP id 2adb3069b0e04-5c5a33d280fmr9909257e87.0.1798816241805;
        Fri, 01 Jan 2027 07:10:41 -0800 (PST)
Received: from fedora.sphynx-tuna.ts.net (nat-86g.starnet.cz. [109.164.54.86])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c78d485f23sm78842e87.8.2027.01.01.07.10.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:10:41 -0800 (PST)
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
	=?UTF-8?q?Petr=20Van=C4=9Bk?= <petr.vanek@e2b.dev>,
	stable@vger.kernel.org
Subject: [PATCH v4 1/9] ext4: recompute the inode checksum after restoring inline data
Date: Fri,  1 Jan 2027 16:10:24 +0100
Message-ID: <20270101151032.1913906-2-petr.vanek@e2b.dev>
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

ext4_restore_inline_data() recreates the system.data xattr with
ext4_create_inline_data(), which marks the inode dirty and so sets its
checksum, and only then copies the saved bytes into the raw inode with
ext4_write_inline_data().  Unless something dirties the inode again
before it is written out, the inode reaches the disk with a checksum
that does not match its contents.

Failed inline data conversions take this path, for example an mmap write
to a small inline file on a full filesystem:

  mkfs.ext4 -O inline_data /dev/vdb 64M
  mount /dev/vdb /mnt
  xfs_io -f -c "pwrite -S 0x61 0 42" /mnt/small
  xfs_io -f -c "falloc 0 64m" /mnt/fill                # ENOSPC, fs is full
  xfs_io -c "mmap -rw 0 42" -c "mwrite 0 1" /mnt/small # SIGBUS
  umount /mnt; mount /dev/vdb /mnt
  cat /mnt/small                                       # EBADMSG

The read after the remount fails with:

  [    1.203967] EXT4-fs error (device vdb): ext4_lookup:1635: inode #4097: comm cat: iget: checksum invalid

Mark the inode dirty again after ext4_write_inline_data(), so the
checksum written to disk covers the restored data.

The Fixes tag is based on code analysis: ext4_restore_inline_data() has
called ext4_create_inline_data() before ext4_write_inline_data() since
that commit.  The failure reproduces on v5.19 and later; older kernels
were not tested.

Fixes: 3c47d54170b6 ("ext4: let add_dir_entry handle inline data properly")
Cc: stable@vger.kernel.org
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Petr Vaněk <petr.vanek@e2b.dev>
---
 fs/ext4/inline.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
index acdc65ce47960..360c06441c8f1 100644
--- a/fs/ext4/inline.c
+++ b/fs/ext4/inline.c
@@ -1111,6 +1111,8 @@ static void ext4_restore_inline_data(handle_t *handle, struct inode *inode,
 	}
 	ext4_write_inline_data(inode, iloc, buf, 0, inline_size);
 	ext4_set_inode_state(inode, EXT4_STATE_MAY_INLINE_DATA);
+	/* Update the inode checksum to cover the restored data. */
+	ext4_mark_inode_dirty(handle, inode);
 }
 
 struct buffer_head *ext4_inline_getblk(struct super_block *sb,
-- 
2.56.1

