Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181367;
	b=mZSTTqRP4CIzpKDsEut2QCl7rD7a2EpxSQM8p8eBh6mzjTy9T9zgnRiGTVF/LKrsLA28
	 Bo24f+fcs0yXxrIhfmwwfNv2BoNpVkdHnyfffKhV4pmkqBzU1YdPMmBw4JksnSq0PF4WW
	 cDl61S6BdxGe19WbkoZDyy0mqRAW6tjPu+GlyrYEusRaWEh5sGiejiVoEZSsLT+2zZ+qr
	 KZB4Hm2R2py3T1GmSei1p2NRMJ0ni0or5tH9NbdZRezFNF+oU/HS0R7VvKVp41saqgitf
	 n459lNyUL3Vbd4tNvJXZ+UcB8poe9J1BULeIOQ8pKEcNp49+gRNwd4WyJ/pFWotbOcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BbwqC1xnen2ynOvkGNFN3vQELsWstmtGqEGVNIKCvfs=;
	b=dErZMzK9gsPVdL38bPdPQHcmSNnMWHamine5lg3jWrzODXSRhjhfh/DUAH3HlcZ3+rST
	 rjZyS/NaganLAoUDnH5muG9YLtwxphnZQtTA2VZZ0ftRFdmjMxPsV0UGxf5nHLtMokqca
	 zmR2UlanHRMtGeAOjAKK09ZzoBI3KAvNszfaE5i2t05QTvKwGuQlOxVaXTrFrjV8Zm6XB
	 NRskJe5pIIQ/oMzTTfSdmlK/GAQgHgHFSEOJVlGMrX69LTA+JBWMETcca3RTRMyKdpjdt
	 aTzMWESdRuUJvuKgPSrjVMBKXYV7L8IHFvWWEqwsupxv8RXZZLaPEOuJ4sYxIY3nYog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rBpOGdT5;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF42E606A693
	for <linux-ext4@vger.kernel.org>; Wed,  2 Dec 2026 03:16:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF42E606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rBpOGdT5
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-492690dd5daso9681682f8f.1
        for <linux-ext4@vger.kernel.org>; Tue, 01 Dec 2026 19:16:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181365; x=1796786165; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BbwqC1xnen2ynOvkGNFN3vQELsWstmtGqEGVNIKCvfs=;
        b=rBpOGdT5VzYK039YZ4xhzx5h26GDjw1Si1zyFvvEl3jXTkoaLbU/rt5wxEMkojz43P
         U58CmioYNFVwLiMCYh9QI56d9BtgrplYGfwCVrxbuvnIZRDy7EuY/8rx2CqWlwsfSNZ+
         ZWNMSuYr5xTBbQhFRNrrJ1vZ5L7soXu+HxvHKqqtVkRC6yzBQzfByTRy89X1T5V29WvX
         +H8NBDt0XhE7T2Ei57eFWVlr2vCNlXsQuSX8kTzEJOOPdIMeI2/iO/DnwQfcoS/vyXjz
         49jsym7LoCc2CMrLXRlyJDKUvp7eo1IE932h2f1zDPu8aQWbusE0yNJRpXfYpCPQX0Uu
         2Sdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181365; x=1796786165;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BbwqC1xnen2ynOvkGNFN3vQELsWstmtGqEGVNIKCvfs=;
        b=AmaJXbqlYc9bZA9G1oXBqgtBYqORyy/nTuOb+CWvXIgAK3BNsCIOw6ZAtlCfvYc+3f
         sEfYgY1vPaxNgdw24bd9jJRXZd2jWcYt2WtfPyTc76qhJz7OLz6l3cnSFnCu/a+ZXqiO
         uVJvoKCsU2a5gTzj0qfHNG8Wn68hqXFG1CMd+tx4mvqmc3vouTK89sCBxN7XO/bRcBQU
         Kbqo4csXq6+dV0WU18Y7o8U5Nv3cb1z+V73i4d4j0+cfIdHSamvlMomWeTlIYbsFHAU7
         W/ValUhMGWN0Usdba0azoaWi5JxTRYyb5alJCIlD5XFNggyr4TW0RJbfLBgIW4cMvCCq
         CbtQ==
