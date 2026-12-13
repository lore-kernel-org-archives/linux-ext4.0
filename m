Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797122197;
	b=btGGDgN6NBYyvdej02urYxNAfwvS2Fbf2+kPRFKQ5RNDIVe6OjW4VVdOJspHfkXx+03/
	 QmMcmi4KE35lK3MTGbzC/mnieljA2Rg0YFG93/PAK/ntkJQsXMOrOZfd33iCViTt7ELOY
	 WUs+BnL+THU6AQ3Mvb5jATenCFaGWpWqfnY/DLywnjKb9hZMJ5YkgMV0CUxWhW0PJXwaS
	 +Bs1UOK2bNBfBZFGJHhqLIPK7u4WwhcZwUWmUqhiOKSXowYHMryfWt95Uy5jyNvGBOrKQ
	 ThhBrwUz2m8obGtToBfHvHqOz4IEJE/n0J5E2B5WeqZRPYrjlsY+cYIb1yZr+46gUMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797122197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J8+p12TFv8chuublNVfJDgBlLhnAOAIcnmPr9T3WguU=;
	b=eZ2/5vL7JDaaRcfaV56kRcnVW7i7q7Yb3/NjeNl/K6o63V2PAbGwCu6bQs/dJpRZshu1
	 /JmpUfKb2LkHdC9Scovf8651rYeVUv2bvH6p+G+FsxyUN3NyNZr+ldAJbyeNFDaXV1vPU
	 SCY2RxBSL6inOOpwo1eXopLoadEdM3IIr0LWcdocwBvRIzq65UFshnTnA3KDiO/Zyzfv+
	 cG44BlA1BIjpUbBSjHS2lE6Ri+xwmd48r80BpQIvx/L6rHoW7AR04Dt7WgK52fb4pL49X
	 fmFIUwdBhIujSFbovERrSwkKh6TA2o8YRI6l0k6rY3lYP9uWCP/vnfGPHVTHQUNchXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LomtB2AK;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35DC5606A329
	for <linux-ext4@vger.kernel.org>; Sun, 13 Dec 2026 00:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35DC5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LomtB2AK
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f49818eabfso11643925ad.0
        for <linux-ext4@vger.kernel.org>; Sat, 12 Dec 2026 16:36:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797122196; x=1797726996; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J8+p12TFv8chuublNVfJDgBlLhnAOAIcnmPr9T3WguU=;
        b=LomtB2AKmNQJfqdKuXF+dxmMrjw5QlzA06D3tzQaOPawNCQrgitR2nn9xst/VoEaBr
         hG6kYOxLSTQaGoe2dj90L3gE3UxJWUQ2qNWCjEP0/sRVCadUoV+GUu4f9fmk1MqtsBGH
         J79QcA9OAOA7Uuqj4ohboKXLPwIcNu+NtZY64VPsi8lQHpbGsEm9JdkJSQK/ogo6Lk3H
         bkTW4j0ky/8GBENRrIloDkmnQkiAjcwzyoYzt8j7oAGKgCuNtWWk5kKl5MEHeMO6BOI2
         FjHQ6X2O2UwITJ+bo2NchzEXZhAYbOuzy0IHwe2aznL8OYtl6WBB9dy/LoSgZwIx8K64
         9tqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797122196; x=1797726996;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J8+p12TFv8chuublNVfJDgBlLhnAOAIcnmPr9T3WguU=;
        b=iviZurINkgl17sOHnwUIiv7tssFwf9LBoTCVcAFmFAXr2ByNC0XtItpPh8EElHv1JV
         etGNUBjezCMr4t2eknUpgGg9dtrOh4SlaeLNOr5nVYspIDTrxt0Mw8QDcLHQYBV8JkDz
         b6RmpwQfAH1MTc9x6PjHRFasDbF6VOdEgcuoqeVsX6Km7OMd8em4C0iI06uW25fvPvTy
         yP+y08NjV8oBF2waBlpQZ0L8yuRxmKd9Nly6qdvUOnQQPyQb3I6dPh9y28ymhupfY/Ha
         I+bPav+Z5ZSEToSLOwtxqIzYICPqOo6xHKTCTgXShqzZ/lkkV9W0yx007XPFtvcfDsZe
         M/mg==
X-Forwarded-Encrypted: i=1; AL+hErGv9B20CRC8jh7x62SK9reDK4FH03uJjpXCQF4YBFGzXuhSS+GzApWWToq0j0IAugIktX/TZBv5aN/l@vger.kernel.org
X-Gm-Message-State: AB4q+uGzadk40DWrWZg+NLMDIvs9ITsBh/l/ZoG00PMoK224odMOcTQ0
	OFPJSGxpf4mh18pdwwTg9RSFkGHFoaRa1NIJKMkRd5Vm+5ExvDscRWPP
