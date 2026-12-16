Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433673;
	b=UPpUX/HaSk68CgleKkmbNePoWgjCuULA5IX6ccJQkHsbslK0bgmmpncH12VOUKjJtovH
	 nvf76cLNtsXwx4FzMRnP8y2cZ0ZAR/xZ8XmZXI5LvboG+/+k75N6vOlpr5XFpVw+NjIMX
	 mfCVIdGpwJ8nnQtClrj2xx1RqLXBYk2+KXcwxHAu4QydYoYN8V4WET3nrl2kOO1fL2wm9
	 HZziRNfF6hbWAOdCZYdhAsikYhLeJxtaCICTfvkSGOtPpAtxqYkth0vbqhth5S+5hxCIi
	 rGUXeadHTEfoOyvNEREeKZ4bKsdsJ16CvvXAgAVf3CDEeHqWk/MPysmP4z8Ca508DtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bLBPAi4smT7BI3/kzSXBmQZoBIfEjuofxtIsglqZC2U=;
	b=j0o6epGjY+MXewilY95c9Zy9sQMVRQIKAtvvk0SKtunsyosDKa/RhgHRM3nX5aYOwxg0
	 AaRH9qQEaANO1bQslQfmzQxmvUmIgUEMCsDq/pD+dqdk/x8MkUgUb84YvhOD7aTOn3Cre
	 MlY7RPpt1+wABDFoKcYOt2tnoy7FIwDBM3l2y0/HVMIRV4KkQPxl2CK6JB8KRl8LIJc/p
	 kMjhzxbUXJDjSFUs8NijvfRGWRnlWinZlAsEUhbfomfugm0BdLWalZNkEaBbjvCEJWVb9
	 u+2tA+CSyPtMvEe/8F92Zl3Ut8VOsNJC8TnzVpSfBH++YbgzA4RLL2htoNwPPbi45xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+AvYgoo;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 356A860A381D
	for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 15:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 356A860A381D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+AvYgoo
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-382afece6d8so500149eec.1
        for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 07:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797433672; x=1798038472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bLBPAi4smT7BI3/kzSXBmQZoBIfEjuofxtIsglqZC2U=;
        b=S+AvYgooSs7dKuL6emELhm5cEzlyWceo6g4w3TqsR99TXIMIHRFkGtnbvMe1hggmZJ
         UN+6ThRDPdb0yaA2u+RDFq4lke/OSc/ylDTpndrebSkgMQp3PeoTmjKc/CUkW2dqpy7e
         4WwY7qQid9IeULCF0EWXnlzo313KxaYw571EtukFh5wmd2FqKy/R/Ifw6f5vnfJkDYxr
         /to8mfT8mGb5ea/CQrnARTsIRhFFnmc+fGhrd4rlVrhD51jW9BhU0GqurAs8EMgYZGZe
         RT3mbU2GalKnvmVx70NlKmFd/o29Ip9JsHEwgZQ0SWkZcqZiL19kmxQFgEzj5T+50tbN
         Lb+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433672; x=1798038472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bLBPAi4smT7BI3/kzSXBmQZoBIfEjuofxtIsglqZC2U=;
        b=SsaUJHxVuObNYYmyb4/CSGqao26eycaTjN+7xtPEninvNrFjy+0ToRswACqCne8hzR
         PrWqjyU01ah5qdFaOpmXln3ovM7E6YrkOvEoxqQwz+VzFo8xpj+VRW/jaEngBcBIa5P1
         zRyzkpCHI/CNA4AOUifrhwrfYtUty3qZkPrQSXp2W3Mjs6ZyOJVOyOdduDW6sWH+6B8A
         o1NqorQs0JNrqG2uNAelOvrHEaUe6QT0cXAc3qQkUxmcAs8HZGfygDQjH6Af4M4Hl7Ac
         xwr2WZt3p2vh+2So5MqwodnnUNU3EWIxV5D4y97OTHFlVGTMVuc64us8tyMUJajQRu7U
         fV4w==
X-Forwarded-Encrypted: i=1; AL+hErE8caM6q7C/jcofIh1rzufMjHVSqpPcPV2h5WhwcxvWAqzDopOl/rjd2/yYK+XTt1xlrWoUHgReuj1L@vger.kernel.org
X-Gm-Message-State: AB4q+uFRJ8evU3Tr7WTWYTlKlsTp3LgemAXrLEuMh7eriM0AQLVs/R7I
	RQ6ntoNf7nPWpfjsj5mzMin5JRYFVRks/5f2NjiLwXmLs6fyU+fm1Nne
X-Gm-Gg: AZFdTZdculJguuNlYuy3Q4iHzU4ePp8HxImOIcfzvTAd2oBZMLlt5XeSmVelvxEm41d
	bz5XdM2ZcdwbRDtUMFS6yHSC5nO5Z4gVxh69mU4Mjxojhq9ge2+mhgg14vO68WAvjMIrCzo9eZl
	68+VUAAKh3RMdpDp3Qwq0b/gO1RyCledGHrZRB15z8DPpXyMu28m9YnzVqiBvf+R6+ZF+sMnW9l
	z6cUoK+41chumgEZWsTgI/E6DBP6veL8RF2tjsQT4WWiRRCh5Uy+vz+dFAjaksfUYlwiq2hH29m
	DSJUK7tonJVjTJbl6g9+b9ptLjvnjwoMdjL99NLx/gi8JbVEL4zU9oWoThr0KA27gubfGGqox/8
	vOO3OVk5nm8TaK4RdY2NRi7TE4BmvojWldManBGAeSgIJwn2nYtU15qj2OZZqBnotjtNdIR3CsF
	xWY19kAlDTIshBwgkoeczGnGV4FdGWuT76C39Oyw0BGbqauCgqnn6s07ku7vAKvRzlPdnIxWo+x
	PSQjFVlNspSEfKYS4HlhXWkBuM0a9uC4G3HNUrENDfQXvZZ2LSsuqJSYxaUUyofgXdgKI2ILZBZ
	WrOhM5RVA4sgO3U+mQUnOvalpZBKwDRhfUTJUWoWKiyvnb4rkSKM14HLUR2pTEfZt572IAdKmxO
	h6NyW6glPub1dZCBxp17JnUCGuMBEYM5O6KnRWBNxkR7rRRZPwwGh4He5eIs=
X-Received: by 2002:a05:7300:f68d:b0:38a:4b1b:19e with SMTP id 5a478bee46e88-38a542fd011mr4015249eec.24.1797433672254;
        Wed, 16 Dec 2026 07:07:52 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm273477eec.23.2026.12.16.07.07.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:07:51 -0800 (PST)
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
Subject: [PATCH v6 09/10] filelock: enlarge the shared delegation bloom filters
Date: Wed, 16 Dec 2026 15:07:29 +0000
Message-ID: <20261216150730.96063-10-dennylin0707@gmail.com>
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
index 1e7795a430d4..16c387fc9adc 100644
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

