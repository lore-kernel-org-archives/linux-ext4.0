Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654204;
	b=pLzU8nLbWfCUltmKqfCjBT0KH/jEIsSC+uNtxzt8Q8pPuzDZKfsswbigp0AZFYfXy39Y
	 a1Fzozo1Ag61msJAVURqapgXNx1ONldoKwEjjNzgwowt9ZKRNyxwhvvTBrsYlu2+czXsU
	 MJhdVQgBB6HKvahPmDz+qQaJNBbnEupFVb2mwmeraKWDy1unz/BwramQxPp/PLj1Fz+oj
	 C0yJ94ji0fBI0//iBIeDokT2ZYYGijqSRNBo5dzvVlUhtZH52aRdL0Or7D8EVqR48aNGA
	 df61jnvKU8LmW5s/ZDCJ3PQqwxq2PtX9Bn2Fghla3E5HJfm4WLqni14YxXJUgmdqD3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bDSqqdLFKiCnvZTarJhPSyGTzjxDdPOE9LcHSxfgEaY=;
	b=gpZPrpIn2CUjgAy06ipg56mFwTfxrLmivCVPJgFb2FrKmHFQBeAeEvGbT8IlpIM2z4yF
	 Xv6w/yFaoyklSUD9ACXo97mqWch7br5qpSOC9VUmRAHP0/3xhiWdBWAnRqFqqeBEToJUU
	 s5Z8BKIe2CP6999tz7WMPb3ZSlC4KjbZ7yH/+W0As6Mf0Hcj4y1u5SCy8weNm2PjA9yXu
	 Ir7R951qsmRnfGYiFDJFz2jiNNLAjFrRbQuVjD0IjrwDgbba9I/1LgEehxEQikEX7Ee0z
	 7MUuPFIcT4EaaGic3cFX9EfGTiL7fCdSHLOCYrNwq/+C8ZGEs3siHtqZzGyilzP+IQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b="T/9xXm14";
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4687F606A32F
	for <linux-ext4@vger.kernel.org>; Sat, 19 Dec 2026 04:23:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4687F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=T/9xXm14
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b9b4c43f12so78011a91.1
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 20:23:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797654202; x=1798259002; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bDSqqdLFKiCnvZTarJhPSyGTzjxDdPOE9LcHSxfgEaY=;
        b=T/9xXm14mLiqshQAwRgaJYFTqHgMqbqJlqROwGMZRvao5W6SznL+3vCS0OnAprMvNw
         XulPO+vNlNS/ZUvZUKpdHmliBVO8ztJWEpZQ5Qop/E00D0gFfZTR/zc7tYdL2VO4dobU
         eGLIfQwpJTKllC/qcgu4n7ccVviOfqBDVtR4HMKFaAUs947sEgK3VWB4Cqdb4bgy0s+Q
         vZLv8KSn2vCX0jPLQohrmZdjOZhyz7BpkUHLIAKuXq+e8No7y43V62bHkPeGgqYZCvkw
         G4MGi2CClCu4QV/gE7+uVgV07a+rd1L8RM4bWKDykhia0cX4PkVII0z75E22sMy6joWD
         C/OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797654202; x=1798259002;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bDSqqdLFKiCnvZTarJhPSyGTzjxDdPOE9LcHSxfgEaY=;
        b=VfdDNMR+GLJbNX1EoIdO1YiFdq/IhBTfFQrxUKUBxMC9NDheCIOxVBxqacylwtRCLm
         5VxBIsfX44hN+ICvb/W8UNEt2h0nwlcmzjZhtmCL9gX0StbFTJErxQe/yHyLufs0mao+
         jjVz8PxuDuQVnyYuxmY4YjtLl2cdhY3euTF/mnqFbdYTKW4iaO1KjL20Xv6Q73NM9EoG
         BMGGbd75/HYnjAwBpfqGHBE7neg9N9n8fVv1gD+o233QHuMWYoDLOYWVd/41LkK9InI3
         zBwJjOsFMFJWI7DN3jg030kfP6RTp1iT8OFSTT+PoFyvcDUJbgu98eONr6wOGhNIrf1r
         ISkw==
X-Gm-Message-State: AB4q+uHrOlPKlhngpDMUu2fGGoa3dDYCW9R/f4/yYM+4L8l5KsjdGCmg
	DQ4C9NA3ZHYXCvRqixLX2xsahpeFAfjaZtT0qO4mltYsMTwMd1r/Pt2vd/jQ8ODHm/CGZwdwWhH
	A4aLPZim1BQ==
