Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418341;
	b=N9xckdyFQpoa9YoF1Pqoz8Etkw5N4rQTsMtI5F58CJCjjBJX2D6K8erR0mLyw3iPC3Lu
	 c56+tjBY7uAwfUTfuX1HwNYd7uvPTydgd0eVCOM8I4uCWqWIg7mfcza1/Zd3vJG/hEmub
	 +kjQgU0QapLCh1fvf8jsaqsIv30A33kb4YzUMmVANZm22X3EnlOcyolnLTm/gZjnFBzp8
	 VaotnLZuGpbRDhxb6wIP3zvw7ne6kUhplBx2ogefdX+98hm7wmcxZkvi/pnQduvZ/V3yo
	 u38o2Jq3AvpFryzC26UtFwHaoqLC0yCC5LRoOvcspHrKuFuEm3nucbXABH8Lupa2Dmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gQpbzpMjRdS+Y+xEdbYdl7prPa1ZZSlqjXSwN6W8KZU=;
	b=FpcjtEAJ//0xjA2PKCGlvUWDqeYfv1vgdngE14C5lecI/Xt1LURbouh0Vt4iuOQmL8T1
	 HUZhpmFo7aPkUQvZo6edCewIjSS4vUU+EH3ohrRyJWu+Sxia8Aq50p+5oxOENwlEf54Ni
	 rWEiv+LbzkjsO/a/6llbM+YY43M6o3vEEZ1ULCHe1p5V4yN0zIfpl/eIlzM+vU79obDYk
	 nQ1rVX9oYXaosSggH70H68Dfs4fthAjmgSXkVlsnkaoe3BuinH5Zai697XBeLFFTQq0Kg
	 D6t08U257/VnGaUTIsglk99g0grQ0UET5QsDe9MyzFEvi3pNmxypEo1kjkHhawpps6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pFYI7vvL;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE086606A322
	for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 10:52:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE086606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pFYI7vvL
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so838208b3a.0
        for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 02:52:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797418340; x=1798023140; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gQpbzpMjRdS+Y+xEdbYdl7prPa1ZZSlqjXSwN6W8KZU=;
        b=pFYI7vvLgjyEbEAmpokp6A+l04EG4zefo6KpUQiTFNsMT5diJITE+C/VznUD3SlLyx
         vL7srQ/pQ988COEafxL5KARxlV6b+5vnQ/Xz591DIY/kaT2oCqoiT1R9u4zHYWn0l2aE
         itg2umd+YTU3nNtxRl+gcsbDJ20fcgbNo0HBVsVjPsB8ailCckUqrtFCY5M5/FU+cKNF
         CXhG8LSv1jE46vXDYKZV/oVwmaT+KkL9t7yRjXx0qY+fUads3rQmBEEytIzy3yNT+x18
         6cx9kmhSoAYLLElsux2rt02kDL5lVhqx4XR0Lm76N8eEFxEktMiQU6/9b096+p1JPK9R
         2/wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418340; x=1798023140;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gQpbzpMjRdS+Y+xEdbYdl7prPa1ZZSlqjXSwN6W8KZU=;
        b=htmde0fSYKILJlVYyVb1yCOwxmqhp6Ooo8J4aNqlQ/dUb+Ux4gspKB1Kx1vD2cEwPu
         hrDZCZ4WA/Y6SpryItvZ/Iot1lJOraJpz60+6Ss2vIDI0s0sBG0MqAdGCe4ONSWf5LS0
         2RHZpFhYB97LG0ZVm0ukgfD9q4RYBmVH/uMQ3kUKBgri7XLryTRGiwJr1yOvVXWSskCG
         na0UbOI07xSD3CjNdrl24fS25kjOnR5LaB+Yj+Mn/4pl7gOxbAM6v2BvBPi0Xl4Bzrnp
         tAFbeNGDZMoQCcu0dTkKWHtECp6SRiaUI0MvGA4byswtVA2HggZJ99/rHq1vlyjYSX56
         RPrw==
X-Forwarded-Encrypted: i=1; AL+hErF+1G25DAqIhEMJnMU1de2pVFunVtX9NJqlTkrtqVXbCy/AW8lXWpnru4g+YGA5qF4pMKvPNCHVEfHn@vger.kernel.org
X-Gm-Message-State: AB4q+uEZYHAi1sgAccImiNkeyCAmtqwfCKf+GUCDxLJW2bIJSXgKSztF
	wPhWTTljp25WgSsG+PnmWkiI/KxtfoQY1KKPiOCrWTcacCbKF9DVzpNte2uFGTxM4jI=
