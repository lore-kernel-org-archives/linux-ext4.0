Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529421;
	b=rE+oSVlPynAFrNrBbu79ENAfOQx7eLYG44T8bFAvUeQPQJoiLHzwyBBpngU4I0YpfXEu
	 o7GRhJbFY6bVRphb+vzLK7Wzy4NVJA6MQZ+NGKPWKgjpaS1lCvBRnhsIwbMklQm3IsWTB
	 xkBdJW5q4uUEMtwr2+Vt/OVg1fIQQ5sqT8ap1aeNmSho6ioI6/sODVT9yzAmQYBZIbl52
	 wFIcoCoRwr1TO6LYMWrRW0fKoazZSkcev5H8yz8ITtOE9fhccpg1jmJHcQuH3CeEAAHmu
	 EMIraZC6KYZysJAyTttLE0eKQ1d/AiXhpcJvEKH4aeHNRHkTLwW/TdpZqazLPpnsZVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=KJFyKZiqrtWemnjOuJV1YAx5fUIVEHQmvoxIE5wjOZA=;
	b=y0R/xhtJ81XTqHE4qcbcAXAdc9S4I9+DlRSvtEjrUXjl9HuSNL0cjhBRQCOEIu2T6uxz
	 ha5pHuTtswxCzu5CWGsm317q0vf8PWDKurxyEvSJvHYy1f+jrcfw1jiv5P7kD/u4jJpD+
	 QJcuwj7z6d6fIaQeHvCb3PvS1eF+l+vHZKX4UveeuNUVuYYQEDHvT7VzgWlstCL8JAfRD
	 P/U60+VxpIO6NvS3zkfsKyWdmo4sBtyzaAm8B3TNUKD/QX1g5U5Y9BT3liF+SoR26u3S4
	 yVXw4CZZABqOOgPRxFXR+KzIj8+FmvboRAInCxDUgz+AldnEe1jLRWVaCn+mdMoKp2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=05fkbqrS;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EF74606A33D
	for <linux-ext4@vger.kernel.org>; Thu, 17 Dec 2026 17:43:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EF74606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=05fkbqrS
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f14dd53363so4555365ad.1
        for <linux-ext4@vger.kernel.org>; Thu, 17 Dec 2026 09:43:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797529419; x=1798134219; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KJFyKZiqrtWemnjOuJV1YAx5fUIVEHQmvoxIE5wjOZA=;
        b=05fkbqrS+b/o0mhMncAVbduwdPSgbcHov1cMeeTFE8CItWXqvJyG40NsxHO/h+efB6
         bqz6bX6ZQA7jyqJ5F1xYDGMZLVpp5DVBH4KZkNU0N59Rv/HHS6GhuAhuR3dkh+IeCErZ
         11YqV3/F594EI7pn55rMwmTIQliPu1HvnVP2W2UjmE75K3Wc004O977/hBKWf4s4P4LR
         Wy5VX9ZkA+N6hFb67JuE5WdheGHjlehPLqZEMq6wH2BsH3tnb0jyvyGyDRbyViH9380Y
         osuwrSieh72x0MFaaZeegdxGHQweUJvZ/4VWAkZ7hKeUztknq234DOnXiFQv+osY9vl8
         CBAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529419; x=1798134219;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KJFyKZiqrtWemnjOuJV1YAx5fUIVEHQmvoxIE5wjOZA=;
        b=wfTkIf61CB6OVtBdYjwdDUPQIHFvSOeV4YK1Y+L1ZmKJ/eQXis53dCxS/LQEFmui2W
         Zb3KLwCIYstpO7HVN79KUvjd+KMJh9VxXXq/Pv2xPJLnk6urG+TXk7TkVVHuRPGScBtV
         jcblWGVvaE34susI8N7G5T5I+QJYP+e/9JNUL3jxibuHV+tx006SsqSNyx81DhMSaGA2
         ATGKcBVMU6UNDsRiPfCGo5fskR66Rm+uBhdDoOCJW8m5Jf3dB5ok45X7FLoR9MrOBfON
         pFkkF6dvq47hzCxIigYPu6zXaGzo8AKjGOkifWvWViL328FZixSzMcru/M6OV2HR3CE8
         Wf/A==
X-Gm-Message-State: AB4q+uFz7OakkOM9G/ydcHoUh4j47IZRGlWwUyePmQipPc9+uNOvgXxC
	Q1gkQB3hFO9W3hFyz/O5aSQo5dQLJhlGYFdIsjBEpSFtj4oket/tUorrv8uoAbc1ySt0XQ==
