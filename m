Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797676793;
	b=qJdKRUKDJMVTGRGPS4M4uMBUYP40mUbgokdQJXnniOGvo4qfBd/n5WjNn3GV1YIw9AzF
	 zK7JUtKjH9HMF/iRP1tNu+4SzEWq4Dle6yRrox+lG5fhb7Jy7Odwr3ChXsPBrHKDSA9gu
	 Ukdda4eUfFo0V2nJnsw92VRlA6IFUp0hVja7KR30XVq8kh4CmvFBqcO1uyQ+KGpEpzIaa
	 h+NHtWOZsyLg/Rejkbxm1qkwiPnmbIpY1578HqEnZIl9V6fcd3lPskNkFEsRdZ86geu8q
	 eN4IBwV7bOelMmc/wEAAeqtCZYGuUSEevD7vkhGqgmkB5S7Lbev/QWQblOO2/itaW8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FOWxyGSGM2+B1898JDyyFsRfFWlveUC6z/rQUYafrKc=;
	b=cMLAKAxXE6DnpujJPdLxdmR7YtwJhJr6vNDEEBGqe5CH+adS/S4gsN5kCsXUbqrzqron
	 sjeNj366P52gcWmeMYq3vkvdSkuI7fTWJfHey7y5L5BQhq1tJse7i7Fduu9jhhiwbzphJ
	 1xBvLREa6Cg6zli+pcLF0+NEa9s2LvEYRCAfyx5HvVQYZtqv3Ju0aGy8OcspcMbZ8D5Km
	 wDcaZAs7UKYa+GQRs7JrU+GfosM2VcDlButqVt6gOrKRiXR2TDsS3Eh9cxam3QhAPLgw1
	 55Aatjh/3/HSysroKJNHalFB2ZD83HqGkzoOofJEsOhDw+FNdHPCX7eQq6QJWeDwmYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nB3SNSmc;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0D05606A333
	for <linux-ext4@vger.kernel.org>; Sat, 19 Dec 2026 10:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0D05606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nB3SNSmc
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f11b4d6484so3936855ad.3
        for <linux-ext4@vger.kernel.org>; Sat, 19 Dec 2026 02:39:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797676792; x=1798281592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FOWxyGSGM2+B1898JDyyFsRfFWlveUC6z/rQUYafrKc=;
        b=nB3SNSmcfPVGd+214esvK471jYPPllGtNGpyAA2us6+BBorPlLtlKb2lCd2mjRHQCt
         CkpIm2RZ04VfXQINdzQ/b7T/iHeEw68wI6hT4UJjYBTQb0PNA7e52sbEUWnCgIuV3OCk
         p0hKWYpFonrEIC2qcVIsAdD6KM+OMRtg3W2LEtggYo/Lq7W62/DgDPBiAtCpm+QutmSX
         0I+r9z46n3BoNcGbMuvUOBwRqPoi11XsecNPYCL7pNsKrdobz4dzb8xZdKe5HMKRyNe1
         CHoafnshByf+iCDrZgNvDF+5gns+0xjFZlR/W64WaMyothUb/NDVD/m3aoP+srHRo7Vr
         liRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797676792; x=1798281592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FOWxyGSGM2+B1898JDyyFsRfFWlveUC6z/rQUYafrKc=;
        b=q51z7IVfOgmjKhQYMJnVgNRV3Ll5d3IB+uEmNDipK2TRrP/iFqIzK+BIZWbpWtP2+T
         gZGQ5S26+4bf9uHfbbN8jlMPaRcsV021O9tHVzNmJ+aofr22llqZObpTMW/HbYvLOR/3
         G8RrpwWYfHYJy1B1NpHTuAGZqnR81BTTk4404l1KVHPNhiaFSUdcx0QmSpgOcCzMiRB4
         n+4jiD+4BkV7/VfIeDZ8ZGNHGyXG6M/FIHp+iKU2hs9VmLDtQ1qkMXgDjRAuDjLJBS8v
         gy4kVQrGrlLED7B9d5ziPHqs1QCNa69aMwBDil2l1MjCj4E/LjuR//IdhxWt5+es1WpW
         /MMQ==
X-Forwarded-Encrypted: i=1; AL+hErGhI37qBnNXMBGlG0rkfWORB1B++wfAWUyRXv+6RLvur46uEYciWjfM2V7+Zkcd0Xlt6iPUm7OS+gQW@vger.kernel.org
X-Gm-Message-State: AB4q+uEUXbgvose3gSLo5CFdkRTnfNXJqiET4GrGUfnA4hC7g+DEu8ZT
	zvDQALM2L8jbaA6XmEiNsCLUsWpnUKshq9BxrfWgA41uJ48/y0MBsXyt
