Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713121;
	b=Rq+dtM+iN+UfJHEpY3pkEp7wTb3SJ0Eo/CwuYVjd/2aEt4n3dhagiAGUf9NdUnjwhXjw
	 iyYxh2syNnOVDnxGgwNOT7l37RxOlZ+GSfSrPuXYVO6zlVRz3K0FCWjU2uWFdlk7COVL5
	 9SdGCb1fIg9oC4xm5fQfwIz4QJhnBq3ywkkYVpOYvz3EJfum/JgOWiX2olx5f6f2AqoRK
	 JoyiSIkbraX5/aotL/2VvZIatPz31jqL5gxksEKAIpaY6Qb3vhdHSb4SaTJNchpp4fdZ6
	 gv0rqCLiNBuGmqXiltYRejeRdWSggh9eLh/s+im5erBq7iiuZLgcDAU4rSnp1h6OK5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9bw9DYJo3WPv6nzIu9xupDLgKckOqeaWbXwt5kFWaJo=;
	b=SHCpK3VB5dywf3pKmOp0MPft/RflzC2vk6e6WCqYfRwmO72MnoVWle3oUO3oiuKb8Xd2
	 wph6tuvJrKzjDb1Bt+oB3QGZTW/Mw7dn9nYnotjRq8VSwmM1uuzsH/+JxCFiEHIzyCPrq
	 i83Bop2QM4KEGRnI4DcMNSyJS45szeN6MZPfmPb7l00HYHvzLTcqw0rIwV4O1blkDopY9
	 7fX9QWv5owp+jle9mNp82Vk3wVnTcZvQZucgy1mIijr+EmWu3CjaDDepkcjKv/u16Q81y
	 ydNswh9hnuGwuNJlx9UqGxVNHn294Exm43CZPLbj6V7J4Ov+uXCrf7eTnz2CtQWvY5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b="SsGj0Sj/";
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C7A606A31F
	for <linux-ext4@vger.kernel.org>; Thu, 31 Dec 2026 10:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1C7A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=SsGj0Sj/
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce150734d53so3833651a12.0
        for <linux-ext4@vger.kernel.org>; Thu, 31 Dec 2026 02:32:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798713120; x=1799317920; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9bw9DYJo3WPv6nzIu9xupDLgKckOqeaWbXwt5kFWaJo=;
        b=SsGj0Sj/GpcTuhqI8u0ZjwRIbL8c5sRrVn5IwA4d1qXTQvTi4+JRL/xbezWHewouwb
         qS1MFQHAmh/WESCjjWplYjFACPm7pbnnJxA5Y4o2XBT9HnjK/2HwGw8V3+qMace3thM8
         XVEv6eOy+jOPPoaMWL5IldGbiXNXqc94DrTUClUOKN0/R4QqgROSByKUkMci+uIp705e
         cqgJDUhGofJsXRWt5f8A9ibKAr3ma3MQS2lnq3Dp7JzVsTibMV1nEvE+5Z6v6eVIs7lx
         ZY8y5IbGLE7msJhwCzHwiy5WSSOjSz0sjx3l1CsECWDO9D7lWR5lVOc47eT3Y79jq1Gr
         wdEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713120; x=1799317920;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9bw9DYJo3WPv6nzIu9xupDLgKckOqeaWbXwt5kFWaJo=;
        b=RHFzr7jCG2h9cP7hsS26VSEHkyOW40CZ+jQKs50OlSI/LFsi8OgeadekWW5hqDBZr3
         0HAC8IWXb6ObW3cbQ6ImotxkDF2XkYXcbTGJPetxxO1/Dfvkz1KAa11bkDoMn5uCCR3n
         o3U8oMEQOUtS9BNWzUNVqH7fioIcjDw6hdqI8pNzgabkxFSNMj14K8mvrjF4507Qnyp8
         5BXyOWUM4f5WZI22PdOy8UqFFwtJ+b+A00H+Wrz5OiLjsNorBEGrO6903H+td7JANEqO
         Ba19HjUJA8i6LXjBi1bAJmD1zIG0d3SFoB8oRG9wv3FKFj5mPwUnzJ2SmsxhHuC3+LVY
         qL8Q==
