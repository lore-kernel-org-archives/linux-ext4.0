Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797092492;
	b=Apw0fM2jl/QjQ9MbB1UwYSB+yiN6qV9e7p7GWSzIjgRBqGZPmpbG87b79/WNcjxIFGS2
	 CpJOn98GGqNSpHUkD2aye1HPjNMESe5kPMUK90C/ZOLCAtt5iRzFvIUnYG8pqQwUU16Az
	 3Qhnn7bE1q88Wddr+741TibFsDqMyqjcA03DuS+dhen1++97mrf5cdhH9v1WdbTShqpAL
	 H66U87XeH3w56BtV5tjJRQjqMPPtAmhTM+hdWqqxb3bUJoAzaoBsTrz3yleX4fqpOH4LL
	 ZAqnEZeZhq4Fo+SHTsyxzkdbVvHztN3vjrfxEvm18my+c5jMqzDaWhAq7zejkKU5CpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797092492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LV8XhJ1k8XaWGsbhXrPHRaD6eJmAuCbRV9DQBca3mmY=;
	b=y+rng5FOAo6Ml5IGKieMCkkJBNp6lbqIEJgQijE1aVpzRzT3Uu5ywqNlwexyk8feDCVl
	 VG21ZYo0wetNeAnMcwKL03cj8u5oVmNeBtGY0JRWy5DJe0dVzscCyw/YsVk+aIwrNR7kc
	 5X5zy6bkJdIdc7j1i7n5JuT562C3fy46hWoT5qsOq925tvrPAC0DBZEwdOFjnUTFRGkcu
	 ejRR8nfZ8TmoQMoNujRn6LPz/hpx7l+GU+n7cpYk0UAhom865dWlDA6UdpXCIgVPXs0q2
	 tBFjZz95OZGFzNSbS7BVzXJnKBR2z8VaaJE20DcitNukqxYwPiq1iATluIcpIsP8Yaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KD3gp+/J";
	arc=none smtp.remote-ip=209.85.214.196
Received: from mail-pl1-f196.google.com (mail-pl1-f196.google.com [209.85.214.196])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 766B7606A31A
	for <linux-ext4@vger.kernel.org>; Sat, 12 Dec 2026 16:21:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 766B7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KD3gp+/J
Received: by mail-pl1-f196.google.com with SMTP id d9443c01a7336-2efddf749e5so7249345ad.1
        for <linux-ext4@vger.kernel.org>; Sat, 12 Dec 2026 08:21:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797092492; x=1797697292; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LV8XhJ1k8XaWGsbhXrPHRaD6eJmAuCbRV9DQBca3mmY=;
        b=KD3gp+/JPciodGeTf6IkvCNToi/Wekkwoq3cCvjN/G5j6xlytQj0HGlhkHWeFqP0/r
         4xRgJs2SuCltDVZrVe+0ptGo2B8F8a9ZHEo0FKcyyWtUlIFtBi0meos8cMTbGtnR2izV
         uNX93BMO91AuNHf1eFGG7gccj2vZngeoGloW+u7WFB1AhBmh18K3TB+PrajjjyRN2PMS
         8zapDXk4l6S+OFX19fPXmcI93UJ9jeYSEPctbAqmZetfyqHxUlIbNejdDqBHaRPd0CoY
         b3p4w+LkvprZAXC8hDWi6gvisAYay+BgvNWqT/fzLgsmfHF5o1PKPmBXWQGKmGk/qsj5
         QzCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797092492; x=1797697292;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LV8XhJ1k8XaWGsbhXrPHRaD6eJmAuCbRV9DQBca3mmY=;
        b=mZdrr0uGKrTuZU7RbyTvaOuXbc2M9//TeheuHhynTgUcn20oVrPIkig1co7J25JLpD
         4TvCNIp+0m2/FyrhCaR3NYL55CwTURQXdGebtR1R838iiysnsDOZ3+9crwVWuwYT3doy
         6EMbaQxVuoM8S6QgnlkBWxYhlraydA3hkDDIU3onNJb03rFR9Ls6+yVTiiA9RiK2lsdH
         zw3nmlCnEMRF/sz2u0eB5ujHblST2bmMs9iL/ylcpOZyIR/5p5mMpPdPWU7pHUCBElhf
         IS6BgoaBHsA0fY6Jy+PXHa2Or0Ma0XIz0O4SXPDHRkL0CcMmyi2N9CQY/OBaB9BJideN
         jA/Q==
