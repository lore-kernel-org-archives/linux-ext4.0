Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796572174;
	b=TWOEWY3c8I1NTKeQ0KNHmLWbgPoRcDA11x4c5RdiIZLJ9uCbJSy94/u+3mVa+UlsUmh1
	 EGkHkfyEQLbEQ0lhyGn8KZDZtK7+BmGLD73RlU45uStezXqZWnh0/Bgr1sNNn/3zbPdDd
	 FNgKfZ596C2hR8eGPQp8+wwsk3n5Rh9h3Qoep/gVAFNBU7JH7euZvpLNgfh/HKQZV/uaw
	 X7OHqatM+lemF5LjoeVghi3av9+/j1jy/g0dD+l/IZIhCAT23O1BHKzI9ZCpruW/7mOxV
	 PRO5FEWCUiquT+v2OQn5QGQ8nF+Pmw/dqPDj2gCHWu1goAADhOTDL9dp64twHa2HTFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796572174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=XCzC+KvOCdrrthqpK1cXISYDS1a7d5vP68Ffta4bcCc=;
	b=nIIH4f6pG5DqGnF8c5vbbXTkcZ/sR/CRucFvqXIERcBVqp5uwdmYYy4MqM8P5+iFK2NS
	 7homDf0/qNoLILOqNpqY6L6lUl18QSgm0J0Ay5h8xU1mk6LEKShTU4kdxALzAG/diZIJD
	 /d6u0NouBvl0b2vojeIgfaL88aWP4ppPZoeLtaK4m8SemQJF3UgEx4WdtpxxEx8TeJb5a
	 9KbYJN+l4OU4sI+h4Jx6JvT98VHAOsV1LpCq09NpANbDlSfcEW5lFtDafmFGn5DfCv3Mk
	 w3/pnLOhisnMWtr0POufhgOXs8ylRouSssIrCXflkMNOqRmE26ZdGgW5Km7+G1fQdrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BhWErz3p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA51606A31F
	for <linux-ext4@vger.kernel.org>; Sun,  6 Dec 2026 15:49:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DA51606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BhWErz3p
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-49d05d51553so16687705e9.2
        for <linux-ext4@vger.kernel.org>; Sun, 06 Dec 2026 07:49:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796572173; cv=none;
        d=google.com; s=arc-20260327;
        b=T36YzVdumuwC2p2Z/VKio1wHcRnpJtysxBHUXXjusIyd5VOdh4VFgdcFGq5Znrsos3
         tOH0abPzsPNW7Den0WrT4kEBET/BlqVJMeP7p9XU2ETZ5k4PpWLk0agg81f8I9KQEtIm
         oknimeqJ/ABB7PoEIYlgWWLD67W5htJOUzT1xNTe6kscnfxgcmYVp+ERmcxDEaGlJeOS
         jpAtkskIaDP8/Te5MMtQoGY+2mDAqTf2irwYpbIqlHeiTr1VGkNeaXIE17bMbdSM1Z/H
         fEX55qWOJPIq3nALUsOw/VJ31IWXGxi1cWRdjaBKyuJHYizuRRAd7DeLkRlvtztCZotI
         8hBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=XCzC+KvOCdrrthqpK1cXISYDS1a7d5vP68Ffta4bcCc=;
        fh=0SV1HR/89aWbIkeWQq3rWwx7Y186T6e9Bk2rxY3M1Z0=;
        b=l2UUxaAQUmS7Ux755eE2Ui2Qf9YRP90aNx70d8H3biwdyRO28U1zRZJNZrso0hoCM2
         YhkHMXbBRpv7PSymVl9CUG5kPnSx7xdXgzc0uYwbIQettVIZNJOLO8ZgwWKftThnO9Ra
         9uiwLH541Pq00EtL8165X0f32SrkJk8ZWZPL8wzlxIJCVHtv3M14K4pT07JFiU8iReCr
         e2xnP2+M+N/WLRG9aylhfl03tZzcDDd4XP2zaHwWS6w4wTqagPc52+DrYnNr8GRG9VeB
         lSDSmbrmptQoLQQybGz3Uzz4FqtKOw0cpK2hDk9IQqMomh62EQGO6r53EItjjbu6C+vT
         p5gA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796572173; x=1797176973; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XCzC+KvOCdrrthqpK1cXISYDS1a7d5vP68Ffta4bcCc=;
        b=BhWErz3pjwYbMDMH1U19JTBqUYzNyZEdK49R59W8udZ0CX/hFESccS3PTJYhiwC5fl
         N97TEgqm2NOZ649hcgQrd9Ra5+OU47fAu9z3BF2/FHgB2SqKsO21FiBsJrotmn61/lW+
         dh3/aA5RnmnCU/3tKRM792V7mbYvzCBGw60A8VlFS3KLCD4RiksgaQ4wy6D7XqVd5nmV
         /plU3/mYsH/Dl84oVOIzJVKI374MAKIUnhb5cSEK41Nnz/pwu80qAlTSaBO/mK7NZdee
         oQ5sqnqx2CU7SNyyZPIz8UWYBG9TBTvfLDNrK5c5E032E+Qh0DwOWCVq7DIbSdQJsBUQ
         V2yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796572173; x=1797176973;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XCzC+KvOCdrrthqpK1cXISYDS1a7d5vP68Ffta4bcCc=;
        b=kLo4tvvSZYS1ZVzx6jWnFv5+eu+PFQ8v+aXXmhOwlJNxJdKnnUndRU7bCPUO/38l/o
         aqk9SYXgw5djQju9gqk7GMyXg5wKUnCk/vCYXg3n72NYXsQ9Q6AYI5PmY7851j7CazS4
         kAl7afbqcdRZqd5Dc33+TJRs0q6DCFAY2m3qXot6UUeedlssdCkVZfogl9qdVt5UnEHA
         OlSVr8i8tT5RLI/2F5OA23m2K9YGe4K4DEzMFz86+2YyYm+jFM4uY82XJ92wW1zELCQS
         SLVPWv6KRtxXyHXXrn0BahiGTfHCGnnHcZUYzOdtHJFfR9eB/WGmrR2VR015JbFHx/bo
         7lsg==
