Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798672013;
	b=MVvGVNvYqMODzmeYr9a+xppzJyflVqtFL/iVcElWIAPG4AUJvqOt4kIEoPq4Er2Yokv9
	 FWY5JpG0tKpAN45ntbxFW9LTMmDX8ay2xbsXHjCIC/qZYuomczaqqvLaNtwdC2f+Gddox
	 gRqgZULdicQrOsc6Pqc36a2ZhW1chQc2atz3iIz9UZmTVdXxnPIuM+O7ZuuCDG+8203QJ
	 fXgiIYpbs/RIR7/a42wJRR+O1BUxZZvKqR6B/dupf7kDp/P6So4P69iT+vqYkY9RsHv2p
	 e4HAFnPtETgfOKWV76M/Rs8tB5fiN5MLVlCOPHivh5Jduy8S2z0JYwl4J9Wk3fiijsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798672013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=SfiA6genkpEp2SGlPoGw9bLOs4jWX7R3GifKjEXpe08=;
	b=EHLK5Iw8GRExzxxTRJJjqs9vi3lXPufQfzmwcnOIZCm/dvoqEdSS7d96yg4E7VMEn6rh
	 +PWxUC6lvt0QuM39SSpnuzhuR+btM8tZa7sKfvyen4ypT8E89tVZPdz7sjXK8ewsiO4Ag
	 eCAaQzHqv8eshU/LSU6jRKopp6k42LGr4MG/RUMU3Bp4Lwy7aUo/cT1CwUgJ1lRQhTupo
	 dZ5/2KD2nNMZjSfyDk3p0KSTtpXcHf03XPpjoCE/ZYIMO8wgRtPC+B6oJOgk68W5Nwzom
	 ONSqg6OgnOvt7w4JelcxnS1hu4meIepn4WEYSK/2Z2ILPchVxHWFpaDnCzWMlADttdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=b9aESZDU;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA112606A683
	for <linux-ext4@vger.kernel.org>; Wed, 30 Dec 2026 23:06:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA112606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=b9aESZDU
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3bcb3cd4095so1714488a91.0
        for <linux-ext4@vger.kernel.org>; Wed, 30 Dec 2026 15:06:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1798672012; x=1799276812; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SfiA6genkpEp2SGlPoGw9bLOs4jWX7R3GifKjEXpe08=;
        b=b9aESZDUpC09+SwAKi06/r89dhy+u1lMX8MaczzNxwvygnumuOp/JGBYcJLEWSdHvD
         zQf+Sun93hUiTpUOoxCfo+HKeP6TNzmf08F+DAPrmJPHRh9h6foM0gwzTe1CJM3XNe15
         MEqiObwnAcE228ofgTRN1G83AtblI6huDlHGLqgmwFrEOcZfmv7LEEmdfaAzQ4cx/n3c
         zPh1dB7XtseWdE+iReKrsyB31nh4WaV6sWTX023xat1MXGfVJrBAskgS2KXtvnGn8Bpi
         EEa0JxjJVCX9QAvph/VloqfejJTYf8g1KIDv7j4aqtlBjyXU76eFES+FSUMv4ZDzPoDK
         e0EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798672012; x=1799276812;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SfiA6genkpEp2SGlPoGw9bLOs4jWX7R3GifKjEXpe08=;
        b=HBTSo60tY8J+4c292Ef+dNvW7C3OyildX3xFxEvVP6H0m57L3fhQ5PE96SO+RsLXzh
         r2DO76LiuspVWikRcRpepsFrf7sRVpOwxQHmcdGyiGF0kOZ3HU6dn3kpBOJGxPGPYuOF
         4//ivaspwfXfVBUQTdnPxk2mqyTe8sRVTo9giY/uxxGLy8mGglobh9V9B7VrxcFIq6s0
         OihyuQXI73TS5VGEIWWw920W9EtNbevLhPWxSKBqSYWnPBgBz0ahlDNmKNwxQzXhwBqi
         HtmC8kSbVrxGvCL2I8m1YU2+6IGeb+JoEJ1ajjZV1LKTUfQ6ZyMDCcXJGz1ciBQpRw1k
         8zNg==
X-Forwarded-Encrypted: i=1; AL+hErFtpKfiDWXl13eMRPjb/T4KIwOPej1x+SfjuWZOQqXik6Z3GSAHFJbgbFwfgEst/WQ8fbdIxo72kXCK@vger.kernel.org
X-Gm-Message-State: AB4q+uHaHDkxKejyO8QH/jaZj1kmCZt7FhliQMNNIFGocyvG/wP8tmwS
	afCvYZeiEjfJrr0JHkCKqYlEwuHREzjkNuL2q5GMQnoOd1mD491UHw+GTrEyvon2tbg=
X-Gm-Gg: AZFdTZf+JXcLYrrLmMeK2e4YGa/sajWBQ2HacOSKnH/RK5LebcsRTeyQKzFArIq6cT+
	tJS2zRFWL8sLlGDbnErE11IVDBIP/vLuV/WNudEafFNQIcCSINlF57tCdAFOBpzF4Jzy/DSp1px
	dnuUyofM6Z3lhCOHeAkbWSePuR3tovRZ2SzSDAm3qzPSHbyY1ZvLx1mozRT2AhTmJDL9ycQaVMD
	ZAbj6a+EFr3BFlTFsmnAyGewqaeo5vBIHy6mBv960+Jt76f6H/H+bIbpiU0ptYYTZFJWf1loHm+
	a2M+wdBLnTZ9v3z9TtkzKn/dHXv0X8ZFCE8VuSxguvxFCF00PyCZJJxRJRT603/YribhC/F/uY6
	SfHgMVt121oFL6Pl9GV4EQ4keLZ93lfW2B2gXmHvbltXkAJmhdgS0QHTMQnhzshHU8+/qtZjV0g
	PCgl9UTB5vXGFcKvJ+Z2swZc8r+dfQx3drBW3BwDuD3MVXVGFt/9P7APf9+YVmZHXjawOJNbq+s
	poeHp9eQ30q8C63W2gH59sNJoqLjdVO2xSa4IKm5ygyPGcxylTezwFGAvCNuITpuTZ6GVqDeYgX
	lLwipwGj8OZOsNtVkad6D857tanOa/e/q5KNOuq8SSUxLKI/Qr8eLlJOm+dnhF3ZHYrQ0+7cUd5
	UcyW1gBCyOSLk7zt0DlQ+xiJZqDDc
