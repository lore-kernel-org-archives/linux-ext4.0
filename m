Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418340;
	b=pX0Q3w9y5pn0k/zaUeQL9cEzHf8V9vew14S+mavOWtlbSrOyYhWhfvqNMLMGsxdNGz+V
	 NBYCsyaJjN+wQsuUux47Q4V5dkuH+uxSBeoc9KLe3LCgwHl5UvxjI1gadgB8+3E1ob3Qz
	 ClXDLbkg4MnYQPaXCuWYg/+IDQVa/d4KJ4k0T7m4Us2Yb8ymOA3Ay5kaiqsRYoDWRK33Z
	 bOZqsQHt5+QJtnMbvlhiMLCM1F4czNNbTNTOGhl8YfGsWV30K77TpYmBJZPffzcqhAgFi
	 lJIdnjV9V3F5H4ghX2TTjhY5BxsN7FCWNLilAF4QCg5ObBwj8Y6s7or1vrVOuyfiXnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oHTR06m/thu4M5C55sfCTUaDcUxmdcGFasRXjJeSARc=;
	b=bl/ltAXX5PLr8f0f7HmNU17VFwptQHxPpByn7Bio7F33VPfjVXX1nALsyaiBWz8lGUvC
	 eE5Qv4ex5etoa2SE3Z0YFFKztCfHBmaXxihBhkSZCx9R9bgmW8dATzPgNNWkN9AMOwwOb
	 LzxJzIEmxunftGLOCwY4GusPJIWnU2I9wWPDbdbtkbVrbz1SPI+FPax8bs4pJqcRaGd1J
	 CBHnzwN0ecwbqQG9jZP5kmAzyGycsvwLoSVB/iuPgXuF0U544YrYS6YMTcJzmDp+z9pDR
	 cVuCOq47yViAQGbZs1JpW0RVM8U+5mdFevhczBJK33FjvCUnSI1AMPRvv1tgWxWyjjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Cmsc7UyX;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3EFE606A6A2
	for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 10:52:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3EFE606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Cmsc7UyX
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so947520a91.2
        for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 02:52:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797418339; x=1798023139; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oHTR06m/thu4M5C55sfCTUaDcUxmdcGFasRXjJeSARc=;
        b=Cmsc7UyXbRXspJ0IWnDLXdl5tfmk4O+OGgJA8+BFVH815VvIQ8n65sSk3ubZVp6OQK
         j2DqPQ3lLQbm2JaA0M83+zwgVRqPZxGre5S4gjHKO4y8Zjc7g/rDGGpqwRFPA/5986Il
         6kxSCLCeywDYNMfcVrCvcUHRsnsb2dx9iYZknPkNd5FdWgtLBLhNqH4HUedGHBKZsnJu
         P2e3RW5pcs2tTtCW/5EDOAPShfG/BsR17QoltDArse9qk7UkCb6kri4UEhL10WtfQ4+0
         tRGXMGXRb31j4vIay6IsQAjFoL92tfXeA+RSZf8PbQPHXf/UBp00LJAWfmec/DUkjVkl
         0aig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418339; x=1798023139;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oHTR06m/thu4M5C55sfCTUaDcUxmdcGFasRXjJeSARc=;
        b=HcCDCvTEH/I8sZlFSDAUHbyZYh37a1Orx5rsqB/YbgAoc+N3zd4Ohr61uC9w84rKCx
         GsOlE1RtJ7CDgFoeyjbPUOJnigaOcWlKL1uycCmCrqekDTFPWF5iV0N4nLf5PnEDaBV9
         jFAy84hpev28YDJzxrUfjBeFcACcuU0jA6EBfeyDzsAMACJups5TA9w58vyiqLYuSIYW
         Z0le6BQZND+SR2SWdxntiWZFWS0CLlIyrr4/iQZ32jJH23ZfF3Gr6sMr/rzcbrs7wH3o
         bA6L63nUO74hwnzAjHx4kax2Yjpkp3Uf+dEDYBHWJ8w4qhzp5LbcLWxpbgU2mAZSpw7e
         ReaQ==
X-Forwarded-Encrypted: i=1; AL+hErGEVVCAdCkc0oDIPouyjGMzwcTpVmPuxzssMoQgFqRLHu52S69llyELPyBeksuEb7w/z4t5flqUxPGW@vger.kernel.org
X-Gm-Message-State: AB4q+uFeUjd0dhUvotHjwsNbKUAg/Rr7LkpdzQGXUlSwoI/P3sYr8WNL
	fZY047/aaW7TgMfArHoXcMzd/WNGxKG0dUy32dnSttHvza+WPTKMOOsvuN4irWLRUSo=
