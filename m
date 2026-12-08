Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.0.225.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720440;
	b=GNniOzA1lQKbt5siiK9TNkGnnmEW+zEckif9QKhLrUNeIfOQ3adFzGB/q8kuZq8YDTST
	 /llhLqJvIx8aqqub3ZeUtzPprpTiJ/nYZeBvt1ajxHbF3TVLCO2ML9538yJJVAS25ipfb
	 +B4dkqCgnZKcAGaU8AkaaNPBtnW/z9yrTPPxmmYByH5ZIgjxm2O93FkUwFDRWITIxqsIi
	 axFdBapzeHyn8lrO13nfKVh86HHBgxql2SOQixcHLWPypMScONzN3BpR9biPOJAddu58x
	 9yBI9yUIGobmcAWtKZgV5d/Cj8cLRR13RyckWKZk+xnpR/Vd3/z6kb5hg/UjcRpNtLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720440;
	h=DMARC-Filter:Received:Received:Received:X-Eyou-Smtpauth:
	 X-Eyou-EnvelopeSender:X-Eyou-From:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Eyou-Sender;
	bh=OmKg7mHjz/fgQjZKfWTtCmVsuYwkNSXynmp9zBTHaow=;
	b=2+b2jFcMO/loUySjo2SAeeisBljBUjv5EPaL3ssuame3G5E4/Dh5hGacQpxPPanhGjDd
	 dQyQGKXU15qHxy/8kghQRvDyLB+yAGqWQ632ctFadS36MEGaDBoYNNFw2MhEQzWVAVOqd
	 460YLA2v5Cl0q4zpEs6S0k0Uv15Pj0ntdjwH5eZ7gkkQ81cj3sMxwVJdMbAVVPe+ClXZp
	 PW5JeNtfk5GXRdHN87SGUJEkQ1QH3TzDE2zxcbSPgoWXMNoAHHvLQmr33f7RLm3B8sugz
	 8d4x8XjZpkGzP4OGvG4ehnbUSWJwT5yeBlJvDeYa6xtbVvpJGg0rwTmU5ferfXXGGmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=zhaoxin.com;
	spf=pass smtp.mailfrom=zhaoxin.com;
	arc=none smtp.remote-ip=210.0.225.12
Received: from mx1.zhaoxin.com (MX1.ZHAOXIN.COM [210.0.225.12])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A5E55606A330;
	Tue,  8 Dec 2026 09:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5E55606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=zhaoxin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zhaoxin.com
Received: from zhaoxin.com (unknown [127.0.0.1])
	by mx1.zhaoxin.com (MTA) with ESMTP id 4jkCbz0tG5zbKS9k;
	Tue,  8 Dec 2026 17:00:31 +0800 (CST)
Received: from zhaoxin.com (unknown [10.28.140.201])
	by mx1.zhaoxin.com (MTA) with ESMTP id 4jkCby3gxrzbKS9k;
	Tue,  8 Dec 2026 17:00:30 +0800 (CST)
Received: from zjh-os.tail77a255.ts.net (zjh-os.tail77a255.ts.net [10.28.44.129])
	by zhaoxin.com (8.30) with ESMTP7612292034a3f09bc25ef0fbdf16513b
	Tue, 08 Dec 2026 17:00:28 +0800
X-Eyou-Smtpauth: jonaszhou-oc@zhaoxin.com
X-Eyou-EnvelopeSender: jonaszhou-oc@zhaoxin.com
X-Eyou-From: Jonas Zhou <jonaszhou-oc@zhaoxin.com>
From: "=?UTF-8?B?Sm9uYXNaaG91LW9j?=" <jonaszhou-oc@zhaoxin.com>
To: yi1.lai@intel.com
Cc: oe-lkp@lists.linux.dev,
	lkp@intel.com,
	linux-kernel@vger.kernel.org,
	Theodore Ts'o <tytso@mit.edu>,
	Jan Kara <jack@suse.cz>,
	linux-ext4@vger.kernel.org
Subject: Re: [linus:master] [ext4]  2a837444e9:  stress-ng.fiemap.ops_per_sec 35.9% regression
Date: Tue,  8 Dec 2026 17:00:23 +0800
Message-ID: <20261208090023.2468779-1-jonaszhou-oc@zhaoxin.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <202612070849.24682aa9-lkp@intel.com>
References: <202612070849.24682aa9-lkp@intel.com>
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
X-Eyou-Sender: <jonaszhou-oc@zhaoxin.com>

Thanks for the report. I tested 2a837444e911 against its parent,
291cccad437e, and could not reproduce the FIEMAP regression.

Thanks,
Jonas

