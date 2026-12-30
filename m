Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798599873;
	b=PynkCijUAYsy3FHlpDrStOUww624qweG/yXDjq2PcffkcEgFDMeYTvuVcJHn8rHnzVaE
	 xrAze1BWnhhe5VLWR8dZNUB0lu2n0sSSrxYzHc0mcAxwoVx6Bb46TaMnb9mjq+Mzt/bKm
	 q8jCinTZ294sbWYMLzbccHefz2I8gi3GpEJrNIWV8ML+fN7TpNbsHbNxnILtUaq7bHreY
	 8KOqI/G/DzGEUF2x34CzeoeH7oZ/EbHLzQ5eZIoVwj/hu4fJ3EG0fvne3HXEEsZprPvqR
	 O1V9BzXValf9VmMH9GWX9Dhfi42H3p1gVWeVmCYtfsrR3jlpqIjE77ve5YQFYLMXDTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798599873;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=SJSLvTV94hY/Tckh/yZHkuJTk8QQErNFNIw9BV1R5r4=;
	b=jO4ye8+XvjZDZjMuhTsQEOy5G3f/KNchvYoBt7Tu4Cpo7OI3jxf84YULxwMOuglpIBvo
	 Vm+TADZepGZEsDOR/46mZnePPPRfAYGPsRseKFX8silgDGVRolKbIu3+cQEWVnIfiw0GO
	 GAJEMygaRG46D1YcCorUmUCp2b6S7EA4UIfSNh4QU+yLoC7/Nqy9331y6m5ZHOGadCN1S
	 EfHT0FJcZuyebCSHvuPz5K54JZ5wB6YcZ1iA1Msz+GpSI2aG1Gn5qhqCQxwz6z1bIxC3E
	 s6av1QHIsbAGuV3QoEHXC1LHz8DzTiRIaiFwc+N0hmCeZfW2urPT8aWHgTCXR1id/UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=le5IF23E;
	arc=none smtp.remote-ip=91.218.175.102
Received: from out-102.mta0.migadu.com (out-102.mta0.migadu.com [91.218.175.102])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D18BD606A31F
	for <linux-ext4@vger.kernel.org>; Wed, 30 Dec 2026 03:04:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D18BD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=le5IF23E
X-Envelope-To: linux-ext4@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=c7XAy9YyI3kCWyJT5Y5GCjsYmRsgwoxKuYppBNY8uJA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798599869; v=1; x=1799204669;
 b=le5IF23EuaEtWYq5LdhogO+L3VEvac7EOUkbb6+idVkCAivhlAhsCfPhpw2gerPtJTk1+zlH
 e/50pV/gQHH9jHAmZWjSfXWHxX1GyNiDkPJiYAwnNnoItyxv/z568iga1yaOudd5FG218RxDHGN
 vCMcQWI8aif3oZMXlIyW4dWU=
X-Envelope-To: linux-ext4@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1337535b095f39e2;
	Wed, 30 Dec 2026 03:04:29 +0000
X-Mizu-Trace-ID: 1337535b095f39e2
X-Migadu-Flow: FLOW_OUT
Message-ID: <4d48bc2d-b7a1-45ab-a2d9-ef9f27df9e92@linux.dev>
Date: Wed, 30 Dec 2026 11:04:24 +0800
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
Subject: Re: [PATCH] ext4: Never record an error time of zero
To: Mark Brown <broonie@kernel.org>
Cc: linux-ext4@vger.kernel.org, Theodore Ts'o <tytso@mit.edu>,
 Andreas Dilger <adilger.kernel@dilger.ca>,
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
 Ojaswin Mujoo <ojaswin@linux.ibm.com>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Zhang Yi <yi.zhang@huawei.com>
References: <20261216-ext4-kunit-no-rtc-v1-1-a18bd26a055c@kernel.org>
Content-Language: en-US
From: Baokun Li <baokun.li@linux.dev>
In-Reply-To: <20261216-ext4-kunit-no-rtc-v1-1-a18bd26a055c@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 2026/12/17 00:13, Mark Brown wrote:
> save_error_info() uses a s_first_error_time of zero to mean that no
> first error has been recorded yet, and ext4_update_super() does the same
> with the on-disk s_first_error_time.  Both are set using
> ktime_get_real_seconds(), which still reads zero during the first second
> after boot on a system which has no RTC to set the clock from.  An error
> recorded then leaves the first error looking unset, so the next error
> overwrites it, and print_daily_error_info() will not report an error
> whose on-disk time is zero.
> 
> This is visible with the ext4_super_test KUnit suite on arm64, where the
> configuration used by kunit.py has no driver for the emulated RTC and
> the tests can run well within the first second:
> 
>     # test_error_recording_and_update_super: EXPECTATION FAILED at fs/ext4/super-test.c:1280
>     Expected sbi->s_first_error_code == 117, but
>         sbi->s_first_error_code == 5 (0x5)
> 
> Record a time of at least one second for any error so that a recorded
> error can always be told apart from no error.
> 
> Fixes: c92dc856848f ("ext4: defer saving error info from atomic context")
> Signed-off-by: Mark Brown <broonie@kernel.org>

Makes sense.

Reviewed-by: Baokun Li <libaokun@linux.alibaba.com>

> ---
>  fs/ext4/super.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/ext4/super.c b/fs/ext4/super.c
> index 880f664d6c04..ab5a9ad59ad7 100644
> --- a/fs/ext4/super.c
> +++ b/fs/ext4/super.c
> @@ -713,7 +713,13 @@ static void save_error_info(struct super_block *sb, int error,
>  	sbi->s_last_error_ino = ino;
>  	sbi->s_last_error_block = block;
>  	sbi->s_last_error_func = func;
> -	sbi->s_last_error_time = ktime_get_real_seconds();
> +	/*
> +	 * A time of 0 means that no error has been recorded, both here
> +	 * and in the on-disk superblock, so never store it for an error.
> +	 * The clock can still read 0 early in boot on systems without an
> +	 * RTC.
> +	 */
> +	sbi->s_last_error_time = max_t(time64_t, ktime_get_real_seconds(), 1);
>  	if (!sbi->s_first_error_time) {
>  		sbi->s_first_error_code = error;
>  		sbi->s_first_error_line = line;
> 
> ---
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/rafael/linux-pm master
> change-id: 20261216-ext4-kunit-no-rtc-f62cd568099c
> 
> Best regards,
> --  
> Mark Brown <broonie@kernel.org>

