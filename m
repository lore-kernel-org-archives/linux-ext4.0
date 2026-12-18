Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585621;
	b=OXflZIpqTCMeUVMUUS1MYnBfqhOzpbUL2uOm86f5Vzpkm3G3Z3hCHAjzUougrLbmXH8e
	 kKAFxu+A3G3AnpCJ1TWD023LDBdopD66iqDU8+1WiIQeRB5VdJKbf3RyLBXXjMtawfcx5
	 touKcvIYvZ+EuVkWsksavrL0puC1dV7sfLOjvAtsSDJYK/jiFGYqE+qHLqs39mzQ8k1Y+
	 ePsA7ekisOiuL0iR29ZC14PZKK9cZmeYHJFFVESFCAK9AVWvs1IKlgZo18RFFPa6C4taX
	 cFt4lk6eJWILTAn4fEV+s/FxXJvv7je8g4marAdQjJ5nQVpoR40r+OxYQ7Rbe1jxvBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:From:
	 To:Cc:Subject:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=hRFsIiU/RBhC15Y9cwFbB8A+QsHGXOuYWVfFHduylJ8=;
	b=yW7TdiHzQvb86HXyTtM2FTxHIcS7YbuOICT6M7AJd0jXq1I7dzA6CY20JsshXiOS8cW0
	 iaJ1k4n2Y2pn4kFRRDG3mvk//1g8uLoaCKgRewUDxTvGP4ntPWGVz3hzYLQM3k//c+Rne
	 zMQesQqCXGO4dJnn1dVXhBDpKd89TraeF2TRUQzBqDKoepLy1joN19TsokTGXEma/aBC0
	 iMZgct6dMqU05bfziqbM9/SzEJ1/dZop87rpvUAikTemUPuCJFVVc9e/wnRoaJdsqCsb4
	 jXqbg4K3QcOauXnedoOHR1sqO+AxXyToMaVrv3yGCJwYVYTqQmD0vaaM29EBQZ7ez0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mtvFO1fe;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C87E7606A32D
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 09:20:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C87E7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mtvFO1fe
Received: by mail-pj2-f8.google.com with SMTP id 98e67ed59e1d1-3b997ce4123so155404a91.1
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 01:20:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797585620; x=1798190420; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hRFsIiU/RBhC15Y9cwFbB8A+QsHGXOuYWVfFHduylJ8=;
        b=mtvFO1fe+sqxcj/F8p7xwK6zaZoqwaamryQsVO5BZxJGTNf1TkUnUBC6w3srpiBuir
         MHQWJvgLOKCpHH6ifgTyoBifl82Tdv5yZ2JXEoDRrqL2gmm8INIigFKnEAvV9hKfCq5h
         2qEueVyzwzSduPGnxOapWJr9uwNe77tlMies8VjweUky3ekNBzgowj+khK2mBt2V8+VC
         9jNQWO5de5AG54x5J3262pl7xrCvQa+Nog1eQLfPp7Xv7Rwz4cgYcj4DtVaW97xNU3kb
         fKfTPrcg9IUhj0hh0s3kBFt/AYMfHb4KQh7a6+H0t5V7C5nETWkK+yn2s1fx0mQLduOQ
         mnAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585620; x=1798190420;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hRFsIiU/RBhC15Y9cwFbB8A+QsHGXOuYWVfFHduylJ8=;
        b=gt2EEbTPoZZkKjMWDfrpcg5kiccunQpY+9UjzGf2jcsfKP/Pyd1irJfR213xHIalmV
         FDdhsiiwb0v4Hz/VomxPDdIqqRx2O/tyOaxkvA7cY+Z6+8lccHr+HNnGm5bVx5gMJpjH
         QAtfQdkumQF8Wqjqxnt+7YqzQObsU7/KTbiWqRoyJNz5lz6VVRnA9MEpD6AhZpu2Fn5T
         JSI+AwTat3y2nubMz0+kCQzJqWnhFszKPWaQF/mMXDILC/cwn6NNO2QyFsgqm7WATVBa
         LEuBYEPlpDDsKaSvcKkACO1FEPKAmXHQR31H3Nswtuejl7kI+ABcIBOdItzU7iI8p8+M
         rE3g==
X-Gm-Message-State: AB4q+uE5bY5Xa1yj64w0Cf2vW0FrHgCVBAgqXG3GyZPXIitwJnqNMs/2
	YU08H2IbMNpV9wi8jbziBFId7yvOCRpKplAqouBpAsofuP6YkUYeTQYJ
X-Gm-Gg: AZFdTZdk5eaPPDiSrT1v8yLdvY9TpziWgXSOox+1ljxL22oulpm034H7QsTtrZ3XUyW
	SgnM9ofwWfWYiz0lj68/W/b5bejSZYxhkNuAxGcdiQFHFL63rW78vft+Zh0U8U7x8swAG3IZYf3
	6V+CgG6BjjvFd5A0AqPkeb9tvd0dN+2nSnODunTkh2j995+yFtX+baKPh28MrOPdwVCfahp3sHg
	dCwVTY1KNY0wzMfKtg8BPrA0DSbsaCdYXiJJXr8H5XNzgI0KtxbKgCJDHNazyjIpxBw+exMExI7
	dDkYeY2er/R3C8/wzwEny6aPFfMwd4MJPA5DKx7pMjA9pEmTJ2/mTjMrKLpg6D+JjqpDERmWAwq
	zQ4QwsP9HXY86bBiLqck7VgwQKpV/DKeKqt8SmkGRoJY0pM6JM1Fq/zvMizVguF82OWr8IrFV82
	k+kY9SG1cJOBcDwU7jtvFWWQVpNkSan3+aDfMSkamhVEZgAN+xIay9+nZdbpPAmrPw+CTOBxiUw
	OjM2wsoV+kD0qHZ3DW/a/hi5FbKXka2F17OdCPtHghxAdiHz2eOcw6ITuGsggs3Us3KVWbqBol3
	kOhletb9UriUu9OXhRd4Og==
X-Received: by 2002:a17:90b:224a:b0:3b9:7d36:bade with SMTP id 98e67ed59e1d1-3b97d36bb5fmr2681216a91.2.1797585620003;
        Fri, 18 Dec 2026 01:20:20 -0800 (PST)
Received: from [127.0.1.1] ([61.149.15.167])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d79cdsm20762998a91.4.2026.12.18.01.20.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:20:19 -0800 (PST)
Message-ID: <6b24fad3.59d373f3.12306b.a5eb@mx.google.com>
Date: Fri, 18 Dec 2026 01:20:19 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: Ojaswin Mujoo <ojaswin@linux.ibm.com>
Cc: linux-ext4@vger.kernel.org, Theodore Ts'o <tytso@mit.edu>,
 Jan Kara <jack@suse.cz>, Zhang Yi <yi.zhang@huawei.com>,
 Baokun Li <libaokun1@huawei.com>, hongao <hongao@uniontech.com>
Subject: Re: [PATCH v7] ext4: don't lose the split error when restoring the
 extent length
In-Reply-To:
 <ayTUCqaYeEOAfrcf@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
References: <20261218012016.1086664-1-yifeichu24@gmail.com>
 <ayTUCqaYeEOAfrcf@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Ojaswin,

Thanks for the Reviewed-by, and sorry for the churn — I'll run kunit and
fstests -g quick before reposting, wait for review feedback, and add your
tag in the next version.

Thanks,
Yifei
