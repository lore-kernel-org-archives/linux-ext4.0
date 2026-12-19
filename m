Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797718895;
	b=nDX9rn6SYoIgqy8El63xCWhGeRK++9P0PZhtEalVDZDu0OZgl80sO0Jr7Rrv8MCGvBmb
	 2RfvczoEUGSTT4E3ZcrBMMKOVDZ25p8sfbvSDR3rsgFfdSQpDkR4sbLSgfcYXFD5w55J+
	 cYzTNqS9gHeNJbDIfVlrZCD2RZULg15fpM6/ikwUaOisfkzvtze5uo9UBke3AOFS8l3lH
	 6SYyB+dH1FREeQ0HDyYeGRYxkz/wZua5tN2HUxc5ofGwIpRCYv27dMEo9+0gzSEXCpAML
	 VrSM+4B10y3yJHpOcVt5Il2ZTvJWVDXSYyBetGl+3x/QgCoesboEkue2N9+RNVmkNTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797718895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=spxywnpDF1M2Abxs/VLAEdbV22PNtC9tXDiaBfLTxNw=;
	b=U/9kMgHR8XIwFve5COmshL/fmCSitnx+Lg1HrOyPq45DC4Pd1wS7AL0r1iDUzlvOh+sa
	 7raBkbKUoJM9nWgW40Ox0iO9bOXWNxalEiCf5mZhgQ7oshrkle/g5rGzmP0WkW6XmCCAM
	 jHlr4DYTkUQJRiDbcsVz01MpsoK4d69j8CrfUeoIXaAHcO0p2PH0biPa+MiwiaVhn3v0T
	 DKlQ1QHonaDbxnx8gQakij79m1LdwsC74XWuIYLQua+wn0kA/iGVQUoXIAgTOk9n+0qq3
	 TJLqItrmrYQg+1ZWQ5Kn/PorwM03HqmPY03HzB/7XE4DaIvSAGoiP3lFC96NauSBjOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=LwUy30iP;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D0AA606A32F
	for <linux-ext4@vger.kernel.org>; Sat, 19 Dec 2026 22:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D0AA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=LwUy30iP
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ef905a6745so123615f8f.0
        for <linux-ext4@vger.kernel.org>; Sat, 19 Dec 2026 14:21:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1797718894; x=1798323694; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=spxywnpDF1M2Abxs/VLAEdbV22PNtC9tXDiaBfLTxNw=;
        b=LwUy30iPuZlSnwBKR+ZRNlQwNuif7QhPmKD2+o9C+EaqhqDObrpuIMgCEmRlVixInU
         pwQP+kqAtqUN3u14r6vkKqO/AHx58mBx88TMwcbFqtSRz4781VCCwcpBAz16/ZTj9dzK
         mo6NNXBarARnOAHy5RFoDnMoVX7AZvpCzKfcBoQKyHstOR4tOxlKg+cwOpFTTzgCiMSt
         +dONWPid+ztWXytHJN8okNwDXW6ohqu+wvn3FtVdOTJoKiqf0wbNBo6O8P6OStccd0E8
         YQn6nNeV6QG1UWJSls1v3slyZAtbFP7T+uYhgWJwLNJJS9rr2V98VFI3SQuGwpvuIm8Z
         DRRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797718894; x=1798323694;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=spxywnpDF1M2Abxs/VLAEdbV22PNtC9tXDiaBfLTxNw=;
        b=1liFTnDo4A/yLs9WGDaQgzlC5Pno07aCu25gc8OT0nJUwuPsScFgEtwQ11vGfDMCYg
         Pnh2NijfDy07qzfcTL9NWTQzazDQqx4KvN2fohlp8z/HOWkEr31pCxcNZtfLbSAKQdt8
         JHWYvd9s351yuljoWBZfuI0KNTpsxPcl2MpT7bYjTuQvBdMcBsEczZq0RMGyxeePT0hV
         kQYuPe4T+ynwLtGO07NaIQd5vnyAFuBoKTaj3AT527tn2Nk6WA2VMEFFrIbfsRCSpUd+
         PC2zEX5VieRZ2/s7j8cZ0QGRrbPldF0mAnWbFCUOTyhBawprXmKVvbZBpHMDrsZjH3Uw
         pg2w==
