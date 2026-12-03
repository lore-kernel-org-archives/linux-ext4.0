Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323830;
	b=uMLcc0sVFwoTT4gpyH9c2Nz14wnad6m2e2x+R5LXoQXCuoAyGR9s5zHXbh9tDk1XLDdg
	 j6BSxkF3L6v2Y6LJkLzCr01HSme4x6du0Md8vtPbIAQqL29XBLDItAqqdi8LfoZ9dISvF
	 celE212dx0oIRataamvYN3YclJLYK93t7u1+ZKDhqasyoIzmOd6RGX7h02ZYPTeLzTBLn
	 OCuxYtz9NxtCTPYy5fMnUExoPmDhR2Z5eFshX6PbMkds3Fnb6Ia8qwYJqFeUuOZrlfNsj
	 PKnt8V5V4FHIS1n898Q4S3klsC5Tfr7fJalOv8ck0uCQELxzowZF83AkG8YT5HcVAiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5/b/xETL80UweLsqxfIei9OWeoZaeQccbg/naeP8wGY=;
	b=2aZiE4/vTX1tbbbUPcS8ltwWpZGSwciMkmvXAQCt90BuoViWXnsHLEK1BpnYvzpn9un+
	 5YqrSzELGkleQzsZ+9ETif6oSkS7mhWyBN/yHMDG+hcfo9+S9s35zyg6TPGZ3i1MWM7pz
	 BC+KaIq7z+emaXbpawVjyDLp7+jOkZVLjEG1TMVEC/mDPlxp9l4xLRjidC7wkYQsC8mkP
	 sHdDrIq+GpwNu6PtpU58vjwmw1lJFG+LSIyD5D8eiLlbJiBfkxohnF3+JYcbNGCFsermN
	 cabKQdqdKCoSQUSM4T1mOFX7BoiUBuWCRl70TYhlHqBwXf+1rTnMMPhhk6YObJFx5oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NaWfIQL2;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D0F8606A32D
	for <linux-ext4@vger.kernel.org>; Thu,  3 Dec 2026 18:50:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D0F8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NaWfIQL2
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso109024f8f.1
        for <linux-ext4@vger.kernel.org>; Thu, 03 Dec 2026 10:50:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796323829; x=1796928629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5/b/xETL80UweLsqxfIei9OWeoZaeQccbg/naeP8wGY=;
        b=NaWfIQL2FCEqCXdqOWnrVcWb5yu37sMrxab7nqyo4fJMzTZOq92aaQPzFhO7SVhReK
         KQ+ttVSf7HnBda6Ru9CmQAzLL8+WufIrtkK/67D5P389NeoiuNCHOmcGot/lxZ1echDm
         aAFw/KsHaIV4eziAmAexXEvzT5gnKc/g0CphvVOPhVGnRyAUhUCKQwDgpggTJQaOm7DW
         Z6ict2AiFazdWZzKtF2sHFo5lPMYEyoA9qndRr6UWQNKsf1E5OB46q2ZsNikC2ebWNUz
         GS76LfMpjcN+srWc8zLTGbwrvMz3SqnNQhPejM6mmpvsejzGJNwU2tGzKPkcxETv2lP2
         HCtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796323829; x=1796928629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5/b/xETL80UweLsqxfIei9OWeoZaeQccbg/naeP8wGY=;
        b=W20Wsult4RqGMjZhZggS0X94cW+BQAy4vxE6rwmZOZOptqKQ+9c8SlhzEaiJxR0Rg8
         ZjtpC3r/GsqZFPsR3fJ2Je4IGtH55lRLu9Jk8VKlEkcnOmUM0BYi3mF9CyuwTNyKCog9
         rH0WjwpqfzOdf2H34LQM3+glKd5TNrPIafjgXFX+p3DnBwYONdZq4ZuUdfFTnJ8UhaTw
         J55nBGAlLy2isj/ukvL/Vx05PA0XC/5yhyeMgEhmSy6naMw33VvllvOO87k3qBR+0IBB
         u4yzcjbOlkv5t0Bor5mP8WLmFbZbkxXNBhyNYO8wGOsRRHR2h+XyQ3Eu83jisL2hWQSa
         7rvg==
X-Gm-Message-State: APuU4Z8lL2QU4Pfl0jvKVUQncpecE3VRJ+8N9TiazAWoUumYfE2hCDdw
	oJd9PIUjXkx7IfiUZ+LRXjFhhdYRh2M9HDHPHaEzoAqxMA4+B/A2OViE7N7wHAv6dVc=