X-Gm-Message-State: AB4q+uEbxMKx+W9OhWvQuxgTS04p7MkNvoNZr9pKFCijDOjD3BycWbzO
	ySRVqCYqpUH04tBqY6t0eWi6cV6cN1+Goaet01d6LKRocPSNeo/hE2IWzBA8mlE48n4=
X-Gm-Gg: AZFdTZceXjwtvHl77zA5gvWon/Fn6i5rA3RWzfGMtsuS7+0aFgaC+Ox9gRvcVnZBorr
	ocEyBCRRkf46o6rWmiJq4Yp0vBGe+LHkPISYjFQVtq1By3Hv7RQTTYs5u/eUo2YWKZnXuEV0OPO
	zWmwhpY0KghLwADgkmdIx6q8d15AS3BknYdRmPvI04O15cdaYNQ0+sbUaAYxRHqW76WHukh9i1L
	dJwso3QSjcBZ4+0trHObKNWesC1B04pyoYzDfQS7+CpkXgZKCluH3wlmuDbqVEynNGWKuM2XR+S
	8zMTleGmijTjUCWngZHjtkrYyO4crP8StttEQbURCr1pmbUTfcWZjMj8i4lP7q1nI46JA9flB24
	SRacJ62z7/4gAS8iDEMNBW3ZlDgbWC21on5yTHl5JNMnNoQ0rokbb9PE7e83yr7/7lmRcdcAJ64
	vBk5Y4TYlKPuhrrznSIQdiOURR5lcGMN2RdbBS6ZRDffFveG2ZWwdYL7h+4QKt0fYslUdKfgSJh
	qaWi/Zej4YPOKcaFtBh0KAI/NkqBq/BX8lqYl+uUFzXZAEckUixmkJkeFW6WnFJTmNJnTWEhGcK
	40Os73tMJT0ByCwGf2Q+R8RTbZ+5M6jbeFF+XW3CJQ==
X-Received: by 2002:a17:903:1104:b0:2ef:da34:7573 with SMTP id d9443c01a7336-2f49a8cc5ebmr17551525ad.13.1797092491761;
        Sat, 12 Dec 2026 08:21:31 -0800 (PST)
Received: from localhost.localdomain ([61.149.15.167])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3079f9dsm5219095ad.23.2026.12.12.08.21.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:21:31 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: linux-ext4@vger.kernel.org
Cc: Theodore Ts'o <tytso@mit.edu>,
	Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Baokun Li <libaokun1@huawei.com>,
	hongao <hongao@uniontech.com>,
	Yifei Chu <yifeichu24@gmail.com>
Subject: [PATCH v4 1/3] ext4: export ext4_free_ext_path() for the kunit tests
Date: Sat, 12 Dec 2026 16:21:20 +0000
Message-Id: <20261212162122.916869-2-yifeichu24@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212162122.916869-1-yifeichu24@gmail.com>
References: <20261212162122.916869-1-yifeichu24@gmail.com>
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

The ext4 kunit tests build into a separate module, so anything they call
has to be exported for them.  ext4_free_ext_path() is the natural way for
a test to release a path returned by ext4_find_extent(), and it is about
to be used by the splitting tests, so export it next to the other test
exports.
Signed-off-by: Yifei Chu <yifeichu24@gmail.com>
---
 fs/ext4/extents.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
index 125f628..54a51da 100644
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -6303,6 +6303,7 @@ EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_es_lookup_extent);
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_es_insert_extent);
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_ext_insert_extent);
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_find_extent);
+EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_free_ext_path);
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_issue_zeroout);
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_map_query_blocks);
 #endif
