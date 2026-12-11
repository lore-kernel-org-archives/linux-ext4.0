Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975619;
	b=irsMmKB+g6PYXPP9PlH4YZNoluSV8L/AftfjuPaQI5bXgnHb3DZvNv7Szh72n/Z3uAFw
	 bZZclaZrUWbPi+04RKfTp+ScWyRR+jmkHTsApdYyKnHVYy5JyVYUtLwmPy6zFmuODKQZs
	 M+Lyt+pcUpLajAZX3cCPm2U6NlELfyTsktC626dpa6+0mo3wwKxjw+UGDLVWzbeaCatme
	 B0Jitmx1EE5KuHRH+9IWOYV1/W27Mwb2LTKMD2pK3I8q/e4gF6xYqj9OkW1nJU/p9eJ3+
	 SyGfXj4ZCLSWvN/zn7OGNtiSQYIfdn3i9YuyWGuTBWhhBNeUKIEyVxzm9V1kOK7WSzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=67001Ye+zhJKwg60KJD4mz5djvEWkSqQ5qPAyR3Dk3E=;
	b=XZUK0kETIqYoNoodP9e20YNTBTOUMKcNaIcT64RsrNQ60cRiaYCgn30iksfr81zAUxk0
	 4khaytMkmBC6tzebvM+s8cfJrwvm78DMiXaDXLtzh+69dR2ybuMv+kleahskJgZcWVl6/
	 jFDp8AeL+jUnemWUgfY+Kezz4xk+s+cY6Vba7ROPyVOiOxEOKfYo1eihTMwVI9FlFftH6
	 RlWTke7p6OOvqNRoKfiREcjlU+qm1Ki2s+mBYUONI9SEcWz7Y5zcDvak0MypAMQmChURt
	 RRxpeSRktWFGC7N46rbpYZLSfK7xMSlPsjJL6fOO48RFhcL/5gPgRQrlQMp7IK/hggQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0pt2BxPq;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEA82606A329
	for <linux-ext4@vger.kernel.org>; Fri, 11 Dec 2026 07:53:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEA82606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0pt2BxPq
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cde0daf3a2aso131965a12.3
        for <linux-ext4@vger.kernel.org>; Thu, 10 Dec 2026 23:53:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796975618; x=1797580418; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=67001Ye+zhJKwg60KJD4mz5djvEWkSqQ5qPAyR3Dk3E=;
        b=0pt2BxPqUpAkvjs4hr5/cehJFl0Bw0rf7Hqgt/7o3x8/xjqowlHpoqa2cQvFLspRNm
         dpTcC6yiRy19L55FcpMSBIsWODS4jpUJij3ifjykOR/PUQuWQRLLTTw6iKZzrO+2kQwP
         WqIFk1Dw98RqnRzw1szzEuFMHE+OqfQEteYqffprdQ0gvrJfS44ZjxIuDSXr2r+BWCZl
         Kxl+Pb5GxkTjeqMVnrwxiOssdpX1ovde2fqQxrdfz7sCv4Cg9ewsPTJKU8ArS9Ku3Dhp
         ERuiSwbFzkqpH6pcrjt0yJBxC6l46UNpE8Ksl+Dn8BU1DnX/w7JUNyaF6vgEFI5zc9rc
         lm2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975618; x=1797580418;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=67001Ye+zhJKwg60KJD4mz5djvEWkSqQ5qPAyR3Dk3E=;
        b=eeRijoS3zAtFDpE7KU31v1NnQU8UOY3/4XxB96ELCCDRrkxRsXr3lt52wXJkBawZ4c
         ZF2SW9hpaMnUEDJPda6rgzZMjjtYuVvLC0KV3wXQ7VZfOYUs8WgQP9hvum9mgqNReDqB
         CXHC6tRuKOxPfAWXjHARHTNDkz0JYxG3/YCG0ig/DCXxgHF15Lak4HPcfJnQkw7zCrB4
         s9d/B5WOUNLAafG2/OV+kwiLKbMG80BcGWIqxudP3iWteVc3DVpKiYsGaXtn0AbeXZEU
         u4GLS9I7xhjNAzR+ZmiuSNpulf2n2DpJhx9iaV2Ef2fpxj4W8CKj5xJrnD+rzUDUAR5p
         NCsw==
