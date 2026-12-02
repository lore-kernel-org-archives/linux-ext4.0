Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796193100;
	b=uobUET01WuRZ4uZpw2XIvuhLRDg6cG6/bTMD6Y7AIbvWuUoRc2ngMQfjO1mDKAI1XZCS
	 wsyjYHeuYY9sFyl5LcMslNSByQE1tE/51C5J8ytRjeakiUlesNtduffljF+MUwMYvzOVO
	 e8L+Bb4FsaqtUIIo4+rW2fKVn/pmC+/7tZssBuDQbmiwuwXL/6ndbTRlixCpnE2ogI84v
	 8LAUV8XcZFeycZSACSd/SNEoAVzV1zlH8SCSPUCt4GzXyqqgTgPsxBWACYMkormSqghTH
	 XyAuoWemv3sfyxek1vzsvknPtHDfpaxpGEmYb1PRpccS9J6Ty3bCFCTh/Vkdv14uugQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796193100;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=BY7kbIX2rgZg4A++dkA8yhOEiDPSvwVzzS3UMEoIilQ=;
	b=E8GJZCP5XP1j9VKyXkBWraOnQzAOSDNcef25+ZlucqIYOGHWIZa8KpJtNqKo+To8llPV
	 RjWBt/bMOAV969cUIDZeR1fiVJfeWDMTeOoAHRUJvRIyfczB2/oQgOhxl8tE4LrT6JpDu
	 W10RK4JTkbfvu7/LKUB7MwK/7QYV1ld3IQQ6MUz18HgsEbqT8PgVq66M/9NZQKqT4hNI+
	 iy31hDtw+5aWAkCPdCGArIlVxxwdStOC6PaFylZC495e91KrU4N/sitXljY8HxDJNCOzN
	 EknRwtPXVceEdOplYTFTwLyshGNqEwz7IJqohUL+MFuX00P1G9tOVJAYKbF3QKwxFuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tychen.cc;
	spf=pass smtp.mailfrom=tychen.cc;
	dkim=pass header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=LgwICI7k;
	arc=none smtp.remote-ip=198.54.127.77
Received: from out-zbxj-a77.jellyfish.systems (out-zbxj-a77.jellyfish.systems [198.54.127.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9475D606A31A
	for <linux-ext4@vger.kernel.org>; Wed,  2 Dec 2026 06:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9475D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tychen.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tychen.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=LgwICI7k
Received: from fedora (unknown [151.145.76.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jfSZh1Q5Zz8sWP;
	Wed, 02 Dec 2026 06:31:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tychen.cc;
	s=spacemail; t=1796193086;
	bh=BY7kbIX2rgZg4A++dkA8yhOEiDPSvwVzzS3UMEoIilQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=LgwICI7kPKiivgpvVo4t87cPq7w+7Z6oxUiTFB2JPwue94JokDIHiVo48zE6Yckd8
	 NsIJcyZJUJteydDwsKsE00nxrLCknSq5k7q2ZQejvw5ysqF6sjp9uZ/bkO/Q75k9Pa
	 STi0A86sByL4OU01TeMVIdMzgfKXgixV3ClKoBeMScTNCyMR2qGKN0dUrotahTomYx
	 u3IssLpzKfKy2ZBOWdahd1oKiLVP72z27j0hWebf5inYyZ/GsmFHxpyoY+pZ3L6vfw
	 U/acgcMextaSEp0B0wiR9hrnC9nLbfF5qleIvVL2f17pa/bD3zDd/SHQqDzepgbqyM
	 xt92tEml1v5Bg==
From: Tianyi Chen <hi@tychen.cc>
To: "Theodore Tso" <tytso@mit.edu>
Cc: Jan Kara <jack@suse.cz>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	linux-ext4@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	hi@tychen.cc
Subject: Re: ext4: fsync waits for journal credits behind throttled writeback
Date: Wed,  2 Dec 2026 15:31:17 +0900
Message-ID: <20261202063117.15509-1-hi@tychen.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <aw-WvovdhCOTk5FJ@mit.edu>
References: <20261201163709.467333-1-hi@tychen.cc> <aw-WvovdhCOTk5FJ@mit.edu>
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
X-Envelope-From: hi@tychen.cc

On Wed, Dec 02, 2026 at 12:01:35AM -0500, Theodore Tso wrote:
> Changes in the kernel, or in the workload, might make this problem
> better or worse.  But fundamentally this sort of thing has always
> been an issue.

Thanks, Ted! That clears it up for me. I wasn't expecting love letters
in an fsync thread. :)

Tianyi
