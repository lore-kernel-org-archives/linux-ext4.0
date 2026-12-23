Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045329;
	b=JhYMlyRIVqrdjULKCjfHyMy+GxdB/pectXqqgi/03mqA7bYFwPfyWmQ9gVFpa3RL0w3s
	 GEgMKeH4Sl+TWKvMa1fRuu0yotmLY5zpDeQzwL2gykonxLvBLcOq3V73gwDpPTRpq6Ok2
	 z4NzlxLcwXC6uuHD9WyXz0+ScICTeltn4TZLibasy071BbmipSu0NHNb7tjqBarYmrYEk
	 WAbDIayS6RqJbZ6Dz+0Imr8er2c8ENu7mzwVnU0xPGKh+PZWea+h1zn3lbz4+lyG/m8h+
	 /voRWrGvEBBXgTy86Nm65pZSga4h/NQW91dwcDY4IcugyEYLKd+1OZJgazO/KvBl8Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HxN8//CZDxQmtXxslT4uKC+lift61LVDt/gi622gewA=;
	b=4w+E3SF2zgKTUMANUQOsitJAHMgehd6tJUOikJcj47X0rRJYcWeSzCxw42gCHFLCgbXS
	 KeqnqyzTxy+RahgWQ7rxo+zdJXq8JVo5KXNvG8Cx+0ToXI8/cZp6U197PniTnNkSeP4pU
	 Db0BnlEVVt5cK2qSFWGSmWjgyxnfpwUHU2HI1/6h5nKlrgT1TB6aGYmhYDHX93Dm7g03Z
	 enSdpYTtsYOM1FLqV93QlugIgEJ7x4reFRcD5It3cMVqBp/q7kjeFof5+KxXMqxCJ4qlA
	 6UXbtHi+/GzwzOC0YsACEoinbb2dZXiavVj+2dfnWRdm3OqxYveL4dXOKSA7ZdoEvoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JSRJDLPg;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E294606A337
	for <linux-ext4@vger.kernel.org>; Wed, 23 Dec 2026 17:02:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E294606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JSRJDLPg
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38ab58f2d41so4698530eec.0
        for <linux-ext4@vger.kernel.org>; Wed, 23 Dec 2026 09:02:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045327; x=1798650127; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HxN8//CZDxQmtXxslT4uKC+lift61LVDt/gi622gewA=;
        b=JSRJDLPgDjugvSA1b+TVwO/P+RPboq4e+lqbRS4CSk6ae6M/06FauP4wI8QJKqiyYi
         RvIOQ+53a01mKObyhAzH417b4gwa9ndiUQgU4MpDi2SPHkegiwHpp7iO1SpgRsXx/n0l
         vtOqT6Dt+v4HruOjjUikH8uflRCx3Z/MsILdIAM0kJ/wr7BAKWZ9MMT1swfh0O970hxX
         OvZdEtyIE5LHZEE2Drbze7Fv2X0afTXJdC3CHA+HHQRmv7L5voVQUokv2tdYyOC+nlQj
         /eEKzpljfm/0BRIU9QWtmtgAJwedke/j5RrDk7VZj1IPxaSYxz9sk6MrGJGga7ZNrVSW
         ZJ0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045327; x=1798650127;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HxN8//CZDxQmtXxslT4uKC+lift61LVDt/gi622gewA=;
        b=E/ciAgTD/2JAKA2zRCJompPqpXwsvtwQJ5kz6ZKK1TlSOCLbJfiWLy5Pv1QajTEYlg
         xTrRLiABauTeib5jYOFh/KzlE8bd3lu40a1g5ij9kmHdx/zIzNVhJEDQuJhdqC8kMtsk
         jS0dNVvqqSmUJsDII1uOT6XXxcC+KxpBwP52jeeOF/T/u1ymPzIF8zPP3wreaddA3fA9
         b9qQ+H7fYH3A6uAGEsCCAcP111onD6NlpQaOb72uPs7NU/cmBClvH/bOL8y4Bos2yQ7r
         gKvyIm0oNuZs25svKkEJ8+k/C4MFXMChz5B++9VmcHv1OOV40dNayVk1Lh26YECy1y5C
         ib8g==
X-Forwarded-Encrypted: i=1; AL+hErHzycPoF0+nukDsU3q+YcL3Szo+GWxaiP/ney7+mElmke4J4+W5o6l9EvKJ/D8tqdwYxtMPPwVpuC1r@vger.kernel.org
X-Gm-Message-State: AB4q+uHMTP0mBK9MGi/Ni/RmDSjSMzEqN13b4Uf7pMcQtZCWS23eMkgm
	yL/UanekSOootamyOqDblcRmLBaIHSQXRdyfD2jSreSQI88Nn4OZK5/5