X-Gm-Gg: AZFdTZf4mLoCRZJuaF9pvFhah6u2YzouA8yVPHlQF+DqvQ/L/748to62f4SG3oz8m8V
	8qMkGwvTS0P2hXPcRjPNcpAaZf7cSRJrJf/eH/j9aUvTwtp5X9sSWvCxVxOGOnx2jFFJ5ijeNSl
	2v2fO5SvzDEXA7CuBPtlfHB23fceWEaJnnTug6ff5f98myT5D4Sk0Xvw2FjHgt0pMQaVpgYkkdz
	McjGLdmELSxkd3xVlHhm6dYuIYxDJdYTTyug5A8XQcwPzxoOjiwH+kSL03A5RadQ7BrP7Liv02X
	RY7lBwqwP2uNLHdoJO2QR0PaA54Uu4xc1jJmctHR2oKOo0Kt5NfORZOPeXak1h8MkkQCUEIxpgE
	GoS7HM2DVod1vBBvDaTz1YUs8kE/CnxxYyflumbLHfGpQmQYUzSwO9mzi32igqDcm4TePx5PDlL
	tJa7ZdjIUbG1PsQS6086D6cQRPXcW0jEzrIH14mMj815k2mPHWKy1aA7KRyBx+nsQIiIO6QzvFH
	p416/8q9WCOxJc0Q0+o10/45C72vWawQVwF/Wa3FghRS+5K9FRFDZhG8l1oyS9ArEQ+ZzkBXE18
	mPr9mGW79Vs5+YkfE/iC7riXBfL54xTFhBBp245H0T6JNE0ZqQ0+x3K6UkHSrP8AjujOt+KO3NF
	xYe6Hs3nACYXJ8xRHbv9jtwUn/oZczCahR6oX
X-Received: by 2002:a17:90b:3c8d:b0:3b8:b407:300 with SMTP id 98e67ed59e1d1-3b9b41b3f98mr2036514a91.4.1797676792184;
        Sat, 19 Dec 2026 02:39:52 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9893b2baasm4695281a91.1.2026.12.19.02.39.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 02:39:51 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	David Sterba <dsterba@suse.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	Dave Kleikamp <shaggy@kernel.org>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	linux-fsdevel@vger.kernel.org,
	exfat@lists.linux.dev,
	linux-ext4@vger.kernel.org,
	jfs-discussion@lists.sourceforge.net,
	linux-nilfs@vger.kernel.org,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 06/11] hfs: report the direct I/O alignment
Date: Sat, 19 Dec 2026 18:39:35 +0800
Message-ID: <20261219103935.44634-1-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <d5ffbf7eb080aa8d023a5988951754455ff65b21.camel@dubeyko.com>
References: <d5ffbf7eb080aa8d023a5988951754455ff65b21.camel@dubeyko.com>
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

On Fri, Dec 18, 2026 at 03:05:53PM -0800, Viacheslav Dubeyko wrote:
> The series moves hfs_file_operations to fs/hfs/file.c. Sop, I will
> need to align this if your series goes first upstream.

Thanks for checking it against your series.

> Have you tested your patch? Have you run the xfstests?

Yes. On arm64 with KASAN and lockdep, on Linus' master 93204efc930b
with and without the series.

For a file on hfs, on a null_blk device with 512-byte blocks and a
dma_alignment of 1:

  # xfs_io -c "statx -r -m 0x2000" /mnt/f
  stat.mask = 0x37df
  stat.dio_mem_align = 512
  stat.dio_offset_align = 512

Without the series the mask is 0x17df and both are 0. 8 KiB O_DIRECT
writes and reads at that alignment work. With the buffer or the file
offset at half of it, they fail with EINVAL, with and without the
series.

xfstests -g quick (master 71641219), with 1 GiB brd devices as
TEST_DEV and SCRATCH_DEV, with and without the series:

- hfsplus: the same 156 tests run, and the same 13 fail: generic/091,
  128, 193, 258, 263, 294, 394, 465, 563, 597, 634, 740 and 760.

- hfs: the same 35 tests pass. 93 fail without the series and 98 with
  it: generic/016, 022, 032, 058, 061 and 064 fail with it and don't
  run without it, and generic/020 the other way round. fsck finds
  TEST_DEV inconsistent after generic/006 and 013 in both runs, and
  what these seven tests check before they start depends on what is
  left there; generic/013 runs fsstress with a new seed each time. On
  new devices, all seven are "not run" with and without the series,
  for the same reasons.

dmesg has no warnings in any of these runs.

Chung-Wei
