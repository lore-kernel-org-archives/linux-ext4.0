Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858522;
	b=OFh5xkaD2NAx7FEBmFQSNVzhrKYN2isGXB4dyEZaDPqLJ8SbomZts/s21AGvEMT+L6oq
	 r+4sHOZ5uWWvUlFOz1zYLLtcesh4Beir/xJi19jgqivWhsJGMDqSMk4+2puHfKDgAPuQR
	 Q+8qvRIF5gWGB6+Go9MXiBc6f0BFAyc0p+IPYcnrKKukUvsbjJrgjLI9SNhZz0Z0HcwFw
	 2+UeoXv2Vsh/5S9trUqdnj3o28JYTKogqS43AihPEdNpeTbmxa6tPjJepuh9kOFyFsH+n
	 ccYmko3FPCcgh3/K8d2sbDko8cN4QGokeD4PiWc5BRL2CZzzXRvMVxaTw4L5SicVusA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=zSGNULJ2/NRJTpTVYtuXPQCezB9MDLEYs/byvdCu9JY=;
	b=g1KUOT4SVkBgstIn+DboVPUdmKAwnjr401s5gHmxQTgNf4WAJQxkq5Q/IdbpECNgKMSD
	 Nx2aEGMPT7FX2rnJwhDVOGCnApLUUHY2KWkFFDDWndpy1sq+jvjM3OvCG46UBs5xDyRWK
	 OrqkEEKTk7D587g2vm20uWHvsyyqE+h4xR/uYuyxGIJipeVIAV3ZdsevgLkFqwuiY38c4
	 5csZwa5iLKSoO46zGbAaFsLbdHHnJa0pxrxxztfkuBSr8Q/qsGNDfA+HPk4nD5iDeAQCB
	 j1RjR8x9dNd4F6gmyz5Y3hfaChrBehZG8Aww5EQRWMhOXUNKt6B/UqFRpiJlZoXhwzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=YCgtZABJ;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C4D606A336
	for <linux-ext4@vger.kernel.org>; Mon, 21 Dec 2026 13:08:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4C4D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=YCgtZABJ
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso26588175e9.2
        for <linux-ext4@vger.kernel.org>; Mon, 21 Dec 2026 05:08:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797858520; x=1798463320; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zSGNULJ2/NRJTpTVYtuXPQCezB9MDLEYs/byvdCu9JY=;
        b=YCgtZABJIWGLI39z2wIdMzBRL9VFOVZS1iUx+Yx+wdotQg2zMkGBO0Q72zQz3LM9wW
         /AdLotvW4NG5m2d8wZm+Y43+424rw6nxEmAZ1gj55+ukpgMq2zt6ZljyEEiJ/3FM+WsA
         f9ImtwJwFFh3UtwCJgoRZlOzXO8K+ez7msrFdDzHrWujZ8JCzvPwmPsBysdqw1RNY0Ph
         IRNT8mo74SmsJeX/beOswFSw353Z+6Tz0RRWBKe5E0v9bI21+jfVCcavw86p/DuUe6BS
         oyXjBEN53A0slLTjSBaYAA5teU6RdGMzsErSZP80x83DVkXP4po9KptQTPuplAXNNx0v
         weqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797858520; x=1798463320;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zSGNULJ2/NRJTpTVYtuXPQCezB9MDLEYs/byvdCu9JY=;
        b=IzzxyQR2gyHf14gCJnZ6lDGbAA7saL++IDor/hASwxNMNrL4RUi+tNyOhSAr0te1Rw
         WUll6buoNOn/lfOWDtClLMBOtNa+gvFwhTyHKch2+lpV0cPsV6TBBs/AAs/Mpio8iTxm
         MZZpFhUd8gVqGR7s1BHZTx3VjaUvXbQGKdAzGqRLZdRAlwRpK2KeT31eEbrFfW3tworK
         K3plMfkIIViYrzQHNlB+GueyOEoE3JQEZAkxWIjp67DbBL15WaMN3iI0k4Q8w0nzqkP3
         Mqzjgs/cACrNZz3tpes+73PkhAq7eGkkmbKI8YCH/9z3CQMEeCLOC4PuNZ/1EmJEyFxH
         MUiQ==
X-Forwarded-Encrypted: i=1; AL+hErGPLiVBi/8o0zzrlA6TBa07c1F85qp1z5jnCBzcX8jYtisqpzMbDDWar775+ZvHRG2hPspQVtIgKWfQ@vger.kernel.org
X-Gm-Message-State: AB4q+uHQcIose619nRGf7Xp4cnwllkIHlmobp++FdYmG9vkOahtjqFF3
	88Dqvs4nUepHXxUFDt+ijpo1V0b3E1jv1iRWOA5Labc5AT31MzV5H843gFJarlHc7og=