X-Forwarded-Encrypted: i=1; AL+hErGzTkMllHhWXLZ3i1WLC51pz3/PzdMTM1v17LETcAW1G4H8CpZ6VoCfrZStBE/mEIMOM+OU2ldw3SSW@vger.kernel.org
X-Gm-Message-State: APuU4Z+LM9R3GeEWGqCsdgfaA/trLUHr6YHbGN2WLM4dPYWipabU3jSs
	v57SG1PDryKM1I+RBTDNDL7GPBaafryZF9mDS8Cekrovfd0eQY6E7e8E
X-Gm-Gg: AZFdTZcCHIk7Ih4g+uO+JyF9G7lDk72kNkew6Jh5IF+4FVWKHgXJNcfbHtGGixULuxo
	aqXurf3X6Jj2agroOCdT3RkwO1t1Nl8qVTRG6zAOJT6LTDlPLFvUuhI2n1ymUdrUIHac4cLWWR6
	+gcF8lA8XTnacrnGsf7J+gIi6EMPdoMSeWnn6o2J3ZQ0qWH/ckMeIukWyNhDMq2NotkxHrqok6g
	buKaBzuLFztM0LqYDCGQu+AaDCLdYvWEoW58JvKn19753mTCsi9kUdUEAzOrL2tZuCklkX6s7wL
	8u0ATafxhLR9vf1VAt6VOcixq1c+QvGrbefpQIGIcRJJps9ffso82BM2UI4i1/I2u76nM/KGAz8
	aYYk9ZzRQbN00l2WE5rX3pa+lXiGNaW/URiLjHfrevqiXE+nl585da77fkOWj4G1dyWnkCx+zvy
	R/mafJQSoWahXj4BS5NqX4kc+4BkAIESP3ekpKjznKK7u3QVpEFGZi0lUuyR9Skd8cVfVl2+wsk
	NKSGjB/oL6mkbBAVuDZrQy5EuDcSFlEDCbs+T7s4hAe05gOX9XMvqnUp29Qe/SVGFVCL7FLSEKV
	9FB9X1/PE56wXFVmcatkiOyk/6NP+d+wBD6tkw==
X-Received: by 2002:a05:6000:26cb:b0:4ac:f59:60de with SMTP id ffacd0b85a97d-4ac0f596109mr85211432f8f.18.1796181365183;
        Tue, 01 Dec 2026 19:16:05 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm73334766f8f.4.2026.12.01.19.16.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:16:04 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Jan Kara <jack@suse.cz>,
	linux-ext4@vger.kernel.org
Subject: [RFC PATCH v2 10/22] ext2: Test PAGE_SIZE at run time in the rec_len conversions
Date: Wed,  2 Dec 2026 03:15:13 +0000
Message-ID: <20261202031533.1665444-11-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031533.1665444-1-ericcurtin17@gmail.com>
References: <20261202031533.1665444-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE is not a compile-time
constant, so it cannot be used in #if.

Replace the #if (PAGE_SIZE >= 65536) blocks in ext2_rec_len_from_disk()
and ext2_rec_len_to_disk() with ordinary C conditions. The compiler
still removes the dead code when PAGE_SIZE is constant.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 fs/ext2/dir.c | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/fs/ext2/dir.c b/fs/ext2/dir.c
index 5de32c221a83..267f071188b4 100644
--- a/fs/ext2/dir.c
+++ b/fs/ext2/dir.c
@@ -40,21 +40,19 @@ static inline unsigned ext2_rec_len_from_disk(__le16 dlen)
 {
 	unsigned len = le16_to_cpu(dlen);
 
-#if (PAGE_SIZE >= 65536)
-	if (len == EXT2_MAX_REC_LEN)
+	if (PAGE_SIZE >= 65536 && len == EXT2_MAX_REC_LEN)
 		return 1 << 16;
-#endif
 	return len;
 }
 
 static inline __le16 ext2_rec_len_to_disk(unsigned len)
 {
-#if (PAGE_SIZE >= 65536)
-	if (len == (1 << 16))
-		return cpu_to_le16(EXT2_MAX_REC_LEN);
-	else
-		BUG_ON(len > (1 << 16));
-#endif
+	if (PAGE_SIZE >= 65536) {
+		if (len == (1 << 16))
+			return cpu_to_le16(EXT2_MAX_REC_LEN);
+		else
+			BUG_ON(len > (1 << 16));
+	}
 	return cpu_to_le16(len);
 }
 
