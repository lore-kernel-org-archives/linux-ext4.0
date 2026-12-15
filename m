Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322377;
	b=hhAi85hfGP7R4dgNJlgspKnAyDZzRYIiwApb8f8iUxIYeCcoeu6BjP4SElTnFMHvnklE
	 TQDJ3rGtHgUXPCSnziJJmzEUiGKWhcwebGLs35r8s4jUTNmjNocD+Npumh8IwxMAhnIGk
	 7uRvzuFI8b8HjWYh8Ous6R3mcIIBJPBVdTxJlgHiWhdAmR2bA1mSwcAFp0B0+im/jetu9
	 bXHges/O4++YRsCOV6IZQA66gac5tPij1EMf0GTtvGbFs1+6tpJ2/tGG1geAFw411424Q
	 etiskytErh09g1zUrvo/kAZrzcJeW9dzwBw+I5Ug5G1iEs0TD1FRFzwHgGTMDGawBVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=79BDhdGfAwfe/Bx5daL8URSbQUvMVJ52X2nPAhvWNN0=;
	b=HCzUx69EvObORTHdB/abS04ns+DUCsKHdbbBnTlCbLEFpHWLqtAcg7E3E7cVJfDZcoqW
	 ZnnGYBy9EkE/sJ6m//T/YyxCTMCoXf7aWRrlprgTyXVm1yvFaO0HcIHzifzrXmJjq+IBW
	 u7ML/lQqRQxoZHIbhXdaNcrZosUlNxBQRJkdIR8OHeVpHcJODrUuspY8f+wdfTeWkzwSw
	 HDjuMCKFJ+IgTDcWPc5InY7iuMIe1xm2uCbBLI9A/m/gmm592YzdaqfbbosI3pxokRYzz
	 qpgP/uqz8tmIUhz5BdF1vCHoQpflWNti8jgCY2Jy/liHQqKFW9nOPgt4hU24xDcGyTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DQH+GLN+;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDC2460A3838
	for <linux-ext4@vger.kernel.org>; Tue, 15 Dec 2026 08:12:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDC2460A3838
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DQH+GLN+
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-386e226acaaso45184eec.0
        for <linux-ext4@vger.kernel.org>; Tue, 15 Dec 2026 00:12:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322376; x=1797927176; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=79BDhdGfAwfe/Bx5daL8URSbQUvMVJ52X2nPAhvWNN0=;
        b=DQH+GLN+WbThNXhxERBxKyFZwHeycot9MmMRdDcJiIef0eta2EEvjXtErJ61stP4QZ
         /p5XHbt1KhpIp6t3gVYFXxIzH1rzqIhU+AKMAoz5FtLRbIJiAFelmf2KA3p/RGCUoKrB
         vSw4MUaTRnISv1o9rKOz98G8oZzFT6QWYb/q/ufalP2sNHJ1KCovEgUcM3lxk4TLd7iI
         GUtB+7hCDOD31mWSSUJzgo2T/XE/3EI5IpnVXMoM2nH6+C8BMrK3kdVtW35iZFNUgPzd
         8aR11fTFb1MSzfgsHtXPcoSqk1qY2jBiyHrzrBqYu6nYl3KA1e8NiuNchGRxuKHgVhzS
         dxFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322376; x=1797927176;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=79BDhdGfAwfe/Bx5daL8URSbQUvMVJ52X2nPAhvWNN0=;
        b=xHnmfTTVQlPLBypLnhj4QMRqLQIjgT7VD0HmGR1OGRIar2Y4+gfJ4LLIhzbNQRD4mH
         AJCtxXOBZi3DJfQ6//lTOdq1cp1NCbSTGWx0QpkhmaA0GYR57PKjD526EqasVJP8sJ+/
         c7oIfjdBTnsmevbXWKkdzDbOfNJFswn9QVHxzVNBDzlVL3E9YOcwDj3Hmm2KnYSXXRkU
         co1kWzCHdU2C1pcLw+QBUuyYgRdH0jCl9BRTGuGLMbmQYdOSr+ycZ+vxae6ZeLH+2dhR
         Dxw0665hJdfx8fFmldbO4G1n6/1/+voEHsyLIQ726biGr2bUbNC0T9kkxyTh1bviTUkZ
         yhrA==
X-Forwarded-Encrypted: i=1; AL+hErHiB8dciBag+ott0NUkX0sxm7U1z3k5KVUrOhMexkoPzNbTsia0jWrxnKTmLT8MRGJ3ptuqgn++sVfd@vger.kernel.org
X-Gm-Message-State: AB4q+uEdVTL1z4xKjr7wGegiHFpFis+hZi8cYCO3UQw8pJajf5RGbolg
	RdI7RXlYeIRopWHtNpkD22pA6TTop4faUM/T77S86o6dpk4rnvoaMZQ+
