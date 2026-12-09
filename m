Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796822260;
	b=nJeNYu0m6DjNbrLZMk96grG5rc9kkuONEIrVDanPihKBPfQjNzb+K2R/pQ4ZoIGETfzk
	 g9oa1yQKkm8YHzR10YopVyYbSLo/BWL9K94O3fiO2GvQZZOM8e0xWj8qJYEY53rYac3/o
	 f/t9s/IvZDtmgK+9SfI4ALO4Ff5+3upp7sPz682wtnW9LMd1bxY92ZZDlXNKgtIvenNhf
	 tWWGYiUcPCyvCgUh2TFI0XCL+F2krl5I6w56hHDr7QJN6shwF09MOR1dq/1ZTaGjXQzo/
	 gOG0esoY1zcHEtiR0Bcqy7e2qNdGZxhY+Kk5zuD+yxwq/26AYklPfgy7nPXQF5cKOaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vWsK391h9JeEVgGwateu0uSCU35UxmJ6eku/TKqiXcE=;
	b=a8/w4V/IxH615bGdjntmkuewtCEEDifdmmh2fj20/slQmRnQj5MpsH0K9lVHQX4HLFum
	 JxMSo/pnP7q3ZanVIG/VRBAOTCQCAlQE08/dKbsb6P49nRx5ca0Fj4GxpexynYgG27A2b
	 pUldcmFNoL9TUfyrR9V0/24HBP2349GDKH0bqV/GoF27otblcEDJJ+PwUBUXISA8miXay
	 EwSfFa34pXBFCwP5O7TTvNPkZcuQCKuHijaAucUlGPQqpvSKMRKGnvPCt7dqoXlhB5X4p
	 FMzrY10nfqWsQuFaTnWLr3sFA+Uo5mUY6kNp4o/C4ztSZNGKZWyGVkd97bTd9P0vRnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MSHFeDGm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1004E606A31D
	for <linux-ext4@vger.kernel.org>; Wed,  9 Dec 2026 13:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1004E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MSHFeDGm
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso3547896a12.0
        for <linux-ext4@vger.kernel.org>; Wed, 09 Dec 2026 05:17:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796822258; cv=none;
        d=google.com; s=arc-20260327;
        b=fpoA3v20uOlI1kDgQimVCectssy+VdfMVQLN9hZ2KI3syGiZgkIeQ5JlTsWOYYBQz0
         l5MU1liSM5NEUm09qX/zvnLe0cZ896lHLcEM0pde8J8CFsnsny4KaMJ6JttkVm8cugAN
         T0HkK8tWsNxUtFMsjzwPDwpiZzwAI+Gl3JAI5ahzECY6VxgAvKv4yXDEe00EB0QGGJS6
         3ylABundnyDKjpN5gZr24JuIfZEp/zVOC3y6VBnLGmNnLGurhUrZksZAhFOXLQS5gGKL
         3x7VQXPHdL1aw10ZoqKP/pTNYnFmNWrKMRwfM6Tgw6nsyclDjSxUAL66My1RTmTRY/ZP
         /WNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vWsK391h9JeEVgGwateu0uSCU35UxmJ6eku/TKqiXcE=;
        fh=RfeiCEIoPuUSEfkSIBqhaHEOAYt7hLwfIQsJNNHGvXU=;
        b=O+L2uGyvGQHBrSA1h57MZJglhBgCd+ysRFshyClxF/fD+AF+XdHrebYr/lyB/PM1hm
         VcPENSJUrj6y/cwYCbErBVbEWIMXkVlh21ekZvm/lZDL67lC8doP1fT60vbGmrEkcRQS
         jKK9IKJttmLrHk2iksGRoCuIS4Nt7YCjWh4H23nGytsDXyvHjL9ykNfnpMBdqJRwhSlm
         PUGkjN6t5TwHoel+18x/Gm/nxp7g0AzXdiCNAvXxecQL8pnX06dbAqR9AnYewGdY03Tf
         BNgg3UaOG3ZzI6MehMaSzIUc5cuV/7FKsBqofNvVTo+9/fiSe7urFQ9xUYvRpV1TKlUy
         yrjg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796822258; x=1797427058; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vWsK391h9JeEVgGwateu0uSCU35UxmJ6eku/TKqiXcE=;
        b=MSHFeDGm20MsdWSNXbYeckaeZgmrFEj+olqNmKUEe0jdn66TaYT+tQLE7VBg6HPibO
         055V8Ig2bA1GB1pq1l281tmBima7CYpCu49z3ix6xEH9h3CD+/Zz4cfLVbJEm930ZvNy
         1vuGrgtRKpL6hkRlnrX+MDBmssvBmkxpzW1aMXqQzOHOu4F0uV8ZFJtJGNpFxbn1AlUF
         PjBKf7aIuM4J4vUR1F03ykD0TJk0fth4WbzQVWV916b7Qo5KpCSF70jYwmeWfGmQbjIR
         HyYodmvNYKDxD15ZYKB3KN8iyKwKgjmZui9W+wGVPJ8axYrEYUiEJjsZtBBjyLtWlVcr
         +s1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822258; x=1797427058;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vWsK391h9JeEVgGwateu0uSCU35UxmJ6eku/TKqiXcE=;
        b=cK8IIFlKt9XfgyM3aBqaOeaSZYoQyZLWQbmWMC5EbneUlyOYpvtxcvR4n8o568KREf
         MwGXYUXotXJOqlXQp3XiecGgGht9G10QhStwZLtHU5f1XJavqWnyYW3jpOu4GNAiaA/N
         AYea1gJ3Ke/GYIDnYqil9ABnJCdqFzblDdCWVzV6wM1dzldOIkvM5mJKeZmXhmbEW6KO
         XNaUI9ZJkwwegmLALEAPK1EmB0LSRc5y9FrOlavXHztaU2hGotH6Ufu9MgZyuUrIJQbq
         iaax81t5h90F2W8nWg2xerfEDzMYm6QLBljT7ZuVLixYIvfuO3ehFJzcVe82HijbeLF7
         CPIg==