X-Gm-Gg: AZFdTZdRlf0N2dDp53lIA1BEErXMckMqyb90pkpVp9RDGdiGQp5ruODycZrT2c1ORXk
	rmhy4qAZnVCsloXiPbKas6vYdR3/x5SD1i3C+iAn4tNfC/r3apaTDca2cYAfNDn/d1EwqfRK832
	N6phYRODktaSZJoLag58F5hvrnmSIjjThXS017Zky6ukZrDBFVJHQthUah84KN2TTw0di/D7da2
	6nUWwrn3v8xkPTvmcHwYEI+WrwKUNyVV8EfqEJ5wfPIYTkLEOsxlErHte7kMult1+m+8mC/hXAe
	jF/po0xnxhCK2ovLn4Wsj6NREoIbkk45aapl/pclndNFD8Brg+BWTQpcW2d1RU8gpIpt7fWHdz5
	uzePmQuhUeRsJdC9l2mo46X/A5QTDZHr75kZvpq1rercz2PUMh8mRe/+IwOM/RAQUFSLzxHtFO8
	hnvx6+shAb5rRWIMJxbPgBUc9gq2yDIF+l8q4GqyXIJPSPkPT9sBmFprFnxv/wc4tENwBB4CTBN
	6fKx0OVs+wG9CzH0iBnNWiO1hrB9QpSo95WRSAr78j5RZLuWowtzcU32ZT2ifUAgkAwgHsWpnaU
	6bshstmu+l2XPuxmLMMC3x9by1LmPWvHcJpBgZu+km1wBcp+BNgd1Dx1AZdA624b0mC9nPOYXcu
	iFvpZwC6AA5HJuq5dg9VLc/F1zs6H0DevlX3wfeTKNcDplZW7+poLQqsJ5ACDqIqB9kyOp8QH0/
	/0NueQgMY=
X-Received: by 2002:a05:600c:c088:b0:4bd:b54d:318e with SMTP id 5b1f17b1804b1-4bdb54d367amr88297365e9.21.1797858520054;
        Mon, 21 Dec 2026 05:08:40 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff7f6sm46191985ad.32.2026.12.21.05.08.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:08:37 -0800 (PST)
Message-ID: <57c614be-21e0-4f39-abb3-1aa9942734c4@clyso.com>
Date: Mon, 21 Dec 2026 14:08:27 +0100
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
Subject: Re: [PATCH 2/2] fscrypt: don't report errors as policy violation in
 permitted context check
To: Chao Yu <chao@kernel.org>, linux-fscrypt@vger.kernel.org,
 Eric Biggers <ebiggers@kernel.org>
Cc: Jaegeuk Kim <jaegeuk@kernel.org>, linux-ext4@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net, linux-mtd@lists.infradead.org,
 ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261218120533.2866891-3-chao@kernel.org>
 <20261218120533.2866891-4-chao@kernel.org>
 <b08c8359-0a79-4dae-ace4-34b1de4a9556@clyso.com>
 <953b151e-4168-4392-acf6-22c69fbe0063@kernel.org>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <953b151e-4168-4392-acf6-22c69fbe0063@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Mon, Dec 21, 2026 at 08:15:07PM +0800, Chao Yu wrote:
 > Seems even w/o patch 2/2, previously, open() may return ENOBUFS when 
dentry
 > cache exists, then after patch 2/2, it becomes more consistent for 
all error
 > paths now.

Yes.  -ENOBUFS has been there since 2d332d5bc424 ("ceph: fscrypt_auth
handling for ceph"), it is not something this series adds.  2/2 only
lets it reach the first open(), link() and rename() too.

One small note: the cached open() gives -ENOBUFS for regular files
only.  ceph_open() calls fscrypt_file_open() only for S_ISREG, so a
cached open() of a directory with a broken context still succeeds.
That is the separate ceph issue from the end of my last mail.

 > For the log, we can return -EPERM from ceph_crypt_get_context() to 
keep caller
 > to print "Inconsistent encryption context" message, or maybe we can 
print more
 > details in below error path inside ceph_crypt_get_context()? Do you 
have any
 > suggestion on this? :)

I would do neither, and leave ceph_crypt_get_context() alone in this
series.

-EPERM from ->get_context() does not look right to me:

- ->get_context() is not only called for the permitted context check.
   Every fscrypt_get_encryption_info() caller gets its return value, so
   open() and truncate (through fscrypt_require_key()), readdir() and
   so on would fail with -EPERM, with no "Inconsistent encryption
   context" message there.

- After 2/2, -EPERM from fscrypt_check_permitted_context() means "the
   two policies differ".  If a filesystem returns -EPERM for a context
   it cannot read, the two cases are mixed again, only one level down,
   and link/rename map it back to -EXDEV.

The ceph case is the same question as the ext4 one in 2): the inode is
marked encrypted, but there is no context that can be read.  ext4
reports it as -ENODATA, ceph as -ENOBUFS.  The MDS stores fscrypt_auth
as an opaque blob and does not check it, so for ceph this is the
"somebody else wrote a bad context" case as well.  I think both should
get the same answer.  If Eric wants them to stay a policy violation,
the place for that is fscrypt_check_permitted_context(), which can map
the ->get_context() error for every filesystem, not ceph's
->get_context().  If the error is returned as is, as Eric suggested to
you before, that is fine for ceph too.

For the log, I don't think ceph needs more. 
fscrypt_get_encryption_info() already prints

   fscrypt (ceph, inode ...): Error -105 getting encryption context

which has the inode and the reason, and it is rate limited.  Losing the
"Inconsistent encryption context" line for this case is OK, since that
message is now for a real policy mismatch only.

-ENOBUFS itself is an odd errno to return to userspace, I agree, but
that is for ceph to sort out and not for a fix that goes to fs/crypto.
If we change it, I will send it as a separate ceph patch.


 > Either way, I'll update the commit message table to not imply only
 > transient errors will be propagated.

Thanks.  Maybe name the two cases there, a missing context (-ENODATA,
seen on ext4) and a context that ceph cannot parse (-ENOBUFS), so the
errno change is easy to find later.

Thanks,
- Xiubo