X-Gm-Gg: AZFdTZf2/NmxvNpWbZd2wcg66kEf9U3uPLIZgmsyQF5A31SuEHqxEFr5+G0C0nADYIX
	b2M6eZoHSjmbJGPnaYGxKDQlacxGn7IIhADm5xaM0k8fhbl5bDFRyiBCBaiylWQnQRPULfO+viw
	aRHhW2aYdLPDwZ/uJAuLCoraOPEIRO3ay1ue7BDVXRnevQpwJDORsmFyKD/2+nD/zY6TI7F+hJS
	wFdgKNF98pBaFMjJETBj0EpQkMEfqK8u/2S143gGN1qJFv7sksspTJhBwJzBonc89PeoUC853t+
	Skvns6nFgHcwuqhRrp7pTP+ienlAe5YY25qcQwEaPUEo9PVMoCuugRSE60gqyS1y+PCtz66d83+
	52VIUJO0yyADskTJEZY2r24rjhlnXjoC9WvtF0MOeLJ48jAVsSXmf7cnjUbmN6wePdSo8PnP7bA
	zmwD2VmHzsW0D1g1mCuOE0PUH2JxRpPiXiLS5A/rwS/NwwFQhpnyif9GBW86gzA9G2zwPFWv25+
	ukNXvEpSUAsFMq2y4nbImGs1isyodhepcXg46eNXYkLX0b4PkVn74qskQpKYdyWK5pXJY7flh4i
	OuJTz+sq4sagGsZbRy722z44TQvaiQHF40WPjg14boK1C6f71wLgJiL5vaodgPY=
X-Received: by 2002:a17:902:da88:b0:2f0:b599:8c98 with SMTP id d9443c01a7336-2f5490220dbmr24649415ad.42.1797529419077;
        Thu, 17 Dec 2026 09:43:39 -0800 (PST)
Received: from localhost.localdomain ([61.149.15.167])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9b4bbsm79570485ad.44.2026.12.17.09.43.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:43:38 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: linux-ext4@vger.kernel.org
Cc: Theodore Ts'o <tytso@mit.edu>,
	Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Baokun Li <libaokun1@huawei.com>,
	hongao <hongao@uniontech.com>,
	Yifei Chu <yifeichu24@gmail.com>
Subject: [PATCH v6] ext4: don't lose the split error when restoring the extent length
Date: Thu, 17 Dec 2026 17:43:34 +0000
Message-Id: <20261217174334.1082289-1-yifeichu24@gmail.com>
X-Mailer: git-send-email 2.34.1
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

ext4_split_extent_at() truncates the extent and journals it before
inserting the second half.  When that first ext4_ext_dirty() fails, it
restores the extent back and calls ext4_ext_dirty() again.  Since we
reuse err here, a successful ext4_ext_dirty() here can overwrite the
original error and return success to the caller even though the extent was
not split.

Fix this by restoring the extent length inline when the first
ext4_ext_dirty() fails.  This keeps the original error instead of
overwriting it with the result of the second ext4_ext_dirty().

Fixes: a985e07c2645 ("ext4: refactor zeroout path and handle all cases")
Signed-off-by: Yifei Chu <yifeichu24@gmail.com>
---
Changes in v6:
 - drop the fix_extent_len label and restore the extent length inline,
   as suggested by Jan Kara

 fs/ext4/extents.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
index 125f628..5198126 100644
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -3238,8 +3238,11 @@ static struct ext4_ext_path *ext4_split_extent_at(handle_t *handle,
 	 * after ext4_ext_insert_extent() returns,
 	 */
 	err = ext4_ext_dirty(handle, inode, path + depth);
-	if (err)
-		goto fix_extent_len;
+	if (err) {
+		ex->ee_len = orig_ex.ee_len;
+		ext4_ext_dirty(handle, inode, path + depth);
+		goto out;
+	}
 
 	ex2 = &newex;
 	ex2->ee_block = cpu_to_le32(split);
@@ -3287,9 +3290,6 @@ static struct ext4_ext_path *ext4_split_extent_at(handle_t *handle,
 	if (err)
 		goto out;
 
-fix_extent_len:
-	ex->ee_len = orig_ex.ee_len;
-	err = ext4_ext_dirty(handle, inode, path + path->p_depth);
 out:
 	if (err || insert_err) {
 		ext4_free_ext_path(path);
-- 
2.34.1

