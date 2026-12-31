Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798736133;
	b=YokeDw/1SKSBmaQ/yP2WymksXshfE5+qvZJunfBHprKuxepghv6gi17ZGHBXBzy2OuP2
	 ZVg9etzkVt0FwFrjNNEMciu7AQNaq+91+2uslZDdfL141499hzLr2BltIrPn7PIRHdqIu
	 pVWt96neqd3pu65x9ZBoMJCTExL4kGZO3hj7VpHADh8FyAr8naixNQgmeH9amrT0IVEGB
	 pyJOiKrfAAs4QB++CyIHvXMLuyUnpNSAaXdno7QdXwuZK8Q9czMC75cfRPxfPlDUYFYTr
	 DQzdI3stvlom3nzaCzRFBIe36PpKeiRp0EcVzmuiHu+GVKiWKlCvViIzRKOZtbBS38w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798736133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nzSsgIWGGsw0Sze5mIhDzH3NRy5HKhkQAikNYkgPovA=;
	b=RR7WXwggHuAevW9i+AFwWO85wZhi+v8vFS2ZQyRf6obZ+GZzQAYnVlMOIsfdizvCFO0h
	 H2AKmQbmDZ4bcOranzwFuPCGUX/FOau+zFhtK3l16iutFlsBBkMlwRkZNn+c9BFw6F72N
	 reZrH4VwTAHwha6qv3u3iLMgIXV+T6KhsTUoVTm111wQaO8gOZDc70JoYvNK2RRhRKKSc
	 vuoFToE//Pv3T7XATpBsoVF9li9tl0ie9pKLrgUDpk6aFXkmW/7VIOHBGeSDyVU+o8+eC
	 aMyPk1k5oV6PUuihw5Z7vdVoAw0U/2jp+GcuIeLvEtXyqu+6RURc65lK1MXWvMolxMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=drpetric.com;
	spf=pass smtp.mailfrom=petric.cc;
	dkim=pass header.d=drpetric.com header.i=@drpetric.com header.a=rsa-sha256 header.s=google header.b=Mqn+ZoTa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8340E606A683
	for <linux-ext4@vger.kernel.org>; Thu, 31 Dec 2026 16:55:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8340E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=drpetric.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=petric.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=drpetric.com header.i=@drpetric.com header.a=rsa-sha256 header.s=google header.b=Mqn+ZoTa
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-681f81f3580so5769075d50.1
        for <linux-ext4@vger.kernel.org>; Thu, 31 Dec 2026 08:55:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798736132; cv=none;
        d=google.com; s=arc-20260327;
        b=tBnivj0ouUYdgD6gmgsy+Oa5ohNcKCW1zAGKp71BbHheWd/mPIJQf5d4XX6xjzTk7E
         zvfERZUHr78LnuMKavbS9PQnXtaoMEMJ+8oHBUXOFFn6VEJC0qwgpq5TyrWB/gUWZXni
         jTOxHRUsvsWGL0aaQPEKjRYZRzU0FNe/egfY53n0nX1mehss9ZsHjppxOWqnY12IMJ8U
         mbftMr9jQOGxKaHjRvxjZoZQ+XbLbEptzbIAs2GTLdtIdZFEm2es/PQ5h9xKjZiChrET
         Y3LHJ8YmB09SwCJyqujkIAV3jUwubgFJEmEd/8k7bANpd8bFSJEJ3qUQMeiTPOOhPXec
         T5MA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nzSsgIWGGsw0Sze5mIhDzH3NRy5HKhkQAikNYkgPovA=;
        fh=MrirSOen3muSyBWe4m8+EQ7tWJwAe78ekx/Dx87JAoM=;
        b=n50Me6dU+5oc3pGC9jEmhb9HBsA8U68gzxHdBINdZdOdWtltWIx7T91AUItb8yK7Pl
         sFrqFHVjRjzAFC0h5kwoo6tW4zNLuRs39J4DdQrDJ3ZZ6Fp5XJN0r4IiT+8MCwoKx1VS
         6zk/iAz/YLdJjGwR37t4H6LhFdq+pWrqtptX+TthEBvV3e9L+KfbQFq79TJIejyQFg3p
         Hn2fT9GZRA/CpYe3yIQGtOn4BboTAYlrq8/Oyy5r++PjFZV1Xxi6scgse1zJ+mesgDkc
         IQxs5O1kffsmq0g58rhEq1ddYpHE0BgAiZQM2LShKmwbKOMnWd4j8xxQin3wwug4sjQ+
         IzJg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=drpetric.com; s=google; t=1798736132; x=1799340932; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nzSsgIWGGsw0Sze5mIhDzH3NRy5HKhkQAikNYkgPovA=;
        b=Mqn+ZoTaLbJ13E+T+cl7Y1q+Zg4UGLZ6qd2CJhpK0s9lxRJs1W7fRiiz6Da4F14v70
         dUkxoFdcxkruAWESVEp7PxTYnww0YpvD0/unc1bGTm9e3ToWZd9t64oQoqJXib13KpaY
         e74ou6Oh4clLgyX2LOgKuwGWZaZjepzK2m9zoIsBHEz1LpdZ5R6oItuvjHA3YXZvJzt+
         aBxjD4ZjcYte4N7ImLGTTtUaLPKu6s9zvrMPGJamFIv+zXkP7DXUpFGthL1jA090B353
         aWUmlebtw6SLduwkhf/4Be3YvxReNhYARMi4haEpsuZm06gPC/pREk8S0ic5Eo0SNh/i
         j7ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798736132; x=1799340932;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nzSsgIWGGsw0Sze5mIhDzH3NRy5HKhkQAikNYkgPovA=;
        b=i3ZKqvd6b9QATrz4aApagMro6mghzQFcCv9ARO1wbxLU8O3s0gELRoi36Cdye2e2/o
         fY9ag/ZgGcVdEkbGN4dt7MNaq5Socs4RFiu9QdTfXFwmnMWRqKsdP3TgPVdSJ3und+07
         H/6BKNR5WuMjNi80KL4skNCUlPkTHeI6C+zhReqMATMnYT6k7qS28OjCxC9TqXvABOUI
         TukfOEzERcUTefV14jnHqjKZD+sNoMJIyEp5ocPiNPzWnTaCUSGf5zylBnFlPNCju7ZU
         XQChhwZasM0PlYzKV1Ya8q3sYhmJvudkElN2lLhPnG7u7COsz26BMK4TsiI84qwha7eE
         +EwQ==
