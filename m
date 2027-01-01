Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798816253;
	b=dV8BaNgsfoqqigDzhpR/pJ2LE5oX42gjAUdQ0ESv4rBtnIiatmRaY9RnoOu/5Sk5mU7A
	 S9BMwT9iUL+Ktu5OQ3LYhMyVZQQ1rujyMEGA8O427Jk5W0I+Ujh+1SNsGndM1IoyxzBLA
	 J73X52oP2NiOlsi5XXrZtmX+Q0PBrTxZq/Wj8QW1atoini2snwa0hceDK9bHwEBKNZxeU
	 AoSO2IlLtmwKc/FqsFAUaBjndENTM1/PBGAiHhOBkqWnj1We3qbNdWwp3VddnmJmwgoVp
	 8JByOmn6+UybaSTNTgdyCkHICs+hCYZCwEV1dy0Ji2y5FaGo4qAebUEm87D6t7H+6sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798816253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=pYp+PPA5qQ8aCMpwZhj5HqNYPgB8+LBhDMNqHFYjP3o=;
	b=ndLUWNDiaVnnC2nytyskQD+JAOPR28Dfnk4Wp8mww5WMC8d/ui7ShWZ6nNqrEwAfCGGz
	 MUPndjLvDm70Q38VQ3BQnEFXNXeMBtlkNkH49dJ9ntZYVOJLOAs9WFf3/plqHZmymcxfG
	 LzaFS1ricjQJox4h3AODlUCrDoyPUnMMNHBKSEWCwGY/ycp/XXjyzZhDoNRxWEID9JfmC
	 FTBByXQwDp2eXbzL8oGFov7++Ek73i4kA4zwi6iBTfINMMyVWAehnvSV8AXum9KSHEhc5
	 rlQBpBoUoKSTvJqxPCL9PXxej7u1wNmUMBpXgz15PAh8uMQk9BmtInt1Q3LFqyo9clw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=Mhut7rH0;
	arc=none smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BC44606A685
	for <linux-ext4@vger.kernel.org>; Fri,  1 Jan 2027 15:10:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BC44606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=Mhut7rH0
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c5a49171e3so6288263e87.3
        for <linux-ext4@vger.kernel.org>; Fri, 01 Jan 2027 07:10:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1798816251; x=1799421051; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pYp+PPA5qQ8aCMpwZhj5HqNYPgB8+LBhDMNqHFYjP3o=;
        b=Mhut7rH0/xp6b3a1U9DNYFhL+ZkgZeF9rSopNzgaMe7I1zLss3qi+nRf9aVH6nGkFf
         /35EWs/60cTmdS/SZn7ydyxWgcow56YTWYSwkLeSJIjOTAWHbMAi7qm3kgF+O1F7CY4f
         vrVjbn6Qt8E/Oad9BEkJfUWucDSmI16kJMDqVQPCrH/L75P1sb0of5Yd1w9BirKLW0z2
         e5ifDBMON2KQpaeHDONrtsyypP6AoqLGyHKbLAASM0e96GEZGMmaSZWenPu3oHjLEl8B
         ox/nsrzPhbz07tpHCjmSvCeCFvGR9Y87aStQEQgbkVj7G8StqXVSlmBhlCPuPTOVOCfh
         SilQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798816251; x=1799421051;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pYp+PPA5qQ8aCMpwZhj5HqNYPgB8+LBhDMNqHFYjP3o=;
        b=JgNwswoI4NfX0xN+ccebzqj2lmseIyXhXCX9WC5hPKTwQvL+53T/vfUul6PIVwHwxD
         hVMYvo2qOfAH06q/TvIR40NncT3U8xZiG+DzEUwiWWbNHIrvShdleNASXVb0D+DER15A
         +YY8A5uOacQM19Uas0+NY5futH7FWyOgIBse7Hi85Z3ljj16JvvMnQCjx3i6lGwN95YK
         6FLAlRjU4An+rASdJLSqHVauH7Y5OMwU4U9VVtLkTWQIntM2UZcXARY+GHCRF0UpuyX3
         upJMa+6f/DptEUizdk+wB4fFW7z6LMBynLqQmpW1i7ucTx+N7sUbLDAV6KOZhfU0r4+7
         5SQw==
