Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798066310;
	b=O8bbibZ6jka170LVQZ/hZB5moCDmbYfuCLfvOR/db1lZKb83Bce58juzereD+lntQLoW
	 wiPX4H4r/WnNUcX90140F0qu7M7HfK0mhRet5x01bcN6ZvAFg+mer4pCmn8g4d8staGpk
	 U2+7Fef4QS28rQEaNsfxqiwXirDDCR9Can1FMofNIg8kyBzQ9DIpvMZwW/YOcx0UDSCJS
	 EpACa47PXIKN0dxXOHsO72WBUdlBdzlIG8Pvf2I9oHbqJ7gqPlhBSR58ZLxnxBNDQGD8p
	 84jn7wcMfVQGa8v9wYQfVIiiHw3sSYWqVN6tr3j+CtOIV16Pd4mk9+wEEq8vWoPZqvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I9pZg70BkzhdPuy2uWJBJXVt3JcNcUCKSofL1u/vj00=;
	b=ChZcKZyKooc6MgdVK1SW49kWHV/2mGA6Grbq3aDthGBoOKP6+VNG9aNtbYxMjzCEn4my
	 VZ8InlQheCctmuPs1DG25UPpMpg1zvABbD53K5tWq+OvFad1X2BJBwAPIvq+XjkS83Jgy
	 uPm0kvt7dg/vi/n9zmQAZYr9jKvvrbc7A36qHh1bVSmfUEe9qh4CNXM/qUB1WVTmLJ7No
	 e+bzQ46Mp73YTGkARdGhvPyZ22Ril1HRj8movyOxRqukxkjLAFroXc/8hR9SQAMYJfRRl
	 xrg5WmOQtiQzZnm6OueLNJiwsWQa02qeMiIHb+gT3gya3BjsoUYCtHaAqBrThhdAKSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g72+FITX;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD86606A68A
	for <linux-ext4@vger.kernel.org>; Wed, 23 Dec 2026 22:51:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFD86606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g72+FITX
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-952a565e2b2so154141285a.1
        for <linux-ext4@vger.kernel.org>; Wed, 23 Dec 2026 14:51:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798066308; x=1798671108; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I9pZg70BkzhdPuy2uWJBJXVt3JcNcUCKSofL1u/vj00=;
        b=g72+FITXV/tv6FqM4AmfOSdNY04Y3qAg1sJYmZAiM5DAHEBRFaG3PT0HHAp/MWQyUe
         KVY0tE/YZmoSwKaeEN/8cSq3J1uCohk8d1XBIGI5mf7Qh4N2Tbmt/wonz6yRIy8zaQdm
         X659PLCVugiYq40MMd5q+aVX7MxJUjaTWm1MXf2nZsFFaKrZd/1usccx1MC706vGgDEn
         R2XVdoVEhHjpxS5d0Hl0KFsNb4vzgXrGQTDzIhjgAQLkNA48gXOUmAWo/YJ1iyFdd2KL
         cSthUNExaUbpKjTy/mHlbHzEqvs6fZHfMo4HWu5eYsPP0CCyPkbyW6Osd3uliM4Yo6uX
         ETqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798066308; x=1798671108;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I9pZg70BkzhdPuy2uWJBJXVt3JcNcUCKSofL1u/vj00=;
        b=IFlwkhMsp0pXMBQjip6fBvwFefUZbaEFZTytsbtYxUt1u5jgRWhjEw8ISlltKtLnYh
         NLxJuzJ1lyq2c7Eayv4PuvVE/XdaEoxewgZD6XPjPm6gPcr9CBiYJvNdp1Vlws7biwcn
         IHd4P3yaS31MecEVk22WBlAonUlrYW3aMBF1XhaGbXQEuTomivELjXgDm9iyZVBNUWtc
         lch33qAAGpcvMYnMEL6XIqjIIngqZGDwP9drkHXWVpgoM8FTVXfUtGekWPkQ1xAxwYzn
         R9uMnN/SZXxis16EAk8s8RClDXObUxWu/njDMM92Yje+Ro0nib4caCfXCac218rgrhdU
         zNpA==
X-Forwarded-Encrypted: i=1; AL+hErH5DbKL4FfnU3gYvyXJ0hihZeMt0ORZZLhmi4Le8O69GVAwrZVhKPJJfFmQ/Yg91XtHZkh8D8byWO2m@vger.kernel.org
X-Gm-Message-State: AB4q+uFv/qLeapgZEYII7JsETWDypE9WRKxveQs6xHGVNfr5QUFLWFWa
	3BAuugJogG9DD3SICCt6Hp9btDUTubxleYM6ocV93FzEUcjmu6us2Psd
