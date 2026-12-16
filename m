Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418338;
	b=s4LTDS7noeqvne/bpFUYeFFZmtVZNC5ui6ycGHb6j2Ulohpp8/e5LR5eHAaL09ZKPjMF
	 XVyHAd0wtes1dB9UxCZVePhLB0JkNuYMDANLTJqK0i1+zo/bNTxp1D3Ui1O+lNpQ2Z/EY
	 /VQm8bBgdSf790eFqpaYbstnCkXBdAQ9jf6MaPUoZWdsgWZl55m5RAJ2RKTkVPJu6f85+
	 vgRmmoMsoYt2V2OakesCdnYZEEueDlEN/BsdTHc6zDfHb1Q9nPwGMXT0FcrdTDLDWmmpd
	 ARzREZvY+CfmcC132a22AzSZb1K3mksatu70WapzcyC8mQRDb1feZFYNPGT07zD9yhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/m0dW0JgZqwGKDpOP0wLG8dQW4A0mV/nToEiemmFGoo=;
	b=BM4kG/VxHeZCqHdAtx7PfCeQA9aQ0ChJX7GQ5dCIR28pCPRhgr+luMVjfyaASGZlJ3ZU
	 VVIcHDwq3aftVmQPa6Gd3/f5wROdkFFbaXjTuWufyxgb4aykMucGB5tW4l5SuHDPv8qCT
	 LQpuqY99wXM2G64K9RKxxWmMN3zLPbLqg8ygt4NOxbugHeWS1GwCOnEw1jsh4FAEuFefv
	 z8gnobIHOUZtAxm6645q6RM/8ncLqtJr1e8P50ke6QH65GEu6f89a08QSFBlRvil9g1yE
	 3i9SQe+CtY/Zr42CJhHnY0iHlWWKRXdWfuBo2Wk95RXP2/GPM5dBUsgP9xvEMTbI0QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="iBNy6Ti/";
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C243606A682
	for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 10:52:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C243606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iBNy6Ti/
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so884569b3a.2
        for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 02:52:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797418338; x=1798023138; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/m0dW0JgZqwGKDpOP0wLG8dQW4A0mV/nToEiemmFGoo=;
        b=iBNy6Ti/prp+We26ZrOm+MG2WuFpRk9eaRtlECqokXq7WQHoNcWu3hfezW7zHkXaCD
         2cyFu99uRo6Xx34gG+9in3raPFm0pakHxrxBszkt9K0kLm6/BqnAVjR7BugSyBJ/bje9
         bVFwPqWr8aTa+2fR9wm29VvfgvJjWw2/HkF1ayJ4/t7lrY42b34o8/BKft/+lcf5213i
         ShDeXp9P+6mMuFi88le3AfcELE7yXueSdYFZgqtEj/mlg6OYq0fKJxxYyHONv0NkZ7kt
         Yka+7Qf/VplTvpkmfTZpHsN0sHjMtTNyo+CA3dkVKbxjxNISipkJBZ1ejqO9kMsXsRsf
         r0lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418338; x=1798023138;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/m0dW0JgZqwGKDpOP0wLG8dQW4A0mV/nToEiemmFGoo=;
        b=R085yrMDTf8f9P2qzhLI+JlFYq18DyM7wS2HN1hBn28A3FmajRQF0tlVM+ti1NJEMZ
         mdTgPOt6lb0o863a6vJNoj0a2wHry9OWfE2chd7S/Rr2jSuBAmGTIdZYcI44kdNleIIK
         Q81se9NlnJtYw6R5MST5tFOkHyWRAudQyesZDmE/SaXQ5StYLLT4i4NdqO8KPFayNBcS
         Pz89YCA4eth9Y8ZupsokXQIMety8UnnkLO6Uw+3kfFWMbiHwcHzCbnO4RBlIjXRyHWHt
         GnQgStvfoQgP/sFPY2v7KwQ0uxmk8E+k/dcPgYDoSZH1ei7tuZJyf4nVUuYBjAo3dubY
         SiQA==
X-Forwarded-Encrypted: i=1; AL+hErGR324S7z9SluEWE8m6SicwdoAGL8sx4awVGiyB2m4YNNjUhLNtibIS0K6SIQY8kwxCXgwEwAYzu7Nx@vger.kernel.org
X-Gm-Message-State: AB4q+uFWIUZy0/w3tBlRoH+Mbu6o74uzljvlDUs4PUOegoZGJqCV/OAW
	ca8qMKeRvwMK5GWUf75z54FD06RWVcVvJnE31GtQmebPJAkepctWeiLnj5atW1DQ+CvH8CsRTzc
	DWb8XTA0=
