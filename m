Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588964;
	b=jfhMraolIPFfhkgq1MjlDUh3OiyXGNO7iw7D6enNOT11uaXLpddaigAUmKd2jaVFLM66
	 VZSFyJcXF2L23AlA7FQcXs6N8oo0QsHqPGvikG6aLPoWjGCVYnqUNXMIB/6jdZBVOPUxV
	 DbSBRuK8Nfkdwp2YSwdCd3MMgBoBTpVUbGEnbVlmh/SXIsvFRpP5xVuPcSe2kfc8hQdvx
	 HhoVigvckH2PUfM2Uccuse4GD+2gMeM/gZ6zJWus2W8TyqmwzO8sFKH9mCQ3ShZ2cYiE5
	 BLdFm2FF7kCR3FFA0XtYt2PYcYp3GOO94NDmx8oEUjD0zPkcmf4CMuUzB6/JktprFBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DgivRFIKxmSTVl/rSyuATqjK4D4jKpB9kC9TcM1fUL8=;
	b=EDEYU2I9ltNog/UOsBt1Gl54vJRC/TgSBzy4U7GSZej9GkfSWYj1oWxOfowSwu+Jw4HN
	 XaKW+tJ5qZr7W9LNtiEHAbqyklT4yZ+hBuvDvu3Izw+B4ZCO0Rd0UnP+jvf59wjWim0+7
	 /k4t5dmrN4ysC0IWCJBoXPO0qgx53SGVdJtElTetiN/LdH5QpClFFngZ9LMsgkwyS5jpp
	 0fU6//CduZoWG/GZSjgPT1NQRl49CPFtcVApWznmd8j5pGTfousXCpwscsMfGORErNmDo
	 lREhmZ2FEAyN1RS7B3YincNp3mzchijI7AP6niE8OHwQyvySMcK4q9vgyR9fqEryd9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wjwxoyft;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C886606A331
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 10:16:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C886606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wjwxoyft
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f560026eb6so1402975ad.1
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 02:16:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588963; x=1798193763; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DgivRFIKxmSTVl/rSyuATqjK4D4jKpB9kC9TcM1fUL8=;
        b=Wjwxoyft3+MIXFjFEL3xJNLQZbBSWh11445ZnqdfBVIuetOVRignIPrvMGTFhsEAa/
         x6j/LjevDIPyCL8Ciex+DyMjCrActfdEvUWiQhBX/QvhmuLt6qNJc8umVF9gc2YtLzgh
         jKFnLrVGD/3mPF4FfPb1syZpB32O8yYgaGkYCbVT8b+wJuSXZisNo2hDk3LvGkDn+CCC
         Ohzw8r3xm0L4MS62aEz+9QzMYJt3G0fgUK/57HiF9x10PTxsl9GkeTkE4eyRMqLu+QoQ
         0BnHVzyZvN6B9rEeAHNi9CMgXPY/x+YPDPwWGYgjnn4dmMog5xuTkxmvcThD9M6QiFAv
         qiFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588963; x=1798193763;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DgivRFIKxmSTVl/rSyuATqjK4D4jKpB9kC9TcM1fUL8=;
        b=rc/zZU4Z5yKtqUjB26ZMFJxPelh6mZmD6afD2oXf4lJzPOByyotIxcp04IrWdNEDm9
         Pq3QD1m62q/hZ5kKpon7LY9KPGYhe72Blw+rYG1THdCcAedCu15Rr1IoBQ80sdlccJIW
         p2d3LH2h2hYBfObPDo7cELNTXWfdRddKBZhDoiT0BXwnRTGlJoPRYa5nqlPZ4J/DTsmT
         HnQNrh1S+3AKiWt1rE/ss+yjN0JI1UoV0f5gAF3x6qM6wNCHzzLS/smIH+PCVaWriNft
         SXiNEfK66LcWZ9pfjm7/cVJuFR4k2zvtYLkZeRwGJUunHGp1ZMdBpW96+5axBYjhT6c1
         FUxg==
