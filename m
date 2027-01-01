Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.94.85.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798825213;
	b=LqdRaS29PUGspIuyyOn2UZMV2SO2inH8WJ7TaQqK8h5qAWM4vW553GtvVhuZYbjz5lLv
	 sSps5AHA4mjSX4QgUOUZptBuMmSdxzyfc2CflF2VAfFxAbz286warkUEyz2RNz1+yGUNk
	 zza6Ozlx4+uhouarZL/SHbIXzS+MWj+8gqkLUlYyOYpyhyXVv5fwJIUmZ0hAEjUDVlYuv
	 Zg+Uts480Kf+YOUOOw8KZ7uxd8T8AAiL3MBVjh4RsrQbSKnbIhHdfwy9O7JhFBL6AhMl6
	 37+FBt30XjDRyX1fBxaAreWaqLrQd4YjPe0lYlGUzcUZgsduTbgjbtzFW4lZQ+sDoKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798825213;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Synology-Virus-Status:
	 X-Synology-Spam-Status:X-Synology-Spam-Flag;
	bh=wEWZtx3gx4QZKcqYp2z18ogaELidzHD5B/jM/pDMqxc=;
	b=wyihNYc6YbTd1h2SJswd9mNcelGXla02YwO4tuRxwGJnqFL113ylFigRiQeXR/gkVjt4
	 8QgxMOH88XQGkikqdVtNlJwHj1LBFdM7ZydXbslfydxDZobUGucz/jfGKGfWFI4TspQjK
	 kwyNMI8ifOURLNh1RIv6RtEd8xx/sfYRv1YF+ogZLoxx7R+HTUWFcVU5nClO3clF3yK0k
	 zT7JjKiTHFSEM+UqlRg/v8A4eg+peB4HLV+K+HNjxI45vaAmidtKR29OLSUZeuPFdsVAv
	 VMQ/+2UrOpVdIA+IYCk/VAr7rfgoUGVtKOQIuN2O5uWHOvVfLG1/WqcGK4Mp3LsWbpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=embeddedsolutions.hr;
	spf=pass smtp.mailfrom=embeddedsolutions.hr;
	dkim=pass header.d=embeddedsolutions.hr header.i=@embeddedsolutions.hr header.a=rsa-sha256 header.s=default header.b=hk1yxD9O;
	arc=none smtp.remote-ip=85.94.85.137
Received: from embeddedsolutions.hr (mail.embeddedsolutions.hr [85.94.85.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0A86606A683
	for <linux-ext4@vger.kernel.org>; Fri,  1 Jan 2027 17:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0A86606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=embeddedsolutions.hr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=embeddedsolutions.hr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=embeddedsolutions.hr header.i=@embeddedsolutions.hr header.a=rsa-sha256 header.s=default header.b=hk1yxD9O
Received: from Minowboard.voljatel.hr (unknown [192.168.1.66])
	by embeddedsolutions.hr (Postfix) with ESMTP id 6486B4563B78;
	Fri,  1 Jan 2027 18:40:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=embeddedsolutions.hr;
	s=default; t=1798825204;
	bh=wEWZtx3gx4QZKcqYp2z18ogaELidzHD5B/jM/pDMqxc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hk1yxD9OiW1eBkpog6QYHzKsr3YmzoU+PFls9lX0ysaNRlslfjtscfty2D4ZN9iGS
	 +eLplrbGwuclU9utcp43WookNUJgVdbg+LxlGYHdU12PFqk40uLZUospJluiowwCZf
	 FCCg3xppXJEsiCxToIErZ409qT5eBvsHzKyCv66g=
From: Darko Tominac <darko@embeddedsolutions.hr>
To: sashiko-reviews@lists.linux.dev
Cc: linux-ext4@vger.kernel.org,
	Theodore Ts'o <tytso@mit.edu>
Subject: Re: [PATCH] ext4: don't invalidate folios when delayed allocation fails
Date: Fri,  1 Jan 2027 18:40:04 +0100
Message-Id: <20270101174004.1533197-1-darko@embeddedsolutions.hr>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-294876@kernel.org>
References: <20270101165056.1470493-1-darko@embeddedsolutions.hr> <sashiko-outbox-294876@kernel.org>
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
X-Synology-Virus-Status: no
X-Synology-Spam-Status: score=0.899, required 8, ARC_NA 0, FROM_HAS_DN 0, RCPT_COUNT_THREE 0, TO_DN_SOME 0, TO_MATCH_ENVRCPT_ALL 0, MIME_GOOD -0.1, __THREADED 0, BROKEN_CONTENT_TYPE 0, R_MISSING_CHARSET 0.5, MID_CONTAINS_FROM 0.5, RCVD_COUNT_ZERO 0, FROM_EQ_ENVFROM 0, MIME_TRACE 0, __NOT_SPOOFED 0, NO_RECEIVED -0.001
X-Synology-Spam-Flag: no

On Fri, Jan 01, 2027 at 05:11:06PM +0000, sashiko-bot@kernel.org wrote:
> Should mpage_discard_folio() leave mpd->start_pos pointing at the last
> discarded folio?

Right, it shouldn't. I only set it there because mpage_submit_folio()
warns otherwise, and then never put it back.

I tried it with 64 pages that can't be allocated. The tracepoint shows
just the last one, and writeback_index ends up at 63 instead of 0. Nothing
gets lost, writeback still finds the other pages when it wraps around,
but the trace is simply wrong.

Will fix it in v2. I'll wait a few days first in case there are more
comments.

Thanks,
Darko
