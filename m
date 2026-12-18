Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590648;
	b=BD5cn7GcPuSypxaOzCQt1Ni5ZrzC/oRefZyDgxdkAOD/KpYbfHRe1izKeyFBGR7IW0Cd
	 mqzsTUCAgx7DO5cz8BtbqP7a5zf7yY1VChfEWOu5nXmpTCn4jd8a5kLYhTCrrTnBT84iI
	 /s6MZrnlpr0Nx+E1s4GlfZaXvgQJpNeC8ujjwEJN8OZiWKLyYKUieb50J6Ewv75oD/gfd
	 h8h9pY2IEQGBDg1S3AtiNXPe2TWcSY++dQgqXPREsewbpPwTuYtUklEbML57lev4G+muk
	 p58f/tD0V0k5j6FAKzSF3EWPCmmgppUk8VrUeTfZiJkeHWFS3BiZ4kkzdVtP0BDBfuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4v3iq0uTqWrgmg5/pa3SzIzPtQUNYMnz0RQPm7UnQqM=;
	b=fiCpXdazPfb1nXYhoib0TV7jhuYfRjHL2uw0oSLsDsl4o6v9+apvnbIu5JWvoNKQDt68
	 La0h+WRGCjzsg6+FssSPm3cJnP+9+sd7l+q6GNmMTqoxb1j2JL+G2J2vfal2GD/UvURoZ
	 1IPtbiUMKc4uP+i72jXGYZsKAahJHRbIIiGDiJeDnQ1mhoDFj4/5uFFVotqxoLSxALZ0p
	 pM2ZbL4R9ZaeNjQkSK8NTZ83WHLcqnOShr/wfk+jdARiXOz34L86peeVVzws0DpPVxqWs
	 jFuV/ZewWWOnDi+tqfth2SjHREznEPoHRYzRnKEBnYJbd5YeKj8HLBQEvRhZGsxGDPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kOmfq2OG;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E435606A691
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 10:44:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E435606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kOmfq2OG
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38a822cad67so500112eec.0
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 02:44:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590646; x=1798195446; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4v3iq0uTqWrgmg5/pa3SzIzPtQUNYMnz0RQPm7UnQqM=;
        b=kOmfq2OGOCAdHWEBjDeVk034lQqKL/WZqrLhhAsGP9gZ/tQTmh6VbCejxkErNJgiph
         WaYZiv20XQspBDWJGXIVXLLlGOzlT6qjnrTJ/LvjZxxPyzpMwoEbzTzwHWHQVKam7j3e
         p9pC87FaRGTZ6EMHJPQKGCKSiW5EgdwEPdU58/+JD1quxR64r+h4wMN/rOVFNVSh0oyz
         iRxIf7FGZtPJL3RAo3/xZ0dcKf4nTiwdQcTR6YLA/EmOTZzFSfWV7v5KdaWBxFvro3zk
         X4fBU/YPfogvW8mOqFm+ZHYVS6s5XiGDSgf89Wj8Q9GbjjT43A1kNGi/5yGlpHL5YkyK
         5XvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590646; x=1798195446;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4v3iq0uTqWrgmg5/pa3SzIzPtQUNYMnz0RQPm7UnQqM=;
        b=g9KLFHGwXo28TO9E38rWKNZUH++N4uHYRutsU7BSjZHKd3KBDL20vr2fXQVLRWhP1+
         4G7zJw5+N9iV7ch5sBZoJXlpX0BlYpXQmqQjjry1pNyVZFSYSPIRMJjXsKCXacESmL4Q
         lEUgOO7xAhhGXElsuIS/2ioHuCAoSGLE2GB2ex565g/ti3JL/GKzm+FvLVbiIUXmV++n
         Bykg0FcOHwEI2OCJ/ErL48Vr6Fb3sDrLRn2N47F3gal+YPHZoLPzRZQgZGMbThlgFTi8
         MENSoJK3EYYUgHM01QMRNm9XykeqHhpky3XJY32AUEql3d4zRCSbPBTvm3KORdCp4VNC
         t3rg==
X-Forwarded-Encrypted: i=1; AL+hErFLbUQ1e4H5HLeWY3bqBWEbUGJmu7xHelnHxPnu4KAAqwaTwzN6k2R9Mw5ieKcQcq2f0fcKBgOc7xDC@vger.kernel.org
X-Gm-Message-State: AB4q+uFdF0VFkv9O46WtlOjddLMg2GGS2wldXxOEZB044MCyhCrHg+x4
	y+hAx27l/coOOzf04og3nmC+9BDJ5K1bsgGOxE8oxvqg9+/HS8a+69CR