X-Forwarded-Encrypted: i=1; AL+hErEe3OKCTmc4slyT2SH72v9v/Vd1d0bg+PH07I2EDXKWb96VuFHLStU1WuKm6D1LTxWLem/5ALq/R3qT@vger.kernel.org
X-Gm-Message-State: AB4q+uEYR4J3BIeyc0ipqWB9PSL+z9JtiV9W51UCqWZSk5KUcfdX8K01
	wir4fqGrS/xmWkWNWQ1NBxvF8q2qUu9tFM5YD//0YSCbQHPvn0Oj+Z/p
X-Gm-Gg: AZFdTZf+xVpfK8xOgAKhMzHIiB2iMEPq+ztRbi/9GD09iE55AcPfJRiAjiMWKsrEtFd
	pVtAA2jQb5a/zhwCf7sa0gKl+VZNJAi4xGaiPCAqiKaDTmLeJDUgL6UN9HBJaAElO5ZruZQAAC8
	sg+V5YpQxJWHkRcpFZ3pdISOfvdLwFjXzFypAWZEIMaWWG9QtT68DkvrMQCmBQkk3jVY6fd08aU
	LCxYeiSR7D49DN68dDPK2i1apGo2+eGIXw7dXAs3l41UZwyNDEks4zVMPY7/P3Tjce9Ba/nmecR
	IfeOEyD2H6GHcjT7lB8KnQxPxtDMOGNv7X6bPUf5QiadwD7BRcHE35YoihbfjqhzB+xmfLbp1ni
	ntBvdHaMROtTelcjlAuKFHXCUKkcdSBvL9Dne6jHN65i16TIKoSXIbnawq1fBlXXZnqn7Sv7Rnv
	OEnraoyljdtjoFTxxfP7PrB6Ed/kT79hoy5kH34RS5ikw9EWX2CMCMWCNAfv1zAPA4LwSfVT8Pq
	xLM8sPhvjqOrGI/+8kjd5FLoUDkS5k3AfYkGt1ztNfqxINenUe1n/YCvt6xvujhinRrgZBe69Vb
	A1bBD2mllAxyfGgawlQQc5qrZAfcZSgr3vLb5sJ+9c5XGht/RZQ1jrVu8xvonlqF44q7Tb2QLf7
	fsrgK3bUf5qggYhX2m18=
X-Received: by 2002:a17:90b:3b8a:b0:3b4:f648:c41a with SMTP id 98e67ed59e1d1-3b8ba82bf00mr1339954a91.46.1796975617937;
        Thu, 10 Dec 2026 23:53:37 -0800 (PST)
Received: from [100.81.10.186] ([61.213.176.58])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d8c3csm2211436a91.10.2026.12.10.23.53.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 23:53:37 -0800 (PST)
Message-ID: <f40d4a55-261c-4ac7-91a2-3253094c4970@gmail.com>
Date: Fri, 11 Dec 2026 15:53:35 +0800
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: RESEND: Implementation plan for a dedicated block cache for ext4
To: Theodore Tso <tytso@mit.edu>, linux-ext4@vger.kernel.org
References: <axq8kK3EtMiOcS8o@mit.edu>
From: Julian Sun <sunjunchao2870@gmail.com>
In-Reply-To: <axq8kK3EtMiOcS8o@mit.edu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 10:56 PM, Theodore Tso wrote:
> Hi all,
> 
> I sent this out right before Thanksgiving in the US.  I suspect that
> between the upcoming and the flood of AI slop security vulnerability
> and syzbot fixes, this got lost in the noise.
> 
> I would really appreciate on the question of whether supporting legacy
> tune2fs which write directly to the superblock is worth adding to the
> plan in section 7.
> 
> Thanks,
> 
> 					- Ted
> 					

Hi Ted,

Not on the legacy tune2fs question in section 7, just one quick
comment on section 3.2 (jbuf_superblock / jc_mapping):

Since jc_mapping caches shared filesystem metadata, should we set
AS_KERNEL_FILE on it at creation time (and probably drop SB_I_CGROUPWB
from jbuf_superblock) so these pages are charged to root_mem_cgroup
rather than whichever individual user memcg happens to access them?

For context, there is a patch (reviewed by Jan) doing the same for
bdev->bd_mapping [1], and setting AS_KERNEL_FILE directly on the
private jc_mapping would be even cleaner.

[1]: https://lore.kernel.org/linux-fsdevel/20261008130747.2868338-1-sunjunchao@bytedance.com/


Thanks,
-- 
Julian Sun
