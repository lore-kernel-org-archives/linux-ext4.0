Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255204;
	b=Wi/ghm4W2YK5E/TYuP4FgmvYx5w1p9ujVZP2+xBMpTndnH2I2xj/ltWXcB7N+ErZtCEl
	 8XOWB543oLwWGrN+xNy2u74m2LRUsfmCGNomyu7KW5/zeM5fHwHgRGSsK0evMTL/P5yJ2
	 l8dvqeKEm6rQyYVeA92zwSpQJBTjivv43b+6FUW4GcJ3GOQYue2IfMuDLKF64kGe1W67v
	 caOg/kzqbesIEJ9mLEZ4UHTmTGnitl2lJc2lhP94IAGeYNfzE8X+DdY/R6E7rTUVupJnx
	 q8piKvDMs1T81QX98an2g8J+CUHtuNoszTzF3C/iU/YxyxsUwgY/LJMKAwqdn9qVDeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WhW7CY3g07XOPB4YPrATlY4KFrISvUEV57ZmqwWQHY4=;
	b=NHs4ePYtI+BoqwJUiXcU4dUMudMfwCvpoAYwZAKd/J2HbF2uy13Zft+1wfPI5luWF1fy
	 oLJ5y9haCEDHIoP5NDKmlhBK5cXbE3ffxhDxyIpxGpc/JnGSX4HEJi6pNCTcWRDbkInr9
	 wt9oLOtI34MIcXdTMjmepGtaTF6MEu+iSnrGfSjx/7MFCy+D+bhi4Arq0oqcTQghwazI3
	 yYOUUSnYxl3BSX6Cbl2Z8SSPNIh7j3pm4FQcMpmsQ5r7pKqH0+pb+5NvGL57eSPp4g5ul
	 aaFyk09VU7E1gBgtQFNVAc5CSx4xH5jLSDwuKVpwnVufrI3kPAzqz/zvUwm0abHrmng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xNZFdidx;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A79606A327
	for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 13:33:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41A79606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xNZFdidx
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so1336864b3a.2
        for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 05:33:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797255204; x=1797860004; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WhW7CY3g07XOPB4YPrATlY4KFrISvUEV57ZmqwWQHY4=;
        b=xNZFdidx0edPMbK0JoblvUF7V7LFfmuOXSya+HbdTUTERF8PT0nxPSLm70sC2AqOvV
         2J+FkumniPe8yJO/Lb/gZu9IIUMe4YHudXNTX86TMDaBcuJ9XEYmzhKbf9j4IUiN7zYc
         B/R4a9j+PyQGA9H+KBYYUyZPhOTas+P1cgwr+mThzGN1XoML6XL8xA88dsv+qW+oDjv+
         i1W/E1xhmDpP9+9wXA6x8ZKkE368iAAMGWRAxn7lwBkhIcldE+urVb7muMvdu5h742nr
         XvZpOt0pHvhZD3ztZpiF36+mEd7KtZhU9zaD4WRcQagAAwj+GqgYN4FpkmK+gXeyX7Pi
         8bnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797255204; x=1797860004;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WhW7CY3g07XOPB4YPrATlY4KFrISvUEV57ZmqwWQHY4=;
        b=ouuh8W90lrvl0p4jYChJxXA0U+5NY7c9WznHDwFSCxFTaubqcS3rYux2926ALv4/UP
         G+8iD2FcUdYfQKQo24eEzYbRTgfN9THNuq9+J72MyCxGl8mKjMINlPPwFMtc2dyJNYcM
         5PbTb/RzddaLTNffEgXtLjJzdONifdSWTYNKpF/0vwMB+fjS0X4eFOmYrqFycfcC7QfR
         K0M8yrjM2ud7DwRh2lahPjpfYd4CQXIgIroRBStUpbneDS3NZ+nEhqmVFvNFn/Tq5Owc
         K1OQI3Wygqh65Qp23aRdGEJdHgbq/aEac6wYembjF8vnbzqQODwP0qi1GYx0Z+Blm8Jo
         wzRQ==
X-Gm-Message-State: AB4q+uFtC6jNXCC6h9v9tGPTfexKyRnXyoqzQc6WUsP6BnnkYBYHFsEL
	tjp3TDK9UM/GkOukBoDUwpdzguOePObB2Ej1jG4CmiD99qowrFhlyYT6