X-Gm-Gg: AZFdTZf99gKa1YYKVvmKMCqepufzpcdEhn0bLzTghIfCBpoY1MTeoUuNC6sgsk57mEp
	myqVS0LY2XczF7dlc2CoWQyk6LZ0wrrHhY/FfjkBsvAt20u21f01Gvc+BN4CvZPw4cxh+BdXfwi
	TgMfrFa7ouWhgJbOVwlIQIcP6wMkbHSHE1CEw+21bp7Opd612ahp9kUsPtRFF5Ssa5YNoPDg4ji
	I7Iz4BJcs3vtupV+dHCljGocg6WQF8GrCt5B5xxEeyWPT2bAFN8D2/UVsoEg27d7BxmnhYz5j+L
	+FA14PylW9N41EliKPm0/tzkbK6643Y1S/5OJrgUwAeY2ObIX1mZ8XrPMtv5Q9py9niIy3eJgha
	p3TGlNP7BEYkh2tIGxTr1vxtKe5ennpVdLz+9gH2A7F7TwHxKqo05viyb8MFU1f29LX0i2/lfrR
	vU3h6v0u2iRPn/TRT0cMWjEuyJVsTFiK1Al7MRSL7nYJ/12cg6ad++a3TVdtm6LSM2m/Mit72lM
	l2GV4+Gnh4uqWkeGYEZSGd6v9J+QDK6lTVQgQ9rdvHoQkelnoJ3MZjzg+ihKs1CrlleqTmW3riY
	lctIXPHl7Hyt430qJqLWaNTFDZJFXUgE4bvW5tCzuDEsWpz4LK+s5oPswmKLBRNYCz5k+lfYqGc
	waIDGgjpUsfmJHtY=
X-Received: by 2002:a17:90b:51:b0:3b3:fd13:683d with SMTP id 98e67ed59e1d1-3b946061b1amr1952156a91.55.1797418339199;
        Wed, 16 Dec 2026 02:52:19 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78f6sm9568079a91.6.2026.12.16.02.52.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:52:18 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>
Cc: Jan Kara <jack@suse.cz>,
	David Howells <dhowells@redhat.com>,
	Theodore Ts'o <tytso@mit.edu>,
	Carlos Maiolino <cem@kernel.org>,
	Dave Chinner <david@fromorbit.com>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/5] xfs: report the project ID and PROJINHERIT in statx()
Date: Wed, 16 Dec 2026 03:47:35 -0700
Message-ID: <20261216105146.1375614-4-adilger@dilger.ca>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216105146.1375614-1-adilger@dilger.ca>
References: <20261216105146.1375614-1-adilger@dilger.ca>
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

Return the inode project ID for STATX_PROJID, and report the
XFS_DIFLAG_PROJINHERIT inode flag as STATX_ATTR_PROJINHERIT.

All XFS inodes have a project ID, so STATX_PROJID is always returned
when it is requested.

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 fs/xfs/xfs_iops.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/fs/xfs/xfs_iops.c b/fs/xfs/xfs_iops.c
index d307ec97fa..aef1e9bb24 100644
--- a/fs/xfs/xfs_iops.c
+++ b/fs/xfs/xfs_iops.c
@@ -734,6 +734,11 @@ xfs_vn_getattr(
 		}
 	}
 
+	if (request_mask & STATX_PROJID) {
+		stat->result_mask |= STATX_PROJID;
+		stat->projid = make_kprojid(&init_user_ns, ip->i_projid);
+	}
+
 	/*
 	 * Note: If you add another clause to set an attribute flag, please
 	 * update attributes_mask below.
@@ -744,10 +749,13 @@ xfs_vn_getattr(
 		stat->attributes |= STATX_ATTR_APPEND;
 	if (ip->i_diflags & XFS_DIFLAG_NODUMP)
 		stat->attributes |= STATX_ATTR_NODUMP;
+	if (ip->i_diflags & XFS_DIFLAG_PROJINHERIT)
+		stat->attributes |= STATX_ATTR_PROJINHERIT;
 
 	stat->attributes_mask |= (STATX_ATTR_IMMUTABLE |
 				  STATX_ATTR_APPEND |
-				  STATX_ATTR_NODUMP);
+				  STATX_ATTR_NODUMP |
+				  STATX_ATTR_PROJINHERIT);
 
 	switch (inode->i_mode & S_IFMT) {
 	case S_IFBLK:
-- 
2.43.0