X-Gm-Gg: AZFdTZfr+Gsi0ryZpXouOhJuUxNksYGj0Wk9J8tVF5Gkiv2Yq4gIHdylje5/pDX2xC2
	i188Wlpgw+1laHzf6E9SJwlNA+scK0WPRLqUn9Lc1ghbqrt2mWShM5796JrbDGQuIAmHKYRkeiy
	nBDcM5bfWU4WWm/le5CeEAobGqE42be3hscJDktCOTBE7O9jhjlLHmHpV94nw3MJhpHtCErAtXh
	4QwcMTRboJbIg2a972x1AO6/dajUEVgBCs0UWUvQsxdsGwNNxfx4t8RriDeA0UPAanNvgAIUdFg
	KebDRYb/awo28h/zePnd8TneeFLqOPsD9l/xnaIo73ILcGXyjsEYY3YaZAqWJFLEJtTKTJzsTyp
	TGpJFG05ot1pZmIrq9KsNyogV2urm8GsHQTcUoenwtToy5PtQ/X4VXkN0MzbTQlIwAz9quBCVVD
	iHo7qLYooheFS8vX/7mWS11zJgouId8LBnFN+RBlxpT6Tg+XxWPJTRgRLdqX0POGgp1b+9sc+ue
	lZBP4NYwh8v+hRTHvavMndtIv/IM02oFHOHPEmRMwcZkoG86840/scRaAy2ZHg6MaTrtOqc+PLz
	+A1NGnYWy3UxPpVAA2BFPSKPXtDHqoAjwPVFOHYaOYXpRNgboQ3Gh5TmxkqjaGCA2oqHhRBBsSc
	X4ucmSlMdHub9O4M=
X-Received: by 2002:a05:693c:a8c9:10b0:387:2e08:8085 with SMTP id 5a478bee46e88-38b27972180mr5425664eec.31.1798045327240;
        Wed, 23 Dec 2026 09:02:07 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm4576333eec.1.2026.12.23.09.02.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:02:07 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Theodore Ts'o <tytso@mit.edu>,
	linux-ext4@vger.kernel.org
Cc: Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ext4: keep disksize grow pending until zeroed EOF write succeeds
Date: Thu, 24 Dec 2026 01:02:04 +0800
Message-ID: <20261223170204.76176-1-zhuruofan.zrf@alibaba-inc.com>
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

ext4_iomap_end_bio() clears EXT4_STATE_DISKSIZE_GROW_PENDING before
checking the bio status, and ext4_iomap_discard_folio() clears it when
the zeroed folio is discarded.  If the write of the zeroed EOF block
fails, i_disksize can subsequently be extended and crash recovery
exposes the stale contents of the block.

Only clear the pending state in the ioend worker after confirming the
write succeeded, and leave it armed when a folio is discarded.  This
keeps disksize growth blocked until the zeroed block has actually been
persisted.

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/ext4/inode.c   |  9 ---------
 fs/ext4/page-io.c | 13 ++++---------
 2 files changed, 4 insertions(+), 18 deletions(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index e15b4b0..0ac5260 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -4448,17 +4448,8 @@ static void ext4_iomap_discard_folio(struct folio *folio, loff_t pos)
 {
 	struct inode *inode = folio->mapping->host;
 	loff_t length = folio_pos(folio) + folio_size(folio) - pos;
-	loff_t pstart, plen;
 
 	ext4_iomap_punch_delalloc(inode, pos, length, NULL);
-
-	/*
-	 * Clear the disksize-grow-pending state if the zeroed EOF block
-	 * fails to write back and is discarded.
-	 */
-	plen = ext4_iomap_get_disksize_pending_range(inode, &pstart);
-	if (plen && pos <= pstart && folio_next_pos(folio) >= pstart + plen)
-		ext4_iomap_clear_disksize_pending(inode);
 }
 
 static ssize_t ext4_iomap_writeback_range(struct iomap_writepage_ctx *wpc,
diff --git a/fs/ext4/page-io.c b/fs/ext4/page-io.c
index 059827b..30eea5b 100644
--- a/fs/ext4/page-io.c
+++ b/fs/ext4/page-io.c
@@ -669,6 +669,10 @@ static void ext4_iomap_finish_ioend(struct iomap_ioend *ioend)
 		goto out;
 	}
 
+	/* Keep disksize-grow-pending armed until the zeroed block is on disk. */
+	if (is_disksize_grow)
+		ext4_iomap_clear_disksize_pending(inode);
+
 	if (!(ioend->io_flags & IOMAP_IOEND_UNWRITTEN) &&
 	    end <= READ_ONCE(EXT4_I(inode)->i_disksize) && !is_disksize_grow)
 		goto out;
@@ -743,17 +747,8 @@ void ext4_iomap_end_bio(struct bio *bio)
 {
 	struct iomap_ioend *ioend = iomap_ioend_from_bio(bio);
 	struct ext4_inode_info *ei = EXT4_I(ioend->io_inode);
-	unsigned long io_mode = (unsigned long)ioend->io_private;
 	unsigned long flags;
 
-	/*
-	 * This is a disksize-pending I/O: clear the disksize-pending
-	 * state set in ext4_block_zero_eof() and wake up all waiters
-	 * that will update the inode i_disksize.
-	 */
-	if (io_mode == EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO)
-		ext4_iomap_clear_disksize_pending(ioend->io_inode);
-
 	spin_lock_irqsave(&ei->i_completed_io_lock, flags);
 	if (list_empty(&ei->i_rsv_conversion_list))
 		queue_work(EXT4_SB(ioend->io_inode->i_sb)->rsv_conversion_wq,
-- 
2.50.1 (Apple Git-155)

