Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322369;
	b=ORzhwJRp/AcFRIGyxG5kO71v7D3m6slgS6Vq+hYNWA8O5QIOBuZ00DezhWpO6Sylf6WF
	 TDmpUlfd4PyT7f4kU14zbGG0EOivWOMHqq1hxIfLv5SkklmhU+5Hj9wX5hYoN7CbqHu/2
	 j6tQUqxAo50QuYUkj4jGQdlgicsxkKfiern5YncjOdIlt6HvW9Bu6h2pcTDKr4AW1kvZZ
	 HgbqmjnjD29JRyags00TbgwmiBpHHbk4Hi9/d9LqRNxiTMFZeUQylud1OYMBryHAR7cvD
	 WFnXEOdEWU/TIAxeJvCdHUq0zYVdArrPiXi4qtjyODOHZu+PH8V34YgqRz1vNWPXUYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2gmd+6Rqml973Af8ddaWW2LCdO4nAjPaCHZ9cZQLFcI=;
	b=EKL9t3smCv5X7T88Z8QDyIHzrTUBopG+ci6Liqx/8tn5/nC3386IDM07lCFipwxFJ/H+
	 Tf9p+4UfXlkGX9cC2Ny05YHvdgTJx6cgLD02U63bbXGxFyfKhN4TgawUgQF5wxkNE8ZoV
	 VKRb9hMNmlHWv79ODaz2G0bLI3DnXaOtwHArCMGDXgGRjdkQtuGmJJikRPf0Eb3XWWjRe
	 TyCowptGK/kJKqGK5kKSEY9DAS6L0/nFyYXzQTz0Y6zxEXoKHKvl+QDJkI8qr6vpxoF8+
	 d862ZvMLuBs1N1HM+b7CUWJfLpWwldaU31WCCdyjuHZ0SzFblxFaeayjAAxZ1AtRA2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o2nMS0kH;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0065606A69E
	for <linux-ext4@vger.kernel.org>; Tue, 15 Dec 2026 08:12:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0065606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o2nMS0kH
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-387362aa672so88153eec.0
        for <linux-ext4@vger.kernel.org>; Tue, 15 Dec 2026 00:12:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322368; x=1797927168; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2gmd+6Rqml973Af8ddaWW2LCdO4nAjPaCHZ9cZQLFcI=;
        b=o2nMS0kHgeSJgzqdtax052dBvbcW/u2qu2VSEwC88gL+YGaOpoRpDsohF6CDrCWH/p
         adxfbcCUVKAMgu525g0k1KDJdTeTpImCgAOSIakq1/YaQQ88gkGoJ1qxr1+60fnmYzgY
         j/kL0jAJq7n6tyldZnmJ0I2lBb8dHiZKf3I7ANdREp8OMkyyAoUmvjjIz2vGulJZGIOW
         UfA+7d1k4C4MqzgLrWXQSsX7Q7ytKj3MC/pYONlyJh2hEtPQ2+S2fnj47xVQ99W1kcnD
         PAxtO+/OlxFJRmfYxdrERd3ETYZKycMPMrLmy7dyYYG64PpXLoRDXsp9Az9J89g5jTPZ
         4jMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322368; x=1797927168;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2gmd+6Rqml973Af8ddaWW2LCdO4nAjPaCHZ9cZQLFcI=;
        b=NefXGzGPuMRydcxdfvi+BeDKceVNNMydbF4YaD8ISFjlLMrabOy2GLRQSC5QBXk8/v
         79xmdd66KgIHZe4HpMiBVIt663RVwZJygXRix4+hZAEnLYqT7tW5e6R/Be2xGWIidVQm
         NB7y3a7DP3qjVXcTsxC1dnCsc8wR9D1OD86wV+7MENz7F1xPXusXWwnlKAWj6BDFTQBf
         Xa+s+llEPhn4FgRjUsVY4uxJTGYG2u8oTmDpVQDzO46jX5R6axmH9KPokcju2kDrHKAo
         qGfwCMBqJzEmjCnLl74v82GiiwPjHRVU4WUkki6q3TXevpBn9R8Hxa1RVg92Q6zOIhCS
         byhQ==
