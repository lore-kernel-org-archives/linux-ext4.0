Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697157;
	b=QBa5WtIpZsBAAS/qA7bi8GYwkzb+nzc1txPcWrD9moKtcWKUnogCVp1siY2YSaXGgVSm
	 v96Hz7FEkLvxoixVS85zUrr0Ov19HX0YBrzMqctZlFHi3OZQCDBBMi+8cLVOJULMuUjAc
	 vlLLUGh/j0g5QMdj8+0B2CeQHXdm7ggGKZwZ+KXwMiIP0OHddPU3Fgg4mpCPe6eN7KAlU
	 813Q7rIq13TC7xdCingRKLHdtf7e4s+hBnAi89Bbm8dbfdTNw8rg9IojQZU1q8u+yOfRG
	 7FPNOotuXxw5B0sjMI6kQ/xfHggckSu8Yr7DDz7EFnsXZFXPnISCh2gI38salyvKuWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697157;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=NIq4unWo2Y3W4yTmdlSA1Cy5htBIioxvTOgfwf9f3ec=;
	b=uT5YhEKilGPtMR7iO4Ty8Oh3pmB5BNZxSafrRG0T8zHD+8QAWrz8W3qowknfP3edd5/i
	 qFvmlWSJuuhHklt3FNQe8uN4bEnHrwfCL8G0IVUVOcMt5rwEl75R5N8vi0ZHSutrzSkkv
	 VsA3O/a5yln7DpkEdq1WJuB3nRsbDpl12D0/D5u5cVO4sw53nd53Iu4eExUrcRMPD4d38
	 WBnZ2CQFdiRiQ4yWC/mGXGuDPYUIyFsvJOCeebr/p38N57QaHzGMPTaYWLtnWvm500I4H
	 A72EE9tTJjl0pNmVjlTvmWXKYJiT0vKz+CXsdjwzQcMLfMJ83W9rInEfob7IuItyRYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83949606A32D
	for <linux-ext4@vger.kernel.org>; Tue,  8 Dec 2026 02:32:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83949606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-6f4d828b9eeso276963eaf.1
        for <linux-ext4@vger.kernel.org>; Mon, 07 Dec 2026 18:32:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796697156; x=1797301956;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NIq4unWo2Y3W4yTmdlSA1Cy5htBIioxvTOgfwf9f3ec=;
        b=Zo9clarsO3cu4ldN+tNz+8kkwR93qeWFI+SEmlkYK2kHXLU2TbPPZfIkXYKkyCr0ss
         4r5QQWJcREvyGH2MA8+u6zrd1ofn5//NAOEve1vf6pI+uJ2SFwtci0cdE2A9ohaafy0y
         l3FTIbu+4BRg54fq/iDAgL6G6Wj5bonON3R0O0sB6p+d9xo3GJQvvHkOiA6Qep+oiIPI
         GVW0d7Hc2aDPl8jbZpIim65nXTwmqWNMAMOeZ5Bwe+/5A+81Ve55HeXXZjQvoYELya4V
         DwJvvUnWcE4M1ksi7NmBBzU2RWv4HwlXXkmFo0nT18h6m24ZNyi+OtUco66GeYgAIYbc
         9s3A==
X-Forwarded-Encrypted: i=1; AL+hErE7+E0lrzMY+AT7xINpcE98h2VjzeonJeKtu7ogBzZYA0CYjUpObz/e2UyxQ2JYJ+ejzEuEfmYy2X9y@vger.kernel.org
X-Gm-Message-State: APuU4Z+rzGLs0unPUvRonXczKyn5SqjYb1YyCFVF+4ad7dAq1Pe1/274
	I1LtJbsJzGHOc7/+stpANXMvEVJkY1WWORcoZdeACqVx6fphtXT2gsKvFnChwmnwhGJsFxFIsjc
	A0U/iJu6FOkZ6crDzJPx1fTKpxPclZsn0BRSDCiNmc2bDYcBe9I1BAl1mhEU=
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:83dc:10b0:71b:5db3:f1ce with SMTP id
 006d021491bc7-71bf21c7e63mr6903275eaf.67.1796697156520; Mon, 07 Dec 2026
 18:32:36 -0800 (PST)
