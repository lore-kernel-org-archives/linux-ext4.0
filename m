Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951525;
	b=ltvz30syKYFA5fa4u4nIi9ZQcD/4ZiZ8sQc2I1EC89CSBbVcfiZWzOzIImYQdj2xv2dQ
	 OyKscdPm1+/NF6wIrQwofyq7LCl3vzPul1fUrTzkRnCKsANLVL/9QKjWY3WH+ahdNLJe/
	 DUbabajshM8htJGvBL1DPv0AOuUsPLET4s/90XJjwkUhUMAg6NLkEijsfpfZI1Fpy/wpG
	 i2TVUnC5qk/NWNC4uubZfx+GI6s1rawjkOLuN65f74wt8RW0D5LgYBMw9P9wkjUGb0Hj2
	 rgu/zC893GW7583o1AU+oN1Gj4N6CBn0B6JFstys7oggBocefgUWEd9/BgE9sOKla7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=g3DvDDloruzQyosAY158KvW/AQoo2ZsolvWYcm0b+WA=;
	b=UWTzGesb5BxEBtBEU+GWnIFkcSQWDajX33BfGDzA4BfPNYJxt7u8lyRQMQTS42z9JZ7p
	 D0TlHuglIFXJTZnCwZGM7uBxD6Dan8CuyWD5h0ga52Epu9qFbQS/qierv3yJYeHdkqeof
	 YYJrVyZVs9aZb3kiZced6IW4Kv7chn9dUW3tJgWtZiR0cSFnLg5CzWvF34uf1OZ8uhWus
	 ORHzdmPloFRrafhBlonMvBp2AdHPlncmrLaKbUwZm00onhtveSEYdHGtDzUSVYqEnyQxc
	 HB/r8wq4m7ZHtwzVn/oYrNzFo+gqG5wTqpmPgGlITfQDkH7a2z86A5dkP5gkk2+jLyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QuzOQFnl;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BBED606A31A
	for <linux-ext4@vger.kernel.org>; Fri, 11 Dec 2026 01:12:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BBED606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QuzOQFnl
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so210046f8f.0
        for <linux-ext4@vger.kernel.org>; Thu, 10 Dec 2026 17:12:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796951523; x=1797556323; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=g3DvDDloruzQyosAY158KvW/AQoo2ZsolvWYcm0b+WA=;
        b=QuzOQFnl2L1OwQVka1Z0fHBNxwQBlHDrcHB+N68AoVjPCPeDRgF8KDrb17YIxTS2Zm
         iWFB4C9CqRaLazn6RJ9jcPs/2kaDfjTNAv0ZSjEDhZBaG4byVhAyFEzTQ1n0zFtUpi4f
         /3lKX3xKZQyszMd3ruij2EkuCo3lu/NbyM2Wws5Tt6O3efxuz3+0HDNVpXKJop3Yedbb
         jYyItERoOwLXJQ6jaLKut4gxx56LFoOR/4b9iyJhYvOlhjYHO5+cRYscvZ1KxRCHWtp7
         pnXKpVkdVXDcGePHu6OJINLccYYRkiZ1uiqLcyGOT/S3r+LL2/GAlOVIA/G2TL13EaIQ
         KGuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951523; x=1797556323;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g3DvDDloruzQyosAY158KvW/AQoo2ZsolvWYcm0b+WA=;
        b=eoZNUXQ9iljZv0GUahYezuQqyfl+QpMo4viA32tEo73V1d5MceaaN7Vy1tPLruwIJ5
         oc9tpP1uRa1BRWeMU65gpUzEaCPw7ee/ohH3c76ssL6lF+y0R7Z8wMKQo13+d3eEf39I
         X2JWQ9r35QDyCzhPjcyBWotfFV+oeeb2QbK2nYyZMJ/gd1G0e5pJkSB5wvaNOaF8/wek
         EQL9v/0fXwKOEYYr3cuK/f+FiZ1VymbRwdqZfBKQfI6WMxIjeU/2bcJby/bsmYOgdyvq
         1EV/6Qq4YBdAEdrTOfJWncWJzFuWPRAsFXOIKkJgUXhWkPi3F+7Ss+cfQm/nxKaipYgv
         zksw==
X-Forwarded-Encrypted: i=1; AL+hErGjeNVEKKwBeiEO9NtfUMr7LHOnHLKYMXlrRfl15u4TGdEzo2Wq44IyMGvFqZTCjLKi4WXlYbyAW7b1@vger.kernel.org
X-Gm-Message-State: AB4q+uF4zXCohbnCbN5JiGEM5fP6rhzxakWOKKD3MyZwa661J93n4Y21
	Kh08SPgjIpAEj5NtK+5BO+l4AsxGUJHZoUvTnljXI/MaP+4fhU0wu7tc
