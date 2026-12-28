Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.189.189.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798471359;
	b=ViRubwhyMNYxGt0BOE16BkcxHj9qv0Fwo7KNTNYkxILcaHbktj/5XypwP1gM3RNUusyp
	 IqAwdM+BFJ4Bm2Nrm/bn84wDNJAui2QSCMad879Hgg22ED9c0FMj1gF27GZ5AbxvpNQyx
	 rWw2YsGWJeo0MG4ZNrZKS8o2pYeH0giKUj766O/1A0NJD918Bg3wYx9bMngXg4utvd6JO
	 oi2umybrl6ccD7X2K9+t8yhQtweCq4pA5RoYA/ESlF4Z69KbVEe2zYrRNDqNGgyg3ZZYQ
	 kdTxlC8onPRl+Q1DeLZI1APjVKSIrY5SyJ4IQj5YJVr/r3VD/gd0Tvp8IhjWZ6Dtq+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798471359;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hc92Nfyj47ApJulADDsc+Wns8mnB6RfUngdaVi/JU8E=;
	b=cQiv3hAZChc4hPXXaUX/XjBPR94YXBHYRlWnz8fkT8ZOk6Gw+RxR0VZEWAPWSO6lvB31
	 360nXFQD8HVcOBbQfWX2r4Cik2OwWsK9rXEZmLvq2jhc9okM056mjC/FPaRW1Es33bS4f
	 NXtBFG+NJRkZiBKv2cS7KUiz5Xri1kRaWU6P2WJJuOLfbLtDk+OJ5+4j0tfGZ2HgsW0wJ
	 t2k86C/ZaTvDvTHKA3w+w7E93dp+N+L6HLvvO9Zq6xwUFdfg4g5Ts6z7zxlS/F2ojfRsM
	 zXg7Xm9zbkELayUIpeRSbCkfFIRSUC37NaKqnaIAkHjK5wGDwODicG1Ag8jvkQ2Aeuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ten.jp;
	spf=pass smtp.mailfrom=ten.jp;
	dkim=pass header.d=ten.jp header.i=@ten.jp header.a=rsa-sha256 header.s=hina header.b=dYbGuXZr;
	arc=none smtp.remote-ip=103.189.189.57
Received: from b.same.jp (b.same.jp [103.189.189.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9615E606A692;
	Mon, 28 Dec 2026 15:22:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9615E606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ten.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ten.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ten.jp header.i=@ten.jp header.a=rsa-sha256 header.s=hina header.b=dYbGuXZr
Received: from b.same.jp (localhost [127.0.0.1])
	by b.same.jp (HAKO) with ESMTP id CBA0A164D37;
	Tue, 29 Dec 2026 00:22:31 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ten.jp; h=cc:cc
	:content-transfer-encoding:date:from:from:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=hina;
	 bh=hc92Nfyj47ApJulADDsc+Wns8mnB6RfUngdaVi/JU8E=; b=dYbGuXZr+CNg
	h50uBa+Czl++f+JOhS/83qYLYMgvbALgETO6rahtNL6SERBfgg4D2oHopZ0SGCD/
	AoxTMuMccbBfblDVcmiiCUAS3BLrGB9G/sV6oBjKAtopKEv/NPDRc0SyJHAwIihO
	/cLFBb4L7olhTElfnDPPvbZWBv5/6C3hyDkwN9aSbv2FmgCnc7sy3NPngINlFbxM
	/yao5xEBpcqRqXPwULpJx6U4+BisRfH4SPWlPKtQAR1pBZKQHOSMXNsqyMT6r2Ep
	L1kWUv9RY0EtL04bFVH2yqbSPiHse1as1NMUCPEgZD7iNKrhVNYOslsNd4DmBMuI
	RzW1wy7eYw==
From: Haru Yang <haru@ten.jp>
To: Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Zhang Yi <yi.zhang@huaweicloud.com>
Cc: Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	"Jose Fernandez (Anthropic)" <jose.fernandez@linux.dev>,
	linux-ext4@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH v3 00/14] ext4: fix endio zeroout corruption by tracking to-be-converted unwritten IOs
Date: Tue, 29 Dec 2026 00:22:15 +0900
Message-ID: <20261228152217.40045-1-haru@ten.jp>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <azIwxz8_Zse8HAaT@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
References: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com> <b8138e92-fe58-49fa-9fd7-db671e56cadb@huaweicloud.com> <azIwxz8_Zse8HAaT@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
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

Hi Ojaswin,

Thanks, nofail for all write paths sounds good to me.

On Mon, Dec 28, 2026 at 03:19:59PM +0530, Ojaswin Mujoo wrote:
> Although, it feels a bit weird that dpkg skips sync_file_range() errors.

It only uses sync_file_range() to get writeback started early, and
relies on the fsync() before the rename to catch errors.  The catch is
that sync_file_range(SYNC_FILE_RANGE_WAIT_BEFORE) reports the error too,
and marks it as seen.  dpkg then opens the file again for the fsync(),
and a new open doesn't get an error that was already seen, so that
fsync() returns 0.

Thanks,
Haru

