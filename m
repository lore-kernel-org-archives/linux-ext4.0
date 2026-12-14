Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254660;
	b=ufqqgRFxl3wftCuJUN3Mn8X7LvT93Ttn9iXEMcaafAtCAjqFa4Rxv8fOmHDmL4d+riXJ
	 nRxf1lBVA8kgOCiFZ9i+yGe6qDqfMGhsluY5VnFP/z1Oaj/Tl/bVnfjCsQZ2OstPMtJiX
	 3z2NmerhCLDeF6OB36E2b9MbNPsMErPsbp2rZ9S1af7BDRSTXwe1UtHSV8uPhI5TRiNT2
	 Eox/FRNG6HJ62OrzrY1PBXR38T8n8l3uXsuoJm5H6qHkkn7ES7hnOT5qJaIVeCWEI0GOe
	 JA+7fxxt+CxrCMG1axehSgto6Tihl8mCnvvcc7HlnknqmRM40/szrZFh8JA5wIb8cZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=Pgas6FmCKLSTp835CyZk+EsHdeaJL6zU/sXU8Tr86Hc=;
	b=3w23j+YUj1D2bRoRuB2cZN0wxBqLWml7ZvXPSpyRmVUHBxwbWOizJ8Tk3mHc0PKiGVFV
	 BJ39uuEGXw998lCn03g2HG2UUZ1mWnyo3VEA00RvKGOTQGp7g3JToJp92v6RIbfG8vJa3
	 t2IlIGC/2G6TxoorhgJ71/tjit8RTN2GrY/nWJOHMHapJiLh5DatVZrjMtaITUU6mqC3h
	 JyOfd6PBz0/BsO96ZY+GULlrE2I23wp9XtElff7Cy3cszK0b412BpU0NIHQfLaFvcV4s3
	 Dwims9PCzrEeQwalWd0MxtiOHNB6x1xH87HQRoCkMEo5mED/TlRjmvyp/VrOCmVdgvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=j+oVHida;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED0C8606A327
	for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 13:24:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED0C8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=j+oVHida
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso30371245e9.1
        for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 05:24:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1797254658; x=1797859458; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pgas6FmCKLSTp835CyZk+EsHdeaJL6zU/sXU8Tr86Hc=;
        b=j+oVHidaKDo5AK3qm9tX4p097NauYP6DlWwOP8mmAddqd7HcF2rng5yJF1eiYl2kcM
         SEidRDgnCb4fLgVY+y14xSejSQsZeiY7Bq4gEuEwMAfatvt/ZCcGBIFQZBF32gvuiUwo
         Dzl1im2KcPVktl01VQn7UZcOe2BGcz12ViDsrSa1He2uz+lgnEO+7DK47BBNFs8bodho
         s3wWJQJaUf1KK3+g5f/qAP8tDvArxVm/Vctj6UbbdZKNVf3/j9q1HL6q60NgGS885fX5
         g1V6TPR9I14fQQJSqKXGYMQ9uWWFiYXkmV5nFHDdt3DK8G2Y8PlICyX3xWEf0U7nfu7Q
         nYDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797254658; x=1797859458;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Pgas6FmCKLSTp835CyZk+EsHdeaJL6zU/sXU8Tr86Hc=;
        b=dEjJHZWD2r/Hy3JA6tUplisZMutjlX+hbDe6jqTtds4hRDpyhY/2g5QKw7PHaC0Ank
         GF4hH5/IQlvhKN8f4507PxbRBW3qkpqk0wBoUhP9yOoJCREo+L0zDFh1l4LvUUB0FLPo
         NVKOo3vcURUNNSOrjybpPOq1ThusYg0N4oQvbPK6G6aZNs2byLvYKY09x0zvMmgRiuUS
         GCWDFuqXoLlTp2Dal5u2DTZARgx95HFOFRjrk0NH139iI9PaMU/EoTf7co6CCGVOKJRy
         XHPFGpTKBoPKWyOELrUlBWRrWqmo7bnVEUYbjRSFcsEwOuXZs6WpXYEfm50vj9gD1ZUG
         HF1Q==
