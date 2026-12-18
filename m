Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590656;
	b=y/veHvn9Q4Vin1M9neMbA0Zzz1GaasmtXxf8Pq3ZDAErvIZlChzDUf1Lrf2N9LTpmF/j
	 DvkLs6sUx6cHyFqN6SFxCN4JXuTlJiw1jYXePv3Ojft2GsfaeQzdw/tSE7OhFOhM7ptMo
	 ui7LH4pns2BxM1cnHYui5COq9arYXUa5mJ8pmBw/HLbVykph1OUfg0S1GrHFpBh9pwG5L
	 ts+1fgCM8k/d8iaAXqvU19RxkAwkQhl0t1lB+xoyr1p62mpSFZyqUQV1d0qNGpIBVYFkN
	 pWCHhW4167PUiR10S5zvW9csxVUifdVzb+Y6Q5K1W/sU+exK0TC74/bhQ3Fk9EhM1FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rklJtuft/nvxYSxfqargXvtV6A0L7aywYXokWeFFHic=;
	b=b3qkS9vyiBJvdQchY+wuPI//lJNQlmeOw1pqgYuAKzADveB3OHc4juvj5v5Xk9VpyPtf
	 ChpH2OFaCwSzAWKphSqth65BNJnRuts4HotoLb+R+zabyqX/MhORQuiwiXgtaV1u4Eo9W
	 ehTpaCh6nosWJrElI9uif9IZD1MnKwaEncZDNgQzL0LvKX8/JUKL6DQUMVZYo39hWTTo5
	 B9ZB9H/IZ4Cd2C1pWCxPfblSVvj9U3Duc5yneYZIU1nq/GNS6tEjV0xX5wPZKJgDj8K0E
	 AriqV0/DhujuJHxjgTplUV9Kq1WacG2daQ2qH1xhcwnK4QFGRkMDY2tVgVMZ1rrc9jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JM0bTKZr;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 497F960A382D
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 10:44:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 497F960A382D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JM0bTKZr
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-3678f64d078so1494472eec.1
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 02:44:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590654; x=1798195454; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rklJtuft/nvxYSxfqargXvtV6A0L7aywYXokWeFFHic=;
        b=JM0bTKZrSyweJdWXAhELFSiPlY1QTd6iZWSfYQ6hQi6XzLXJ3wF6FGgPWXVqZPb1eG
         nFWTvPB1YQn2wDUkjwHHZnSPOkvuuvZPytSVKJe4KHvp/hAHF6mzBqAzVWhhgE/pJnZ9
         vc1xF+hAkPNdSEkYWBA1tI8OOV1sl+bPsCgm53jSdXQWrkJnimCj8Pp3uxL+zA5QXikV
         9dFsz7YG+htAFkeA9nOQ2uo7GImakEGwtCK0AJv9/74TfD8sQYj5vGAbVIHh5DW8ypyf
         JirrMfN3upZudadJr72dvuCyVKSERZCuK4QVgOvJpeMmEo14Zj0kDNC+acuRda+PLxAH
         UwQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590654; x=1798195454;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rklJtuft/nvxYSxfqargXvtV6A0L7aywYXokWeFFHic=;
        b=z/9otHgQ2NeySsvaJPMEiUilEUTRvFTFKLZ+rjIsk4wRJ8RCaKv4fa6cX1ld4rgGeI
         igjLCGQ01w1go87sCC93icmU9yyYAmbCmsLuovdLQXXt5O0XwAWFDo8psBdlMhQuP160
         FigI9Ofna8mYaH0nvsoVVEseOENJsCC5RasIJE7J3ppz5KxMQiMYWbvAYBfd271dF7bS
         ptpqiKBQ0CYUYYtiLuXpxAu9fgcGozh4+T/YxB72fiyXtkTmzXCjJuWrsMv0ryiKbDU/
         2N+QH6c6pxaZpliy6AUMgZNHhkl3686Zg7q9DWSpOO6Kg973HzF6lE5oIVRG27cpHOgX
         Ozpw==
