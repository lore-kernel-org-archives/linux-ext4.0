Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.189.189.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798289899;
	b=Yoil8CMXscQgGoN9AHRYH1CflB7SC5bGOUwLXKnfZZ52RJ807Sd6xTSQITdsZyLQYO7r
	 +mHfnWubSkAXlXfcJ7QGlm5KM3JPndEc75LxvVBLkW2SY3f/a4yvs5rzEItOS784bRF3q
	 qXr1FvLhMhUyOnR8UubUOYNdqJTq6RC3oijgbCQ6QPTOLpnIqRXNMjlsk43Evk6Ennlef
	 wJwGV4zrx90C7mZADujUOAHNPfUIyzlC2g6+k4l2MThHZvg29k2BNXScjpIAfFd5CuK3P
	 tPflDo1cJA6DbIk2MDBxTlXY5XTVs+QzPyCpYyJHd1BHSIyRUU0/6JdZf97tyb8CVAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798289899;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8W85ZK+g9/oKN490s6wGTnmOEmZkvrFZJG5+/fm4o+E=;
	b=xYsNkmqCRM315wsyJSe4Jt6INQgMmfDRtTa2MaTdF1BDkJ/5QEf8huedsWbY+c41iJoU
	 KJiVXbQC7dNhQzJJZCwvvAS/HWEvyyJQNXvVXafpFnW8l3fiEga3LNjvWxF2tXqUIrUgT
	 dkdAuUSaJB3TxjKOOvo2gixqnNHbjEfVII2UR+JXmsbbFFPc1Iue2a3GAY9FVkzWZLuut
	 h4MbF/PzUd7X2R/RbI19L82clH3vEzOEEDhRlHzTaOPKOX1JfB6ZUHaR4AHU3XEHJEddh
	 +WBxiySsDxfYD3xQE1BBDHP3uiudcVBAkZ185cgmkImKrHfY/Ln+r16IPJx58sdSetg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ten.jp;
	spf=pass smtp.mailfrom=ten.jp;
	dkim=pass header.d=ten.jp header.i=@ten.jp header.a=rsa-sha256 header.s=hina header.b=SNC8+afo;
	arc=none smtp.remote-ip=103.189.189.57
Received: from b.same.jp (b.same.jp [103.189.189.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB8CB606A31A;
	Sat, 26 Dec 2026 12:58:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB8CB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ten.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ten.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ten.jp header.i=@ten.jp header.a=rsa-sha256 header.s=hina header.b=SNC8+afo
Received: from b.same.jp (localhost [127.0.0.1])
	by b.same.jp (HAKO) with ESMTP id D687E164C0B;
	Sat, 26 Dec 2026 21:58:15 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ten.jp; h=cc:cc
	:content-transfer-encoding:date:from:from:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=hina;
	 bh=8W85ZK+g9/oKN490s6wGTnmOEmZkvrFZJG5+/fm4o+E=; b=SNC8+afo4RF1
	g/4r3RVro0JNv97orQZbpCLnNZxliOxTZsX0N/zJOaRw7XX+YS05ko92IJYPyz0+
	ojFLuzQXUPzUSXGDnxObSOB/dCC+U824V1jQTLzSImrYQeEMtBbr+L246YC41VBk
	ch0FSzuPLg4FyydYGnIX6XJjx0EKLp2Ka/i8BYIhRh6Ju+WbrLGFaceewmtqD90B
	VkSXVTtxKepkn3ZmXjs2PYBIFYvWXz9Qn/mZWFrw19D3A0nq8e4jADFbAuh8a892
	8o5o9sVBHHB9rXGvw9A8y734El/NXmNsexqqcvUrabRWMGwuC668j4HBYUceuCBD
	nKvUidAR+A==
From: haru@ten.jp
To: Zhang Yi <yi.zhang@huaweicloud.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>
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
Date: Sat, 26 Dec 2026 21:57:25 +0900
Message-ID: <20261226125737.20037-1-haru@ten.jp>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <b8138e92-fe58-49fa-9fd7-db671e56cadb@huaweicloud.com>
References: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com> <b8138e92-fe58-49fa-9fd7-db671e56cadb@huaweicloud.com>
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

Thanks for the quick answer.

On 12/26/2026 10:51 AM, Zhang Yi wrote:
> My idea is to use dquot_alloc_block_nofail() for extent splitting and
> allow a small overrun of the quota hard limit.

Yes, I think that's right.  ext4_new_meta_blocks() already says "We will
never fail EDQUOT for metadata", it just only does so for delalloc.

We tried much the same on 7.3.10, on top of our experiment with
splitting before the I/O: writeback's tree block was charged to the
quota but never refused.  It worked.

And I think your revert needs it.  Without it, writeback into
preallocated space can fail with EDQUOT, and a truncate can run
that writeback in the caller's context.  There,
jbd2_journal_begin_ordered_truncate() aborts the journal on any error.
So in our test a user at the hard limit could turn the whole filesystem
read-only.  With the nofail charge that no longer happened.

> IIUC, this is a separate pre-existing issue, and it can also occur with
> ordinary I/O writeback failures. I think we can look at this separately later.

Fine with me.  Once the split is back at submission, a failed split
shouldn't lead there anymore.

Thanks,
Haru

