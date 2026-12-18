Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617410;
	b=jUZJ9b4yyWWbQeIvPnWZAn4sVMGEz5bc44ss3cL96UM4PQwqc41f8+WqssppTSxYw/Az
	 RBr1kYJOhiWLm6fyvXMVsAR+NmVbGvgN3xGYMP0aiyE/URSKXaXdM1G/gt1S21l8mPv1x
	 5l+52+WddyyJHBLsA7dWdLCdnjFEfAFf/HZ3YpztnuGUUZCqrKQyqPk56C01LTC5INUbQ
	 khdwW9nqAbFI00AylbEuSdgz8QNbh2l6lD0r+Q+7RNfyBhXQZUl/aYX7t1uA4x4008goJ
	 gBM1IfkZKsvo2u7gsKz3hDhLsBixJRhKVggtlSFjxlXLeUVbgOICEGVXv7G9bwGrHNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gjHliXluKHeu9/fKtjTJ3j6ywKneC0gjfYjkDPIfCxE=;
	b=IkCqVYT0xVFCn9aUyEF7GvvXv9Of/ruIBMZu/u82iOH0covOtK0qEBbciJAVTyiGATYs
	 U3kxGD1u/2vdVOFbTuz9BQ/k21Jiq0b0iQzuOmSgNuwJdmJRZRfb7Jz41ypeOVADhHdXg
	 HyPwxY3o7GTkgqbdhbbPa+tT4v3ONUVPaamSosBJnGyj7d8lcc6FU8latH2P4UhsteAAU
	 QQwNx7M1a847aKoM2rgI+MFQ/t0uxRS2fjjJFko/AmTQXFaFTbNM8ccUz2uhWtPCmGhHw
	 l+scU0+ccXAumNxiWcerajHOpIu8/p5uRPpc7okcZknn/laofTRhRKVGYaGQFweHp1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H1y3LrQn;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B01F6606A685
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 18:10:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B01F6606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H1y3LrQn
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94a7badcc59so212403385a.2
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 10:10:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617409; x=1798222209; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gjHliXluKHeu9/fKtjTJ3j6ywKneC0gjfYjkDPIfCxE=;
        b=H1y3LrQnB1CAFATIkiqhohgSRFH7aQTx0W9AO78uRZVQ3NUNRmPd0rYAX+aG3hVe7R
         Ke+9CHiqtT0CF2sq8wrSWWO3MyVokr9w43KQ5ukjWn1BkRBQ+d58/g2pFqzKLppjQV11
         i0G8EVsZ3asyyc35vvVbubHWnaTmOnh9JM0d0DkDf2Hq7xpkZ7WfJgfgFYpmEzc1LEnP
         CThNyczhbey839xS6070YiTGD1oB/gleo4rctI/wzuM8Z77bdmay/w3ARov9GEDq65+7
         ADyCVw7Zklxo1mu5kGibD/sqBqqDV6rSUNU0Y+DqVUo6VFZZ/U/7GoAmIA3Zq8NSMoTq
         eDrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617409; x=1798222209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gjHliXluKHeu9/fKtjTJ3j6ywKneC0gjfYjkDPIfCxE=;
        b=bb51Inf5IH0/pYhZMDlaLDX6x43tegJfetsqRbbtnyoK0S4B/mX0E1Om6NVTxdk7/h
         /cFQfmalgsXrp7vCtEy7UQzyR7XB7g+5KwHfiOpi49LNUR83qdF2kdrhrbnVCTxAL4g+
         4gjwjb2bBWIbdg15cphNDFudNbE5bEfne25nt7ycKShbfKWLBefZDctIAVxUhcaDhZN1
         DsDwQ0BmmYsTLIcSEgfaimagPeW09H6Lf6HSMelMoa7tHlqO++314MBFdSnwDYWpxhoB
         JklSEfWS9RE28lxISlVVDhqQW3GZWVWtPFrki7FotSDalU2Bb7Fa6UNH4CXfR0+xN4+f
         /CQw==