X-Gm-Gg: AZFdTZerkP6mitbe6Rn86HSo28z7kJgnKXxVt2JoKtxi4zb3iOgmhUPg5GX9SNDmRJi
	7HXkM/OLeytcZAEU2a+FHIAMpM6CkiB8N56lMnrd3nAxiiqRnldB/u5MtS7iJ/3NtFdGb+4WhjJ
	i7QHN7iybXdHZFP6VBijkifbaCyTPdxeyDV105purSKufsA9u8C4Mxd7qwmiVUg5LhMW/wRbUyh
	qkfQoQQ9MErN6y2ASzYvQgQoSnFTekRJGIIuLCrWBMovVHcgEFA5NNez5pMEGWmHiHrI/yeiBZO
	Hn0m3pmLsMT/Urb369G21CDxdwKqfUNb9AIfWn/iaMdFs+pnwrzPMyfctVDpDtKsReUejJKvx0h
	Enf/Qg1nTa+NAIJrI3C/5QOuiCpk3geJD7/KzVc4C1yJx/HKQFQFAejC75xqH/bG7cIcmBGicUi
	3K23/lRWr4sXaQThVGglaU9/o/Wfq+0vpLQuq5OwHLC9f0Mb+yrHjeHrMQQCByi8F72gWvsDw5x
	/3BRU1n2GxZbhCZg0C6Xbw2V4KwNDu8WhM7XHkWvaAq+baUXhWWGGaUshuMH+bjYP6g+2uGQf3E
	dNutJ4nxI/Kon3sLUFoFZfh8/iF8H4iSDnhebMu6W56yU/r7V4z79Rf3ngxTU8pMt/wiK2hs2hh
	hz/E3u68XSrGxm6s=
X-Received: by 2002:a17:90b:3850:b0:3b4:12a9:2dc with SMTP id 98e67ed59e1d1-3b94c74275amr1552901a91.8.1797418340264;
        Wed, 16 Dec 2026 02:52:20 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78f6sm9568079a91.6.2026.12.16.02.52.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:52:19 -0800 (PST)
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
Subject: [PATCH 4/5] f2fs: report the project ID and PROJINHERIT in statx()
Date: Wed, 16 Dec 2026 03:47:36 -0700
Message-ID: <20261216105146.1375614-5-adilger@dilger.ca>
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

Return the inode project ID for STATX_PROJID when the filesystem has
the project_quota feature, and report the PROJINHERIT inode flag as
STATX_ATTR_PROJINHERIT.

Without the project_quota feature every inode has the default project
ID 0, which cannot be changed, so STATX_PROJID is not returned in that
case.

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 fs/f2fs/file.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index e2c0f50833..6bf9cee444 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -1060,6 +1060,12 @@ int f2fs_getattr(const struct mnt_idmap *idmap, const struct path *path,
 		stat->btime.tv_nsec = fi->i_crtime.tv_nsec;
 	}
 
+	if ((request_mask & STATX_PROJID) &&
+	    f2fs_sb_has_project_quota(F2FS_I_SB(inode))) {
+		stat->result_mask |= STATX_PROJID;
+		stat->projid = fi->i_projid;
+	}
+
 	/*
 	 * Return the DIO alignment restrictions if requested.
 	 *
@@ -1087,12 +1093,15 @@ int f2fs_getattr(const struct mnt_idmap *idmap, const struct path *path,
 		stat->attributes |= STATX_ATTR_IMMUTABLE;
 	if (flags & F2FS_NODUMP_FL)
 		stat->attributes |= STATX_ATTR_NODUMP;
+	if (flags & F2FS_PROJINHERIT_FL)
+		stat->attributes |= STATX_ATTR_PROJINHERIT;
 
 	stat->attributes_mask |= (STATX_ATTR_COMPRESSED |
 				  STATX_ATTR_APPEND |
 				  STATX_ATTR_ENCRYPTED |
 				  STATX_ATTR_IMMUTABLE |
-				  STATX_ATTR_NODUMP);
+				  STATX_ATTR_NODUMP |
+				  STATX_ATTR_PROJINHERIT);
 
 	generic_fillattr(idmap, request_mask, inode, stat);
 
-- 
2.43.0