X-Forwarded-Encrypted: i=1; AL+hErHvXrnxCZcC0pa0apFlYhZ0P3L1r/+gZ50HzWALPFcYrOwMmDoaTqEEqK0WwnUhiraTnMDpZt0JiOTI@vger.kernel.org
X-Gm-Message-State: APuU4Z/DWaUKiERqparhcl6L6o8Z4jmKX4LektXpZ/sIuIkV/WjSA6x2
	giTMDMG4LETeu3h/lc0K3nWsnXgsM+kVahMspcNRseykp1xhe2ZQlzZN/hiy83ddFhg=
X-Gm-Gg: AZFdTZe2RH6w1U8CondPjvJkj3e11gN9cl8GYyVSCemQNsL7yzK8fhKrD3CZJ8drqzo
	D6z/N9PpIsEGdyMMFd0WBuG3B4xdtCXdeCWcSlUsaikk3hgG4JtYpSaitlqvXrBUIud4UU+0reu
	OoRfdjlMwWD+598rUn1Uo5EOcFd/zPzyPdea0YZWhWHKNeguiTY+nyvWnsg8umU20HNIqo26ISY
	AS5z66nOK4p2NTk739pFluoyw494AcaY0doFOEDDyhey0SFIF4xv6Ir5MrkI1KE9jGApmXc8m7m
	q6bualz1ejFoD0PcTMqB2FmOiG5q3mH+WMh6YUVRYon10El4DQDZdPSHQN9/f9B39UmEOUhRvoB
	L/28xgb/m2Q5evVKt7Jat/T0vlRLhORteXfZ3j1c94jzX+BNkJTHHMCnWsOy1SnO/OD1gpCjbTL
	5GtSid56xWBwfSW0t8Jwtl9P1cQ3ZmGEVPGpIrjY8OdqoaOk7gA/tqRfae460zKla4OeNmu/tFw
	K9ArtLJSmAw3jccLmRuQB7/MrYTYzU2raqWNk2Ncfgs3+vFzimWjdAKntDF+SLF2AbBFCr8Sw9y
	X725xSZjfvYwufY1+0B+7I9i
X-Received: by 2002:a05:600c:524c:b0:4bc:2f11:a0a1 with SMTP id 5b1f17b1804b1-4bc34d44d31mr130513455e9.10.1797254658275;
        Mon, 14 Dec 2026 05:24:18 -0800 (PST)
Received: from fedora ([2001:1ae9:6617:a200:4752:c78a:bea5:1bc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a781f4asm257376895e9.6.2026.12.14.05.24.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:24:17 -0800 (PST)
Date: Mon, 14 Dec 2026 14:24:15 +0100
From: Petr =?utf-8?B?VmFuxJtr?= <petr.vanek@e2b.dev>
To: Theodore Ts'o <tytso@mit.edu>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Zhang Yi <yi.zhang@huawei.com>
Cc: stable@vger.kernel.org, linux-ext4@vger.kernel.org
Subject: Re: [PATCH] ext4: recompute the inode checksum after restoring
 inline data
Message-ID: <20261214132321-ax_tyQedONHcLv10-petr.vanek@e2b.dev>
References: <20261125143841.928615-1-petr.vanek@e2b.dev>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261125143841.928615-1-petr.vanek@e2b.dev>

On Wed, Nov 25, 2026 at 03:38:39PM +0100, Petr Vaněk wrote:
> ext4_restore_inline_data() recreates the system.data xattr with
> ext4_create_inline_data(), which marks the inode dirty and so sets its
> checksum, and only then copies the saved bytes into the raw inode with
> ext4_write_inline_data().  Unless something dirties the inode again
> before it is written out, the inode reaches the disk with a checksum
> that does not match its contents.

This patch is now 1/8 of the v2 series, unchanged, since the other
patches there depend on it:
https://lore.kernel.org/linux-ext4/20261214130526.1892040-1-petr.vanek@e2b.dev/

Please take it from there.

Petr