X-Forwarded-Encrypted: i=1; AL+hErH8eiosYrn+3H4gBXv9OIr1Du5IH0UTonNN5fVPdklO3I4YYJ5fO4TioY5CyWgzHW3b0vLiD1jdE1SR@vger.kernel.org
X-Gm-Message-State: AB4q+uG2XjWBp9LkkRQKNklm0HCE7ROe8FjnSq1YxpYu31QqAaub6iyQ
	E4wUNr69Yx1BTkBpH22n4tkprwfTGBk3hfRlkvMMkMeO0j+ePEcZpmBNbrDKesrMKmE=
X-Gm-Gg: AZFdTZee88o0tAh9FPwUWMCEqZT3+0ul05pG7jH77gDjIW9elzRXypuyMpiDZePQ6iQ
	eKNYiQagTunW06iTDBUAleaNcPYBRal0es+A4CyRiLBQ7trPKEqFEa0PKRwJLmVx1W8XEBiLOPc
	VFwedyKXiXL9e5JJzHLUjXe0/XN+UKIac5N+rDYZH9yAspRU4qcmEwuz+vekQg5QnYUf9Jg0uyP
	xtuUk5rQa+kDLZX5DhmELqWGX8l/0L9OPrqDjedHlRxrXEeQgyWnJX1VQIO67mVrWkKW4YRgVOe
	2l0pX+EBugloiDPN0k5fsiZk+xIBdKycPPc/GvMM8vaF2TcpzVsGd1dkl7Zolyql9TMhHdWERon
	8gVLPvSEIN/Evn/FVx/gx5yAVHU6aly6VvQgzQVgIz/j/1BR9zwA9SWhPMCZp/182VjofVdYNQK
	axc5PO0bpH+5+v4fHVpggvb8+a7e1tI2zhgOEXGt6ztKk/bIcPeT6p2GR0+U26lUe8KRKvibNXU
	nKx/qa4ZVz915PhqhhsNeBj/ddsfHw0qKOMEgH8op0CBx4oKTW7x8/XkxSgobRmeHHJPX0eeI2W
	mlNFwZr8A7+Z0pA5Hhq2EX2fIDuMtjVkAE8dYbPgN/n4
X-Received: by 2002:a05:6000:184e:b0:4e3:52f0:899b with SMTP id ffacd0b85a97d-4eee24849famr4801404f8f.44.1797718893746;
        Sat, 19 Dec 2026 14:21:33 -0800 (PST)
Received: from fedora ([2a02:8308:397:e200:f9e9:8bad:f8cc:87a3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eeddd15324sm6418036f8f.8.2026.12.19.14.21.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:21:32 -0800 (PST)
Date: Sat, 19 Dec 2026 23:21:28 +0100
From: Petr =?utf-8?B?VmFuxJtr?= <petr.vanek@e2b.dev>
To: Arbab Haider <arbabhaider649@gmail.com>
Cc: tytso@mit.edu, adilger.kernel@dilger.ca, libaokun@linux.alibaba.com, 
	jack@suse.cz, ojaswin@linux.ibm.com, ritesh.list@gmail.com, 
	yi.zhang@huawei.com, kartikey406@gmail.com, diasyzhangqing@gmail.com, 
	linux-ext4@vger.kernel.org
Subject: Re: [PATCH v2 0/8] ext4: fix data loss in inline data conversion of
 regular files
Message-ID: <20261219221859-aycC03Q0xe0J1LrB-petr.vanek@e2b.dev>
References: <20261214130526.1892040-1-petr.vanek@e2b.dev>
 <20261215172821.8087-2-arbabhaider649@gmail.com>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261215172821.8087-2-arbabhaider649@gmail.com>

Hi Arbab,

On Tue, Dec 15, 2026 at 10:28:22PM +0500, Arbab Haider wrote:
> In patch 5, what happens if do_journal_get_write_access() fails after
> block 0 has been mapped? Patch 3 restores the inline bytes on a
> block_write_begin failure, but this later error seems to skip both
> rollback and the old orphan/truncate cleanup.

Then the inline data is dropped in the handle and block 0 is mapped but
not written. Restoring the inline data would not be enough, because
folio 0's buffer would stay mapped to block 0.

> Is journal abort guaranteed on that path?

Yes. Nothing failed earlier in the handle, so this call fails only when
the journal is already aborted or when jbd2 aborts it itself. The
transaction that dropped the inline data never commits, so the inline
data stays on disk.

> Ted, Jan, would you prefer the delalloc fix separately and the
> synchronous changes rebased on top of Petr's series?

Either order works for me, I can rebase mine if needed.

Thanks,
Petr
