Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798066312;
	b=xgPRqVrwxYZUsn1mGrP3rGGZ4nvRrRq3kLkLRVOps33daLmuMaqNKg4QmOgfCC78stVH
	 lkwGPNxpJQMwki0g+9OWQo+AkrGRmy9+Lv5A6pr1/fN7SDVTWC1/E0SRhoJsabmHRou5t
	 xOFQR7wG60dJYfG5nRmsGBrAZRQF6MPl7VP2f5LVi9wc/XgOtUifzPs2iFJV4XmMQSyWS
	 ERsEcVZBYBr2qyIIoP9oEAvJuQfvKWG86KtQcfZ24CWGMAWDl1Juy2NE7JUbWVLdOnC3o
	 YRPtDJeyJ+ZMHs/rTyTcgDiA3Uj7SmT4Je9jbhtxeVpCp21OaKMQqEIN3a2sv64RnKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+RPbYqCeZ4AHfwxTtzCaeoO1rXZdL2+lPVBtCSPGyuo=;
	b=C6vpuhf4iMOo0x7a1gdw3n/wCflnDvRcbb/ggexP58MNop/vC7UVZpWBIGVZbLU3uMgP
	 fwNe0GFWgmiMQqD7Og0K0OB2SSAJrDAT/mmXAzGVd0gTPvoAn7KBRRSUl8+w5IXje1YCQ
	 egZkvC6FNxIND9h/N+ogTOiq61ou9uK3RU10tBiVo68lJxJjnF2caVbhGnCRzIdtlMjfw
	 LSTqvD7KYxV8rugvaU0x9DBqK4R7VC3N2d/+6P7wNG72iSb78PvKFmQjxHmUDuQQ0Z4TL
	 C0OBpGo02r2kWF//Uihx26JAG16PsTmTeyH623z2G1tsNKmfrEv+uhzOji3HEi2ujVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dAPGEU8c;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10297606A33A
	for <linux-ext4@vger.kernel.org>; Wed, 23 Dec 2026 22:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10297606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dAPGEU8c
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-56078cd1033so30979601cf.3
        for <linux-ext4@vger.kernel.org>; Wed, 23 Dec 2026 14:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798066311; x=1798671111; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+RPbYqCeZ4AHfwxTtzCaeoO1rXZdL2+lPVBtCSPGyuo=;
        b=dAPGEU8cuXdNUnuJ41Wesv5T7+IvJegyAHAfwxKCdvWkZgL0rKvih3aR6jat6GdaQA
         wrBs6ZzTbBEm+OrZEBLPDe4c5AViio8/wuVxB+WNV2Y/S7AAbbSiQjf8U7kEaG8kQtVh
         vWyZL/fcP74s4RriX87AZiJXhsNnSvT1R/R8TVF0Bg2zMZz7/FfXQmV2e4XavUj4yWuk
         rT1gxuRtiigzrol4QzfK0MlOJl+Eot23mxap4Kr0+ytJ3apopIMhEJ8V7DdrK61ZB+KG
         i5GaJLveCLWxzV2AqQM1CY88iqwmE1MnEckIyVsyiN1cNYFd9G2tlM5ydtbSSJBHTAgc
         cUfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798066311; x=1798671111;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+RPbYqCeZ4AHfwxTtzCaeoO1rXZdL2+lPVBtCSPGyuo=;
        b=gp9op1zvDhGqHN3IaCWKYfYBzpP9tFxA6dfDkRUuWhONPT81dEkJf0pqsHnOVnmmWy
         C9jHoibzX7fdP0Xy3VmRpBnGH3trS8X2XEkTK2wRTfddJysotpyHZW8U+nJudORJXi8M
         jvUF1ARA5tp43r6eaF0x3ORHaxPReo6tfioUi92Zj3SS8ix6RLWCOqDQYeJ+OUUXv8Jc
         zVit4JzdKaTB8zQProJnuyHmSqKKF9P8TK9YHZdnIJ+NmkF6U4Dh72PJhhAIuJ2nVsB0
         Ccyi5R6ch9Nv9OU1twPg5mUFJpGbxOInxiq/7QTcL6IDy5nt5FIprSibs9uSj4PDhgvl
         uwLQ==
X-Forwarded-Encrypted: i=1; AL+hErEFrAhial63uR8zNghpM6KvSDvB+6XorrD/szI+VaZ820PA7lSb50wW4R8k5r+S5NZQhLRuX3bQLl3K@vger.kernel.org
X-Gm-Message-State: AB4q+uEKM03bXp4+RrkGUSiQ3m9IgXxQDbtOaYFIxt/bW0QfQapQDk2a
	7d9ud+uBgUleyfUHwlYlsRI/9CXJ8654wRJ8b5Q1KBT0EXf6ess47Uki