X-Forwarded-Encrypted: i=1; AL+hErHvc50X7HcOPSqyjPd3Yxi12lE5MzkwiiurerLT0CmqAx59bH7b1LFHacdjYuKN+BLbzsiT6+XPBOkp@vger.kernel.org
X-Gm-Message-State: AB4q+uEQe4VVT9MSI6YnisTy5mnehLcjr1+8+Xahe5RqN8l3SCW5XTz9
	+O/98ohKY5WSq2gAy1Vy30EOtyFpuaQ7UfFLl9oYkpr9Uzb8Y6lWXkpPS4BkE5IFR5dUF8LYqzu
	CzO7NozMPdkKhYUObn3eFovGDUoOAfYk=
X-Gm-Gg: AZFdTZeCt1Bma9dX4WtFAMn3JuKk20rK/ZBs5W5nEsAjmLIFjLefms6ER8xjE6r9MTM
	VRXyHFrtTO/u2a5aSv3psa0v3B7NmLfN1mOdDJG9kBKDUzMQOKYLhGa5nubRP8vpD7wMwdBDnk6
	ppLsaQnNUFCDNMTCvoSqafFGvfJQAFoWh8wj6LPjUKAkGo1vk1fgHdDyj+ARqq/MIlVWpI3PBIR
	N23rni9ffkIggfLg9wS5zxdCO6wyVEDyCJMyaHMcWfzgsQBERQU1K+e7bzJzJoTsBZOWLyy3gN0
	4ccbgtC0SzB0IQJqzDdEmVJJgCw+vezZ50Nr4EQtxJaqOS/zBFI5Ebbj6sSi1gXpGieJcB7wJCW
	1j3z0y45aak63o42uFvSxCeqixBXE1C4h1F7F704qw+Vm5AkXghVyiBLj1BSTUKsrophC6g==
X-Received: by 2002:a05:6402:d0b:b0:6bb:1300:89fe with SMTP id
 4fb4d7f45d1cf-6be65e1a9c8mr1551512a12.11.1796822257685; Wed, 09 Dec 2026
 05:17:37 -0800 (PST)
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204140055.832696-1-shawnq1@163.com> <n5vxpaetifskamdsacgvg6kxjeo4fmpshquil4cebbdwc6ueru@5nlt7hweuo34>
In-Reply-To: <n5vxpaetifskamdsacgvg6kxjeo4fmpshquil4cebbdwc6ueru@5nlt7hweuo34>
From: Amir Goldstein <amir73il@gmail.com>
Date: Wed, 9 Dec 2026 14:17:24 +0100
X-Gm-Features: Aa3M54o6I3rfoHJfZh3CY17T7fn3ipAxcw-xiVwwixBMP10nqzfMOkv_IRF8dFQ
Message-ID: <CAOQ4uxjpfLdN3zAfXr05C8zOmhMbAV72evkjQRHtoNR1-DCXKA@mail.gmail.com>
Subject: Re: [PATCH] ext4: check fsnotify permissions before MOVE_EXT
To: Jan Kara <jack@suse.cz>
Cc: Shawn Shao <shawnq1@163.com>, tytso@mit.edu, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, Ritesh Harjani <ritesh.list@gmail.com>, 
	Zhang Yi <yi.zhang@huawei.com>, linux-ext4@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 5:46=E2=80=AFAM Jan Kara <jack@suse.cz> wrote:
>
> On Fri 04-12-26 14:00:54, Shawn Shao wrote:
> > The EXT4_IOC_MOVE_EXT ioctl manipulates file extents directly without
> > running the permission hooks used by regular reads and writes. Check
> > read permission on the source and write permission on the donor before
> > moving extents.
> >
> > Built and tested on x86-64 QEMU against the base revision.
> >
> > Fixes: f156524e5d72 ("fsnotify: introduce pre-content permission events=
")
> > Signed-off-by: Shawn Shao <shawnq1@163.com>
>
> I guess this is motivated by some AI analysis, not a real usecase? You ar=
e
> walking into a shady territory of filesystem specific ioctls manipulating
> files where what constitutes a change worthy fsnotify event is a bit
> unclear :). In this particular case the *content* of the file shouldn't
> change after the ioctl, only the underlying storage blocks are changing. =
As

Yes this is the intention usage of the API but certainly not a promise
(unlike FIDEDUPERANGE), so the no-content-change is not a good
argument by itself.

> such I'd consider this a filesystem internal bussiness and *not* worth a
> notification event. Added Amir to CC just in case he has a different
> opinion.

Well, there is the precedent of XFS_IOC_EXCHANGE_RANGE, which
calls remap_verify_area() on both files which onvokes theLSM hooks
and sends the permission events but *with range*, which is a critical point=
.

No application is using FAN_ACCESS_PERM it is useless.
For an HSM listener, getting FAN_PRE_ACCESS without range
for this case would be useless as well.

Assuming that HSM would be filling missing extents on demand,
the thought of HSM mixed with defrag is concerning and most likely
useless as well.

So I am leaning towards, leave it alone as Jan said, but if anything
is to be changed it needs to be a call to remap_verify_area() which
also performs the LSM hooks, not only the fsnotify hooks
(and with range).

Thanks,
Amir.
