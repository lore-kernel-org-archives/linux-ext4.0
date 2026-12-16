Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433664;
	b=XZMwXLg/F4WNVR8DqGh72mIVcmMZg4tW3wAr5469V55FW7weHhV6mCMfLqj276mOnpWG
	 mU0BlG5xKjSIioFNfUnIPAsmp6P+da4fgZV17mct9A/pnKXNn1DOlMxmiQFnCUwVPz6nx
	 MtMbiMNYIJuAtzpv/VQocMBHwP7ry1yA0ugdjfn8uw7Qd9QBcePsAmjdZCeAkncz6PTK5
	 0udkc5emq8A+9BVH/IZ8le7izCVxLJ/FNSs7t/XvmEYQtrb2MQyoFG39uRKQtSYE3081l
	 /N/FKdiOfdZLoH0bHZnSocCc2PM/f3dlX0Jv7WmRAcM/8VJvHD5eSRBq8nPzxubEGkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YcETe0m5vett2H28PXHRB1hAhkDZBKzpTFSnPmXLRrs=;
	b=LiB3Q1xLGfjV7fIaW/5Cjz3fAtz/zs590MfkpvZuW9nxaq6yrMwmiGW6rxYTu6o3v75s
	 OSxHLyYQSbfvt4TrE4ABrn/p7FBSYs/vXJIl0BRxgG7d9Sxiulkh2y/pbU2r0BseWRjoP
	 n3OQ5k14l2C3PMwRzuzAMQMg0n7O4NfJvgJLGukgBQu/JS0jk0anf0h9EDL9F6guCodUb
	 wSbJiqemyTuLEw2UjzRokAuMkt6VZcJrxUpctW89G3F/c/L7wOhloQ67qgHw1G3DPMPRj
	 P/M7UHkm+aaZ1ine+nONhaRmyXDMd+RvqTSfKdb7h1K1LkIdWhejDbgcXDwV/deSgcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AKw7mLFQ;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6710A606A695
	for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 15:07:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6710A606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AKw7mLFQ
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-389a8a5cb5bso333018eec.1
        for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 07:07:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797433663; x=1798038463; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YcETe0m5vett2H28PXHRB1hAhkDZBKzpTFSnPmXLRrs=;
        b=AKw7mLFQ3VPT5bom8knOOLE0EGl8HA2hVVNtrWuXKEHTfYKaYN1jxghrZbJ9m3TsAf
         rNGDmIrnWB4IpqsZl4kS7lqTkslGlBLy6pILOQQ2Up5DqFUEbwl6udTobhPcUBdutmd3
         3o2VC6fKfzKzXjBS8Yk8EnIuRvIb4/UiIrdKyXhGtADQe2/81fwn+tr8c3I7CgZIleFt
         9uIlghniocWzMnsiGaRlPl8mBnTwdYaZ+PPjX0VidmjNXpaZvyu5PM8yFsZ00YpJLWZ5
         oymNAU9kmHXQmAD2Mjix8NR5nzci4pS09YDNw2w6wgJEulvWeCRZHfS2oVy/EUc+oUeH
         HC5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433663; x=1798038463;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YcETe0m5vett2H28PXHRB1hAhkDZBKzpTFSnPmXLRrs=;
        b=bWlcLvQee59HuFuioXlXj/og0ID6unzpmiAFSiI3r2YOdwZCB3+ajr7KnTW4Dw+Duv
         DDP9qAdkvVgixsYOehJ61GSbwVdMXBxos9tQ3KRqc5AGoKz9ic5dilSMIkS9aGRy8zoy
         YPbl+PYk6kumA1THCSpKiYj3/LaA1cHn79vKAEOOzocVV0kNyVbg/wi8G4iyvhbfmFnV
         Y29TduNPrfymxKREoGdBuio4VEL2k2+ru2sF23dxl2mKIXdcE7MswbGTw5y6WJnyh879
         JLJT3JY+QXAh/Jx3QTkKfbSpPWtaLpWogrIhDhiYUjageZiabWOrm/bN6wtdryspS5+1
         aRcA==
X-Forwarded-Encrypted: i=1; AL+hErHacNgoNmutlgpBm5hl0kkjEKDqAPz1dwY3EDsH7IGSbFgEyqlSFDv9ziOBvTN0YW3RuwEDX0J612cd@vger.kernel.org
X-Gm-Message-State: AB4q+uGa6+/xi1KTqSU7nCvWTsnYLPKkaGQIQ9b+PRIqSXdIkm5HEn3N
	Ki1p9VTrO0hMcvbEv9ivFgQgiEtV9tyoouE+H/qyIlqCnDTd307KTa/7
X-Gm-Gg: AZFdTZfXAkavyymZorwo0LeBDcMs1EBgyam3uv5JGAdJoYfv3xTRb5z6GvhX9ij1Bkj
	krFYbs5LA8k1NeCAXjeqs40lBuTgVfoEZcHcoRuliUgEmoJeg2VUQI/3QwZUdlglZxuHROs3GUe
	KQ/2wWzCEOZCU6ka93u0MLdZKbCixcyG3zcAhPD+WtwkalXtaLL4DtAEUYEhIIXxVsGAzKU24DT
	XVZ2lYtrGBZMxYWIw2r89gLQiuwbzkeZ+7Qvlf3RdvaBS7KF4Bp154c4Avj7oYTB79113HwmcUc
	mY9nYN+4mm510CG3rSUf0Xhe/3Hnn/3feYL6fJA2+u0ZXLdSCgKi/P+K6pV+Ej+9PNsxlnmUXk1
	FljfP35fIvVjPgLpMGd/mnOuub3oxDBmakZ3zVCf0LoZ4mOz4WBEsM6tkc8yvWah+5gOZIPyRKf
	1Si16ut05JCcGLMKjoL5mh3mpBMK43K/Wq2O8e3l7eHoxNTVKPVDfXgSLec0F4isFJ5j4tYR1ON
	3n29kjmDgnAuCa700M8/m9IVZn/UThtfcFESW7OQ5u/auzOFOJlxJ8ed0NXaJ4DA+6pX6h4eseJ
	gfawfoYn0VTRigEdr3AaPqiwvwmGBPHm8SC2MukmRvzowcpnCgTXZtxYLHlFtIKMzcl5mDcNigG
	DtxkNGqzwYBOejAkApc+MlJVIjSVSM4bM92xfjDAg/4OE6lQ0GLuH4tbg4kg=
X-Received: by 2002:a05:7300:220b:b0:389:c077:ce9 with SMTP id 5a478bee46e88-38a543773b8mr4729558eec.10.1797433663401;
        Wed, 16 Dec 2026 07:07:43 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm273477eec.23.2026.12.16.07.07.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:07:43 -0800 (PST)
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
Subject: [PATCH v6 02/10] filelock: age delegation bloom filters by elapsed time
Date: Wed, 16 Dec 2026 15:07:22 +0000
Message-ID: <20261216150730.96063-3-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216150730.96063-1-dennylin0707@gmail.com>
References: <20261216150730.96063-1-dennylin0707@gmail.com>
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
index 98bbe5a99d4b..61f33e70c873 100644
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

