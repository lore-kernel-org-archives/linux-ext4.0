Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998825;
	b=jJlbbGO2bsNJcKQzN8eQs0dy1Pkd00wOlH6uxIcToXDYbiYNDrtl4U8P1agsM9cSDAzQ
	 8KP0S5eeSUINK4ZMQWKAqZ9bPLkGlDvAZ+8dpk6xAHYYh94PopNlOcBvEZWtouCDNA29s
	 r0uwwwnc92BZiedyzNjTMLsXsXSb+fzr7Al8t95d5wURBiPrPiXXzRTsQg7vJbe1ATzjg
	 op5z+KcD41Ov2wOILn/lJHxEvH+2YDk8j+7YUHlsHq/B65Ngs0S4YJiyJR9JbgJ1OccWU
	 iOgM4NUfhj9QnrLSraKqQ0XaptUn7wj7RRx8IN5OR5uT3p2IhLiQpSqcwBnZ9NB2+eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LV8XhJ1k8XaWGsbhXrPHRaD6eJmAuCbRV9DQBca3mmY=;
	b=L8tRqsDAKYtWi/HmSwsqcCwY1+Cciz43aL2yudlEyaz+VULMB9Uvop1z3U58n9wjv4Xe
	 n7FXzDGcf1eFJ+UHffhwVSyoJUUaj6FudTkuIIuSlbgiBYy4blu2AgaUlCf3MoN+q//jE
	 V7Hul/os2BfjWbL4P/rxISsR+DN3DqT7D1LdSoYkK7yW6npYRJvhMaMIWK5loLiSdi4P1
	 oOPbiUJAol6YI8g8cZtg7H3fn7kwty3iNvItJWJYMCKvF7hSpenWv0RvDhUUWehun/wnV
	 xNpkTc/0GBTPMWWT+aY73ovGUBBVCCzmwEHndKejqcQVbUK57oPzbkL+Osv4SgjVhiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VVhibnPe;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCA2E606A327
	for <linux-ext4@vger.kernel.org>; Fri, 11 Dec 2026 14:20:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCA2E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VVhibnPe
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b52896ae66so470282a91.1
        for <linux-ext4@vger.kernel.org>; Fri, 11 Dec 2026 06:20:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796998824; x=1797603624; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LV8XhJ1k8XaWGsbhXrPHRaD6eJmAuCbRV9DQBca3mmY=;
        b=VVhibnPetZE4YQcuwCPa/29Tl9wUX4PvwK9yllmck9Qz1IKIleSmCujkB69/nkKHc/
         WwJlEtYPwzmhUXTJ23k4YDv5kg6gKAgx7d/z6WPDsonmKtN+noD41PdQgCHMcEbCmm9p
         blkZdDYumgeYQehz5ZteB5WyPi+d2X2lT0ymDui3h8rjuXCmCndcGsJ1ZQnYvzAGLLee
         6yme/Qhaow35p2uc92YeRfh6jP6/BSo1EP9D9fwhlJlwnycwm1axFOj6fIz3zWtz/dmA
         mrssRYu/G/ELBKMJhRKPc25X+gjXkZi2EyeCooC1WXVFaeTroe4HPCASYNuiUi4B11h6
         7zIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998824; x=1797603624;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LV8XhJ1k8XaWGsbhXrPHRaD6eJmAuCbRV9DQBca3mmY=;
        b=J7RmfrQSS26Hc3FiuxeRl70/xrSx/lKO2KgKIIvUGySwvKfRK7C9FO73/35/ffSrXF
         NtnaaOtyL8wfuJoWh+rUZlq5SBR4rwVO8S60G+9R6KqqBUHaIuSdsYkuD3tpXAQsJ5Ug
         WPLWWTi6aJbk7dW2Jw0sJL0ESpMIMzzznlw7YFZ9xv9WnFwUddsWtI2L+7P3j9l/N49i
         SBI8nmKY/32OvIaH0sXPyoMuIP1TzvcMR2OkcoNnmpiYCgv0itwPBKz4WkYSf9WgW36u
         /IB5zbBQXltwZv+iNEJCjs0+9sxbM5Z18ZVn4ScERG0q+hLAdD9BGxeMoj8SinQwTGD0
         IJRw==
X-Gm-Message-State: AB4q+uGlpavWcfv0fsWB4xE+DbM8hRk2HhmQC585iNkteQolEVOhJ7y4
	Z7t5gWzRA7tIFnQ3LJyLiT35SSSXHi55eyliibO8L+EMj9dYOUP1YLcDSa7KwV3RpiM=
X-Gm-Gg: AZFdTZemdaaY59MbXRcWNAMCSxi+XE+OlHLJaqjSan9dSrpdrUejxZ9LUMdeHMyJ+Z0
	7aTiYCCd84IGsl/+Vy1POboqcpanzIEO3rOBXM+8jcCmaK8UmoDy1YVMhe7P+u4jIz2phQpBiaV
	alTXAhpBmd3lcEd+IWKAU7qwZvkZk+FYSAfM8aSCTbFJH7OdEGZOT9G/we3SGWyzHJCJqzGrqGD
	WdO3q2RcquP1Luf2XKGC3jAQ0OIqwoFNUXhAlgXoh5xHoYYOLc+lbli2runnBDepvli0mWiFJE8
	eYNttUlm5c1GlsGj8wQqgyJq0FiKEbf8awYHsLEVrTUDe3CmLpE1KQqFO9bxYdPYA748kvCoICi
	++M19sypfT30EyvIsKVqX/Tq+2GUQx6cQGsBm00RSzNKJp5sNgbxve/tbcQe2f/wOMzFHkhX889
	iw9F1J8TguC+7xJRoU/wP/xSRU5lxIUlicTTUuzbcVgEnWJu4tUMHMXcez555mG3Km+/EegiUIg
	fUi2PhuO80ZYK1Ag+1ayLIrMpR7JPgg3wA4MMvfYoyt/8LT8WJXcrzsOOB3At3Bi5n3jMNgL8X5
	s4rnHAl7mI7O/nEjVin4NRZzfxPzKUYHLF9S40NL7w==
X-Received: by 2002:a17:90b:2f8c:b0:3b8:a704:782d with SMTP id 98e67ed59e1d1-3b8ba801ca2mr2172885a91.34.1796998824110;
        Fri, 11 Dec 2026 06:20:24 -0800 (PST)
Received: from localhost.localdomain ([61.149.15.167])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf002b59sm3934077a91.4.2026.12.11.06.20.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:20:23 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: linux-ext4@vger.kernel.org
Cc: Theodore Ts'o <tytso@mit.edu>,
	Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Baokun Li <libaokun1@huawei.com>,
	hongao <hongao@uniontech.com>,
	Yifei Chu <yifeichu24@gmail.com>
Subject: [PATCH v3 1/3] ext4: export ext4_free_ext_path() for the kunit tests
Date: Fri, 11 Dec 2026 14:20:08 +0000
Message-Id: <20261211142010.720179-2-yifeichu24@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211142010.720179-1-yifeichu24@gmail.com>
References: <20261211142010.720179-1-yifeichu24@gmail.com>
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
