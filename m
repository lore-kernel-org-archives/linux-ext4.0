Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315712;
	b=diIu49odyQBPiQ/WVp9J5jwcKaHBM4bDGhFthDiPiAYaH2RrxYPo+x/iSe7SwBUZBDxm
	 xV41QLXsu57fNocOkzFjoVQOjuc3X6uaBIAKlHEakIofL+yKFlU1W+j/livtC8DaPATUr
	 9nGcpnmLxic7O3QJ734afoR1Fin0Ct8X8msolVGvwqgGdn47Qhma7odJ7gkHNZKl6c0Fg
	 sgtvqbFUgcry/zesESijl3ulaIjjxEV7mkOKfElTM1CuXR5XW9TF1TvXHv/3/0ZsO6VQk
	 9SoeAZ5HEkIfWtmkiy1dokABIC4vyctPVJLw8hWIIw9+5t/qWONEbJKxNw7CfyRGn1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315712;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=EdW3nRzMBj495pypdd+UtQxB9gfc0dat0oaBdr7VZBY=;
	b=G4w7hyPCT2WLY3dDaaDuRy/Dxp9XC/ybQUsIR4b+3bj1l3thx4VX2DdSdg0/ljV+2xf7
	 MShF3Jsn2JaeSC9XX/ppsKqFS7Y49D8dgOuv0Lh2pvsrVhx6+k3Dq8gz5txoqQkwRkm5e
	 593wFn0EOShEc1sgy26dQqsGSymxPBgHyR1pK8OEFWkhtGKQeW77g6vUcsnf/AIPP1xXO
	 s400a2RaVA+vJVLbXR0P048xOjDOa2zewNC9VHcUV3As9GntbE3yy9V6MAP53qDskJB5A
	 I1F6GB1Jo10mdEYg50w4vSQPqrm7KZl4VQHLVHPpK2rTtk4141T4hxr8e/IiNy8hV+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KN1Ge6es;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B4D0606A32C
	for <linux-ext4@vger.kernel.org>; Thu,  3 Dec 2026 16:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B4D0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KN1Ge6es
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5bbedcdbeso5136197c88.0
        for <linux-ext4@vger.kernel.org>; Thu, 03 Dec 2026 08:35:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796315712; x=1796920512; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EdW3nRzMBj495pypdd+UtQxB9gfc0dat0oaBdr7VZBY=;
        b=KN1Ge6es2c3h4aQRdaRomxcgLyE4NAXRqdJ3+OZ3BdktJgZ7R6a2fUvutwTxFFza54
         HoHTje+EU9f0wkaZ7b4UrsFu3trVoUHubI5rf8BGm5YwdQ1NZh2QtNLzHscmslUFeWTy
         jjfS4MtcHFhS5DjYar0Xfg3YJcVgN7zKR69ykf1E1EtnT/flC0lkakEnJmTcHWQCY/wz
         ueM1cIfS4idKFXkowcMLjeeEDLkbX8x9KMrwvB/hZ6Jbop5J+Y9y8N0Jfo2VUcKAGghZ
         ntEXKXjVBgTaemd5ViarSF/X6D5A3JkcpMaAd4J8m+7e3q7AukL5FCZOXloQZ6yKEHL7
         3v7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315712; x=1796920512;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EdW3nRzMBj495pypdd+UtQxB9gfc0dat0oaBdr7VZBY=;
        b=SdboEOZf3MFzujVPO+4ALH1gAIphPgDd8dPQD2Cw6jjirOk/nz+M8r4rPCub84dlgp
         TjNBeK6wO+i78YOe0ekGfHWPNEv+qfRpbp0IAmEe94IArlU/C22TiDN11M+YwMo32Q4T
         V9ApykYbZIUsqTlck0O9dySEEvdWROMzhUVa9jsxDcIqImpFhDpKel0bmxuWKnYZeEOy
         662Jh8wBKvwEH3/dEx9mGha5TvnqgkpIRLj+tJLISrGK0THlDWBURDKbHPIyFHAN95pZ
         iGut8YjfO81xkovfen0PVkK1OdejeyRIf0lLe4cqJRykkpnO4ElEIZznk8FZtPfZuU4I
         J9rw==
X-Forwarded-Encrypted: i=1; AL+hErHgovUKIBVaekVBHW2Va21Czj+mv7IZY2omQIs81CeHcAyqBgzElR6f0GXKY9quteKJaPnJP6jhDS8E@vger.kernel.org
X-Gm-Message-State: APuU4Z/KKfoS9E0NKA+onEb10JAy49IIJKD6kKqqts9PswaIpdMnNhYi
	KeT/bs90WyqmQp7BrTTB6Yblkk0o6s0pAb2V+2oUfuUA5he0ga1nD2Tm
X-Gm-Gg: AZFdTZcMH/C096M8BVxpkmhU6jeEX5qz9JfECfrcbj42LbcfsnwuI+PWHQruKenAzik
	BvE7jBNRb1k6Z9AydhVWAGEE3PDpMPi2VEeZORAxwh0k69Qy3kvKuZ9RdFkeOwOoJjmxBIrTXwD
	TGkGeWldnlW/Ayy7pTZ3+bbtqVcH6Uv80FI1tQf1DtXIw/+89yYzfNKCLuFExNtiSCUjqUyrKvb
	DYyYkGfLd/DGqW1AQ789Vo9JWosnQXgX9L3LcaWvKg0tR/fizYZtOq//6pCeDmCSIGNsMygdmba
	3BbFXi/cXGeN4RpnfzWLe92z2/pc7AJgZBy34Y9u8nZtXaBSXKGMUanlZN5sjDWX8vAMea4ltCf
	OH/0aQzHnVCL6kS+Mc/ZFhdgdO/wAr7/s5/nHkzkfow4ruYb7f4HprGb42XsSKGiAKBnpktK9hP
	LfR5fjooQbLm7gQTj5ooo52ZpcPaQbhStFD8yZdvqw3z5kG5aMR0XW4ZWMq7LE9hFIiQupNmi+M
	GkQb9wPQ7IVdFQZnnYe+/5IphaGFgqMXclgFQGTNX+JWxX4sKJnnQQdwc7IOkSWJ/QPqShigwNy
	y25B9OAz8+9HMN0V
X-Received: by 2002:a05:7022:3f01:b0:160:90a3:ca8c with SMTP id a92af1059eb24-1b55689f73amr49738080c88.7.1796315711417;
        Thu, 03 Dec 2026 08:35:11 -0800 (PST)
Received: from [172.21.0.2] (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b59d8c0cafsm49706915c88.7.2026.12.03.08.35.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:35:10 -0800 (PST)
Date: Thu, 03 Dec 2026 08:35:10 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
To: Theodore Ts'o <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>
Cc: Jan Kara <jack@suse.cz>, Baokun Li <libaokun@linux.alibaba.com>,
 Ojaswin Mujoo <ojaswin@linux.ibm.com>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Zhang Yi <yi.zhang@huawei.com>, linux-ext4@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [BUG] ext4: ext4_htree_fill_tree() reads '..' outside the dx root
 block when '.' has a bad rec_len
In-Reply-To: <179485814813.2717208.11773019866458970526@gmail.com>
References: <179485814813.2717208.11773019866458970526@gmail.com>
Message-ID: <179607220160.564813.1157455530957726584@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Ted, Andreas,

Gentle ping on this report. ext4_htree_fill_tree() is unchanged in v7.4-rc5, so the read outside the dx root
block is still there. I am happy to test a fix or to send
more details if that helps.

Thanks,
Kyuwon