X-Gm-Message-State: APuU4Z/dUWTDza94YkJsxU4DDzF966rSM2GChl/Z9AVXQOPVbZZi56tK
	07es+BU5hrnBcChMfimT5UoCMgrt0BHTkLd6j2acySPPhFGd2pJgYZLetPNkj+h5Hlkd9BK7KgQ
	T1sU1mQ++ZmFzIOKkGIfr+5hH1HvshDA=
X-Gm-Gg: AZFdTZcr9HSxnYI253SJKRtJRG30/3pqnz7xfDuoZjOcf5WmrXzcjsajhdhw1gvxIAK
	ek6Sfls0EFxaDwVXiVAxOYWlFiXYSst1y7XH3K+oGDXEUqHFO2JBlhL0C0QKlfXUTC/tai1Abbo
	uz6w4EATSw/slIGu/wYrOYXh6WdBZcEZ9m+T2ob4gLdwCb2X64bB6CweawhRoxjaO6wpwneC6mQ
	PM55Cx+mufIVIKtGdTxHRAZfZa6ILN/pHLznOfiCSxS25J29wFOl9ZhgbrKaMoE3uiQMBePMb3o
	rJeKTSCzuPBfB+nvxlTeLDVwJsYv26kvOxYdXJlYQMcq9dYg77/tGNcc1+/CTbtvzbgzAJFFh5l
	U2EysYDdnDhKBDDRh1oMYnH5kEX7wdD6AuR6QZpS8gMXr5wZQSj+BYwMFPidT7jy499PRFGzpgd
	v5yxYyr62Mreb2L+TecoesBHjAbtj6nDsEmFZDS0G5cXnAnozDCjK8CnczPMBXPLVuFWBLcLJCH
	AyHS4P6EN/57DkHYDKTFOS06tfU5WWpu06bmMvKejKy5sarJi5mffMEezU9R3zUiX8xgF65320M
	zzshmnBO+pNgbvy5LFAqCjkzB2XDG0yPZMaNtrLtXgHER4umK4c/rw==
X-Received: by 2002:a05:600c:4692:b0:4a1:825a:56fd with SMTP id
 5b1f17b1804b1-4bbeb8f783dmr155126495e9.32.1796572172651; Sun, 06 Dec 2026
 07:49:32 -0800 (PST)
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Thomas Andersson <thomas.andersson@gmail.com>
Date: Sun, 6 Dec 2026 16:49:16 +0100
X-Gm-Features: Aa3M54qX4-fZAcZR3mf5aov2YnNHFX6Oeroj5xkKJwYjErFyuUmsYN1jqq-O0z0
Message-ID: <CAD56fSakQSULFfrKpq6Cqor=AO3fMzVS99vKOVoKam0ORccY3Q@mail.gmail.com>
Subject: Re: WARN_ON_ONCE: (PF_MEMALLOC && nofail) in __alloc_pages_slowpath
 via ext4, iput, kswapd
To: barrdetwix@gmail.com
Cc: linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"

In reply to the thread at
https://lore.kernel.org/all/820e29bb-38ee-447e-b77b-9ca2bf46b2f6@gmail.com/

Another data point on 7.3.6 (distribution build of 7.3.y). It is hit
once per boot, from kswapd0, on an ext4 file system mounted
noatime,lazytime,commit=60 (a Docker data disk). Inode reclaim from the
dcache shrinker writes back a lazytime timestamp, which starts a journal
handle and allocates the inode table buffer with __GFP_NOFAIL:

  WARNING: mm/page_alloc.c:4857 at __alloc_pages_slowpath.constprop.1,
  CPU#19: kswapd0/243
  __alloc_frozen_pages_noprof
  folio_alloc_noprof
  __filemap_get_folio_mpol
  bdev_getblk
  __ext4_get_inode_loc
  ext4_reserve_inode_write
  __ext4_mark_inode_dirty
  ext4_dirty_inode
  __mark_inode_dirty
  sync_lazytime
  iput.part.0
  dentry_kill
  shrink_dentry_list
  prune_dcache_sb
  super_cache_scan
  do_shrink_slab
  shrink_slab
  shrink_node
  balance_pgdat
  kswapd

It appeared both times this machine ran with the classic LRU (MGLRU off)
and kswapd was actively shrinking slab: 2026-12-06 10:30:18 and 13:04:58
UTC on two boots. We measured no stall around it: compositor round trips
stayed under 2 ms, and kswapd kept running. So for us it is noise rather
than harm. But it is the same path as in this thread, and it is reached
through sync_lazytime, as in the XFS syzbot report
(https://lkml.iu.edu/2603.1/05955.html). Is there a merged fix or a
preferred workaround (for example, skipping the lazytime write-back from
reclaim context and leaving it to the flusher)? We can test patches on
7.3.y.

Thanks.