X-Forwarded-Encrypted: i=1; AL+hErHEA+UU/P+QqtkFqXSDlOlSHA4dH4vtVMRTn0+NFC7eySjTSewKFP/pZqn2601e+7UezCQlUSHXYQ0c@vger.kernel.org
X-Gm-Message-State: AB4q+uG5axFqI+0138wUUTqWSL1MagVDO2gXMb/xWLkc97Lh0HXqp3lm
	rkdfpEiiJGpx6wGTLsUCEFQmW/UNTjOGY2YxYS6FrE7c9oEtQtjYkR4WTUd20o3GMCU=
X-Gm-Gg: AZFdTZeWJWdq0HiijBMdNhYNVeWr/fFcL3DtUagEBAF60mIRnR+fWOL5vO10TZIj2iU
	DWsuLEsUP7Nu3qrktr1V0LHD4Kvd+ayGyQk5lcXXnPb80rAd27aIdKMNcSbwGsOXRXiZxBf3Nwc
	AWgyza5SMaVRj/rH7dZMdGaipEcZL2WxZHreztuodgXkBU01gKlfaOroTIFMEAKiwGKmZZH48fc
	ptjxtXli5i1GGiEx1Ux8Da8zw6gyr38RUcAejfUBLhVOE+s5BtZ+uKzyyNXmitc8Rc73AniGp0m
	ieXDnxW159ypbrSpUNGFEKxfI8/JR7kXU1/8LtRboeGFNeYZjxDu9KR5DXp7Z1Ysfb4UJhLzEne
	cP4ZuBD31a+qBiXH6tLBU6MUwAdVzelIYytEnbdbSIOiQFqc2ZG60pW8lFsbOmHR6v8UgMrco9k
	LFwpDAP3yl5Z+PiAkP1ZmYCB9ycQlaesO0s4RJqF9T84n6zXrZbfG02i8UkqfRcS19v7V64iGV/
	nzRbdmuBuEfG8pjAf16ErQMCj4s042VtaT/+6m6JMLffHWyCOELn4b0pi8mOp09f34sDNSFaDeq
	kwTyCrP2aFFEJYUI6EnuhaswT/jMF3byushnsUYsLnrzjhe3+1eXujP96DRX+SrSDj/7GiScN9O
	ze4SoEsQ=
X-Received: by 2002:a05:6512:3d94:b0:5c5:6de6:30d8 with SMTP id 2adb3069b0e04-5c5a3d2c3d8mr7767057e87.63.1798816251126;
        Fri, 01 Jan 2027 07:10:51 -0800 (PST)
Received: from fedora.sphynx-tuna.ts.net (nat-86g.starnet.cz. [109.164.54.86])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c78d485f23sm78842e87.8.2027.01.01.07.10.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:10:50 -0800 (PST)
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
Subject: [PATCH v4 5/9] ext4: retry inline data conversion on -EAGAIN
Date: Fri,  1 Jan 2027 16:10:28 +0100
Message-ID: <20270101151032.1913906-6-petr.vanek@e2b.dev>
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
index 6d67fe39ab03e..a9203b521865e 100644
--- a/fs/ext4/inline.c
+++ b/fs/ext4/inline.c
@@ -722,7 +722,8 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
 			ext4_orphan_del(NULL, inode);
 	}
 
-	if (ret == -ENOSPC && ext4_should_retry_alloc(inode->i_sb, &retries))
+	if (ret == -EAGAIN ||
+	    (ret == -ENOSPC && ext4_should_retry_alloc(inode->i_sb, &retries)))
 		goto retry;
 
 	if (folio)
-- 
2.56.1