X-Forwarded-Encrypted: i=1; AL+hErF3R74MyZdNRw3oQcSFqJCAE2qacgEKsbo23HmvaEuvCK7Y1506C/sz1P1FLgZd51j6zT4cFDXSH1oy@vger.kernel.org
X-Gm-Message-State: AB4q+uGGaRoT4YlR1BTkVKNf4iyoimlIyyRqEYb77sZuPSIti2LTQm0o
	N9kYTxFXUG866bi2/E6UGmyAnPehNtABSoBSr5bf0/SiqQ0kKJHp6mnx
X-Gm-Gg: AZFdTZf+E3WyB5pyG6EPZ92UUaYbc2/Zf9cwbuFEGyNGcGGMaDENxI2oQCwoRL236Fx
	ApmfdS+9JHITYU3VSFRGUm8CvSV+AKaNEuF5/T5NhPlpX5/jiLW1L9WJs4GF4QT0Nnf+ZQeA3EX
	+ygoxQ5HLCVGohUlRjXKWFCTZ9sCne0XLUdqr5t4rNZ3hKx60pB3upmCsptz60aTaM/xAZ0hs/w
	DzUxMX8I9KRCJfaDDwuqNmSioxiTdZnZ7zr9iVA2wrNNGbyHsmtsMsUp8v7fXaCW2vbIKSyMjFh
	FuCmi2yH8/JbebN4Kb+ka2dO9UOjVg5rBBMTUFF+LKZBw35MyD9VPOE/+xm1PlI7ItJS/KiDOSg
	ftIt7+kRPJNNZo4qmrjtJEEZ/uN7SNaWKGbeWs54ZFYFNjnmCg+B7Q93g2F475aUJrGvk34tGPM
	OgNnLJFEwKEslutHgft5qiyvIRzaioA8XwLAw5Qny58hSULUGgmT0ppfhOArSWFAhewCHqf52ld
	8xsfQOixNk8M65btzGLvGEgDWAwc6MGIszHfFg8OptwKoQ0D00TU/kSrk0eLVtX6AC+/61CGJec
	P9gdnlwJWoMWvD3JuSxc7cAusyg2k+USKvPmJSW+SU4GCBFxOrdmi5ZzIFUO2W/sdJwneRjrcrJ
	tpSTZPitpUXAUvUoLakndw3J306FzvwaNoi9pWUOGbGu5nr0nNrkF+nc5bmle0p/5ND7OWWvQgH
	5IekHe
X-Received: by 2002:a05:7301:578f:b0:387:4ed9:405f with SMTP id 5a478bee46e88-389fc961ba1mr10401905eec.24.1797322367763;
        Tue, 15 Dec 2026 00:12:47 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm3340554eec.8.2026.12.15.00.12.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:12:47 -0800 (PST)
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
Subject: [PATCH v5 2/9] filelock: age delegation bloom filters by elapsed time
Date: Tue, 15 Dec 2026 08:12:24 +0000
Message-ID: <20261215081231.96219-3-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215081231.96219-1-dennylin0707@gmail.com>
References: <20261215081231.96219-1-dennylin0707@gmail.com>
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
index 2030f1b5f994..3435f012195b 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1514,6 +1514,24 @@ static struct bloom_pair {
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
@@ -1539,14 +1557,7 @@ static bool delegation_hash_blocked(u32 hash)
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
@@ -1589,6 +1600,7 @@ void block_delegations(u32 hash)
 	struct bloom_pair *bd = &blocked_delegations;
 
 	spin_lock(&blocked_delegations_lock);
+	age_blocked_delegations(bd);
 	__set_bit(hash&255, bd->set[bd->new]);
 	__set_bit((hash>>8)&255, bd->set[bd->new]);
 	__set_bit((hash>>16)&255, bd->set[bd->new]);
-- 
2.43.0

