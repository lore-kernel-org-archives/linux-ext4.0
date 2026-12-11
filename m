Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796966797;
	b=cWlmbNXjVmll2F/zyl/nUBZNn4LqTB0tpwQCFCoXM3J2ixn+jzhzwvWMOr8DSel5ZeTw
	 y9n3HfnV6HlCq0CbOLFc6j14eOfNcMSsZk3Ee4Ur6mCl/LF/3ZAg2W5EQ6Bqxg28R/r19
	 fPMPdVgPQJ8/kuB67eejbCAOwYmg8+3tJWUL8I0mO6mJw+t+Twz3qz1OOS03NIdbvPBJI
	 WC1e/gIgfImybY5SW3cEkB+bOJcPSXFPOxVoGgMgzD+auSeouyhbGR+qqndoMmqPFS5XQ
	 Pf9uSVQ2Z9TKu0zkSNN6XCx7I/r1Fi6h8O+lkvwv3mkrOpvGpKU+u4R2AFV1cZXkfkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796966797;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MXKzBSLHWvRKPdaBKA+XSpx4+IqAa/ipAtdxbUyQHhw=;
	b=343vx7dMJzZR6fLOoVK7He8NjL22PAkIshpAAmGqcBz59MTPBHDLbQK+VMyXAU+WtTSV
	 bnL8Yka7n26R1sqxzRU5gGw0pTt2b/Q29975F4C5laxrlU+l8gGp3i8vebioxMSobVSY/
	 nwdSu8vq34PSnresMCuMexVrj2hC/pxRcYOwfqM9073Bl5JnUOomLU3alCJz8GOtEHyKp
	 GVLb4AfKBQQT4a5j+mCYVe+r8DXfSs7IkOt/QouvCsOC/QwjJDk0zEOJFgKiL9FLPbZ+r
	 F1PvuvVPc4duDf20Nd7i+mTKPu/v9O0AN4FaTjg8QxsffB6SiYOrpKVAo8oeby8HVhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=flpeL7sB;
	arc=none smtp.remote-ip=91.218.175.117
Received: from mta0.migadu.com (out-117.mta0.migadu.com [91.218.175.117])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8706606A325
	for <linux-ext4@vger.kernel.org>; Fri, 11 Dec 2026 05:26:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8706606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=flpeL7sB
X-Envelope-To: linux-ext4@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=MXKzBSLHWvRKPdaBKA+XSpx4+IqAa/ipAtdxbUyQHhw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796966794; v=1; x=1797571594;
 b=flpeL7sBKgGiUZxIvNhEyIMtxHj7v6RWqskqqeqqvHHorcObQGnGPdJjowfsP+DwLNSYCrSI
 wx68tn4ogVLUhcH9d80Lh9YHSD9afXlST/OHg1bpb78/n1DE41Z8vwUDb0Sy8I6HVANevy5PYR9
 T/ofrlJM/RXSvnpKAf0mqJGA=
X-Envelope-To: linux-ext4@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b473e0835e94c091;
	Fri, 11 Dec 2026 05:26:34 +0000
X-Mizu-Trace-ID: b473e0835e94c091
X-Migadu-Flow: FLOW_OUT
From: Lingxing Guo <lingxing.guo@linux.dev>
To: sashiko-reviews@lists.linux.dev
Cc: 
 linux-ext4@vger.kernel.org, linux-trace-kernel@vger.kernel.org, tytso@mit.edu
Subject: Re: [PATCH v5] ext4: reject fast commits for non-extent inodes
In-Reply-To: <sashiko-outbox-260645@kernel.org>
References: <20261209070814.4177524-1-lingxing.guo@linux.dev>
 <20261210085302.1836366-1-lingxing.guo@linux.dev>
 <sashiko-outbox-260645@kernel.org>
Date: Fri, 11 Dec 2026 05:25:44 +0000
Message-ID: <179696674423.3242124.11253238720207286699@linux.dev>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

Thanks for the review.

> Does calling ext4_fc_mark_ineligible() before ext4_fc_eligible() introduce
> global s_fc_lock contention on every non-extent metadata update?

Repeated updates to an indirect inode can take s_fc_lock more than once
in the same transaction. The lock is per filesystem. I haven't measured
the contention. For FIFOs and device nodes, track_inode() already takes
the journal-data fallback on a journaled filesystem.

The ordering matters when two transactions overlap. If T1 is already
ineligible and an indirect inode is dirtied in T2, tracking must advance
s_fc_ineligible_tid to T2. Returning early on the mount flag would let
cleanup for T1 clear the flag while T2 still needs a full commit.

I'd keep the locked update in this patch. A fast path in the common
helper would also have to account for callers that pass a NULL handle:
sampling the running TID under j_state_lock doesn't pin the transaction
after the lock is dropped. I'd consider a separate optimization if
measurements show this lock is a bottleneck.

> Can ext4_fc_is_non_extent_inode() race with ext4_create_inline_data() and
> misclassify an inline-data inode as non-extent?

Yes. A reader can see EXTENTS clear before INLINE_DATA is set. At that
point the flags also describe a real indirect inode, so tracking has to
allow for that case. In the interleaving you describe, this can count a
NON_EXTENT event and force a full commit during inline creation. I'd
keep that conservative fallback.

The plain access to i_inline_off is a separate point. READ_ONCE() and
WRITE_ONCE() could document the lockless access, but they would still
leave the window between the two flag updates.

Thanks,
Lingxing
