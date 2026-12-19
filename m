Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654200;
	b=Yv9eYIn+lcW7yZ8daUpTKW3P8/zI9tt20j2wmre4Q/LE2zVY43dO7XJ754xlkc9waZKA
	 GmP1Fw8dSrS+lpeEC0js3C0964ikO+csg8I7iiHd56E9r5h1JrtZ56nmLTPAtBrGPfMc7
	 VCvjb+MB5LX85M9T9LdRIlQJbdh2j8xUsEayjR8otXyM8DYYfVHnjCHvTtd3tw4n00pRd
	 Iijiv2tp9ZeG3hX2YlP8U7qy8woHx31lXORiL0/5E07WA30mzhfiE/9uoOqw1Vb+iyAHB
	 2iingB2VQ6RiPDFf0/vXTNFoPFquNd5t2t7Fe7hdgn8eIdFCvVjkqxCj4y1keoPAE7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=cGpcayLi65mqYlBhAfhakLf4/6XPUSb6vidjIWXlpLs=;
	b=NVy96v4PKUnS/IUbtaz8cBMCigdupRCjCS5cBHu4H+5E9m8keHsd5bhI/ZcT8tSmtC+v
	 bjCECG8G00qGPpzB5vFobbNQilNDDLGcn7gBp0BL0ij7voNU3Cp4I1kV09+XSv0I7OT9a
	 tklT6jaAXVy83hGrol8SD69FQoslZjK6DOm4xHTDcz+e+n1wNv37zjYWqUr1TT93r5t43
	 h/eTJ+ziAZkUqwVUrkY1oc/cBY7tHnaXr1KLe61JfJojy+4hnB0DbKHvGxFR2t3nRnvHU
	 fTjKa3yEzzHUixAcM+YkuTT6zcEDdMDZTYbw2Ze/2m5IoC12yfXC3yQ5AMWTXHa21XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=H3HZSAOF;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0E81606A32D
	for <linux-ext4@vger.kernel.org>; Sat, 19 Dec 2026 04:23:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0E81606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=H3HZSAOF
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f0464dd6b6so16335885ad.1
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 20:23:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797654199; x=1798258999; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cGpcayLi65mqYlBhAfhakLf4/6XPUSb6vidjIWXlpLs=;
        b=H3HZSAOFPqxx7mqnAKwPn3XY/+PlPA+avOMbPM+5M1APSZI2FcS4vpso6qjP4BK3/1
         +jw9ifhH5k+meFTrpTd/1/49vqZJwBP13Gh+lR1rqf8FggQKs5eT74UjpmlaJDUVmNII
         XVKU/4EwBMzFV5LjOd0wF2QIGWvvXKvTYxTBjlfVncK7a5fswvYYzKKg/MvHJEXR/lKT
         xQvp9/YZSDuy0P4iq9mD6z7mMtQZmU4hCmPw7tiLQgjdstX+qa+YzE5crV2RzEdjScME
         QhxLp9VQthdjwWe2/COjIZQ7BrmZATiucib+BjQUoVnBW/0N7UKc5IO5CvJVUDyBDZqz
         DqOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797654199; x=1798258999;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cGpcayLi65mqYlBhAfhakLf4/6XPUSb6vidjIWXlpLs=;
        b=xJTRnnNB9xPZ2P5uVxNtaZHFDYLfmH2lHXXuQwOnbI5OVYrD76w4bMoZLiYoeuvduG
         4NF/uBpjjHczgnIJY/B5KS/RVNN9C7b1TvccxGftB2LMa7oLBxW1mzNKObPgGVbdVCnV
         s6Zf5YNIidIty7Q4JhrjhtvR09GZPUSIIIyR3UHf1dquklwMKlOsRAJ1ZvM/p3tPZdCa
         J16Zv2veQLhMqbrjKKfTK3uF0RM92p42thv6QZ6ci4rAV0NBN/6rvCOtITLYYe2j6+0h
         zr+gyhXMUIQ39K2+OdQny8W5NvYuMW4UetnC8Jbrl46r/cNutKSi3PbSmAEElPtIrpMg
         93yQ==
X-Gm-Message-State: AB4q+uGX+B3w5KCdOA3lMoTsPdjXEabkmQZS4R02emiS7ffzkNrNyuBA
	6tZSLfJ8UK+xCE5W5PiMKAMl87IpQddLUs7rR2qFMffuX7zvmo0yohuCP/thU9jNv1UJruPhLya
	IMBIs896IFg==