X-Gm-Gg: AZFdTZdmnKGaYK6V+BM9EvwXdKFQWfkFMeUAbMOBgA3GHd1Bje6+TlMD+w3noxwiptf
	dBFShbsOFhzU6I0scrBwoHwiuGvBMC0zog4oCs95z4rIy0oY2AMzHHLgbk/PUO5OgJJpmRrj6Ho
	D3oDkw2IICXgTttyHU2MGQ8Ico3NyUgXoqztoYIqGL0hl1Ni5HjmkSbi5SUr+hFRkMcIswRNagG
	bIqTKrDOB+Ut7UFXiqWnozOP09WJTQzMVi7+cCfsNoBUKLJXyMhWYd1Kvaa2AoRdo3VkZ2wVqFz
	p/pwrtYpj8TknKcjXJFcl7G4nc4G7+Y/c5fnp0nssEkqsubc0ukKpuBHdkZCsRkNB66cEj4MAij
	m6aPfc0LkPzNM9pZ/r/D1AH9F3Xb77Zo5OSjrJZlp4cU7lsenwEsyw1IN0hD+SDl9oZ8Kq9WlMr
	f29vXA3XheS6p8gUdE7xqkim0AuGYLLXn8hlLO65gBoFv1nftKheNjvwk7HWij+JjTYk86UPV+N
	HyOjMQsI0MIqOAHvlLYIzK+OBJPrtGqaxfNGIssDo2FuUeGNEhrZEFBbarShlT3rEYqPW9ZG8xL
	uMjFKFMD7vQ8poxVZOJ6aKVMYfevxMukZ2k0w5u1b4Grxq/6VfDqgh3k+CbZ+7lBLV54hAqkH+S
	pqClG9tU9dQqCZHTifWBydPx88taW3t438kElInU5f9i5k9mq
X-Received: by 2002:a05:620a:44c7:b0:953:2649:e4b9 with SMTP id af79cd13be357-95627c1e89cmr1333727385a.10.1798066310964;
        Wed, 23 Dec 2026 14:51:50 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951def4cffasm1184391485a.8.2026.12.23.14.51.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:51:50 -0800 (PST)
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
Subject: [PATCH v2 10/10] fs: fix 32-bit truncation of directory page count
Date: Thu, 24 Dec 2026 01:51:21 +0300
Message-ID: <20261223225121.304-11-ndokutovich@gmail.com>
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

dir_pages() computes the number of pages in a directory as:

    return (unsigned long)(inode->i_size + PAGE_SIZE - 1) >>
                           PAGE_SHIFT;

The cast to unsigned long is applied before the shift.  On 32-bit
kernels this truncates inode->i_size + PAGE_SIZE - 1 to 32 bits, so a
directory whose size exceeds 4 GiB - PAGE_SIZE reports a small wrong page
count.  On filesystems supporting large directories this can cause readdir
and lookup loops to terminate prematurely (UFS2 and nilfs2 support 64-bit
directory sizes and s_maxbytes above 4 GiB).  The preceding patches fix
the 32-bit page-index-to-byte arithmetic in ufs_last_byte(),
ufs_readdir(), nilfs_last_byte(), ext2_last_byte(), ext2_readdir() and
qnx6 last_entry()/qnx6_readdir(), make minix use a 64-bit readdir
position, and reject directory growth past the on-disk or s_maxbytes
limits in ext2, ufs, nilfs2 and minix, so that those paths are correct end
to end when dir_pages() starts returning the real page count.  The fixes
in the preceding patches are prerequisites for this change.

Use DIV_ROUND_UP_POW2() on one i_size_read() snapshot so the arithmetic
is 64-bit and overflow-safe, the numerator is evaluated only once, and
32-bit SMP does not see a torn i_size load.  Return zero for a
non-positive size so a corrupt negative directory size cannot turn into
a huge page count.  Include <linux/math.h> directly for
DIV_ROUND_UP_POW2().

Do not send this patch to stable on its own: the arithmetic fixes and
growth limits in the preceding patches are prerequisites, and the four
growth-limit patches intentionally carry no stable tag.  Queue a
coordinated backport of the series after it lands.

Fixes: b57c2cb9ea1a ("pagemap.h: move dir_pages() over there")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 include/linux/pagemap.h | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/include/linux/pagemap.h b/include/linux/pagemap.h
index e180e6ef21dc..57a783b2519c 100644
--- a/include/linux/pagemap.h
+++ b/include/linux/pagemap.h
@@ -8,6 +8,7 @@
 #include <linux/mm.h>
 #include <linux/fs.h>
 #include <linux/list.h>
+#include <linux/math.h>
 #include <linux/highmem.h>
 #include <linux/compiler.h>
 #include <linux/uaccess.h>
@@ -1580,8 +1581,11 @@ static inline size_t readahead_batch_length(const struct readahead_control *rac)
 
 static inline unsigned long dir_pages(const struct inode *inode)
 {
-	return (unsigned long)(inode->i_size + PAGE_SIZE - 1) >>
-			       PAGE_SHIFT;
+	loff_t size = i_size_read(inode);
+
+	if (size <= 0)
+		return 0;
+	return (unsigned long)DIV_ROUND_UP_POW2(size, PAGE_SIZE);
 }
 
 /**
-- 
2.43.0