X-Gm-Gg: AZFdTZcCNk89ziXTjLuvN9XwOIc2N/GhMZkjztGrL+7Y4KXJl7dM/wfYZ35uXeEkYXo
	uHdpvoqpsexivzSq7D/AbjYuAZigLj0DuvuOg/pysCaR6NgB/7037ngW/WmHFAbcwoOQ+9ZoAiw
	In8GSdeaWmKLvknwAYhj4zHriZIRx0b2gZB3Yw4Jm7hbOa2IlSeE4Qr5a9N2IQbH2pm+qAWHsSi
	AzMWV7yL9p6kiOTRih/b3HAbqRWlZdxiydAVWwhuUy/Rrox5cjLh9VXEgmT/6oBmN/14FXN1l8o
	Oj+15KQ2Wq3HQ+XrlplB5N+38xsPizkHJY+WY9SbzvfxpW4ShesGG2ycYxL9R06j9T8oYKYJV+l
	ppOUPa0xc0ain2DQDlIty4Mc6xyBvJjpChddYuBQYAUrAu5Zm2JCccTcHokIydc6DWo3kebC/PN
	na4I7gUtHtVkPh3pDcQ/n+/8tPcMVlcTt5AWcAu426VxcaexdZwzgC+V/lHGRCS+09vtO8qT22b
	TIoKuE3V6L8KfgT5u5ppTLmhiL1yYyt1P8NYTyQiWA+CItp/pWpw4TBgl1A3wXWlG6ejD72IX3g
	DWy7EN/r06wCG+FswMP9/pf4Xm17TgHKvKuyj03f45IptcV05EI5Db/KjjqcjbMzqBJeL1uLGVM
	gtrB8uKfmK17Rndqa9J6XZBpBhQ==
X-Received: by 2002:a05:620a:489a:b0:953:6409:3e0d with SMTP id af79cd13be357-9562d93af6bmr1297981185a.36.1798066308513;
        Wed, 23 Dec 2026 14:51:48 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9525d587ff0sm1108551885a.21.2026.12.23.14.51.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:51:47 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: jack@suse.cz,
	konishi.ryusuke@gmail.com,
	brauner@kernel.org,
	viro@zeniv.linux.org.uk,
	willy@infradead.org
Cc: linux-nilfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v2 09/10] minix: reject directory growth beyond 32-bit size limit
Date: Thu, 24 Dec 2026 01:51:20 +0300
Message-ID: <20261223225121.304-10-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223225121.304-1-ndokutovich@gmail.com>
References: <20261223225121.304-1-ndokutovich@gmail.com>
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

Minix V1/V2/V3 inodes store i_size in a 32-bit field.  With the fixed
dir_pages(), minix_add_link() can grow a directory to 4 GiB on 32-bit
kernels (and already can on 64-bit kernels); the on-disk size then
truncates to zero, making the directory appear empty after eviction or
remount.  Refuse to append a chunk when it would make the directory size
exceed U32_MAX and return -ENOSPC, and check the actual end of the write
at got_it before modifying the folio.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/minix/dir.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/minix/dir.c b/fs/minix/dir.c
index ba0dd17ea8e7..0e5d97081ec8 100644
--- a/fs/minix/dir.c
+++ b/fs/minix/dir.c
@@ -251,6 +251,10 @@ int minix_add_link(struct dentry *dentry, struct inode *inode)
 				inumber = de->inode;
 			}
 			if (p == dir_end) {
+				if (dir->i_size > U32_MAX - sbi->s_dirsize) {
+					err = -ENOSPC;
+					goto out_unlock;
+				}
 				/* We hit i_size */
 				if (sbi->s_version == MINIX_V3)
 					de3->inode = 0;
@@ -272,6 +276,10 @@ int minix_add_link(struct dentry *dentry, struct inode *inode)
 
 got_it:
 	pos = folio_pos(folio) + offset_in_folio(folio, p);
+	if (pos > U32_MAX - sbi->s_dirsize) {
+		err = -ENOSPC;
+		goto out_unlock;
+	}
 	err = minix_prepare_chunk(folio, pos, sbi->s_dirsize);
 	if (err)
 		goto out_unlock;
-- 
2.43.0

