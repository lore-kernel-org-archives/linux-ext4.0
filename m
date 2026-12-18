Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617400;
	b=VD+txGjYTgrkDOdEbX+3TNNBe1WPb2mBIi9boPHPQaS4uQPnnb5ayw7GpVtvMDyI9D63
	 hGBjqNv9Nec8z+cotkmLfZxYTHuCpk/l66oTBELFIa/iIS+FFA5nQtsxAyWsnXqRimx2w
	 adrFXpv1RBTE++QVI+xb8ulXUo2MbhCDvOD6dDTYTm1AWbwssZZFxfx8k3QdfOL3oQ5Rx
	 g17VWz4FM+ThkWhgfaE6TqVVlojuBBzAjl6Zp1TKzehaN7d/tVKf9DrTipVImvLGekXGk
	 S0v2lBRzrT+TEux/b+GAg2Vnq4xpVm0Ks5l3hpFboKT6rAqr4me6vG1vc4+Q3NyMDAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=go+3+CwteY12dU4Da/1nbeyawYT8M01IA3PlguOClb0=;
	b=zbiMMt+FSk67uEWwwy0aoEWl6OhaiKcVgwBLljosoMWqdXFguIpaTnZR94tR3pZoHqn9
	 tC47xol3MbW/kd8NSoOLBoc6OAtJptqMrvJdN1B6KpBZVgQrMiubdxY/24vlMvEEMYCT9
	 67/bzxJ5vYz5i7xDuBTMAiNTp3RVUi8qJp2Dxk4Mql6cNc8pNdehAlRDqKlv7SIj2dB/l
	 I0PtKoeqUdGUkWl+ACA4PBPkhf1HrWVU+Wlftb8fHpTYzZ0ru9VrA0G5tywOcRcG73SW9
	 qMpc8KPJT6QVthDUcTNcZkL/Bsyg0nhy3Fpp83w56uWYtv8tetT8FiWsWTXuQvMfUbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RI3jzmmU;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59C5B606A339
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 18:10:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59C5B606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RI3jzmmU
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-5365d26ccbdso25862921cf.0
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 10:10:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617399; x=1798222199; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=go+3+CwteY12dU4Da/1nbeyawYT8M01IA3PlguOClb0=;
        b=RI3jzmmUeUntTHOlIupEU2+P1+oh1CsgpkF4hWX0DYgGKJu4fExT/v+KZlx7RFN8Nj
         jYvGCUi3Ni9n5cQgQ38ph0jvFfjfCIpCXISDhRNhI15mQR0G9RrrsXZCJsmKn+jM9SLE
         1Px1IUroMQt2FDT3ejqV3pjIiPp2txrANNnSV8goEVBZIklX40vKrIdn3G/NqZ7E45GT
         gCdQGmFOWyD2YwisIiHQPSbtnfvULyZtGwInRqiqRXnePPxjFR7qYIIEBvtslnzvBDPr
         dQRuqnQqHLnhl3+t3RK1vSVBf5ljXoucT/j65r0rY5/6JHE+VA9Oe5ZJoCabo7PoPHSM
         dG2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617399; x=1798222199;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=go+3+CwteY12dU4Da/1nbeyawYT8M01IA3PlguOClb0=;
        b=tCDnhaDirGIFswFcpplScpQROqTvIWAuFChh2D4VAKnyERFy1MS7SBE7em3lzhv5yI
         rG5EceOoSTBiLLufKyW0AuO/0p35ts4ODl4LB708xyAr91f0CvRY1YFfsrYN+mjrbCmT
         cafd8qSnER21I0mSpnvEUVODmEV40Z1KQ5aBKFTyHTDmojfb1L3+19PBo8TwMybgs4LI
         czQBEHwd+Qw/c+7obosB6/KyE2pCU+b7Fi80W63R4ziIzCyqZLPrG91aULl8dN5TFZKK
         KYFzcySAP+rh3ixPsCjzryiV3KwE5q6nISJR0luH72+5GLROH8sH1B5Xu+jFY4IIGBDa
         RbuA==
X-Forwarded-Encrypted: i=1; AL+hErEYHig0tHaECrsmAge2FaHpOWntGj/7czD/U/JmACU6xP9SrasQ/P2aOb6k24wVgvR+9Ya+iCxY5ouD@vger.kernel.org
X-Gm-Message-State: AB4q+uEBtahEfzjbOOr4WMzfLYQCV+o8Wihji1vooKuWQVLDZatFpdGd
	s3NzKGKb1qkGaQIF6VFBRfIWjmbzMLFi0KPLdMieg6cFK8/igfcnss7Q
