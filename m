Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259575;
	b=pH3oDVxLJmw3SQx2ZhEAqj5H1t5SxaQluIkm3UGMBODmAR80+WZAgTf9lax+rdhsb9Gk
	 2WF6iqUwOax9vhypcMdHnmalbmKimx7otjDbRaxYoMbURuq9LF4J/lolPDsicqPB4/Amq
	 8rZBff0F14jdD1X8AZHKauDCjSCxrDTGwuRU0TYaRilRP7eIMEBxCKA/XebSB4rxx3YuH
	 0XOkVVXRwANKrdTbX4EJfc4y69cZiUKpCn5C/6lcs0mLjjJSfJ7BSV5K6plzmaK14Wu05
	 zOrKQonMBZuexcfbNt3EhbtqsuYd2xTw/yOuQvZM38VwyC3eKAlkMKZKHVoyiz7CHzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259575;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-SRS-Rewrite;
	bh=bgmi5IwVB5mHZy+QBGsRWwbirv5zmFCYkmEhLNUAP5M=;
	b=BGoxv3CwQQ37yYO23/6tFyNyfG9KPZvTmlU3v24cMYsO94hxtcumra6JUXTAlweEGEZQ
	 mOMlDo/AUyTs991ccqOysH3eKvGcsg6SHpUgYAAYu7O0O5KV6PYxMMwRavHav/y/jaCEw
	 bT+xywQ19EuQdnlgSS1Rg+Vj/kiuv9zG0Q81Z+CFYgPUJnFPuWNOTxLSB/mAl9MEKb51X
	 D7Qt6OaFKbuVdddNr/KFUsIH5cE+oxYyEGlGvPxitgyaa5vmCPCPhcBXxK7ybQEChkJtX
	 q+OeGWddJoBSqYjEJJJfxauF9B7BPRQZoP9FSly4jvtvcpJsv+QsdK3IGA/qMh6PhAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=lst.de;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b="YEjP/VCa";
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FF59606AB4C;
	Mon, 14 Dec 2026 14:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FF59606AB4C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YEjP/VCa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
	Content-ID:Content-Description:In-Reply-To:References;
	bh=bgmi5IwVB5mHZy+QBGsRWwbirv5zmFCYkmEhLNUAP5M=; b=YEjP/VCaJvz3S7uqdYcznl8unu
	sMlJHsjwQckl/vLV4EUdaewbrIq6zIThfM4/WiAEGzgXGT+tldVDVt96yXkvHPdPSnQmQDMwite5d
	aKtCfoMZbX1kHXYpmpZ+h7tRNDyY2yzPXokRtYHihijRIVOpklDBCFqHJGhWVbT5c/W62UC0CJU28
	eqRsD55KbHCMehfl0ZtsDAQAlZT8GhWpB/8A+Z4liAa9mmOgTGNllP67EpuJkvRvr5Ttt4UNjhYMT
	t/ivuRWzLnP9eYrYEvfTdOZ3tE4UoBvRrWFze/WxKEjndGjRDu95uugbDqYz2+wQUNta/mGqF1/Ak
	cqzyEBng==;
Received: from 2a02-8389-2301-9f00-31e8-efb6-e973-61ca.cable.dynamic.v6.surfer.at ([2a02:8389:2301:9f00:31e8:efb6:e973:61ca] helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7Jc-00000007sA4-3CPl;
	Mon, 14 Dec 2026 14:46:13 +0000
From: Christoph Hellwig <hch@lst.de>
To: Eric Biggers <ebiggers@kernel.org>,
	Christian Brauner <brauner@kernel.org>
Cc: Al Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	"Theodore Ts'o" <tytso@mit.edu>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	fsverity@lists.linux.dev
Subject: improve the fsverity workqueue offloading
Date: Mon, 14 Dec 2026 15:45:39 +0100
Message-ID: <20261214144609.436320-1-hch@lst.de>
X-Mailer: git-send-email 2.53.0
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
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

Hi Eric,

this series adds core fsverity code to queue up a bio on read workqueue
without having to allocate a separate structure with a work_struct,
based on the block layer bio task offloading.  This is then used to
fix the buffer_head code to not potentially skip the verification under
memory pressure and to significantly simplify the ext4 and pending
iomap fsverity code.  I also looked into converting f2fs, but because
f2fs already has a read_context for decompression there is no big
instant benefit.

Diffstat:
 fs/buffer.c              |   53 +++++++++++--------------------
 fs/ext4/ext4.h           |    2 -
 fs/ext4/readpage.c       |   80 ++---------------------------------------------
 fs/ext4/super.c          |    9 -----
 fs/verity/verify.c       |   75 ++++++++++++++++++++++++++++++++++++++++++++
 include/linux/fsverity.h |    1 
 6 files changed, 101 insertions(+), 119 deletions(-)