X-Gm-Gg: AZFdTZcMg3ennvy4faN8+FAw2ZSuvq12YM3CVZAKZiaSaItQfeBn5iKIRfkknKoxfsy
	zecQ9y2Pb1Kv0iaoTATNP0dm++fPoTxt7/gfGP1BpiXykrcRXPRe/S6GmK0i3Xx6FCP/N997phV
	V4TK84A3UetRif93aRTyzo05nmzjOZP4b6mQR30HrTiAdewssbPN4i6I9PTHdHhLL0MPNs6UyzL
	d0j3zRVKnovLUQUvz8jY6UWY3/KFRQIqXTaRpq9+HqZREhtWXCrOWDxWuSkHWjdmXKH6F3NGFf1
	bMg7HJqAYD2/+Mi/1jDSop+xMO7icKLS58IN9XFNHEtoN71sbOhNJV45YMx7dMywlqCky9vz6Hy
	2LIM9vYSTBV2zw65+cT8U55xQHSnDfOFCxMhEHfyaxqLS6Kn5kem4JJMVx0VaceJIkwiScT7mMP
	tz6krou0yxsivYq+0Xh6cc89nOsZqw3VqPPIqdM+l4cRJjLhnbuOTb/Il1ZIDDqWwVANL+rBWSU
	RVg0albnxUTvdSc5BYy3WFtfetRiTBITiX+Mml7rhen4Zbim5u3nbB+sp15rrpMteuMq4tE+xCF
	XxI46gXCk0tf/b5thsWXoGP03sqODKyD4nNJ0oZYH378cUSjZPcoN9QoXP7mgHLNZeu1zmAgnkX
	DMBF4
X-Received: by 2002:a05:6000:2585:b0:4a6:d298:8329 with SMTP id ffacd0b85a97d-4abb6b1b034mr85495671f8f.43.1796323828880;
        Thu, 03 Dec 2026 10:50:28 -0800 (PST)
Received: from Cluster2.powerhub ([2a0a:ef40:979:8501:225:90ff:fefc:9ffe])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm753124f8f.41.2026.12.03.10.50.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:50:28 -0800 (PST)
From: Artem Blagodarenko <artem.blagodarenko@gmail.com>
X-Google-Original-From: Artem Blagodarenko <ablagodarenko@thelustrecollective.com>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	jack@suse.cz,
	adilger.kernel@dilger.ca,
	ablagodarenko@thelustrecollective.com,
	xiaowu.417@qq.com,
	Artem Blagodarenko <artem.blagodarenko@gmail.com>
Subject: [PATCH v15 01/13] ext4: validate count against limit in ext4_dx_csum_verify/_set
Date: Thu,  3 Dec 2026 18:49:23 +0000
Message-ID: <20261203184938.422849-2-ablagodarenko@thelustrecollective.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261203184938.422849-1-ablagodarenko@thelustrecollective.com>
References: <20261203184938.422849-1-ablagodarenko@thelustrecollective.com>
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

dx_countlimit's count field was read from disk and used directly to
compute the checksummed range (count_offset + count * sizeof(dx_entry))
without ever being checked against limit -- only limit itself was
bounds-checked against the block size. A corrupted or maliciously
crafted filesystem image that sets count to a large value (e.g. 65535)
makes ext4_chksum() read far past the end of the directory block
buffer, hitting adjacent slab objects.

Reported-by: xiaowu.417@qq.com
Signed-off-by: Artem Blagodarenko <artem.blagodarenko@gmail.com>
Assisted-by: Claude:claude-opus-5-5
---
 fs/ext4/namei.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/fs/ext4/namei.c b/fs/ext4/namei.c
index b2753daad49f..1d3b71cd51d6 100644
--- a/fs/ext4/namei.c
+++ b/fs/ext4/namei.c
@@ -395,6 +395,11 @@ static int ext4_dx_csum_verify(struct inode *inode,
 		warn_no_space_for_csum(inode);
 		return 0;
 	}
+	if (count > limit) {
+		EXT4_ERROR_INODE(inode, "dir seems corrupt (%i > %i)?  "
+				 "Run e2fsck -D.", count, limit);
+		return 0;
+	}
 	t = (struct dx_tail *)(((struct dx_entry *)c) + limit);
 
 	if (t->dt_checksum != ext4_dx_csum(inode, dirent, count_offset,
@@ -424,6 +429,11 @@ static void ext4_dx_csum_set(struct inode *inode, struct ext4_dir_entry *dirent)
 		warn_no_space_for_csum(inode);
 		return;
 	}
+	if (count > limit) {
+		EXT4_ERROR_INODE(inode, "dir seems corrupt (%i > %i)?  "
+				 "Run e2fsck -D.", count, limit);
+		return;
+	}
 	t = (struct dx_tail *)(((struct dx_entry *)c) + limit);
 
 	t->dt_checksum = ext4_dx_csum(inode, dirent, count_offset, count, t);
-- 
2.52.0