X-Gm-Gg: AZFdTZcdciJiST2L/3T/O34NAeBwo76vTWCDCTFJf+Uy1/8AY0nBEdW0ujQRw+f0u+a
	fqnjvnwrc6gImadIoKrSugvxopcRP4fD/pmFQu+8J6h/YwSR+aRuO5AyeSfOKalb6+QaQGFTvjG
	h30SM9Emz8jtdAFOQpeskukxE5gULMDugN3GwWYHMdv+kQX+G4aQO/3WKiXpPWXCz2B02r658DC
	p/NPBrPigGUgbztT3/Q8ED15hwlo0Gh38k9UpEKPesdm8v/sDgRKVLzWahtChmAw7pb/2jqkcvL
	DSaDvWhDvRTJ3aAgfLC9Wimw9b+FYokCOvaLFFoD9pDFTyi5Fgzh1aqQWwH+E+abh1aYP+nfpjc
	oZ+Xa2ReYjZhqqPjDHnBhzZC4MYE6PvTfXHiD1TERy9VzyEzcmUSiTnADoCPjHaNRN27aGldY9e
	38TAO6hKpmtmQYaH8I79R04ZIpXaRHqb78p2+2RxPYEPLEWj0P6R9N7DdwY9BSvErpMjEwv7o3T
	uL3wk8IZghZP8UvpF9A3xhZlC4WGaKpZeuvu7Xceexd5ReOxLLTtgyoVJ7cAaPvPGspdVxmOlYI
	zRD6Vm/vk9SGmUjd2Lj5MlrwoBirSFP8y/x6o0Jdl5Ic+xyMPk4lqH3iOPK6nYEoD4A57LeMHw=
	=
X-Received: by 2002:a17:90b:52c3:b0:3b8:b65e:264b with SMTP id 98e67ed59e1d1-3b9b696fd4fmr405484a91.55.1797654202342;
        Fri, 18 Dec 2026 20:23:22 -0800 (PST)
Received: from localhost ([180.164.34.93])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b9a6b5c35esm1968314a91.15.2026.12.18.20.23.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:23:22 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: linux-ext4@vger.kernel.org
Cc: yi.zhang@huawei.com,
	ritesh.list@gmail.com,
	ojaswin@linux.ibm.com,
	jack@suse.cz,
	libaokun@linux.alibaba.com,
	adilger.kernel@dilger.ca,
	tytso@mit.edu,
	Julian Sun <sunjunchao@bytedance.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/3] iomap: check ret < 0 before comparing with rlen in iomap_writeback_range()
Date: Sat, 19 Dec 2026 12:23:06 +0800
Message-ID: <20261219042308.106000-2-sunjunchao@bytedance.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261219042308.106000-1-sunjunchao@bytedance.com>
References: <20261219042308.106000-1-sunjunchao@bytedance.com>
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

In iomap_writeback_range(), ret has type ssize_t while rlen has type u32.
Currently, WARN_ON_ONCE(ret == 0 || ret > rlen) is evaluated before
checking ret < 0.

On 32-bit architectures where ssize_t is 32-bit signed, a negative error
returned by ->writeback_range() (such as -EIO on filesystem shutdown or
-ENOMEM) is promoted to u32 in ret > rlen, making the comparison true.
This spuriously triggers WARN_ON_ONCE(), renders the subsequent
"if (ret < 0) return ret;" unreachable, and overwrites errors such as
-ENOMEM with -EIO.

Check ret < 0 before validating the positive return length against rlen.

Fixes: fb7399cf2d0b ("iomap: refactor the writeback interface")
Cc: stable@vger.kernel.org
Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
Reviewed-by: Jan Kara <jack@suse.cz>
---
 fs/iomap/buffered-io.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
index 5d789655b860..9e72ab9d56a1 100644
--- a/fs/iomap/buffered-io.c
+++ b/fs/iomap/buffered-io.c
@@ -1926,10 +1926,10 @@ static int iomap_writeback_range(struct iomap_writepage_ctx *wpc,
 		ssize_t ret;
 
 		ret = wpc->ops->writeback_range(wpc, folio, pos, rlen, end_pos);
-		if (WARN_ON_ONCE(ret == 0 || ret > rlen))
-			return -EIO;
 		if (ret < 0)
 			return ret;
+		if (WARN_ON_ONCE(ret == 0 || ret > rlen))
+			return -EIO;
 		rlen -= ret;
 		pos += ret;
 
-- 
2.47.3