X-Forwarded-Encrypted: i=1; AL+hErFtdOKaiTiZYX+V2XpdWEsXaRN8G77pJjoHOS2nsazWHX/0OkMCszPGRCCCRhO6jOPUBtzj7dPhck2L@vger.kernel.org
X-Gm-Message-State: AB4q+uGcrGFS8rp9gG4/GCiMDkfss2L9KPGFekCTBF0eUnGFtz3rNGwK
	dMndBVPD9VI6HnnvlxPQIXJvj4TjiDauRUIKFvbElkQyL7tL7nuDn0rp
X-Gm-Gg: AZFdTZdQHNAkwRQNdE3ZsTiYnF1BnnzjB4+WEvriQwa69dQSlTqnaiw5oDWLEHxhlDF
	+s8iiFS5L+umyzhQROaRVFWb5WhGRxRAcUmOYFf8/bdL3ZFQ5/lHzLJCpPsuW9TSXRzhSMHgfDC
	2GXG088IhH9lwe2nVx4CQ+hdSvP/rWVFhWJPbM2CULddc8qxVObKQRDFXyzvn6yK1q8je85bYpl
	cFzuzANfW4TpvHhmPQLaqAH8uVHSaG7wbr0NlRUsDEwtkCN9aizkGy3+CNVHEPbXGiuh1ODTKQt
	ri1jpbM0X+INNkFUCl9yCAIWH9f/8lV7sq92Ja8dgUrawKeIJyYu9PwbeqQiGGEug8eIMHGKkJY
	0/1XbHHTp6ddjky2ZGw+DBZ2x1Zvo36LgkNF7Kx2mKvBfXzWI2pfI2m21MYpZ6EuZioRfHk8B6f
	JT3S19YDhw62la72wSmj0yuVCl/vgHebZje3bItQGaLPhRGinv3U2FeYa9O6sA6g3LTaPVXJkkh
	XNgMe11eIIjIFhsyYEpF0nTkno+rXN0Lt+QSDoa3AiZyh81Ywp7DB88nAzM6PstZzkUce+WzCDr
	lzCfJuXzwX+M/CAJqjPKoYFa8wbfhNVmZ05oHULNQYR1zd4L/tg46ECrOUjQDQPPhveAKp43jEr
	nciWKn6IF6WkLypH6reVuoPaVhVeJWc3VuvmNH4L8k7q4ZG0MGelEVKW+ajs=
X-Received: by 2002:a05:7301:9f0a:b0:387:7d6:a91e with SMTP id 5a478bee46e88-38a72585252mr6448074eec.6.1797590654464;
        Fri, 18 Dec 2026 02:44:14 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm21884803eec.18.2026.12.18.02.44.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:44:14 -0800 (PST)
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
Subject: [PATCH v7 09/10] filelock: enlarge the shared delegation bloom filters
Date: Fri, 18 Dec 2026 10:43:54 +0000
Message-ID: <20261218104355.47010-10-dennylin0707@gmail.com>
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
index 87dcb4673d73..671ee93b2d5b 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1500,8 +1500,8 @@ static int posix_lock_inode_wait(struct inode *inode, struct file_lock *fl)
  * unless both are empty of course.  This results in delegations for a
  * given filehandle being blocked for between 30 and 60 seconds.
  *
- * Each filter is 256 bits.  We hash the filehandle to 32bit and use the
- * low 3 bytes as hash-table indices.
+ * Each filter is 1024 bits.  We hash the filehandle to 32bit and use the
+ * low 30 bits, 10 at a time, as hash-table indices.
  *
  * 'blocked_delegations_lock', which is always taken in block_delegations(),
  * is used to manage concurrent access.  Testing does not need the lock
@@ -1512,7 +1512,7 @@ static struct bloom_pair {
 	int	entries, old_entries;
 	time64_t swap_time;
 	int	new; /* index into 'set' */
-	DECLARE_BITMAP(set[2], 256);
+	DECLARE_BITMAP(set[2], 1024);
 } blocked_delegations;
 
 static void age_blocked_delegations(struct bloom_pair *bd)
@@ -1575,14 +1575,14 @@ static bool delegation_hash_blocked(u32 hash)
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
@@ -1621,9 +1621,9 @@ void block_delegations(u32 hash)
 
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