X-Forwarded-Encrypted: i=1; AL+hErGDLWY18A1kyZfP9QGkwUj+DVAdnrkIeCUD/qjuniaZ/RuwksqpE9g/ShEpR5DL5Oi4OzMn9yiHUs0k@vger.kernel.org
X-Gm-Message-State: AB4q+uHEoVhgedn32W3gtLExBOgQcgGVPiGYSfSOvi4k0hWiSoitTHuJ
	5JUiakfgqXgCCvTYhH+zQkp5v6tJ/oQfFuOeRiX6OhP5CKZ39Pm6DlWb
X-Gm-Gg: AZFdTZdAOMX2v458zQv0uMsdfEmGFjjcYnU9yx6YRYnvlpmtFwBPMDIoW3NMOcmyPl3
	k31UdvY0vxQXSmgyxynez2+0NsYgqmklurPL21Sgy549fIMSvW3/C9FClx5UOR5w3NOlDZFHOrf
	NtoWB203NJlQash74egs9DXU8bmcViHXdsCRmTCkZTtaqZCHKePmNR6m2UHxXwmoOfgtn6MYdwd
	MIYdRbTWD2G1OjftScDoftBXma/6gqMx2ARcovun/ejiZemYdhvP2uK5I2E0lGgUKbB/55IjiPM
	444K8k1jgrSCaB0YgEH1HDs+YZgjP4vFXzwYTTSJ1rtRkLZuStes+BCj4orZQQxemLFt3sG47wD
	5NLq2qQvF/8gmOey3vBhJ+ImkgetQSmu+vDE4NAJVXCq/sb793aCFEfF4zbxYh/6DC5/BDnGWYo
	CDCvrT3+MQS9gUGr2u+rmBkG+6xonXz0hafTmfCk/D923p7GUt1FU4EvUmyay9DhOh0vPPo2M+s
	q7isihnnl5961rWxCj2dJc/tQj4T98edau8zmdjYLYl/1yE4ljkoisDcnEDCAiAlt85r5MD6+uy
	zlJMo0LK9sKzAQyPtznv9TOCjFmshqXVJKB1KsfM7Nfhy6nPEEmJ90/4BVl2x/Cma1WeQDJ5Hxd
	MpyS3lzCkcU8A9HoSpE59fukz31QWV6myB3sI
X-Received: by 2002:a17:90b:3b45:b0:3ac:9c37:9422 with SMTP id 98e67ed59e1d1-3b96f5b0d0amr6806287a91.2.1797588962879;
        Fri, 18 Dec 2026 02:16:02 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.15.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:02 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>
Cc: Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	David Sterba <dsterba@suse.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	Dave Kleikamp <shaggy@kernel.org>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	linux-fsdevel@vger.kernel.org,
	exfat@lists.linux.dev,
	linux-ext4@vger.kernel.org,
	jfs-discussion@lists.sourceforge.net,
	linux-nilfs@vger.kernel.org,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 03/11] exfat: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:11:54 +0800
Message-ID: <20261218101202.241119-4-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218101202.241119-1-zwwe1f@gmail.com>
References: <20261218101202.241119-1-zwwe1f@gmail.com>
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

exfat does direct I/O with iomap to the block device it is mounted on.
Report the alignment that needs with generic_fill_statx_dioalign(): the
DMA alignment of the device for memory, and its logical block size for
file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/exfat/file.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/exfat/file.c b/fs/exfat/file.c
index 435bbef288b8..cc6baba4fc2f 100644
--- a/fs/exfat/file.c
+++ b/fs/exfat/file.c
@@ -388,6 +388,7 @@ int exfat_getattr(const struct mnt_idmap *idmap, const struct path *path,
 	stat->btime.tv_sec = ei->i_crtime.tv_sec;
 	stat->btime.tv_nsec = ei->i_crtime.tv_nsec;
 	stat->blksize = EXFAT_SB(inode->i_sb)->cluster_size;
+	generic_fill_statx_dioalign(inode, stat, request_mask);
 	return 0;
 }
 
-- 
2.53.0

