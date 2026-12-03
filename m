Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323833;
	b=Vn9b4ayGTrFWAwt5Q/Fg8UWeFfQXbjYA6dTk5Lz+dcQJdKa2h6GDFw8c9UMC8QlRhz98
	 ZYKjSzFBxHXH0v8yaB1Fs6nUeM+SCDvfpPsAbjaEY3D7+tYRnUeul+Lx0YSUg2N2IS+Bk
	 3/FMX5dGblKohXQsuA4TCQEPCm8nV2lm6POSFdsvmqBnZP00zG78Ilcn6O7lDykKL3QQm
	 up77qijWTZLimCLyKpmqubYmuAWOnSPgXu5EEYGKhwXyVS4Nswe0cYPNyABhrmud55aD7
	 URDaPfHEn9EQpCuETlZMEFzPxdRfwsRrvJDp9MUl9apLsyBDMinrHhEOqLWTQy7W7qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1uaZZKVAQrfP+I8pe/vy8p+QsJch2iAAsYtEbiKbRzk=;
	b=NygBuq20vnf9crrtCRaEsOtdoiJlGKCUAUoxW6sinFARuqyAFigvCahGTLOblElXxJn2
	 SEgatLCkEgx5tdYaAE3cjZiDAyE/tCZYQ3fmDYZaXY6akv9McAOx6IvwZ3YQgyEiDDvaz
	 KCLCinqQsJRk9jwKc1m9JMIxeDGX3weisHUrBInQERmZQmhQz3RFgAAEIJqSDd4DRZ/wJ
	 bGFDclc9VMbPVsNis4bml2oH1dCXNVsIOi+XesTQ+XOWrop9aVLAFo/JbLYIR7TJ4ZqVk
	 u+fMYY49ULmpiyIfMwWXYsmxGh+sRJy9B+qbARxSBA6gjIUzTRTEHclEo26l/BgIxWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JoHkjuDX;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8262606A336
	for <linux-ext4@vger.kernel.org>; Thu,  3 Dec 2026 18:50:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8262606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JoHkjuDX
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-498f5fa5103so113550f8f.2
        for <linux-ext4@vger.kernel.org>; Thu, 03 Dec 2026 10:50:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796323831; x=1796928631; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1uaZZKVAQrfP+I8pe/vy8p+QsJch2iAAsYtEbiKbRzk=;
        b=JoHkjuDXLBIcJ7lwAgzYICemEyGxQBXhHDoBaJsbhYwQACPDSdI97F0ICfoecKYFsE
         krCmE4LjCdkzyK78pkxHtULmCk5wD5160QiWfLf+0+p1sUsxSsnyGmkSEuVJf4w4xzdn
         DAYzwY3xhFMKuhz3RAkgp2WeFs7WhtkcUfvh5MWgurjutqQcsdTdlpo0LqPSTm9+Os/b
         HAL9+UKn3YnazRSyIUTsBQHLT07iw16YbOgxuQ8hxEKlrktJ+PbmTfXtCkhiujEiHPgc
         EKmwEhGtVpKHHbBgfJFUAKgpQbRaDW+5Lc/1Bj6EMmwJfsuZU1giwlc+c0E8taDXEyUb
         xRTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796323831; x=1796928631;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1uaZZKVAQrfP+I8pe/vy8p+QsJch2iAAsYtEbiKbRzk=;
        b=WW/kKqj3gKeNqz4Ein6YeBOd2bPCdIGa+zWf9Wlmo2ANBs8hP81YPF1URpFY+8ui9B
         s8Y7qYLJzrU29yV9SzPWF7tbuXVlVksIYLjrm9Hi0/JqMSLSe7rWVTK61xMJWrSWD3cV
         49XA8GtsxXRrKTrFzslWhg7O/55qSncHdtdzNEAl0EqzQ1tOizqg/wWIDa03o+OWWdCN
         Fkkyx41wHgc4zb18w/ZX3Q/GXg4XU0xA8eTXDhRu6nq4wGoXfu4/+KI2IG/ygELOygZH
         L2BTxD6OFUbDkx73eoqD+XliiPaQrlIW0iuZ5ABWbiIqcBYReSMPX+kHDCe1cpYAyxTa
         BVbQ==
X-Gm-Message-State: APuU4Z+tmxQKUVw2DpITkcV/IJaS0qha4SlBweRbHhm6SrH4MrkusJGV
	/dqbg/MAqrYzQgxnCaEFeb6pZ9KL/xvnGPV098peAsdyWPgODmEabFRb+VxTw+By60Y=