X-Gm-Gg: AZFdTZcj/LA1/zaR+yq1BjxhzOLKa1vlXDzSAZgFaLjNgjlGm7ESgvekhex53Stud3z
	S+ZJTItZuXgcZXHTf0Nuz2hxlbyCe0TCp5p6bMlvE2TWOESl3pSGDJvCZwvmslGgwsNeoIRZ4av
	RIpH4ye3i84lVF87LBiJJQenYO5XxQ8ZEe+kijt/eYL3KnrjBlJrvj7yA5vZbKBKe66oLKtNU9r
	cL/SOBBQB7YfHpxVQ+BkLXH8u/vbqZ5oN6ZuZ6wPplSkQ9SNcdUBK66M0d9mkWPRUbntBkF7Jdj
	6EgHCBWZ4zHuWjYOmwORX9582/VvSyHDONmmlXn9uReIv7yn5RSAmFcqyqh1g5L3SYX5U4kbEUS
	cCF5whESMJoJpxhExillHgx8mah62La/16URhS0fycleTCJbuhWpNn8stgTcO98uEanyF8GISJN
	j5OUNJLOEnZG1HYYuXedLNwBco9yy137kfG4bS+APqV+MdJl3tkPcLWq+UXLzY6Hevd3YDHwqRZ
	Z+FKcDjp7m5xN9i9+pdFxfTbRmx5NeV9d+iLc6rSPk0uKX5jqeLjj4aUhmBpWgNW3l2LBFcXQ1g
	TeqV5GmXqX/dJ1aQWsqc/0MFArAiO+CqTgzL6vp+wPpK9W6Q+DCJm4EZuYXF5LaTJPC5wkrVpE2
	YkMT3WcFyz3HFu80ezsy2CSFAAYlYa4ahTXRu4YYOSkty0Pso4O75AHedZF4i
X-Received: by 2002:a05:7300:7b91:b0:386:b4a1:d92a with SMTP id 5a478bee46e88-38a721ec95dmr6798544eec.1.1797590646140;
        Fri, 18 Dec 2026 02:44:06 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm21884803eec.18.2026.12.18.02.44.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:44:05 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jlayton@kernel.org
Cc: cel@kernel.org,
	alex.aring@gmail.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	neil@brown.name,
	okorniev@redhat.com,
	dai.ngo@oracle.com,
	tom@talpey.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	mjguzik@gmail.com,
	zhaogongyi@bytedance.com,
	hi@tychen.cc,
	linux-fsdevel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v7 02/10] filelock: age delegation bloom filters by elapsed time
Date: Fri, 18 Dec 2026 10:43:47 +0000
Message-ID: <20261218104355.47010-3-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218104355.47010-1-dennylin0707@gmail.com>
References: <20261218104355.47010-1-dennylin0707@gmail.com>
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

The filters inherited from nfsd are swapped only once on the next
lookup after a quiet period, and swap_time is reset to the current
time. If more than two 30-second periods have passed, entries can
remain set longer than intended.

Age the filters on both lookup and insertion. Swap the filters after
more than 30 seconds; after more than 60 seconds, clear both. Advance
swap_time by one period when swapping, so a delayed lookup does not
restart the interval.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c | 28 ++++++++++++++++++++--------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/fs/locks.c b/fs/locks.c
index af00c9f6ccc9..502d2ce2b35a 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1515,6 +1515,24 @@ static struct bloom_pair {
 	DECLARE_BITMAP(set[2], 256);
 } blocked_delegations;
 
+static void age_blocked_delegations(struct bloom_pair *bd)
+{
+	time64_t age = ktime_get_seconds() - bd->swap_time;
+
+	if (age > 60) {
+		bd->entries = 0;
+		bd->old_entries = 0;
+		memset(bd->set, 0, sizeof(bd->set));
+	} else if (age > 30) {
+		bd->entries -= bd->old_entries;
+		bd->old_entries = bd->entries;
+		bd->new = 1 - bd->new;
+		memset(bd->set[bd->new], 0,
+		       sizeof(bd->set[0]));
+		bd->swap_time += 30;
+	}
+}
+
 /**
  * delegation_hash - return the key of an inode in the delegation filters
  * @inode: inode to get the key of
@@ -1564,14 +1582,7 @@ bool delegation_blocked(u32 hash)
 		return false;
 	if (ktime_get_seconds() - bd->swap_time > 30) {
 		spin_lock(&blocked_delegations_lock);
-		if (ktime_get_seconds() - bd->swap_time > 30) {
-			bd->entries -= bd->old_entries;
-			bd->old_entries = bd->entries;
-			bd->new = 1-bd->new;
-			memset(bd->set[bd->new], 0,
-			       sizeof(bd->set[0]));
-			bd->swap_time = ktime_get_seconds();
-		}
+		age_blocked_delegations(bd);
 		spin_unlock(&blocked_delegations_lock);
 	}
 	if (test_bit(hash&255, bd->set[0]) &&
@@ -1600,6 +1611,7 @@ void block_delegations(u32 hash)
 	struct bloom_pair *bd = &blocked_delegations;
 
 	spin_lock(&blocked_delegations_lock);
+	age_blocked_delegations(bd);
 	__set_bit(hash&255, bd->set[bd->new]);
 	__set_bit((hash>>8)&255, bd->set[bd->new]);
 	__set_bit((hash>>16)&255, bd->set[bd->new]);
-- 
2.43.0