X-Gm-Gg: AZFdTZcQHdZB2YcBtWgEIu9AMIBlgP4b62aXaoNRnfeZChx+Ik/UM+ATQ0q4CPkv24Y
	35Gxvd5y5Y05wKUs4e9oXPNUZCKnl9jbbD7Gy5on/Aj3NtWy9911sAnsDRzLvY49l5BeYPTG+7C
	bEKFNbzXN7VA88pQnNgZQXSf33KJ6MsDrWGWv3zg0ofZj2AOaaWNNSwYFQKDBiJNRQfsO1pXXTe
	Zc2aUAO5EeXlTNM/Wse/G1WXy+1v/XpkN4Cw6NDuKQdhhgRPn8lwdQyxeAaMr6jcdz+yND6/wKZ
	FwsFtUad4NicbQssJogwXVkcTQbZDRk9hUm78DEfmv9JVTbYDN6DY0mYRqL7Bxjm1J+UH4FwKYd
	HA40qrzGvFB8fH17de7B1gvUFhySQQnCjR8qUwfJSPsXejOZMr97eUWQKflyHuH5zpzlPlK5sWz
	glv/zjdndp4cBHqSv3g/MONEbbTg8kMc9R25KRd4qxSPPhbarcOHbaQmTE9jxXAWx/wQs237Qhm
	088Zz6rpiKPlPXkIKnducSpbmDZupwJ/VpLJNbTQyGB1gJvrEGgxLVxkKfR6Sj2iIc0SnUKMjHN
	FEzhKPkiIaXOjW4Mr27DbW6d2GqcrDYsSXnNQw==
X-Received: by 2002:a05:6a00:94c7:b0:8e1:421e:740c with SMTP id d2e1a72fcca58-8e981462d6cmr5085199b3a.3.1797255203389;
        Mon, 14 Dec 2026 05:33:23 -0800 (PST)
Received: from localhost ([143.92.118.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422fef60sm3608990b3a.7.2026.12.14.05.33.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 05:33:22 -0800 (PST)
From: "YuKun.Song" <rkun422@gmail.com>
To: Theodore Ts'o <tytso@mit.edu>,
	Jan Kara <jack@suse.cz>
Cc: linux-ext4@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+c9c72dac0af06fc4c94e@syzkaller.appspotmail.com
Subject: [PATCH] jbd2: use proc_remove() in jbd2_stats_proc_exit()
Date: Mon, 14 Dec 2026 21:33:17 +0800
Message-ID: <20261214133317.43869-1-rkun422@gmail.com>
X-Mailer: git-send-email 2.50.1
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

jbd2_stats_proc_init() does not check whether proc_create_data() for
the "info" file succeeds. If that allocation fails,
jbd2_stats_proc_exit() later calls remove_proc_entry("info", ...) for an
entry that does not exist, which triggers the WARNING in
remove_proc_entry():

  WARNING: fs/proc/generic.c:742 at remove_proc_entry+0x313/0x520
  Call Trace:
   jbd2_journal_destroy+0x4ef/0x930
   ...

This can be reproduced by mounting an ext4 filesystem with fail-nth
fault injection.

Use proc_remove() on the journal directory instead. It removes the
directory together with whatever entries were created under it.

Fixes: 8e85fb3f305b ("jbd2: jbd2 stats through procfs")
Reported-by: syzbot+c9c72dac0af06fc4c94e@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=c9c72dac0af06fc4c94e
Signed-off-by: YuKun.Song <rkun422@gmail.com>
---
 fs/jbd2/journal.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/fs/jbd2/journal.c b/fs/jbd2/journal.c
index ee8c916cb9..00aff705f2 100644
--- a/fs/jbd2/journal.c
+++ b/fs/jbd2/journal.c
@@ -1246,8 +1246,7 @@ static void jbd2_stats_proc_init(journal_t *journal)
 
 static void jbd2_stats_proc_exit(journal_t *journal)
 {
-	remove_proc_entry("info", journal->j_proc_entry);
-	remove_proc_entry(journal->j_devname, proc_jbd2_stats);
+	proc_remove(journal->j_proc_entry);
 }
 
 /* Minimum size of descriptor tag */
-- 
2.31.1