X-Gm-Gg: AZFdTZdrRFXmg6biPqZ1qRsS4NLGPoltkdOUL3pp6GhERiScwBFOQur1APUYY9QfEDN
	TpAmZGXWMip9ezrHrAE2P9xbf9H8BNr2XS0xAT39506w6AykSHwuVG5T7Thl/CltcdiCValX8ut
	bARFoPuD49cn6wq9YLch2xIztmyoFx9RejMvudFtxA84PRFXZDcGuzoMzw6XnmVyxn3GCHXX2U3
	OfPGNXcKscWzZHXiqodanXeqaboqPpoFlR/avDF6E8UprpI+J+EOd3ej+MHaoASON7b/6HUflG4
	tgHR++nmMZXRwUoiduSFIPWcmuBNga0Hm0tTd389H8c1M/Oon1d6vh9oaBzgfUlm84dXQ20ZswH
	jbmaM38FAHGm4lZpnPHhUSFCGbxhMTjqJFT9dWqmXcj68Xqcjff7qNM8z1Cnvq8SLB2ygAJAXoa
	t6v+BwiEbJQmNnvSpiMJXIDJlwjPrEO0IMAdieP7Q8g0zQZTkqIp1zCME5pYcGZIdOaddRZFBwV
	JfJDV50XiCDe2lo3PXoGp2UUGIf5pD6F/DlH7HGb6xvwMLDUwa+Cm1fUb0ejjO2+IyTN2LZ4hPr
	x0GOoh+F+C+8tI59/WDHQgeZBrzSoK1z7BoUxGBeLLTKJTLTuOBZZLfJ/0c=
X-Received: by 2002:a05:6000:490f:b0:48d:e6f6:21cf with SMTP id ffacd0b85a97d-4b8dab1636cmr55630697f8f.31.1796323831052;
        Thu, 03 Dec 2026 10:50:31 -0800 (PST)
Received: from Cluster2.powerhub ([2a0a:ef40:979:8501:225:90ff:fefc:9ffe])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm753124f8f.41.2026.12.03.10.50.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:50:30 -0800 (PST)
From: Artem Blagodarenko <artem.blagodarenko@gmail.com>
X-Google-Original-From: Artem Blagodarenko <ablagodarenko@thelustrecollective.com>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	jack@suse.cz,
	adilger.kernel@dilger.ca,
	ablagodarenko@thelustrecollective.com,
	Artem Blagodarenko <artem.blagodarenko@gmail.com>,
	Andreas Dilger <adilger@dilger.ca>
Subject: [PATCH v15 04/13] ext4: add ext4_dir_entry_is_tail()
Date: Thu,  3 Dec 2026 18:49:26 +0000
Message-ID: <20261203184938.422849-5-ablagodarenko@thelustrecollective.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261203184938.422849-1-ablagodarenko@thelustrecollective.com>
References: <20261203184938.422849-1-ablagodarenko@thelustrecollective.com>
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

From: Artem Blagodarenko <artem.blagodarenko@gmail.com>

Replace open-coded checks for directory tail entries with a call
to ext4_dir_entry_is_tail(). This helper will also be used by
upcoming changes.

Signed-off-by: Artem Blagodarenko <artem.blagodarenko@gmail.com>
Reviewed-by: Andreas Dilger <adilger@dilger.ca>
---
 fs/ext4/ext4.h  | 16 ++++++++++++++++
 fs/ext4/namei.c |  8 ++------
 2 files changed, 18 insertions(+), 6 deletions(-)

diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
index ca727888425a..a7fc2c2c98e1 100644
--- a/fs/ext4/ext4.h
+++ b/fs/ext4/ext4.h
@@ -4362,6 +4362,22 @@ static inline void ext4_clear_io_unwritten_flag(ext4_io_end_t *io_end)
 		io_end->flag &= ~EXT4_IO_END_UNWRITTEN;
 }
 
+/*
+ * ext4_dir_entry_is_tail() - Check if a directory entry is a tail entry.
+ * @de: directory entry to check
+ *
+ * Returns true if @de is a directory block tail entry (checksum record).
+ */
+static inline bool ext4_dir_entry_is_tail(struct ext4_dir_entry_2 *de)
+{
+	struct ext4_dir_entry_tail *t = (struct ext4_dir_entry_tail *)de;
+
+	return !t->det_reserved_zero1 &&
+	       le16_to_cpu(t->det_rec_len) == sizeof(*t) &&
+	       !t->det_reserved_zero2 &&
+	       t->det_reserved_ft == EXT4_FT_DIR_CSUM;
+}
+
 DECLARE_IOMAP_ITER_NEXT(ext4_iomap_next);
 DECLARE_IOMAP_ITER_NEXT(ext4_iomap_next_report);
 DECLARE_IOMAP_ITER_NEXT(ext4_iomap_buffered_write_next);
diff --git a/fs/ext4/namei.c b/fs/ext4/namei.c
index 8fc3cdbbfd64..8fc39c91b6ef 100644
--- a/fs/ext4/namei.c
+++ b/fs/ext4/namei.c
@@ -247,14 +247,10 @@ static struct ext4_dir_entry_tail *get_dirent_tail(struct inode *inode,
 
 	t = (struct ext4_dir_entry_tail *)d;
 #else
-	t = EXT4_DIRENT_TAIL(bh->b_data, EXT4_BLOCK_SIZE(inode->i_sb));
+	t = EXT4_DIRENT_TAIL(bh->b_data, blocksize);
 #endif
 
-	if (t->det_reserved_zero1 ||
-	    (ext4_rec_len_from_disk(t->det_rec_len, blocksize) !=
-	     sizeof(struct ext4_dir_entry_tail)) ||
-	    t->det_reserved_zero2 ||
-	    t->det_reserved_ft != EXT4_FT_DIR_CSUM)
+	if (!ext4_dir_entry_is_tail((struct ext4_dir_entry_2 *)t))
 		return NULL;
 
 	return t;
-- 
2.52.0

