Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797600776;
	b=oaJ09FGcF/g3i/SEk6lifrJjG2PZSIERDCJqr/41YzMy5mwNha9pXF9NiECns9L72Kon
	 jLZ3e0jUkRhE6gcUaJ6ShC9PnEiNR3aTR3NKRCGlUxpZlQpn3sTqqjj48kF2LrnF7Vo6h
	 DzFR+5nPgrwuD54qZNJghb1IrXmAgHSYZzR1Ixs0J2A6IgnbiuZMhXXoUqIqCIONOsh0p
	 q5q5c410TWMzW4xaYq1uf1PNyohIppfQsqVKHhYqOBngjl83W7LQnlTeSj8f0swaC8SLh
	 2xkWUkXcqOIgxsBYv9YlqlbF0N6r+DQb3IFdybcpWn7zFTGbMmdmWDsn30V9cSTQW1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VXFdoMvXWVXEcs7SmL9hozRNlg/snmYVMIpqRtubJlw=;
	b=cqJAaDlUn5BjdgjcGZioJ7WGQBae7W4ba5QTgLnia2nzBYS9pXGBD6pO6AhPhGH1HitD
	 5+jtJ1cCQtTopxINs1fPuTTeP2CJ6aardehoYlMPaq4OL1myFPjjsUMu389u5hMqyqWnk
	 KR5ZX15Lz9WQajjVC+mkSHTr/BGyX0BCHnar7ySsf18O1BGiwzacQomsoLvrNz7SphxO2
	 BzEyYAFiy77mDcCyLTPCxfEGRFaJ1WukF1hXtaQli3mdTUiqbKn+m43cW96gHSN49dJfi
	 VnsmsVPLiKuFT6OvRJa8GkwvyhA7YYSvOeuOLF3vdXm0t/BxKhinW2lADr98E2OlVqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="iAt/IzBo";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01B51606A331
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 13:32:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01B51606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iAt/IzBo
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-923b32790c6so18576346d6.3
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 05:32:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797600774; cv=none;
        d=google.com; s=arc-20260327;
        b=LRmHRsgidxFBg943ZOxGxVQ4tuAkoIUZzGiLASlEj2yRyEiP6/QCfGaaVGMSNPbZ2t
         HZN3xYkRLv9eAlMo4VlZnS3OmCiyj7hHRBT+G1F+NVUziVytt3sl9BjfNrwTdwrHU8tr
         gifQUZhPcVS4EfI21FcUdiBARzXycS/8xLdh0gEmJ7BMoceVfHVg1SIcXxBjoMjV6bD3
         2NfARxXxPL8dJIYx/96M2WvbJC32Z/6Oj6KNWj7gpNjBlZHXDWYYqQDHZjKBztccQk+7
         AORwpOiVvpXUY/dzX4s50lRo81qAXDVO8+Qcqr1Ga/nIkJRsCf6i7hHsxxMbuR1FXhU1
         cO5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VXFdoMvXWVXEcs7SmL9hozRNlg/snmYVMIpqRtubJlw=;
        fh=kirqrCJ1S/aYXXO23fr7MC0G1GuCTY/sh/sxlFQVzh0=;
        b=dn4YFC7gH7R2jD0G/F1lxiSnhrti6HcMqVcGc5fh/ImZx9wpCmRx4QhiPMGt4l4Hm7
         5Q7M23WnWgrqDQCaxtClUWI25x+3enicRLbLFdAlZpkNP+f73WpHrcme7KlOFFmYkxmN
         /+TrWA4B7wD8KDvSOgOFkXZFamtn074sey61fA+av/+kkkRdS7fFqi43L4SnLHY2Mco7
         XZEjYrtwM8QgtNJRIU751qiELnGykZ9dufviFIz5Qawtd5KGBhHqD2XuaM6UhqUIkNCP
         EMHb1ihBzEbe68Njz75c/QBQPWfpd5Zd56QFoxZz05vCxqFhDszgNi59ahpIZjEFtthS
         mdiQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797600774; x=1798205574; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VXFdoMvXWVXEcs7SmL9hozRNlg/snmYVMIpqRtubJlw=;
        b=iAt/IzBovqHJBdwjRQoYAL64a/j8XsFRCcEEfsUm/o8j/jHtsYSXu8cYbi7xdUT5UJ
         hHlHNdYnJNgFDNEHGMDJT8ue8Qox0coD+muJzurdlkdvuPsJ3IDIeyzT4uLug79K365H
         W5GwcsSeRmXC7hfR46g7JYE4xz86+CxtXP6mPAPQDCbLVs4SZ5kvDX6oCnwQVJq0hBOn
         kT5OHZR2yRSfJsZiO4tIVtdviCq3RXCtZqSkMjgV5U0V1Cn7mQMTMnA0F1hsn0JCjw9i
         IUTYlzPIjLsbZ88krGMF1kT5w1Hqa0Tzizz6EI/rSNl6aNyWZQB8EiMp0J0ln7Q4hi4C
         qDYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600774; x=1798205574;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VXFdoMvXWVXEcs7SmL9hozRNlg/snmYVMIpqRtubJlw=;
        b=e3yQN0uB/bdNSdNjp7Ynnd4Y1bQQhxtI+iu+Z7kyIj61sD7rVDYj0JKjQf9KeJhR4m
         7vtljb2ZHtur+88JDQO0JsB67fzS+tB0hzXTZQPIFrWQJRB13pbyePXjrLTUlAHu96Kv
         RXE8O1CoK687M1NMpavJkN2ozLGxNpkEvT3vYuQwGIfEFnaoKEFmQN9ceyn3D76ScTd3
         uNtimMRb6nMEj1zmi/UF+fQg4MlkQZfHidorS8e6oWiJMItsT/2HZaXbhwBYltL63plG
         1t5JxhKR2L9uWOPr2CzjSSmJPOjb9+cTXwR882sEdh1e+1UT7QTd8eDzdLDcX5VAuzZd
         ZlRA==
