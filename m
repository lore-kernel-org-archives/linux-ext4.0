Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797672107;
	b=WZYtm6JvrNc0lR0TP3W0vACmHLX6/dEJHPQqXQCy1aVxwxhjC5mC/vxXlJXRUdSc4vt1
	 vMwFC5EMMcwH+4kYm++I3I3Ws59AJ1rlxlcCpp8jHz7CA5/qwlQucIlb5VuneBtrbfy6u
	 MvOY+OAVCyaks1XQdj2BgpQSM+eAXO/G/Vm/e0s2nS6ciEBOey8jp2oaKud1tRbdTEO4W
	 b6nnqC++i1pRDIK+F9Q52u9pf3VRxbIUKAWOvqtR+1ucaNqgGP2F8rEiITMH1n+67LH7E
	 JhzgkPGv1SVakKNpiigeA4gycqm1rfLwrIP40swR1ps4DDWERR5o2ywmN+x4xZWNmCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797672107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O+pgW4xyp1Iv6U5FAgvwxtIZCJXXDnfyuC+omt5PG7Y=;
	b=NezcHRDyHxxe/KGe1zPaStqT4e2qOQyXLPP6ZPYTO38VoAlTkqtIBnWWPnSpmMOIGtGG
	 oMwgRiv7YDDWpIvy9KDiiocn1Z+SZQwkmsi8kQlSfJKREQ22AFlEp97rSCnO8yqRxmzua
	 x9ctCq3v3hSfXP3KKSzgv7BMqA3gBVW2ZIuyjbux0pmRtTsB2rAJs25HYfhrRlPVZboFC
	 vzaJCNZuP4D4hhJnM0iGudqz39ep1DawxI/+kV/V9cJ43O72tqjPt//VEpn8NY2SVIOA4
	 wq7IL0sjsglgShkP1NBL1L5JFR892Fd2bCW8qeWEeiYb6HYDcs5u3O3cFDH+D48Eqeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rTZw78C8;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB6F4606A336
	for <linux-ext4@vger.kernel.org>; Sat, 19 Dec 2026 09:21:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB6F4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rTZw78C8
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b5912156e9so402150a91.2
        for <linux-ext4@vger.kernel.org>; Sat, 19 Dec 2026 01:21:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797672106; x=1798276906; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O+pgW4xyp1Iv6U5FAgvwxtIZCJXXDnfyuC+omt5PG7Y=;
        b=rTZw78C8b5oVnVSIllBVkZZsUwoiGZgKwlWl8Z5e+f84N5hmD3Uqx1plgF06Ol7haT
         JZqMmhUucPq6UCfjQiOat6oKrowFE4fbz0nxRq0kJEyCXqE/F5mRObcIskt7uKJ71MSc
         A8WvwzGSRPVc6gzEW2GzrPIUXdOXDVtX6hY5EVXiMsJUIfItNG4przfUQlmsnKjX4pes
         PdDc62p3FPM8Ax0rjSpW3Iwq8T7xwAhQCIt6D0I6pPcHPAZ7c8bI+3vxD3RpFAxjAzdA
         R9tajDTybk2XcFar8aOWCmDI7KDtY2u426s7ymBRongF2r/TVF9lUj9jlSlhL5q2pTx5
         9Afw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797672106; x=1798276906;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O+pgW4xyp1Iv6U5FAgvwxtIZCJXXDnfyuC+omt5PG7Y=;
        b=JsNLxMHy6pdH5Q25LuUSpsAzh9jYy/KNIlHPjzeea1H2o+ZPsV8LD3fx9ZrAwJ4HBW
         k1/LOLojmsdKmVtjVOaGwEFmDFzxpMgnpcQ2Hb+DwQolcA1qFY60Olv1y94rZCdD59Nz
         473hD1cG4ugjt+hjT2xm63hhUXx8u+o9xHdt1z84ccXMKDKcIeka/Wl4MebtE05cPu/o
         qLOSvxHrs1smfKLZfT2lkrwvCRC+1RaEApebt/pfRao5ftAiIP6LWhJDMXf8q/czRds2
         eh7Txjk0hQdEYhg9mtd87oC/JlSpd9DxShOgRei2tJwMx8I3fuEvZoNw2lGaG+OzU7iN
         Ws4g==