X-Gm-Gg: AZFdTZeQatxr+KiVPye+px7IYZHXtQQP10+Brj1BZMCnQfyWIQd22xT3x3mbh0+Rp2Q
	D5gtZy+WqSGxW/quGrhF5q1mYELHm6V2NVuuNEOs83Uo6nBtfciOJ4jmxppFEJBC+IcbSh9C3Av
	ggAdQCmjLQfOg+QTYRWxYBDdJKipWUbwvnuh00ygYbsL6BbzrEwZQdwkATp9N26WJghUZx0j1ow
	3gTf04XfcjkkxnapgEP1GVq1b7Zo0w6Ge68z/hpg/fVhDHUyM6gfjV/CEl6FQ7U3r1iXS+9lQr+
	FkKHoJm0ABXUIpU17tRBav0Ynr2aa2zp719QPMuTngxlV5EJ0sKbxjqKi/yP0PQr8toHvvsRZUP
	sbGq6eL8GLShwUN404az8jp1quTmlhKfJioomceSeYPP04O1bs1wORwBNjcBtIHBh7XNgs0Nzbb
	+OiEPn8b+1plH5uCleWK7smfXUt6ftRPSyf3Z6JQYa+a6nq2cX9WNu8jdjDjxJkydI5nVt9kxxx
	28qVBRR3iTX/bp1CT0lSjr+Xtrai4eEdIm2vR7M08WSDF3N1X56rH/McZdvIKE0njxiOcGYZ20h
	ftRDJDijYvULK1heVlUFc2UVIzeo1fdXOMOsHYK6Od3UX+KLZmPuzyRpx656tK1OR9qTRLOurzp
	mIKti2UnNT+yOLzAt9d2Vl8U8nA==
X-Received: by 2002:ac8:5e4d:0:b0:55d:876:8691 with SMTP id d75a77b69052e-56050865ec4mr121394021cf.4.1797617399232;
        Fri, 18 Dec 2026 10:09:59 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b1e4dsm74671441cf.19.2026.12.18.10.09.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:09:58 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Jan Kara <jack@suse.cz>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Al Viro <viro@zeniv.linux.org.uk>,
	Matthew Wilcox <willy@infradead.org>
Cc: linux-nilfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 3/6] ext2: fix 32-bit directory page offset arithmetic
Date: Fri, 18 Dec 2026 21:09:43 +0300
Message-ID: <20261218180946.77-4-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218180946.77-1-ndokutovich@gmail.com>
References: <20261218180946.77-1-ndokutovich@gmail.com>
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

ext2_last_byte() stores inode->i_size in an unsigned int and subtracts
page_nr << PAGE_SHIFT in 32-bit arithmetic, so the byte count truncates
at the 4 GiB boundary.  ext2_readdir() computes ctx->pos as
(n << PAGE_SHIFT) + offset, which also truncates on 32-bit kernels for
page indices at or above 2^(32 - PAGE_SHIFT).

Use loff_t for the last-byte calculation with a 64-bit page offset and
use folio_pos(folio) + offset for the readdir position.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/ext2/dir.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/fs/ext2/dir.c b/fs/ext2/dir.c
index 5de32c221a83..7bb97035a895 100644
--- a/fs/ext2/dir.c
+++ b/fs/ext2/dir.c
@@ -74,9 +74,11 @@ static inline unsigned ext2_chunk_size(struct inode *inode)
 static unsigned
 ext2_last_byte(struct inode *inode, unsigned long page_nr)
 {
-	unsigned last_byte = inode->i_size;
+	loff_t last_byte = inode->i_size;
 
-	last_byte -= page_nr << PAGE_SHIFT;
+	last_byte -= (loff_t)page_nr << PAGE_SHIFT;
+	if (last_byte <= 0)
+		return 0;
 	if (last_byte > PAGE_SIZE)
 		last_byte = PAGE_SIZE;
 	return last_byte;
@@ -289,7 +291,7 @@ ext2_readdir(struct file *file, struct dir_context *ctx)
 		if (unlikely(need_revalidate)) {
 			if (offset) {
 				offset = ext2_validate_entry(kaddr, offset, chunk_mask);
-				ctx->pos = (n<<PAGE_SHIFT) + offset;
+				ctx->pos = folio_pos(folio) + offset;
 			}
 			*(u64 *)file->private_data = inode_query_iversion(inode);
 			need_revalidate = false;
-- 
2.43.0