X-Gm-Gg: AZFdTZckU7widr/8BrByhXq0gnVSXBVk3+xbqjywpJHgwxSIQNw6hhLvHXdMdOncBBt
	4THFeFFby+piutGkwkE1Z4v4//vaPfwO2JrgUiNKQJRncg8+RMnJhWlFFDsj3LELmdbskrbDUJb
	NDw27fOB9h/29yNmkalaURJM02I4HEwr7yvvoney2uL7Rl95fQ+zltvRPpmoW1rs69UQo8tn+RV
	65nRJw1a1fiSLtMVjzkOvL9Li8tfqQiIgXWVVOS/NtdAsiUMuoHrkVVtbojdRQrwQ8Pdy9K3Ygm
	JUz/I1XCGjugurl+n+nBzKmtBqMHuApRoX/4ZE5bjK+ljj4bl/oudbRF6wTUi6lpGAEMu0OOrlF
	x9s1iSfH5krN6c7oSWKgjNno1XeYJ+5NRhCWR3RQdFUFtXmKFMHSm3PSppZ0h+tEjSjHJDHTIcD
	mIWwx9dWnJXcwhKKlE/fHUqqYiqMw1eRUD5hrYSdTzt/MuoeaXfRZJ08JFXdsBr9eHo2mr3oHiM
	Xp9hF/5nlmKzR0JcJbDUV6cgFGPnYdBoIwJFPiIyjvuaLqqjjSMj6W2qGAjK0nAh6z/R/5Dbakt
	f3fXxmPWA4Q3Es+XnhFKssayefRS2PbrDfLUYW8SZEk0eWA=
X-Received: by 2002:a5d:5958:0:b0:4e0:876e:fa18 with SMTP id ffacd0b85a97d-4e33f314ba3mr979343f8f.19.1796951523347;
        Thu, 10 Dec 2026 17:12:03 -0800 (PST)
Received: from Cluster2.powerhub ([2a0a:ef40:979:8501:225:90ff:fefc:9ffe])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34243cabasm2017623f8f.37.2026.12.10.17.12.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:12:02 -0800 (PST)
From: Artem Blagodarenko <artem.blagodarenko@gmail.com>
To: Theodore Ts'o <tytso@mit.edu>,
	linux-ext4@vger.kernel.org
Cc: Artem Blagodarenko <artem.blagodarenko@gmail.com>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Jan Kara <jack@suse.cz>,
	linux-doc@vger.kernel.org
Subject: [PATCH] ext4: reserve EXT4_BG_IOPS block group flag
Date: Fri, 11 Dec 2026 01:10:40 +0000
Message-ID: <20261211011048.223247-1-artem.blagodarenko@gmail.com>
X-Mailer: git-send-email 2.52.0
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

Lustre ldiskfs supports hybrid devices, where part of the block device
is fast storage (flash) and the rest is HDD. Lustre e2fsprogs marks the
block groups in the fast region with bg_flags 0x0010 (mke2fs -E iops=),
and the ldiskfs block allocator places metadata (directory, xattr and
extent index blocks) in these groups. Filesystems with this flag have
been in use since 2023.

Reserve the value as EXT4_BG_IOPS, so that it is not used for another
purpose, and add it to the block group flags documentation. ext4 does
not set or check this flag, so there is no change in behaviour.

Link: https://review.whamcloud.com/69716
Signed-off-by: Artem Blagodarenko <artem.blagodarenko@gmail.com>
---
 Documentation/filesystems/ext4/group_descr.rst | 3 +++
 fs/ext4/ext4.h                                 | 1 +
 2 files changed, 4 insertions(+)

diff --git a/Documentation/filesystems/ext4/group_descr.rst b/Documentation/filesystems/ext4/group_descr.rst
index 9a0c2d92c2ef..87ab5a7e2a5e 100644
--- a/Documentation/filesystems/ext4/group_descr.rst
+++ b/Documentation/filesystems/ext4/group_descr.rst
@@ -170,3 +170,6 @@ Block group flags can be any combination of the following:
      - block bitmap is not initialized (EXT4_BG_BLOCK_UNINIT).
    * - 0x4
      - inode table is zeroed (EXT4_BG_INODE_ZEROED).
+   * - 0x10
+     - block group is on fast (IOPS) storage, for example flash in a hybrid
+       device (EXT4_BG_IOPS). Reserved, ext4 does not use it.
diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
index dc2c181337a1..bd0e8fa2129d 100644
--- a/fs/ext4/ext4.h
+++ b/fs/ext4/ext4.h
@@ -447,6 +447,7 @@ struct flex_groups {
 #define EXT4_BG_INODE_UNINIT	0x0001 /* Inode table/bitmap not in use */
 #define EXT4_BG_BLOCK_UNINIT	0x0002 /* Block bitmap not in use */
 #define EXT4_BG_INODE_ZEROED	0x0004 /* On-disk itable initialized to zero */
+#define EXT4_BG_IOPS		0x0010 /* Group is on fast (IOPS) storage */
 
 /*
  * Macro-instructions used to manage group descriptors

base-commit: aceadbccd428fb8e6593b27a3091d961f80225d1
-- 
2.52.0