X-Forwarded-Encrypted: i=1; AL+hErHDWMvMK/PAQhQCZWt0kSZGqcr2ntbryY0qabaoyiaRYx/5TplOKlIJdfjQTl0craawjP9TIbVDfUbY@vger.kernel.org
X-Gm-Message-State: AB4q+uF+4RzWAzt/g6rHS8hLm5Lq4OgwC8TX3qlQUCnZFgK6aHRrWzUs
	K/zuSwE65acYE6SJQUuPwDDYL2eA6J2kGmMLjf96IbZda5z9o3cNa8fsOtes4aA9EOyyqykhJo/
	2PL7CQmfhErfCXLg4KWKxISXhWoulySlpSYk996BkgA==
X-Gm-Gg: AZFdTZc5VZ4ApcR2ZWl0TRDLxcxv9Hkc7PDz9873BHF6/6mRPmkmfLmGNWfOiGXD0JM
	U22CoqgmHsPHdFQl2VrlH89IDGjn2ULr7a4tuZME/PbhcA78XWirS4poit9lI+6q1CIFDMZ6oGl
	LLbEJCDyiNKlHpMVjLEwMzfYIjcPN4daOyG5tKxJmrLEsKWc34TGvOrkt9JU7JY7tjTy4JvwWxK
	oly9NHHXyI/NFhxfxHlHntfmEDJa3hkaynaJhvJke14P12iTuGjnAqZ+ix0GxZe14953/qTr3DU
	lvMGC14lpcPTD00oXkRuDNODtQv6zpEzXc8MKzSNP7c455LDzCOQQJsOOo6PDo/Tultti5oiK9u
	0WGGCBCXcJYMpgtl/2VokrvRecSja9stwcfw3Bx0qUsodf3riu415VfUyHVIY03w+gijRb136hK
	fpjBSsojcezVT94bnPzfkZJjfBpckh7rsHqxQWXr7enuE+jSnGNhKN5SyppRB8DRREJZrAzpxzC
	YTGAjrD98f4BuTPBV3HLVRXDdwdS1/QhfCWTYPq5Kts7sahgiMypAd/tcmZHWrh6Ytuw7CN3QSi
	OSH2+SFjvuOBFS8niuwrHa7MU9xR206BydHd1OfQwFtOhb72/qM9ortqDDbsIRKGux6J9spoPOA
	=
X-Received: by 2002:a05:690e:400e:b0:682:f9d:4549 with SMTP id
 956f58d0204a3-6820f9d54c2mr8143490d50.6.1798736132411; Thu, 31 Dec 2026
 08:55:32 -0800 (PST)
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAJuH0wCpN=QLvc-XeCst4ZKXCug0YWRMdvNxs+nttQnoT3P-BA@mail.gmail.com>
 <20261231103156.2993071-1-sunjunchao@bytedance.com> <31c145fd-3594-4f67-8592-b43ae75ea8c4@gmail.com>
In-Reply-To: <31c145fd-3594-4f67-8592-b43ae75ea8c4@gmail.com>
From: Vlad Petric <vlad@drpetric.com>
Date: Thu, 31 Dec 2026 11:55:21 -0500
X-Gm-Features: Aa3M54q2MlWDqnfrqpVlJeh1H9Xk9mvdoAZpniWREV1f5NAvqHA7FkIoktI6Dbs
Message-ID: <CAJuH0wC_RM5RYb3VR63RDk7p-U-UHPeS2q7uwhtYxNdW4rzD+Q@mail.gmail.com>
Subject: Re: ext4: silent zero pages in files written near ENOSPC (7.3.10,
 delalloc + dioread_nolock)