X-Gm-Gg: AZFdTZcIcWIZe1ynJS9vlgSQnvasr9BN2ZqibWTByH13X3T2wVsaq0/SoK2HOuRyqtz
	V1lko7NSoNGvNJYeXCIYrliN4W4ktsipZtjp5hyVTxVcG5uj8uMovEPNJ6U1daAU+NppKM1jxVU
	w9oEsgFuKolBbMur2ygopejZwx0KzzXd8MlUeS3FNA+OA/vo5dZAkYhQbuYTvSOY1dS76GFv0Hi
	OsuaoDyKGkvF/dRmf3PdnCiViGPNV2io7EUj3h33ikiWoKoO3gVBs/isAeYus8YRF5Gi+Jt8sQF
	KJyVtGIoke81dyu9OORHw0YcmaLJYBkfCRv9GJQhc5SD7mgEqJ1UGKry0lNU1ZjpNa8PVf15ezH
	6+csQR1cEBeJqA20OzhIhSWB6f0HbDr5RN7X5eNtExdCqyWfhTtDNIICZG0V+9r92QC+dHl5oJl
	Lh1GtoHVQgaJ662jrbUpC5hO67sNCrLn2zvKTJKBNQxE//OmomaEG5idbGyEytuSiaPLrmDsXa9
	Qiz86xcEBXbcwFBklYeYRWTt0Cc8Hc1qSYNrIBi58EyNjcWyMob9a7LLSqMLXnjU/vU5cOZ6/05
	zA3hxaSFds99OXinfLyHmPsIwTXhzcfxOnx5Hup4LyOnvT1CVEc=
X-Received: by 2002:a17:902:d548:b0:2f4:9703:a118 with SMTP id d9443c01a7336-2f4a93e8df3mr16571885ad.18.1797122196483;
        Sat, 12 Dec 2026 16:36:36 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac5:55f0:18be::277:27])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9c04dsm9360165ad.62.2026.12.12.16.36.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 16:36:36 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: linux-fsdevel@vger.kernel.org,
	NeilBrown <neil@brown.name>,
	Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	Matthew Wilcox <willy@infradead.org>,
	Jens Axboe <axboe@kernel.dk>,
	Benjamin LaHaise <bcrl@kvack.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Chuck Lever <cel@kernel.org>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Amir Goldstein <amir73il@gmail.com>,
	Tyler Hicks <code@tyhicks.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Jan Harkes <jaharkes@cs.cmu.edu>,
	Dan Williams <djbw@kernel.org>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Suren Baghdasaryan <surenb@google.com>,
	linux-nfs@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	ecryptfs@vger.kernel.org,
	linux-cifs@vger.kernel.org,
	codalist@coda.cs.cmu.edu,
	linux-block@vger.kernel.org,
	io-uring@vger.kernel.org,
	linux-aio@kvack.org,
	linux-mm@kvack.org,
	nvdimm@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-ext4@vger.kernel.org
Subject: Re: [RFC PATCH] fs: report writeback errors to fsync after a synchronous write
Date: Sun, 13 Dec 2026 08:36:11 +0800
Message-ID: <20261213003611.85837-1-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <9be145a514f2d784195d978bd2e28ed2613c1fd5.camel@kernel.org>
References: <20261212150819.32498-1-dingf3ng@gmail.com> <9be145a514f2d784195d978bd2e28ed2613c1fd5.camel@kernel.org>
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

On Sat, 2026-12-12, Jeff Layton wrote:
> I don't think you want a separate errseq_t for this.
>
> What we should do instead is just take a sample of the inode's errseq_t
> before doing the synchronous write and then check for errors vs. that
> sample after doing the writeback.

That's better, struct file stays as it is. I'll do that in v2.

I think the sample has to be advanced, though. If nobody has seen an older
error yet, errseq_sample() returns 0, and errseq_check() against 0 would fail
every synchronous write until somebody calls fsync(). With
errseq_check_and_advance() on the local sample, only the first one fails.
fsync() still returns the error, because f_wb_err has not moved.

> The main difficulty is that the vfs_fsync_range() call in
> generic_write_sync needs a mechanism to tell the ->fsync() op not to
> check_and_advance because you plan to do it yourself for that case.

Would a flag in the datasync argument be OK? It already reaches every
->fsync(), and the filesystems could pass it on to
file_write_and_wait_range() and file_check_and_advance_wb_err(), which have
about 35 callers. But many filesystems test datasync as a bool, so they
would have to mask the flag, or an O_SYNC write would turn into O_DSYNC
there. Or do you have something else in mind?

By the way, QEMU can hit this bug. Since 10.0, with aio=io_uring and
cache=writeback, it sends plain writes, RWF_DSYNC writes and fsync on the
same open file. When I made a plain write fail in writeback, the next
RWF_DSYNC write returned EIO, its retry worked, and the fsync returned 0.

Ding Feng
