Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617394;
	b=tNAll5iy8e0MPRTpt/kO/UJ8SSMLTNdbfCrPF47ciaMS+Zcoc8DCVbt1L+aTe3Bemf8Z
	 K2FNZ4Rwsg7DcADcHZxD/a+qP2HCRx5KdMbW/3X/kfMIOCFKbmROsibTtk7tlOQL8e0N0
	 a3eClNaPAfHCk9OP9xofaFoO/8pK0uvRVXaDMRAUQL5/UbBglINOyxGl3cVv4GL9qNBK1
	 dII7BnmbyNxeOIxGWGwHlSXDLDONsgkxi1h6Um37ofACYeUCpQ1ue/8Dx605Cge1nedt/
	 B6N8tgjgbjr0ryWGhufioqG4Y0GEGqDylYg4M8wiJKiazgd8JeoKKj/ad641HYMWRXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3DwwycyzKOz0dMn94CQCI+tjNF3zceuYpN5KgfSh774=;
	b=RSVI19sgzC+kgh8mterqGjjcZcbbE3Xe3JcoSrfgB3FH2k7FaF/VrpX23Msn5IA2aF1U
	 uOVHNXUwNR3BeXC6xBOSwTCJpPdiDXi7XJ5SellFSBS+lqsJOtLqCNGmsJ/31yTSzzPrA
	 oIXnZ6T0S4l/1rjNsUUrZobHFwYYYcGZYbXtb3cgD75zYRNgZmHlJEwYy6YstN4ZWAIGv
	 eaDitvqfOhKblumHG0fgA37xfI1oL/WqM3IjUoTGidosr1/BQNeOsViDg8e5Xotm6rDzc
	 XfyRKc4k4fuNVu16giukvNmiFu4agbu6/3SY1agR71VUgVYEidEROkjKb2pOSZAfSSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sWD5dOAJ;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA185606A33B
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 18:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA185606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sWD5dOAJ
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-9243f3dfa76so15855986d6.1
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 10:09:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617393; x=1798222193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3DwwycyzKOz0dMn94CQCI+tjNF3zceuYpN5KgfSh774=;
        b=sWD5dOAJznaCaUtWcKu6XqfCukMmVX39VhDcVgJl31paUD3z0fvsy5Skj9NjzBKsIp
         XuonvwVTxrty5A+VL3mill3NoOIQyeWG7f9xK5XwJfq1LIXqB+UC7JFMhv7nVYP4quv5
         C2wDDt5g/wsNnCgFRQbc/BzKZP/jfU/R4oaS3qnUex8Wx2qdpYeIYyPqzAnjEaVAm3nV
         nYFubhfHK/nHKnHYkoT/cjHq+lLJReiBpSC2Fl7OczUDdGY1tORfiapjrTB1jiu8fD+L
         K2EcvycCtv0Cr6YSzTyAqbndHCEQ1xZSG/2iUqYdetdW68EH49rE5jAFiSQsLlmG+SJ7
         /SFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617393; x=1798222193;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3DwwycyzKOz0dMn94CQCI+tjNF3zceuYpN5KgfSh774=;
        b=vyt1oN4+JGkzKor5/YzxF4TpeV5VTXOiqvySCP+CGMwCfqYBoaRUV85auH3Zq19rKP
         S65nIVf5qyEgVYP52xMRiZvexSST0GF/WPm13cuALslH7zMyibAfqszCChGCtbXjUinp
         HJ/qFsV2D2GTy3pcD+hELqvpF0Mc3Gitpuw7NBz0HBesgmDxVgE45te7J0+mA5oDJFLV
         IiTJ34vjoZcOxyFw8bpJpYKh5yhTXiNkChWNwxDf96vNmo1OmSgw7KWo7c6tT9mvXGbE
         LqJSQU/DEs02QXDEuImet1JX7xOEf/4G30VRTzRELnswdDhe54kpAcyoVzgUQecxgK7y
         S62w==
X-Forwarded-Encrypted: i=1; AL+hErFm5//NGNlc0Gq21L/U1ZVTW5Q54ppdpg1G73FWZn4vceMOTlXnzRDBRvoomD5tLe+FPg8NSpnlg61H@vger.kernel.org
X-Gm-Message-State: AB4q+uERlmFURwVbo2gYtYPoMiI4pdb+8m3/jtFja9U1/Fqk3Xe0xLlu
	JLQnQrp+ADNC+JkHgj++jzeIKkoUGCQr6QG6YNzdm69hz8PFLtsXl9Iy
