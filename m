Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617397;
	b=TAhIWa/nrhYV9t29xwsJo4ICK2YR0Xz4I360eUupd/xknf4Ljl9FEQT6+tmwVHQ8QEZI
	 qtGFhFf+EXdfN7kRPtcWodq/zSMlPoxwn9aa6z2xmZPLHAkNeFbcC2SA0ixv52B3f94pS
	 f9pWBIOnngbBRZzLBNTsfLmLkc3FyzW8aEGdumZRN5vWx4ilHVRO7G9a3twQ2OqSThkZ9
	 MXF0AgMPCyiowdButp00AtnazDjrTUBTmnjqqaF4oUsr968Yz/wveEJ9DE81AGlqXgN0Q
	 87EAkTe/KX9/kN41CPodLLzPH02/CiMDxEKu4BX3BI+cEQtzniXcwr997mzztrb7KtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zGKD5Zi+yUZht7HpTKrNqO+llOdKgx17BH35PqGWraY=;
	b=VJVV73Rc3glt0YwZPnrOe4fZOBTJwWT4oWE8haFvYCqUVXw3jpZfpxlqw9WdDW8cZPM3
	 Br7OJuQqB/QqWqzMP3CFr+XKFqIanEwXFOnJOudzXp3bOdnTpxxfaF5rvNC1ae+453zPu
	 dOmKJIfxB5VLmVBe5DrW60LM8mMCnb54C9/BFRog1yivSCbI+MlPzE0lx/QXnkLzdPobe
	 7Q1uG3Lfb4iuJUpfV63d8p6tuGQ4lfCLEW2eJ44lPM3ynaAL+EcJM7uLIz2IT7NpRfwOo
	 BOgU/o+fCTNupfohMJHeGYDL3q8VEUuNMfsPOv8Zaw0BIMOTep+4XTosarm2AQPKiVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aqs52JUX;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13064606A331
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 18:09:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13064606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aqs52JUX
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94b0361b7cfso215271885a.3
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 10:09:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617396; x=1798222196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zGKD5Zi+yUZht7HpTKrNqO+llOdKgx17BH35PqGWraY=;
        b=aqs52JUX8anhyHo9c1GZuvSBZtr0kC8xFopESrQDBPA5HjMVWamz1SJbqUymimbqZx
         FlkU2hLiFhN0rGGYoQtNfE6g+72m4WP5VURTe5iW1p938D9bpJrjqgo2VASmJSWyI1Qh
         +EQDJIumc/Jev/TRl41Lkb7kuLfJKPEoASrumRF1tJeDzLb9SiO/LEP0FPLvW8Fnah3i
         swzM8xGbmAlxLWEm0JCfI4kgISzclBzKtQpX+UoB0G8kYCUActlC/jJdxY2gBtOHLj5e
         BKsGZxACl7rVqmBH+qPK+1vFRUZXa58CzgidhBfBEluibjrm3bCfA/rcAiqbFulYXIvH
         FXlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617396; x=1798222196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zGKD5Zi+yUZht7HpTKrNqO+llOdKgx17BH35PqGWraY=;
        b=rvTheOcFYWNQYMyPl90lMe8j04Vjf7UrPi12odr7AlQoKntv6eeVuy8xTBcESkqBPa
         ElmgZ9JHLa4GUOeS67jkfhYooItjTau+BN1ZsnKhagXW6oT3yJTL+oQCrkTkX4m5Fde7
         9OlvFAiQHS2tp2Cv94+puqko3FZa0diVgCN1tUVhdT4ctHz7RIdnUvq5pGf10gdoUUUJ
         x0vKYa8ZYe9v6kPm8JtcmBkMdRQCOuafktv82mqKK0r0TEk/NpStrJT2dNHJzzbjazlz
         OU/mrZ5G5yCtDOD487ByYwcxq4nPtWtlrXEd272SltPd+L1fyMe3H5OqyFjXS0eTXcl1
         5XJw==
X-Forwarded-Encrypted: i=1; AL+hErGdsKS1HysLBfuweielrnSEaZgn0zoxZ89OrAlSDn7tOxYirgnz1KF4n1AU48mFZbaWhS3zyzVFzxhg@vger.kernel.org
X-Gm-Message-State: AB4q+uH7hxvrhhDbEfKO6s1iD1a+m33sEFtT7Bd9ymYKfMmAq2rKZv9Z
	/EwbEV9EIs+lgECpIt+t3FrvOc0VhDS4+fydrqx/KQBdypgGWym3Z8/6
