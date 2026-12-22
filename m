Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928155;
	b=NciyKkyHHglww5AvJ/WJWtnQdrvym6yWzrmFMRDV+dyLepeIhTi4gTpx3jSBpO2mHDdO
	 NdLirs8HglzZHwhGnxlH9llWlWeCUReNPUsplblp2oqp7FdTvNcHY5UOCEtysm9uA5lI7
	 phdQW3TZK+jk8u3SECB/GrKFmEJjhvTUu6L+H9uM9ZOc8au+l/T8B7AAft9DJ2U10olB0
	 ruuwuv2DWPr0wEQYpUwU+9uX9WEmxPJCd83IXaNCIDPY+d9V12eukKL5/BBesZMgtbmCR
	 Xmhij8hUDCL8W6Z72z3gSq1pH47hHSSWCntBGEDDbzrJeYTagDRtw2w3qOuzFGHo82Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=yFKwupqD+uhC10FyQOcYT2Zewuw9FNL8a6JMC6KwHtE=;
	b=KQ5zacFVfKDM2NAlZPfcRWXDBGQhbfeI403xZy34ihCTuXpEm2HPGV86bgwyrcKDcuKs
	 A7nCu3992F8BAvLJdZ1YIQQ1x+qF/HJX4F07DM/DeXEY9l+obqJOHGluInk5Y3d6r373X
	 o3e1/XPIZFtBjPOPkn16JqFV/F3fetAfWIcmvJYrs4YW1fGNn7X4GZZAT07VqMIZq2ULT
	 GQyRgyZpY7oVjD47CP2WGc8cVgL2qVgmdItVEStQuynaBZYhaMm+BAAXB/m6xlCed9Swa
	 bRSha/IVR0RsPb+ovTJ4fguc8GpiFB5dDkWU2P8VWXBEq5gy3bp2zFAUY+J24vwZamQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=jWBNWck5;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8FE9606A33D
	for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 08:29:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8FE9606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=jWBNWck5
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso4022525e9.1
        for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 00:29:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1797928153; x=1798532953; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yFKwupqD+uhC10FyQOcYT2Zewuw9FNL8a6JMC6KwHtE=;
        b=jWBNWck5lDxWkazZLAwQPkMMBb4bYOPBZjHRstik/Aqyp2GQadRWL5ayWPC0mTVOV6
         qRigY8JXPgO6veFXoetnqbvkN5xfiCoG+d5x4niCoKuXnQPnX20nu7kYEG0F4g9mw0g9
         d6KDmraJou5/apxMK5/gW7yKFTMKjQuGJSU8XWCzdemS3+dQxsQ1m16wIr7Wi/Gn2M33
         Mp4vmdkkmlJ79c1dvnlKTiW7wfTEz9eFkJHsjMSySTF7REpYCIXCdb0hE3MnxJ4KuXK9
         3vuvSZVnhgMAsFT/1B0rE+L+j6s1dtDDWhzB7SggWG2CCcgjRZVdNi/Q7EIa3I8CApK/
         i0FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797928153; x=1798532953;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yFKwupqD+uhC10FyQOcYT2Zewuw9FNL8a6JMC6KwHtE=;
        b=fdFVHmGN4kkEWRZC7pCCwb1NUkOd4q1N3t+jF5HNh1cQ6ih6VzCvEWWhwfb8g7AI8D
         vdnHlOjztqO7B7l5YZCsobTyg0mEFJPd4b/daG3tWbTH4/VEpRaFluiUH4kE7CugzzS6
         MkAI6UXfb94Li7YBt7L+hkngILAZvs9VJVvBYs/z9rhL2jxecGNWejWuV+Rjw4tmJ57g
         F9EF7mu/qT8UsqX6ctKyxrIBjsMEDOrF6MQbMCR/HTltpDWB4t0z96kcXZbhCvM0Cx+V
         wiPY59lEGZ+r5nUsLE8LLw6Ef0JiQRydnqHwV7ZK1IvFkuC4Kz1ilHqWeN3Jls8PWqaC
         oSYA==