X-Gm-Gg: AZFdTZeJvycJ6S0xYNHxRMF0HOV8PaPY5iXy2euW6x32ts8kdQ0Cn8d0KDbV2hAETW6
	gwi23YP3PINHn4kMgYDttQIoD7fviLZypxVUXqWBYIqX3d2RCgfn6knwn5AZNaPsKdOf1VyEPcy
	r55hWdmmPeIabDII+qbrZ78xW+DVKUKThGY7awH0IwCdfq/0hSKTLheXAXNr0IplXINN7RSJnEJ
	lkA03iWxI1ZfhhEQR86y3c7u//Cs1/2faCjexJaQKXd2JkDR+L3c58MzusI2PUJ7n3HXv2eVKkf
	JvVYuI76KuT8JLOAElNqZ2nnGb7EHlxOIsfuBesMeuktRYFkjfQDiyYbowx7U7WosWSb+dceT/A
	VvqJ26QcRnDYClc9CBDc6ld5qal0u//Fq289R4dENZBuZlCRrquZBJ56YGtrGNzFCCdbxU3s8/U
	NpExD+C+cSnphuWsP1/8/eUJkMvx3mPsEUbX8do/EvH9t/P+AH+qWnwqspUyt+T4hO1A5Iyb5lG
	SKb9jTXZr/DWXgMDuZIzgyjcQSb2esE39OJ5Reuu5IJhH4Tc4+9xnzp47lNsWewmn12H5We6n9c
	OX3zUoL+xRk4dZmPY0f7c94WQslAOIVefe1IaJ/3GdmiHacU/VPp
X-Received: by 2002:a17:903:32c6:b0:2f5:7ba1:2b20 with SMTP id d9443c01a7336-2f58ccbfb33mr5199575ad.38.1797654198856;
        Fri, 18 Dec 2026 20:23:18 -0800 (PST)
Received: from localhost ([180.164.34.93])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f58a50f65asm3202195ad.48.2026.12.18.20.23.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:23:18 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: linux-ext4@vger.kernel.org
Cc: yi.zhang@huawei.com,
	ritesh.list@gmail.com,
	ojaswin@linux.ibm.com,
	jack@suse.cz,
	libaokun@linux.alibaba.com,
	adilger.kernel@dilger.ca,
	tytso@mit.edu,
	Julian Sun <sunjunchao@bytedance.com>
Subject: [PATCH v2 0/3] ext4: clear dirty folios during writeback on shutdown
Date: Sat, 19 Dec 2026 12:23:05 +0800
Message-ID: <20261219042308.106000-1-sunjunchao@bytedance.com>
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

Following the recent discussion with Jan and Yi, this series clears
pre-existing dirty folios during writeback when the filesystem is in
EXT4_FLAGS_SHUTDOWN state, while keeping EXT4_FLAGS_EMERGENCY_RO
behavior unchanged so users can still read and back up dirty pagecache.

Patch 1 fixes a 32-bit signed/unsigned comparison bug in
iomap_writeback_range() where a negative error from ->writeback_range()
(such as -EIO on shutdown) spuriously triggers WARN_ON_ONCE() and
bypasses the ret < 0 return path.

Patch 2 discards dirty folios on forced shutdown in the legacy
buffer_head path (ext4_writepages()) so they become reclaimable.

Patch 3 handles the buffered_iomap path (ext4_iomap_writepages()) by
allowing shutdown writeback with dirty folios to run iomap_writepages(),
matching XFS's behavior.

Tested in KVM across default (delalloc and mapped overwrite),
buffered_iomap, data=journal, and errors=remount-ro mounts (verifying
that dirty folios are cleared and reclaimed on shutdown without memcg
OOM, while remaining pinned and readable under EXT4_FLAGS_EMERGENCY_RO).

Changes in v2:
- Patch 1 & 3: Add Reviewed-by from Jan Kara.
- Patch 2: Call folio_unlock() before folio_end_writeback() in
  ext4_shutdown_writepages() as pointed out by Jan Kara.

Julian Sun (3):
  iomap: check ret < 0 before comparing with rlen in
    iomap_writeback_range()
  ext4: clear dirty folios in ext4_writepages() on shutdown
  ext4: clear dirty folios in ext4_iomap_writepages() on shutdown

 fs/ext4/inode.c        | 94 +++++++++++++++++++++++++++++++++++++++---
 fs/iomap/buffered-io.c |  4 +-
 2 files changed, 91 insertions(+), 7 deletions(-)

-- 
2.47.3

