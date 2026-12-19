Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.158.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797689940;
	b=WsoPUqwgoN9gRnT0oh8UBETRwA5ltYq6wo4wmIurJWUXPECtUm12bxKSN/f7pvt0l6pu
	 yCDq953nWiX6e7EsYb1CaG23LHCiIc+xJbWQASWXLb2hemX4Cchmpo8CgsvXskoVaYKYr
	 88HGxiRW76FwuIoslNBWQIqEjvhf10tk/dVTOs/iEJFcW7KeMCbcQ9rkJ5pQCRZMh1eam
	 7FuRLxxhQtPrYwHiGaoqmp7W/8DuNuVad06s5Z78cUQF32RTjZn8kWUWhlClMVjx5Ki79
	 OTYWXuVaYqBw16YnrCQExsEuLftWCRcKY8RGF7C98c8depNYM1oSNJ7erSc+DfAqfsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797689940;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=w8x5zgxX3PJ5UFfxHT1AszoNY0wypKn3ZlSo0OEKFbU=;
	b=PX1caXoPQ7eXw60o2hmPAf9KD6AkcRgW4XFb7c/W9DnxkZX8JnKcUOEtkzZ2/QAIsrbu
	 HK8pMZ8sdmUREH5upwvsonTU9CyWi+cY8ILYgKk7rPE+f14qZifGqto1DKoXmHwMXEN49
	 ESBz/1M3/K/P5pNQr8hr0NvH0nPwXnT6NDXjhDsDy+K/RtEq/NBVAp8EBSqXP8Gw9z8Xb
	 g7HmtZSS0h4Aqw5+AlqgMAjZy1KY52qYAH0KE2jJK+N9kulrLl362GfC9AvnTRUnhiTWG
	 ZwoTh1BfoKpRHKJczUvOcAbqVvUd+tHopC4M306aMWNfGSzBo56zEEXtbmFcFRwgMJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=benettiengineering.com;
	spf=pass smtp.mailfrom=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ZtUN3x+M;
	arc=none smtp.remote-ip=62.149.158.116
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E74606A32F
	for <linux-ext4@vger.kernel.org>; Sat, 19 Dec 2026 14:18:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44E74606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=benettiengineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=benettiengineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ZtUN3x+M
Received: from localhost.localdomain ([87.2.175.133])
	by Aruba SMTP with ESMTPSA
	id evGyxuoaeW4WdevGyxNuz4; Sat, 19 Dec 2026 15:18:56 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1797689937; bh=kELMpxQ915CZnbPOyQW5touO9lTmO/lDcw9YEL/jPNc=;
	h=From:To:Subject:Date:MIME-Version;
	b=ZtUN3x+Mg2PQo2cf+mF4k9g/VOWMPXCbB+dc0B22nkFQQD/iOWu73LPVjnN1nFpm9
	 qhy1Y5lBp8c1/1rxCMH/DYU1TDV9JMPMI/dbHTbUjaKkjPzhTLdePMHhX9Dm07BNqv
	 5UFdCO+yXip+3Tq9tuk689iZfXy2n46vQkl6QRoPQjA0SyGj4dkOUaeFpR2rLlRXek
	 Nw+FxBs5SA2WMSDuONQXQRJsjJatsaGRi0fzgnSo5Jhi04DzGszkIcuQ6e6N58ku0n
	 UtUXfBJ1Y79pTEOVN/CZ0tr/Uk+yl8GxzC2qiEo9zc5g1WXCfDscwfXvCgbyBAmDWH
	 PvlRxiF0XbXzA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: linux-ext4@vger.kernel.org
Subject: [PATCH] fuse2fs, fuse4fs: include sys/xattr.h before linux/xattr.h
Date: Sat, 19 Dec 2026 15:18:56 +0100
Message-ID: <20261219141856.1244859-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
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
X-CMAE-Envelope: MS4xfHl8mHdBwWBANzrT7sc25ihSbY62XRNsybv8HxRkugYxva0RwRzx5vu0htXPjeYumq+cyK0iiaEz7ksK43Wa9PgdOHsMfPo2gb/6I+l7XvDlp/WxAh6D
 yZWGWfV0EeCTANb8ODNFtlsGe9mNsZ1ol8k4KHVSfregKPcN+1+3qwVb8LQ7IHWsRiUa2SNndqS3FXausZP/E2ts7Q/6p3hEHz/Bj3dbk0bHL0v+xcgk27j5

linux/xattr.h defines XATTR_CREATE and XATTR_REPLACE as macros, unless
sys/xattr.h has already been included. uClibc-ng defines them as enum
constants in sys/xattr.h, without checking if linux/xattr.h has already
defined them, so the build fails when linux/xattr.h comes first:

  sys/xattr.h:31:3: error: expected identifier before numeric constant
     31 |   XATTR_CREATE = 1,     /* set value, fail if attr already exists.  */

Include sys/xattr.h first, so that linux/xattr.h leaves the definitions
to the C library.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 fuse4fs/fuse4fs.c | 7 ++++---
 misc/fuse2fs.c    | 7 ++++---
 2 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/fuse4fs/fuse4fs.c b/fuse4fs/fuse4fs.c
index 155cb733..4ceb922f 100644
--- a/fuse4fs/fuse4fs.c
+++ b/fuse4fs/fuse4fs.c
@@ -14,15 +14,16 @@
 #endif
 #include "config.h"
 #include <pthread.h>
+/* sys/xattr.h must come before linux/xattr.h, see linux/libc-compat.h */
+#ifdef HAVE_SYS_XATTR_H
+#include <sys/xattr.h>
+#endif
 #ifdef __linux__
 # include <linux/fs.h>
 # include <linux/falloc.h>
 # include <linux/xattr.h>
 # include <sys/prctl.h>
 #endif
-#ifdef HAVE_SYS_XATTR_H
-#include <sys/xattr.h>
-#endif
 #include <sys/ioctl.h>
 #include <unistd.h>
 #include <ctype.h>
diff --git a/misc/fuse2fs.c b/misc/fuse2fs.c
index 59ad3ab0..54c5e765 100644
--- a/misc/fuse2fs.c
+++ b/misc/fuse2fs.c
@@ -13,15 +13,16 @@
 #endif
 #include "config.h"
 #include <pthread.h>
+/* sys/xattr.h must come before linux/xattr.h, see linux/libc-compat.h */
+#ifdef HAVE_SYS_XATTR_H
+#include <sys/xattr.h>
+#endif
 #ifdef __linux__
 # include <linux/fs.h>
 # include <linux/falloc.h>
 # include <linux/xattr.h>
 # include <sys/prctl.h>
 #endif
-#ifdef HAVE_SYS_XATTR_H
-#include <sys/xattr.h>
-#endif
 #include <sys/ioctl.h>
 #include <unistd.h>
 #include <ctype.h>
-- 
2.47.3