X-Gm-Gg: AZFdTZfi0kIEQ08m5C5yNf0q0A440xrGn5yyMBA+/wsCn8IIOYVEAQD1H4zy10/tz+E
	nHlDScLJD3Xy3KIQYNSvnlGdHr7tAwXbBkseD+clpeP1zizpKV8R4g6p3X+mpKwD7MZtCRlA1GZ
	xAzUqL+wlDB1BxshFWv3O/vBNO1FpymXqYIE0Yvd7hCRWvwJgNtEmSrMiqGbqakUQKTDQAB5IX3
	sKlfoC0zZo/r6INDvgDx0QRVqafzdQE9JZwPovoyAWTIt3iNPB3HrtjbDOy4Hr6KjTKFuY5N6bw
	uERbkL826WmQw2FxXpWkh5Sa/FgvYtXhqO+4a6fJf0zxKG1csbR8MVt7ifzPphAoX4OyrReqNGK
	h5A2GX1IqCs0l4h0Hm1dfRr8EW6q73ahDvVsv7hIdaW5aBp33aBDUx1SU6KBn1DhhfMC2Q7pNfX
	Mi2RgxFz2c1xxSBQaYnQnjx8QLx0jJHI2fsPNB86Wd259c6QdD1GSNqWLahqsSyIsW04eZXiAJY
	vBX9L+1geNEalQQ1jyJD8cB+vpp9CwBNnqMHw8EUMRdCKdc4/Jmy1J9obkCt0TLUc8vEGC/HzD8
	mtIlUdZR7ccjQkUrAhLlajt9t/PtiVV4Vg0Re+RqLeXj6WP6HpW7t94K4LjMM5R/pDYJfb1QEn5
	bfBt+AXOKQl93fNeq4PabU73m6b/p+rjxVy7PwvNxNdB9EIiqZFnYXAC94OGIBKq3SkPVdOxAra
	zdT3pU
X-Received: by 2002:a05:7301:9c95:b0:387:702a:f166 with SMTP id 5a478bee46e88-389fc949f5amr9807028eec.18.1797322376056;
        Tue, 15 Dec 2026 00:12:56 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm3340554eec.8.2026.12.15.00.12.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:12:55 -0800 (PST)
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
Subject: [PATCH v5 9/9] filelock: enlarge the shared delegation bloom filters
Date: Tue, 15 Dec 2026 08:12:31 +0000
Message-ID: <20261215081231.96219-10-dennylin0707@gmail.com>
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

The filters now receive recalls from F_SETDELEG as well as nfsd. With
256 bits per filter, unrelated inodes can be refused after a modest
number of recalls.

Grow each filter to 1024 bits and use three 10-bit slices of the 32-bit
hash as indices. This raises the two filters' combined size from
64 to 256 bytes without increasing the number of bit probes per lookup.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/fs/locks.c b/fs/locks.c
index 6675aae2c105..e9de9830368a 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1499,8 +1499,8 @@ static int posix_lock_inode_wait(struct inode *inode, struct file_lock *fl)
  * unless both are empty of course.  This results in delegations for a
  * given inode being blocked for between 30 and 60 seconds.
  *
- * Each filter is 256 bits.  We hash the inode to 32bit and use the
- * low 3 bytes as hash-table indices.
+ * Each filter is 1024 bits.  We hash the inode to 32bit and use the
+ * low 30 bits, 10 at a time, as hash-table indices.
  *
  * 'blocked_delegations_lock', which is always taken in block_delegations(),
  * is used to manage concurrent access.  Testing does not need the lock
@@ -1511,7 +1511,7 @@ static struct bloom_pair {
 	int	entries, old_entries;
 	time64_t swap_time;
 	int	new; /* index into 'set' */
-	DECLARE_BITMAP(set[2], 256);
+	DECLARE_BITMAP(set[2], 1024);
 } blocked_delegations;
 
 static void age_blocked_delegations(struct bloom_pair *bd)
@@ -1560,14 +1560,14 @@ static bool delegation_hash_blocked(u32 hash)
 		age_blocked_delegations(bd);
 		spin_unlock(&blocked_delegations_lock);
 	}
-	if (test_bit(hash&255, bd->set[0]) &&
-	    test_bit((hash>>8)&255, bd->set[0]) &&
-	    test_bit((hash>>16)&255, bd->set[0]))
+	if (test_bit(hash & 1023, bd->set[0]) &&
+	    test_bit((hash >> 10) & 1023, bd->set[0]) &&
+	    test_bit((hash >> 20) & 1023, bd->set[0]))
 		return true;
 
-	if (test_bit(hash&255, bd->set[1]) &&
-	    test_bit((hash>>8)&255, bd->set[1]) &&
-	    test_bit((hash>>16)&255, bd->set[1]))
+	if (test_bit(hash & 1023, bd->set[1]) &&
+	    test_bit((hash >> 10) & 1023, bd->set[1]) &&
+	    test_bit((hash >> 20) & 1023, bd->set[1]))
 		return true;
 
 	return false;
@@ -1604,9 +1604,9 @@ void block_delegations(u32 hash)
 
 	spin_lock(&blocked_delegations_lock);
 	age_blocked_delegations(bd);
-	__set_bit(hash&255, bd->set[bd->new]);
-	__set_bit((hash>>8)&255, bd->set[bd->new]);
-	__set_bit((hash>>16)&255, bd->set[bd->new]);
+	__set_bit(hash & 1023, bd->set[bd->new]);
+	__set_bit((hash >> 10) & 1023, bd->set[bd->new]);
+	__set_bit((hash >> 20) & 1023, bd->set[bd->new]);
 	if (bd->entries == 0)
 		bd->swap_time = ktime_get_seconds();
 	bd->entries += 1;
-- 
2.43.0