X-Forwarded-Encrypted: i=1; AL+hErEhqsqCx9N5wiWDJbhvIUBMjlYIjCFypl9JxwT/YTWa8kVvI+xLsQTl4Wt39CL5+OWvHQl9Tyzxz00D@vger.kernel.org
X-Gm-Message-State: AB4q+uF1CUYYfRzA8IA51scKQe9f2tnGc/pHMin25DNT1Zis2A0R38pF
	mZ/2SlNv8OlZLovzGBADLEuc7b8ZdUvz5gcS/hHAIFdAyg2TEqCw5+GL
X-Gm-Gg: AZFdTZekgJOiLkNoBKJODQXQIvgvNiW90UTboCo/IL8P8eBU1xSSZI3NU5/6n1lDvKS
	59MjzrSk1CbeSqSu9Jqt8iTUW+z31ik+toqX6wehzQibS5m9d3otPKo1doB6+5wnKEKYvDVpVkN
	Z5kAudyrbxXlr7HV2VFD2VoN1Qr9IX5pwZSm9PXmbRvUktuHlN1AZlp/Vk2j0zjt4CqDjD7hk7O
	tbp6NUEsem1g3H17i7jzAjChVU1zr0NU/Nn0L+h704PvcOCDt6i928wEishTeT3yNBnrCCm6WxO
	Bh0l2fPZ6A8OBw+ALMAd1+iL7MufudV7A5xaLrNi6+NC7Cx1Z1C5dns8kOESq0RgbNYkiz+1ZNL
	3E6QeBgC2AiVHNn9YF0Htgpm7DOZEnrFYUjWI+gaNxkqV4+QR/O6l/Xi3MAG1W7ZFBNfi02+Grm
	gACbeWOhTqDCttk1LU9r291faxWg95JD72XI+v8Nr/GCHLAjQZKMrooNakFIpeSYw4yrQzUbb3M
	qYTgCNb8VuAZUgSoLdzRcl1EG1eJarHQh2UEVqA3mCGI53lnUifcpC9y9YIZNLZAOQZA16XJIKR
	M1MTzfr9gy+Jzqh30SlHzVpKr8vE4mbr/QY4aoiWLxuLb7Bb5GvhRwV4yyiReqhOuyPYws0rINs
	bdAON1hfu1rpV5nqGYCzy1P3ViA==
X-Received: by 2002:a05:620a:a90c:b0:94a:8f4c:7d97 with SMTP id af79cd13be357-94f12e8bb3emr847511785a.51.1797617408730;
        Fri, 18 Dec 2026 10:10:08 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357fa986sm76541246d6.18.2026.12.18.10.10.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:10:08 -0800 (PST)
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
Subject: [PATCH 6/6] fs: fix 32-bit truncation of directory page count
Date: Fri, 18 Dec 2026 21:09:46 +0300
Message-ID: <20261218180946.77-7-ndokutovich@gmail.com>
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
qnx6 last_entry()/qnx6_readdir(), and prevent ext2 directory growth past
its 32-bit on-disk size, so that those paths are correct end to end when
dir_pages() starts returning the real page count.  Keep the patches
together for stable backports so that this patch never exposes those
shifts.

At the 32-bit MAX_LFS_FILESIZE limit, the rounded page count still fits
in unsigned long.

Perform the arithmetic and shift in 64 bits before converting the result
to unsigned long.

Fixes: b57c2cb9ea1a ("pagemap.h: move dir_pages() over there")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 include/linux/pagemap.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/linux/pagemap.h b/include/linux/pagemap.h
index 73af18a37367..76e826cfcbe4 100644
--- a/include/linux/pagemap.h
+++ b/include/linux/pagemap.h
@@ -1632,8 +1632,8 @@ static inline size_t readahead_batch_length(const struct readahead_control *rac)
 
 static inline unsigned long dir_pages(const struct inode *inode)
 {
-	return (unsigned long)(inode->i_size + PAGE_SIZE - 1) >>
-			       PAGE_SHIFT;
+	return (unsigned long)(((u64)inode->i_size + PAGE_SIZE - 1) >>
+			       PAGE_SHIFT);
 }
 
 /**
-- 
2.43.0