X-Forwarded-Encrypted: i=1; AL+hErHIyD8KcUkd3KURNHPuFblzRnRlfqDWOmj0lxwAQsnx8AgYQpANO3+yfWh0gL6E7eSLyVgLtSlCs421@vger.kernel.org
X-Gm-Message-State: AB4q+uHzbimLJB3yriCNtup+K3nzIh++D9T4pDg3mRCSx7ec9B1p16Sx
	NDyxQ8D2CcPzZDQdLPFzTYTpvD59SaeXGUeyAJppphkwKavgwagg93NJ
X-Gm-Gg: AZFdTZcC7L4APfC2Gs377EdiGhx1kFlrLlsPh64hCGwBqcPKM+zMPR112NAwwL0FQa7
	9sI1jCWjZEqWdqnniF0F3KJ6jmz4TSYeSBgB/GwhqajZ7fqaeY9LghVAg99il4R6JTsA8Nq8P9f
	tsWRBDP7hu/dh3G6+JSmuXnCkElc9ozlvRXKglp22GbwZkQM+/VnVJWwPJmtC5eYQX7z8Wq46Pa
	vdKuLuD3/kpe2SS91Mx7ANwkLFjqpS3G4LNPLWrNDsmIbVDq0pKWcvw05mI9rNYXSaMyxAQifqr
	bz5LDqXduB29XvPDJf+BE+P6Upc9Q0oUtAxHcmrNC36tsT3hHduFTx3e6tjh/lPUHoU7ALcObwA
	Dqk8yhQrZoCLnjnk/LIAMi1yBzoyHJpbSg5MzdqbI1wYn62ePBt83SrBp6iUkyUTRmc+NSGqoEi
	9jWwprq+TgUeODMi7qar0xWuWTgjuVnOfTcu8iNAMETAuFe0a+kOxxPsbVe+8RwmPf6K/lq2/kw
	OYIF+r99I8gZ6Z8aRYZB2CH0iCvaIWhZ3XLp3BCDpKeqX+AQE89aVXJ+f40ft7FvNPC0q6XZgrJ
	zIpqrYfPtw2SrdIgOg5/jJg5l18gtbhS2QHYbaRPtywHfh+fMnNss9KVBSgaDdcI3CkhfmteEBS
	t8i5VD7RJA/sdv5BN7Erc82s7MSnvVxo3ObvJ
X-Received: by 2002:a17:90b:1c0a:b0:3b9:836b:c850 with SMTP id 98e67ed59e1d1-3b9b405b4e8mr1705936a91.3.1797672106019;
        Sat, 19 Dec 2026 01:21:46 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b086e607sm2098650a91.7.2026.12.19.01.21.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:21:45 -0800 (PST)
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
Subject: Re: [PATCH 09/11] nilfs2: report the direct I/O alignment
Date: Sat, 19 Dec 2026 17:21:28 +0800
Message-ID: <20261219092128.42905-1-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <c2da13fde2e8be6d06a0b8291fe8acc031d143b9.camel@dubeyko.com>
References: <c2da13fde2e8be6d06a0b8291fe8acc031d143b9.camel@dubeyko.com>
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

On Fri, Dec 18, 2026 at 02:44:11PM -0800, Viacheslav Dubeyko wrote:
> How did you test it? A line in the commit message, for example the
> xfs_io -c statx output on nilfs2, would be enough.

On arm64 with KASAN and lockdep, on Linus' master 93204efc930b with
and without the series. For a file on nilfs2, on a null_blk device
with 512-byte blocks and a dma_alignment of 1:

  # xfs_io -c "statx -r -m 0x2000" /mnt/f
  stat.mask = 0x37df
  stat.dio_mem_align = 2
  stat.dio_offset_align = 512

Without the series the mask is 0x17df and both are 0. 8 KiB O_DIRECT
reads at that alignment work and leave nothing in the page cache. With
the buffer or the file offset at half of it, they fail with EINVAL,
with and without the series.

But Sashiko found a problem with this patch [1]. nilfs2 turns every
direct write into a buffered write, and STATX_DIOALIGN can't say
"direct reads only". When f2fs can do direct reads but not direct
writes, it reports no direct I/O, see the comment in f2fs_getattr().
And nfsd, when set to use direct I/O, splits writes by STATX_DIOALIGN
into direct and buffered parts, which is wasted work on nilfs2.

So in v2 I'd like nilfs2 to report 0, like f2fs. loop and zloop take 0
as "use the limits of the block device". The commit message gets the
statx output. That changes the patch, so I would drop your
Reviewed-by. Is that OK with you?

[1] https://lore.kernel.org/r/sashiko-outbox-277370@kernel.org

Chung-Wei