X-Forwarded-Encrypted: i=1; AL+hErG8OdwLpWRy1ZecvswqET3tfBLfJhPF+qta7GYJabw7LlaK1dBLwO5rt3u1hKCRObGyC0pT2AnWlakP@vger.kernel.org
X-Gm-Message-State: AB4q+uFxo0BRMnqdbX8Mkd5g22cC8QXfyeyk1rnNF2FnHQc3dTJElyUI
	vAJldpTQddPIX6j1kG8Ci3m3lqNPDGXDs9c3l2mEeg0hUDJpEOqIxX2vKzbQkrQiinMCgNyrk7W
	87A93J1FUl1TSKkzBHjeIl48c5fgM13bzmfyx+ijC
X-Gm-Gg: AZFdTZcydN7RUY1ZvCrgqUE2QG1GtyDE6zCnxoS3Ka632ozBWW5y5VkZ8f01UpcHkaj
	2cHnRO4iRt1rP/rDC3oFCOdUvUxO39wuht3TUF7HH2wyMTCeA/6mgIjbFukWxx6PihlsMEhpz/7
	evS5NTCNuum3w6bp301/nKLNCn0joe9s4fJi/aw8USCrrELZJrypha1XdDOqePsaDgGruSncsrx
	FpQDG2PEa/AHjcNNvpvWXaTj+zPN+iSndMOmDq2QAexmKRI+wB1kR+KJkV50hnQrMNf+MUrbkCA
	5RlOT4FmDzytEOlTViM19PPLJjBL0hg9qhwzqoUrjiu6Qp/I33BXVbWTF8c+Q+BpCwrGNuJuSVD
	Ro7NNkZmVPDrNDi+aMdhOU+GIXJUNjEit66xtYCNQNEVfIBmlxCtAKHZW8IZ2YJqWgQfjQw70mY
	A0irNdvKmhBVXMVROBnfOwl3MRcKpleX/arhjoXuLlpzhwKqV+DzIqZvqSE8IPtYi7UQ==
X-Received: by 2002:a05:6214:4105:b0:924:219a:2753 with SMTP id
 6a1803df08f44-9246044a6e4mr36893046d6.15.1797600773022; Fri, 18 Dec 2026
 05:32:53 -0800 (PST)
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <6a6f4b62.13bfb6d0.1ecdd5.0270.GAE@google.com> <6b22be40.7c3e3350.2473ef.0000.GAE@google.com>
 <ayQC0ug7jnsMpB-S@mit.edu>
In-Reply-To: <ayQC0ug7jnsMpB-S@mit.edu>
From: Pimyn Girgis <pimyn@google.com>
Date: Fri, 18 Dec 2026 14:32:41 +0100
X-Gm-Features: Aa3M54qpHF1fgQFUHt-YMuFGumX0Azw6rcFFuUAmRw7sBurRlRU28wbq-nUxRMs
Message-ID: <CAJWNTGx78A6STACMSbjp4Y7_BYhQpGb+MpDqr3AeoP=fiiOLiQ@mail.gmail.com>
Subject: Re: [moderation] WARNING: proc registration bug in jbd2_journal_destroy
To: Theodore Tso <tytso@mit.edu>
Cc: syzbot <syzbot+c9c72dac0af06fc4c94e@syzkaller.appspotmail.com>, jack@suse.cz, 
	linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org, rkun422@gmail.com, 
	syzkaller-upstream-moderation@googlegroups.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 11:10=E2=80=AFAM Theodore Tso <tytso@mit.edu> wrote=
:
>
> On Wed, Dec 16, 2026 at 08:37:20AM -0500, syzbot wrote:
> > Sending this report to the next reporting stage.
>
> Um, this single line isn't particularly useful e-mail message.

Sorry for the noisy email. That notice was only meant for
syzkaller-upstream-moderation, not maintainers or the mailing lists.
You and the lists were CC'd because YuKun.Song's patch email CC'd the
bug's moderation address, causing syzbot to record all recipients and
mistakenly include them on the stage-transition notice. We merged a
fix so these notifications won't CC maintainers or lists going
forward: https://github.com/google/syzkaller/pull/8328

> I *assume* from the subject matter that this is referring to this
> syzkaller report:
>
> https://syzkaller.appspot.com/bug?extid=3De413bb4c3ce26b8a056d
>
> And it appears that there is reliable reproducer where a crafted file
> system could trigger a warning:
>
> https://syzkaller.appspot.com/ai_job?id=3Df27e9311-e123-47d6-8671-2b79ace=
11290
>
> Cool.  Any reason why this should be considered urgent?

Nothing urgent about it; the bug just moved from moderation into the
regular upstream reporting stage, which sent that full report right
after.

Best,
Pimyn

--
=E2=B2=A0=E2=B2=9F=E2=B2=93=E2=B2=99=E2=B2=8F=E2=B2=9B =E2=B2=84=E2=B2=89=
=E2=B2=B1=E2=B2=A3=E2=B2=85=E2=B2=93=E2=B2=9F=E2=B2=A5 - Pimyn Girgis
Software Engineer
Kernel Dynamic Analysis
pimyn@google.com