X-Gm-Gg: AZFdTZfYaGOBrZtQKw1w4ycEHu10ULROfS7f41JaEN5H2ItGiz/pjOhkdR6BfgdVf+C
	NF89BuSYer+7PwcCCQHHXj2Xum0n4PM0w349zFOJcj5hdLU+owQFlo/tQLOXgl6UZyFFtrR9N3Q
	dHOQW2BEE5ybfXpUy00z2dxy1gEuUMwG8qnNZxd6j5Dv1Hzbi/tZomQdcsAd02o0xvYsLmfx0ly
	8MCGIxj9PNPkiHirLWHKpAe1qybZXbkSZJne28DLeEsxWzMIKEkIz0OkROMgKq34iDQcC9xFA3I
	4zQF4syt1gXZuB79z1TtFY8D3JOJh98HC4dWlmwTyekw5Go5CysoOa6kUBex0Uf4BlC6syXbv57
	rrN6F+0yjLM0kVt0uAa3kTuVJqX9y2gsg+ZZgC9y3StCghLJrDN1KO3a7GpSagXJGBwBeXO3cYS
	9eLT9KSEGWms4ZBSuh+4NFf1T0pp1+QycpmtYTF02UwIlcA51NtD0+uRJWIfMlk2tcVWKjoGasP
	SQLVPyYNNzHyOhTQLMlpM1PWu1R2t28f6l9u9ZCC/whQWmRBVhuYQkVb+yxeDS5Fl8P/mrZJpqI
	VeRay/JEn/4ZTR5LHnrjm8hz51mxEwfcY+VNfr3zaDdbLXySc4M/LxaKAgz0wnOJnyJxUIbN6o2
	P9Ydp01McZL6YNbU8PhXKRTtZnQ==
X-Received: by 2002:a05:620a:4447:b0:950:fc70:1b76 with SMTP id af79cd13be357-950fc701d01mr312818885a.49.1797617395845;
        Fri, 18 Dec 2026 10:09:55 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94e49f3b6b3sm553261685a.6.2026.12.18.10.09.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:09:55 -0800 (PST)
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
Subject: [PATCH 2/6] nilfs2: fix 32-bit truncation of directory page offset
Date: Fri, 18 Dec 2026 21:09:42 +0300
Message-ID: <20261218180946.77-3-ndokutovich@gmail.com>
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

nilfs_last_byte() computes the valid byte count in a directory page as:

    u64 last_byte = inode->i_size;

    last_byte -= page_nr << PAGE_SHIFT;

On 32-bit kernels the shift is evaluated in 32-bit unsigned long and
truncates modulo 4 GiB before subtracting from 64-bit last_byte.  This
becomes reachable for directories of 4 GiB or larger when dir_pages() is
fixed; fix the helper first so bisection never exposes the truncation.

Cast page_nr to u64 before shifting.

nilfs_check_folio() also formats (folio->index << PAGE_SHIFT) + offs in
its error messages, which wraps for pages at or above 4 GiB on 32-bit
kernels.  Print folio_pos(folio) + offs instead.

Fixes: 985ebec4ab0a ("nilfs2: fix potential out-of-bounds memory access in nilfs_find_entry()")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/nilfs2/dir.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/fs/nilfs2/dir.c b/fs/nilfs2/dir.c
index 7686ca9228fc..ccbea092be23 100644
--- a/fs/nilfs2/dir.c
+++ b/fs/nilfs2/dir.c
@@ -73,7 +73,7 @@ static unsigned int nilfs_last_byte(struct inode *inode, unsigned long page_nr)
 {
 	u64 last_byte = inode->i_size;
 
-	last_byte -= page_nr << PAGE_SHIFT;
+	last_byte -= (u64)page_nr << PAGE_SHIFT;
 	if (last_byte > PAGE_SIZE)
 		last_byte = PAGE_SIZE;
 	return last_byte;
@@ -169,15 +169,15 @@ static bool nilfs_check_folio(struct folio *folio, char *kaddr)
 	error = "disallowed inode number";
 bad_entry:
 	nilfs_error(sb,
-		    "bad entry in directory #%llu: %s - offset=%lu, inode=%llu, rec_len=%zd, name_len=%d",
-		    dir->i_ino, error, (folio->index << PAGE_SHIFT) + offs,
+		    "bad entry in directory #%llu: %s - offset=%llu, inode=%llu, rec_len=%zd, name_len=%d",
+		    dir->i_ino, error, folio_pos(folio) + offs,
 		    le64_to_cpu(p->inode), rec_len, p->name_len);
 	goto fail;
 Eend:
 	p = (struct nilfs_dir_entry *)(kaddr + offs);
 	nilfs_error(sb,
-		    "entry in directory #%llu spans the page boundary offset=%lu, inode=%llu",
-		    dir->i_ino, (folio->index << PAGE_SHIFT) + offs,
+		    "entry in directory #%llu spans the page boundary offset=%llu, inode=%llu",
+		    dir->i_ino, folio_pos(folio) + offs,
 		    le64_to_cpu(p->inode));
 fail:
 	return false;
-- 
2.43.0