X-Gm-Gg: AZFdTZe1L5+tkUqBewcqwQ1jZawpC5hUTgK5HBoxIljY3jsaq2V0qg26A2ciEV+6HvG
	jlwoisv8xuD5IrcCVh95F458T6cCrRPxL5Htfg/xiVO06phLVcAt8kF+YOx2dIIX1UHx/b8md3O
	7YQz3ng/jrk+DGo1fRL6UOx0Jii1iPBVY+PLhycFQgZ83jCkBX67CrNG7pXawpRKov0xKh/WmJD
	l0XQJRsc11uUyQAsKE7b2APr5YEOOrqi2YLDn+LZRnbI/VZsQ89LTKnqGJbPPmpAtEL1WGrtqC2
	Kb+Bx1jaVil7ruNy5cV488RCcBEfsHdrdmYgYcC7R8PpzJ5XWSZkyCApmFQ7Md/tyRSL4EwbkKC
	tlgv5JosLr4+iegmX1IZUDPns02foa2s0DAIh0bU3nz5nU3i5LjFk3fFRkL9nu9DGCRecxg5Vjv
	DlVG1tMFViM1HGSZbQjKZ6YipthPBAp8ujkNothKSK9VPYPIN7uc229LztZLsO8rKRspNR5yhNr
	VrS8lwhOxsSCCDxPFidxsP0nhl42zd1E9EPbZ0sr5Uz95YnTuu1rP3jdpv429/lRRQfYppz1ZJ5
	eKMXHbIZovOp1K4a6sNZLx/kZb9XEV7dkay3cIpgo5Nhn4nMf5wwpIuQcycyZ5VS0OsbBIG1Nic
	qtKOLTlrmjpfGHLhyEVXATV2VrM+9SGTdchSlGIaEtKez7/4=
X-Received: by 2002:a05:6214:20e3:b0:921:7b03:3fa2 with SMTP id 6a1803df08f44-924534d1f99mr121424136d6.55.1797617392667;
        Fri, 18 Dec 2026 10:09:52 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924358475bfsm74482576d6.40.2026.12.18.10.09.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:09:52 -0800 (PST)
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
Subject: [PATCH 1/6] ufs: fix 32-bit truncation of directory page offsets
Date: Fri, 18 Dec 2026 21:09:41 +0300
Message-ID: <20261218180946.77-2-ndokutovich@gmail.com>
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

ufs_last_byte() computes the valid byte count in a directory page as:

    u64 last_byte = inode->i_size;

    last_byte -= page_nr << PAGE_SHIFT;

On 32-bit kernels the shift is evaluated in 32-bit unsigned long and
truncates modulo 4 GiB before subtracting from 64-bit last_byte.  Also
ufs_readdir() computes the directory position as
ctx->pos = (n << PAGE_SHIFT) + offset, which truncates when the page index
reaches 2^(32 - PAGE_SHIFT).  These become reachable for directories of
4 GiB or larger when dir_pages() is fixed; fix them first so bisection
never exposes the shift overflow.

Use folio_pos(folio) + offset for ctx->pos and cast page_nr to u64 before
shifting.

Fixes: 1eff23433e73 ("ufs: use u64 for directory size in ufs_last_byte")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/ufs/dir.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/ufs/dir.c b/fs/ufs/dir.c
index e96174b738b4..def96126af2d 100644
--- a/fs/ufs/dir.c
+++ b/fs/ufs/dir.c
@@ -215,7 +215,7 @@ ufs_last_byte(struct inode *inode, unsigned long page_nr)
 {
 	u64 last_byte = inode->i_size;
 
-	last_byte -= page_nr << PAGE_SHIFT;
+	last_byte -= (u64)page_nr << PAGE_SHIFT;
 	if (last_byte > PAGE_SIZE)
 		last_byte = PAGE_SIZE;
 	return last_byte;
@@ -442,7 +442,7 @@ ufs_readdir(struct file *file, struct dir_context *ctx)
 		if (unlikely(need_revalidate)) {
 			if (offset) {
 				offset = ufs_validate_entry(sb, kaddr, offset, chunk_mask);
-				ctx->pos = (n<<PAGE_SHIFT) + offset;
+				ctx->pos = folio_pos(folio) + offset;
 			}
 			*(u64 *)file->private_data = inode_query_iversion(inode);
 			need_revalidate = false;
-- 
2.43.0