X-Gm-Gg: AZFdTZfugH0nsQqTDsg4mGWDIeVDfVkAHzXUyxR+2MBeOfVjMx5yjA8dAmnpIia5V94
	X0Ows58VxUBdkU728TxBiFo+DFRxvbbOA9wDThGvAR6ko//Eq7rv/3qt28tHjstmFefd6iPn/8/
	fxtoZCrIVmtljl+vR0XihSWGAgZ5KBjD5ZYZSjjK26PcGWErtw3pI0xZ7UzrZJP5IWHUdEXcBSF
	uDHqtagPmgkpWTSm6ixtmmATjZ8eZ+oKSNJFfvkii54Dt+8FdHnsEPAOdW15NXuR54fLPRajcKi
	6l4AOwhD40YzHw3+3I1hmG50TonExMWbQKEyTEiguFMFw/S9wyOES6Xz1EIIeOMewI9lEQSe7lO
	tJrY3NOtJZQjH3rMZ74uyP5cDylP51Mn1Nimym3R2JDAUrqgRVEricE43NfaE/trwPRIfA8xdLs
	BOwtxsZdMYJLep/8QdF4/k5G28PSc/Xdfg2bHndZIRcjXXpT9omjOhnkIc1H0NGxKgTK/p57Wbq
	8k+6iquJqM/h/yezYFSRq2aWEl8gbXrxmbQ6LbB9Pqsccsb5+JWk2yryXMu8X+/v1YNXGoXUCm4
	Gbt4OoV1Z+3Efo6uNBZazw9FzM4nFKZcN+U7Lg1zNes1Mj5+NMgVb7X4neRIs/mxZBqVcnsQOXq
	iwM0OKc29E23H25mrEq7GnCEQcHYQ+uY8oKHm
X-Received: by 2002:a17:90b:2749:b0:3b5:a3:4433 with SMTP id 98e67ed59e1d1-3b946181500mr1936903a91.34.1797418337814;
        Wed, 16 Dec 2026 02:52:17 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78f6sm9568079a91.6.2026.12.16.02.52.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:52:17 -0800 (PST)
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
Subject: [PATCH 2/5] ext4: report the project ID and PROJINHERIT in statx()
Date: Wed, 16 Dec 2026 03:47:34 -0700
Message-ID: <20261216105146.1375614-3-adilger@dilger.ca>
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
the project feature, and report the PROJINHERIT inode flag as
STATX_ATTR_PROJINHERIT.

Without the project feature every inode has the default project ID 0,
which cannot be changed, so STATX_PROJID is not returned in that case.

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 fs/ext4/inode.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 10cd85d4c7..2461a901d7 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -7218,6 +7218,12 @@ int ext4_getattr(const struct mnt_idmap *idmap, const struct path *path,
 		stat->btime.tv_nsec = ei->i_crtime.tv_nsec;
 	}
 
+	if ((request_mask & STATX_PROJID) &&
+	    ext4_has_feature_project(inode->i_sb)) {
+		stat->result_mask |= STATX_PROJID;
+		stat->projid = ei->i_projid;
+	}
+
 	/* Return the DIO alignment restrictions if requested. */
 	if ((request_mask & STATX_DIOALIGN) && S_ISREG(inode->i_mode)) {
 		u32 dio_align = ext4_dio_alignment(inode);
@@ -7258,12 +7264,15 @@ int ext4_getattr(const struct mnt_idmap *idmap, const struct path *path,
 		stat->attributes |= STATX_ATTR_IMMUTABLE;
 	if (flags & EXT4_NODUMP_FL)
 		stat->attributes |= STATX_ATTR_NODUMP;
+	if (flags & EXT4_PROJINHERIT_FL)
+		stat->attributes |= STATX_ATTR_PROJINHERIT;
 
 	stat->attributes_mask |= (STATX_ATTR_APPEND |
 				  STATX_ATTR_COMPRESSED |
 				  STATX_ATTR_ENCRYPTED |
 				  STATX_ATTR_IMMUTABLE |
-				  STATX_ATTR_NODUMP);
+				  STATX_ATTR_NODUMP |
+				  STATX_ATTR_PROJINHERIT);
 
 	generic_fillattr(idmap, request_mask, inode, stat);
 	return 0;
-- 
2.43.0