To: Zhang Yi <yizhang089@gmail.com>
Cc: Julian Sun <sunjunchao@bytedance.com>, vlad@drpetric.com, linux-ext4@vger.kernel.org, 
	tytso@mit.edu, jack@suse.cz, libaokun@linux.alibaba.com, yi.zhang@huawei.com, 
	ojaswin@linux.ibm.com, linux-kernel@vger.kernel.org, 
	Zhang Yi <yi.zhang@huaweicloud.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Yi,

Thanks for the explanation! If I understand correctly, you and Ojaswin have
this covered, so I'll leave it with you.

In case it's useful, I ran my script on 7.4 with Ojaswin's v3: there are no
more silent zeros, but syncfs() still fails with ENOSPC conversion errors i=
n
the log (your issue 2). With Julian's patch 2 on top, it's clean.

I'm happy to test the next version. And thanks to Julian for the quick
patches!

Happy new year as well :-)

Vlad

On Thu, Dec 31, 2026 at 11:19=E2=80=AFAM Zhang Yi <yizhang089@gmail.com> wr=
ote:
>
> On 12/31/2026 6:31 PM, Julian Sun wrote:
> > Hi Vlad,
> >
> > Thanks for the clear report and reproducer.
> >
> > I reproduced this on v7.4-rc7 and traced it to two issues:
> > 1. ext4_convert_unwritten_extents_endio() falls back to zeroing
> >     surrounding blocks on split failure, silently overwriting live data
> >     written by an adjacent io_end and marking the whole extent written.
> > 2. Uncommitted freed blocks (s_mb_free_pending) are counted in
> >     s_freeclusters_counter immediately, allowing regular data and
> >     non-reserved allocations to drain the buddy bitmaps below
> >     s_resv_clusters and trigger transient -ENOSPC during end-IO extent
> >     splits.
> >
> > I just sent a 2-patch series to fix both issues:
> >    https://lore.kernel.org/linux-ext4/20261231102756.2988662-1-sunjunch=
ao@bytedance.com/
> >
> > With both patches applied, your reproducer passes 25/25 rounds cleanly
> > with no dmesg errors. Please feel free to test if you have a chance.
> >
>
> Hi Vlad and Julian=EF=BC=8C
>
> Thanks for your reports and fixes.
>
> AFAIK, there have been quite a few regression reports on this issue [1].
> The problem was mainly introduced by ea96cb5c4ae3 ("ext4: don't split
> extent before submitting I/O"), specifically:
>
> Issue 1 (i.e. the one you hit here): After ea96cb5c4ae3, when splitting
> an extent at endio fails due to insufficient space, zeroing out the
> extent corrupts other I/O within the same unwritten extent range,
> causing data loss.
>
> Ojaswin is trying to address Issue 1 by marking in-flight I/O ranges, so
> that when endio hits ENOSPC, zeroing is avoided for unwritten extents
> that still have in-flight I/O [2].
>
> Once Ojaswin's fixes are merged, the probability of endio
> unwritten-conversion failure due to ENOSPC will increase (Issue 2), and
> this also exposes two other problems. Issue 3: It widens a pre-existing
> problem, an inconsistency between the buffer_head and the extent status
> after conversion failure during endio, causing subsequent writes to
> succeed but the data still not to be persisted. Issue 4: exceeding the
> quota hard limit also increases the probability of endio
> unwritten-conversion failure.
>
> I am currently working on Issues 2, by adding ENOSPC retry and by
> deducting pending space when calculating free space, so that the space
> reserved for metadata is not exhausted by normal allocations.
>
> Ojaswin is also working on Issue 4 by allocating extent-split metadata
> in nofail mode.
>
> As for Issue 3, it is relatively independent. Yuxiang recently posted a
> fix patch to the mailing list, which is still under review [3].
>
> Please see the following discussions and patch sets for details:
>
> [1]
> https://lore.kernel.org/linux-ext4/d400205a-0d3d-4ec3-a916-6c0a085841b4@l=
inux.dev/
>
> https://lore.kernel.org/linux-ext4/20261230143000.417029-1-kurath0307@icl=
oud.com/
>      https://lore.kernel.org/linux-ext4/20261225213152.13218-1-haru@ten.j=
p/
> [2]
> https://lore.kernel.org/linux-ext4/20261220-ext4-endio-zero-bug-v3-0-4c55=
cd5fb5ae@linux.ibm.com/
> [3]
> https://lore.kernel.org/linux-ext4/20261230064411.4064260-1-kurath0307@ic=
loud.com/
>
> Thanks,
> Yi.
>
>
>