X-Received: by 2002:a17:90b:562f:b0:3bc:587a:3adf with SMTP id 98e67ed59e1d1-3bc587a42cdmr11259063a91.65.1798672012177;
        Wed, 30 Dec 2026 15:06:52 -0800 (PST)
Received: from smtpclient.apple (S0106ac4ca5ff81bc.ek.shawcable.net. [174.0.78.230])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcaa9cb2bfsm14498434a91.3.2026.12.30.15.06.50
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 30 Dec 2026 15:06:50 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.3\))
Subject: Re: [PATCH] ext4: reject resizing bigalloc filesystems with partial
 clusters
From: Andreas Dilger <adilger@dilger.ca>
In-Reply-To: <20261229120948.3499384-1-foresthhys@163.com>
Date: Wed, 30 Dec 2026 17:06:39 -0600
Cc: Theodore Ts'o <tytso@mit.edu>,
 Baokun Li <libaokun@linux.alibaba.com>,
 Jan Kara <jack@suse.cz>,
 Ojaswin Mujoo <ojaswin@linux.ibm.com>,
 Ritesh Harjani <ritesh.list@gmail.com>,
 Zhang Yi <yi.zhang@huawei.com>,
 Oleg Kiselev <okiselev@amazon.com>,
 linux-ext4@vger.kernel.org,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <6341D5B9-476A-4852-A232-C329076E68B0@dilger.ca>
References: <20261229120948.3499384-1-foresthhys@163.com>
To: Forest Huang <foresthhys@163.com>
X-Mailer: Apple Mail (2.3864.700.51.1.3)

On Dec 29, 2026, at 06:09, Forest Huang <foresthhys@163.com> wrote:
>=20
> ext4_resize_fs() rounds the requested filesystem size down to a
> cluster boundary when bigalloc is enabled, but assumes that the
> current filesystem size is already cluster-aligned.  ext4_fill_super()
> does not enforce that assumption, so a filesystem with a partial last
> cluster can be mounted.
>=20
> When such a filesystem is grown past its current group, the resize
> code may extend the group starting at the unaligned block count.  The
> group-add path converts that block number to a cluster number and can
> therefore free the cluster already containing live filesystem blocks.
> The subsequent flex-group setup also requires the old block count to
> be at a group boundary and hits BUG_ON(last).  Thus a resize can
> corrupt allocation metadata or panic the kernel.
>=20
> Reject online resizing when a bigalloc filesystem's existing block
> count is not cluster-aligned.  Do this before changing filesystem
> metadata so that the unsupported geometry fails safely without freeing
> an active cluster.  Filesystems with a valid cluster-aligned size, and
> the existing rounding of the requested size, are unaffected.

This seems like a not-very-useful solution to the problem.  It "fixes"
the resize by not allowing resize at all, rather than fixing the =
problem.

If there is a partial chunk at the end of the filesystem and the device
is resized, it would be better to "complete" that chunk and then have =
the
resize use the right offset for the rest of the added chunks.  That =
allows
such a filesystem to be resized rather than being stuck at the current =
size.

Cheers, Andreas.

>=20
> Fixes: d77147ff443b ("ext4: add support for online resizing with =
bigalloc")
> Cc: stable@vger.kernel.org
> Signed-off-by: Forest Huang <foresthhys@163.com>
> ---
>=20
> Environment:
> - Base commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24.
> - Kernel: Linux 7.4.0-rc7, x86-64, KASAN-enabled VM build.
> - Compiler: GCC 14.2.0, Ubuntu LLD 19.1.1.
>=20
> Testing:
> - Unmodified kernel: The ioctl accepted a resize from 65535 to 65536
>  blocks; ext4 reported block 65534 already freed and diagnosed a
>  corrupt block bitmap.
> - Patched kernel: The resize was rejected with EINVAL and ext4
>  reported that the filesystem has an unaligned block count.
>=20
> Reproducer and logs:
> https://gist.github.com/ForestHYS/96ef630df598499896113e09a84ad12c
>=20
> diff --git a/fs/ext4/resize.c b/fs/ext4/resize.c
> index 8bc79819ef16..4ae059a510c1 100644
> --- a/fs/ext4/resize.c
> +++ b/fs/ext4/resize.c
> @@ -2036,6 +2036,12 @@ int ext4_resize_fs(struct super_block *sb, =
ext4_fsblk_t n_blocks_count)
> retry:
> o_blocks_count =3D ext4_blocks_count(es);
>=20
> + if (ext4_has_feature_bigalloc(sb) &&
> +    (o_blocks_count & ((1 << EXT4_CLUSTER_BITS(sb)) - 1))) {
> + ext4_warning(sb, "can't resize filesystem with unaligned block =
count");
> + return -EINVAL;
> + }
> +
> ext4_msg(sb, KERN_INFO, "resizing filesystem from %llu "
> "to %llu blocks", o_blocks_count, n_blocks_count);
>=20
> --=20
> 2.47.1
>=20


Cheers, Andreas





