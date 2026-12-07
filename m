Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652035;
	b=bcARKci8YVaWF37si3cGSeZrB5SfsWA7PrmhrzKkb0jcKf4lj4kmekadsyREzWtOZd3N
	 c3TcpuPRXw7KhWhD/mzDisdM7TvDMZYwRMa4DPpRf2YPvW5BlrhT417CzgzBn1fotfq39
	 A0SRFbIa1kUvKSaSac6xEqXxf0ytczq0KdS6OfsZWgo20tL9xJtxfi6QegbUieUz9Pb/f
	 76gBQ/7X4H0ytcB2UtghysmiO6L64DfWdcFmQZvucx5DQ8nFpDQ9xk5k1dQARx64ZZmPT
	 JJjewz/QeqJdsLyOPDCVVxqOqNeUSO7iXbpyiVT09v1O3arl4chbYh36rzAUB3SYpcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UUB8V0/8MwY2iJmCMpsBnBNugdjrZ8aC3pFdM0bUdeI=;
	b=ERsEjJ7Fo9IK3Xah5uisTtXwZ2NbqppYBKWI0yvKnhg65po8CPITVbxZNZMFzaOiN7rF
	 /8v1O0ukHvKcLYzj/G3P42ZcThpkcsIg3ks8OBllJ8nBpxqhlc5u1H2Ddsl9eQ2FAZPGR
	 73/WuIzRr6o735k3bbf1q4IL8jUzNUzbAOqdhtqznyJwl2+ZwZJptp01AE//GK/HUKu7G
	 Xz1dV7ClEWeCg2GTiUQIo/LI9VeKDLaFIm88ECaxQYbTLWZt8Q+7OfMRii0JVp3HbUGwE
	 o6baXLuys7YO8/OscbTt8hVoKyRA3Eao7QyWd17od4s3tPI0s37OD0+P4nLnGF200MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=YiwW3oVX;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE8AB606A321
	for <linux-ext4@vger.kernel.org>; Mon,  7 Dec 2026 14:00:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE8AB606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=YiwW3oVX
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so587984b3a.2
        for <linux-ext4@vger.kernel.org>; Mon, 07 Dec 2026 06:00:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796652034; x=1797256834; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UUB8V0/8MwY2iJmCMpsBnBNugdjrZ8aC3pFdM0bUdeI=;
        b=YiwW3oVXz0n8ccenG1VmpgF0WzaS9CF71If5S3VsNNuCz0juR9m+oxGqUUijJdgNOq
         jsoxzkjZp1LLBBWGYA/kjFXl60lOlJi6ufnsz5k1vHoBC36BMLSCmnWEw1w8/ee6rXHs
         nby5Fp5cd/Cy0SOaIxsLi4ouPNS1AQ3hLkGGM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652034; x=1797256834;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UUB8V0/8MwY2iJmCMpsBnBNugdjrZ8aC3pFdM0bUdeI=;
        b=JD8/0AU1U8e0jjQKlMtI7yoYI8RB8RCyxE4nxDDGQ8DpqCOe9/oJTsFIhM9m874QhZ
         LJV1/y6GdWoONW268v/WAkf1p+Odf2qBpgd/5e5uCr4lHKQkRNkdPnmyjE1wpiPiNkQ3
         1ghUMyYrPmhzbIF3Hrz+Q4Re5Lo1WSWt3UGozNQlQXMaF/kjwSbYS+UvDT6c4A9o4W10
         JlwGaS7rbirp7qEZYrO2fUee5pQeOvcRLgrw1atGJmKwIFDLRwGNYwEUH/+/GOFvbbHh
         2+76Wr6F/ZHGsqtFF+Yaz9q1h2bEGVEuwfmEvF6iJuP7sJBp0b3bgkEkbNkfcAAAK9Vw
         HJUQ==
X-Forwarded-Encrypted: i=1; AL+hErFFDoWV6uBIJgTrVmRwJa+4hNJUw1BqpZIadu404pJls043grrE8x1xJWurDAlZhxgU+fwN1J++99VN@vger.kernel.org
X-Gm-Message-State: AB4q+uFjfB6UTsUxu0MWquE/Szs4RkvhPwlrJ5Gu140cBWs0CcUzjTkt
	HAJ8ALnszC66tcHquTamHsLd6/J6/7g4tqWeWBNHhr2kTaDrb679CzF+jAZo+ljN4HI=