Date: Mon, 07 Dec 2026 18:32:36 -0800
In-Reply-To: <9876d7dd-b48d-4f6d-9655-dcb27a87d545@huaweicloud.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b176c44.7375a9b9.1d867b.150d.GAE@google.com>
Subject: Re: [syzbot] [ext4?] WARNING in ext4_destroy_inode
From: syzbot <syzbot+dff60cf055441c35f817@syzkaller.appspotmail.com>
To: yi.zhang@huaweicloud.com
Cc: adilger.kernel@dilger.ca, jack@suse.cz, libaokun@linux.alibaba.com, 
	linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org, 
	ojaswin@linux.ibm.com, ritesh.list@gmail.com, syzkaller-bugs@googlegroups.com, 
	tytso@mit.edu, yi.zhang@huaweicloud.com
Content-Type: text/plain; charset="UTF-8"

> #syz test

Patch testing via #syz test is temporarily disabled.
See https://github.com/google/syzkaller/issues/8122 for details.

>
> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 07a62d8569d31..c477ffa6a16cb 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -4445,11 +4445,26 @@ static int ext4_iomap_map_writeback_range(struct iomap_writepage_ctx *wpc,
>  	return 0;
>  }
>
> +/*
> + * Clear the disksize-grow-pending state if the discarded part of @folio,
> + * i.e. [@pos, folio_next_pos(folio)), covers the zeroed EOF block which
> + * straddles i_disksize.  The pending block is going away without being
> + * written back, so no ioend can cover it anymore.
> + */
> +static void ext4_iomap_clear_disksize_pending_folio(struct inode *inode,
> +		struct folio *folio, loff_t pos)
> +{
> +	loff_t pstart, plen;
> +
> +	plen = ext4_iomap_get_disksize_pending_range(inode, &pstart);
> +	if (plen && pos <= pstart && folio_next_pos(folio) >= pstart + plen)
> +		ext4_iomap_clear_disksize_pending(inode);
> +}
> +
>  static void ext4_iomap_discard_folio(struct folio *folio, loff_t pos)
>  {
>  	struct inode *inode = folio->mapping->host;
>  	loff_t length = folio_pos(folio) + folio_size(folio) - pos;
> -	loff_t pstart, plen;
>
>  	ext4_iomap_punch_delalloc(inode, pos, length, NULL);
>
> @@ -4457,9 +4472,21 @@ static void ext4_iomap_discard_folio(struct folio *folio, loff_t pos)
>  	 * Clear the disksize-grow-pending state if the zeroed EOF block
>  	 * fails to write back and is discarded.
>  	 */
> -	plen = ext4_iomap_get_disksize_pending_range(inode, &pstart);
> -	if (plen && pos <= pstart && folio_next_pos(folio) >= pstart + plen)
> -		ext4_iomap_clear_disksize_pending(inode);
> +	ext4_iomap_clear_disksize_pending_folio(inode, folio, pos);
> +}
> +
> +static int ext4_iomap_error_remove_folio(struct address_space *mapping,
> +					 struct folio *folio)
> +{
> +	/*
> +	 * The zeroed EOF block that straddles i_disksize can also be
> +	 * removed from the page cache without writeback.  Clear the
> +	 * pending i_disksize state here, in case no ioend covering the
> +	 * pending range is ever submitted.
> +	 */
> +	ext4_iomap_clear_disksize_pending_folio(mapping->host, folio,
> +						folio_pos(folio));
> +	return generic_error_remove_folio(mapping, folio);
>  }
>
>  static ssize_t ext4_iomap_writeback_range(struct iomap_writepage_ctx *wpc,
> @@ -4699,7 +4726,7 @@ static const struct address_space_operations ext4_iomap_aops = {
>  	.release_folio		= iomap_release_folio,
>  	.migrate_folio		= filemap_migrate_folio,
>  	.is_partially_uptodate  = iomap_is_partially_uptodate,
> -	.error_remove_folio	= generic_error_remove_folio,
> +	.error_remove_folio	= ext4_iomap_error_remove_folio,
>  	.swap_activate		= ext4_iomap_swap_activate,
>  };
>