X-Gm-Message-State: AB4q+uEV99gK8q1HlXyoP4V7/miHhEmLy6XkR5x7EFpm+L/EXnbPyd0D
	HC5NCVtgbRMl+NPsN6Rg2uaX86d4OVdaf7JmDgr2DQrK+X/zXJ1DC2VHWV+atCUfRz8=
X-Gm-Gg: AZFdTZc6iadrUctkxK6xlEqQlQvaFw4uq14EG40jlrU2FOfNxbGPS0/kmA82acURRAs
	RNqv9EzECyS7BTb3cTKoPeXAlcHDOqfLYrpZsQMw8k/vcMyrYy9ShPYj/4GmUf9rnTUGU9G9A2m
	whSyKAxzVZXL847vH9LX0bdao+hJ/gETGJXhkQ38UPsPyefgriePjLwCIDEbAuRpU0x8fDUK2jF
	OuifzEg83rrF4yNlukc1j7WBBqdbQ3hGM/O3KImDwZyNndi55hoKzNxDmRISLjTz+OaxIRoWZm1
	2LXWtokPPEUYZcc2VTWMVdRuEiecJlxp5ZwWyhIz4lb+YTs8CurrCgWBCBvuB8n4gzHkHHKA8vy
	zgbz5DEAt5XESG8XJ3gKFizfR/QkWUws+xIxFVFqb7gnTn0RrQwAD4WQmBbLt2wAnNbaNmy+TZN
	FBCjf6+xlwYOjIK0XsLIuMYe/tVTG/zcopWjSF1LmY0eBl5U+MFvPM0bJJ1j7Ro11NF2+9mh3GV
	b2WQSk/uTVsTUMoAi84+Ma2SHiBXvw7resg2cmUbpPDH4D2h2s2fVj0mlROp+EVxPWe5uzJdlcp
	nxF/1tDdYYlqPQInOMfXsL46BZDN9g2vPIdw0bFD8xhlDNJXd/mBCa/v
X-Received: by 2002:a17:90b:394b:b0:3b9:48ed:e89e with SMTP id 98e67ed59e1d1-3bbbb7c79b2mr23028595a91.43.1798713119977;
        Thu, 31 Dec 2026 02:31:59 -0800 (PST)
Received: from localhost ([116.132.239.106])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc95d30c93sm20916543a91.12.2026.12.31.02.31.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:31:59 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: vlad@drpetric.com
Cc: linux-ext4@vger.kernel.org,
	tytso@mit.edu,
	jack@suse.cz,
	libaokun@linux.alibaba.com,
	yi.zhang@huawei.com,
	ojaswin@linux.ibm.com,
	linux-kernel@vger.kernel.org
Subject: Re: ext4: silent zero pages in files written near ENOSPC (7.3.10, delalloc + dioread_nolock)
Date: Thu, 31 Dec 2026 18:31:56 +0800
Message-Id: <20261231103156.2993071-1-sunjunchao@bytedance.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <CAJuH0wCpN=QLvc-XeCst4ZKXCug0YWRMdvNxs+nttQnoT3P-BA@mail.gmail.com>
References: <CAJuH0wCpN=QLvc-XeCst4ZKXCug0YWRMdvNxs+nttQnoT3P-BA@mail.gmail.com>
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

Hi Vlad,

Thanks for the clear report and reproducer.

I reproduced this on v7.4-rc7 and traced it to two issues:
1. ext4_convert_unwritten_extents_endio() falls back to zeroing
   surrounding blocks on split failure, silently overwriting live data
   written by an adjacent io_end and marking the whole extent written.
2. Uncommitted freed blocks (s_mb_free_pending) are counted in
   s_freeclusters_counter immediately, allowing regular data and
   non-reserved allocations to drain the buddy bitmaps below
   s_resv_clusters and trigger transient -ENOSPC during end-IO extent
   splits.

I just sent a 2-patch series to fix both issues:
  https://lore.kernel.org/linux-ext4/20261231102756.2988662-1-sunjunchao@bytedance.com/

With both patches applied, your reproducer passes 25/25 rounds cleanly
with no dmesg errors. Please feel free to test if you have a chance.

Thanks,
Julian