X-Gm-Gg: AZFdTZeaFKSPgCYBdAiTGuVyw9NH7wPzK+O8a5ZIOvTOOC9wHUbV+3aZt6uq5+trbdX
	KgWb+UK0ztGIRw2Yx1UwmDd47NhkgNk1ZuVLZmWGdKidwQBWGEgIljoExwYnYEFQ1KcUeWWTAjG
	4BFa4LRZEKkEVoo4a7KG+pWmFMuNMft2PslDCbxncA+VlLSNYmAYm3a+MHv5wDKMqoBVBwZo1Tq
	4/ScaoTBT4hefCQI+j8VCd+MzGq+dQgLc05080c2bvlk674STAfvtm5Rm/qRCjp1lopF2vXrJxq
	CyKVrd5D9DgxljlkQKMtmtK7EWJLn47jgKihsZSs51eT0nzd7fxbS0lobY3DVw85bHj0uHxffWx
	khvp1yZZ1v9nyb6ZKN9sam1/ex8V4qUhQPGmI3b0JfzaLDBPLWcJ9XNz1MKsRQsPrEpehxzwQAg
	4Xp30UuKcZrseL6KfyI1XIVTtbzNH2wLjdUF81+gbsHNq3v2AHOD6shOVc3aZoqTgF4eUCym4+z
	wJ2rBPyALbwG3nHk5RC9w2R0GSB+jb6MpQ77b3qr0PESy/uIWexDZoko56XKDGN1/1ASEy7zzAB
	Okm7tUASOKq9XSSyelVBd3EkvFm7mCC797HnK8CU4BRP33xUk4o4Fl9zFNkFQuv+tWpuiAQGcjZ
	QFsDq6NCmdVYApe9w6lVvukvNtykeTK5dawY3lAk4Y3Lim+l1aOsCxfOECo3ORczV
X-Received: by 2002:a17:90b:17d1:b0:3b4:a7b8:7d97 with SMTP id 98e67ed59e1d1-3b5e0567a99mr9832994a91.9.1796652033841;
        Mon, 07 Dec 2026 06:00:33 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1235ac4d5sm4958566a12.15.2026.12.07.06.00.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:00:33 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: "Theodore Ts'o" <tytso@mit.edu>,
	linux-ext4@vger.kernel.org
Cc: Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] ext4: don't casefold a directory before the encoding is loaded
Date: Mon,  7 Dec 2026 19:30:27 +0530
Message-Id: <20261207140027.2577907-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

EXT4_IOC_SET_TUNE_SB_PARAM can set the casefold feature on a mounted
filesystem.  It writes s_encoding to the on-disk superblock, but the
unicode map, sb->s_encoding, is only loaded by ext4_encoding_init() at
mount time and stays NULL.  ext4_ioctl_setflags() checks only the
feature, so FS_IOC_SETFLAGS then sets the casefold flag on an empty
directory, and the first lookup in it passes the NULL map to
utf8_casefold():

  BUG: KASAN: null-ptr-deref in utf8nlookup (fs/unicode/utf8-norm.c:306)
  Read of size 8 at addr 0000000000000018 by task x/9441
   utf8nlookup (fs/unicode/utf8-norm.c:306)
   utf8byte (fs/unicode/utf8-norm.c:502)
   utf8_casefold (fs/unicode/utf8-core.c:110)
   ext4_fname_setup_ci_filename (fs/ext4/namei.c:1226)
   ext4_fname_prepare_lookup (fs/ext4/crypto.c:54)
   ext4_lookup (fs/ext4/namei.c:1547 fs/ext4/namei.c:1619)

The filesystem is a plain one from mkfs.ext4.  The tune ioctl needs
CAP_SYS_ADMIN; after it, an unprivileged user can set the flag on an
empty directory of their own and do the lookup.

Refuse the casefold flag with EOPNOTSUPP until the encoding is loaded
at the next mount.  Loading it in the ioctl would not be enough: the
casefolding dentry operations are also only set up at mount time.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: 04a91570ac67 ("ext4: implemet new ioctls to set and get superblock parameters")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested with KASAN on d70570cf8003 (fs/ext4/ioctl.c as in master and
ext4/dev; linux-next differs only in ext4_force_shutdown()): 7 of 7
boots hit this before, as root and as an unprivileged owner of the
directory; none of 7 after, where FS_IOC_SETFLAGS fails with EOPNOTSUPP
until the next mount and casefolding then works.  Reproducer available
on request.

 fs/ext4/ioctl.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/ioctl.c b/fs/ext4/ioctl.c
index 83630cd40712..f3870d84cd26 100644
--- a/fs/ext4/ioctl.c
+++ b/fs/ext4/ioctl.c
@@ -629,7 +629,12 @@ static int ext4_ioctl_setflags(struct inode *inode,
 		migrate = 1;
 
 	if ((flags ^ oldflags) & EXT4_CASEFOLD_FL) {
-		if (!ext4_has_feature_casefold(sb)) {
+		/*
+		 * EXT4_IOC_SET_TUNE_SB_PARAM can set the casefold feature on
+		 * a mounted filesystem, but the encoding is only loaded at
+		 * mount time.
+		 */
+		if (!ext4_has_feature_casefold(sb) || !sb_has_encoding(sb)) {
 			err = -EOPNOTSUPP;
 			goto flags_out;
 		}
-- 
2.34.1