X-Forwarded-Encrypted: i=1; AL+hErFvrea6u8Vw5rEgU1+xq1ntSjAnLRTP+GLvGrHlrKZgWQygcesUS44tKzvWJ7DJJWkuNOMpmCOiZIx5@vger.kernel.org
X-Gm-Message-State: AB4q+uFjdSZnDio0/t4+g3okwsTuWz1lmsF6D9zIzxVqfv/QiLut+5YT
	G+Bbo4niIzon8eMHM6MpRzjbGzUszNYbugxgN9tSROyFNG6sZ59RmbCki8Aha/CjjZ4=
X-Gm-Gg: AZFdTZcKSniBR+LSj5JNWUtgl/+WEapIP+1gyTHbyirejL/p55P2CmKBVLEuiejphYt
	L4yCHMMTNSfI2v6fVPAA+wUuDrn8Vl0Qu7jMe0YHrymCSjTMT1eJ4ciuoy7NcnD93lDsVI0b71t
	MKOimR+JKrg1PaI9fvz+KFZrPZuInrdyZd754Ai0lT+T8EZlLTTZw/EV11E8ZhKXxo6jzO/iljL
	uZzy65ilW0u+6ADBoHFddmtwsMwlbP2Y1sjd05/bLo+dLy8jFNjlbVKUrRvkT0UdADIW/g5zVkQ
	jGi5l64FJpqJKo+ab0iZLc3S6cKd6iLw7lgEStim9S1sp4MSAZd/XNjsCzFixP0nwFwzIp0rzjm
	dADN5In1euAR/GPfyu5IhCsoi8C5HQ604LEXDDt33hfxdYWV9Iy6IhBteFPOM4PECSpVgPmAlBn
	Q/LEU0QTwUj5JiqYPC12rbEjEnxrG+wAlrKeMRJmLAHhEDos0xJ5I6EReI91YyrYuQvC1ARCzRO
	411prN2wPuU9tR7/W/76W+c5Lt2kkQzDNO2Bgt+/OtnWRpY6A+yCu1HjV6bDwJWcteyivUT6c7z
	Ox7sfDpxWR0exHCuUKmnjppco3NZHTCZR2HoqmCmKoqcqG4/4MYcwd59FvWkcwW8Mx9lhg==
X-Received: by 2002:a05:600c:4f12:b0:4bd:ce3f:c53 with SMTP id 5b1f17b1804b1-4bdcf8ebae5mr20317155e9.30.1797928153138;
        Tue, 22 Dec 2026 00:29:13 -0800 (PST)
Received: from fedora.sphynx-tuna.ts.net ([2a02:8308:397:e200:f9e9:8bad:f8cc:87a3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm23186865f8f.57.2026.12.22.00.29.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:29:12 -0800 (PST)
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
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH v3 4/8] ext4: retry inline data conversion on -EAGAIN
Date: Tue, 22 Dec 2026 09:28:53 +0100
Message-ID: <20261222082857.734341-5-petr.vanek@e2b.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222082857.734341-1-petr.vanek@e2b.dev>
References: <20261222082857.734341-1-petr.vanek@e2b.dev>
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

Commit e2c4c49dee64 ("ext4: restart handle if credits are insufficient
during allocating blocks") made ext4_block_write_begin() return -EAGAIN
when it cannot extend the handle, and taught its callers in inode.c to
retry.  ext4_convert_inline_data_to_extent() was missed and passes the
error to write(2).  It always needs the extension, because its handle is
sized before the inode has an extent tree, so with nodelalloc a write
that converts inline data fails with EAGAIN when a commit starts.

Retry on -EAGAIN like the other callers.  The previous patch restores
the inline data when mapping block 0 fails, so the retry converts it
again.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/linux-ext4/sashiko-outbox-236164@kernel.org/
Fixes: e2c4c49dee64 ("ext4: restart handle if credits are insufficient during allocating blocks")
Cc: stable@vger.kernel.org
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Petr Vaněk <petr.vanek@e2b.dev>
---
 fs/ext4/inline.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
index 29ddd1654d07..e722a8add029 100644
--- a/fs/ext4/inline.c
+++ b/fs/ext4/inline.c
@@ -696,7 +696,8 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
 			ext4_orphan_del(NULL, inode);
 	}
 
-	if (ret == -ENOSPC && ext4_should_retry_alloc(inode->i_sb, &retries))
+	if (ret == -EAGAIN ||
+	    (ret == -ENOSPC && ext4_should_retry_alloc(inode->i_sb, &retries)))
 		goto retry;
 
 	if (folio)
-- 
2.56.1

