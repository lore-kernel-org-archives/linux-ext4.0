Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439041;
	b=EMb+A4QpL7+/KbIG60rktpXHjgx/ssWMeTfrkrGCvHuQ8cpdzVwq2Sao7oTv30e6KvX0
	 iuU+0iXq3LoNl9crSyX5YemD3PnC3Hn948zl/hGJJAV3uxKJE77B4M9pZ9qkhKzZOjWhd
	 XO12ihg+v8tK+c0Id+uaz+p9gL+qP0mO6J1sQ4Ic3YkJsN06G9MR0m+YZeL/FaDNA2xN3
	 j8uzMIi538YWSuDkEepWjpACh9R13+BRtPPPiO8R7xEw2Mcgam3EuA0jiy0uJNO1d7iLZ
	 dAFVS26DtmaX3BZcIueB3Pf2xOp9urPjfAQYweKoBmpxf/ZbapkrEQlco831uM28rlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439041;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=PVTEAxVm0p2TCJn9bfarnX2DpggDhSS1pLi1OgMmIuc=;
	b=kRlFhORn9NpDBNmwd4lBMR895Lg0WiOdNS3y9SAZxPfpGQNeYgmR4MdFIvRY7QNN5nSO
	 HpBWEFiuZ/pR/ZE7JjKJgo/BXZY+UTes0KMRV4u3NUGecX0Cxi12cUjuvYOc+UbAkkoJZ
	 0wxvgupZUvL3nkBkG6MffCpeIOZ+Lx8XwD0Ztsl8rZ3pHjQgSZUcDqxCzYJEQw3kRlvBd
	 gxxfDeQwimabhQWq/9zPiGHw1hoFmL4md2l193gHZRtn/VeskntUQ2mcieSyYO3F/X06l
	 zHOEzgucgcOkdojyC1UUmlVuXgo5FOOnkzQ7/U26qTRPYYVR0VXLiNGZ25uEqBKBkiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 759D6606A321
	for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 16:37:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 759D6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71f0c240b0fso757863eaf.2
        for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 08:37:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797439040; x=1798043840;
        h=content-type:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PVTEAxVm0p2TCJn9bfarnX2DpggDhSS1pLi1OgMmIuc=;
        b=Ps4/v/29GzFnLibOmQ0Jd4zEepMH9qWTXcMt29GN9XrUlAEVQ9nYSmbVCEM8bBWvM7
         IZkuv/Qar+vZjpFZzDkwtG9Kya075HCg06zvfChMqztzvEuPzlCVIdxKJlfyiAj4Ple8
         SIqKcrVOKR0ETPFX9uQS4wbPNIOm630NIO4/tiEU0KVHHEUqAnnAGWDhf2W8wlUFTpOk
         Tf33iHQOKQyBsjGCDOVGrnIdeuNZoUKVuWycept0wr+/nLr4laRvxbo3Oflv8weuTyvP
         T4F/Am3HVwByTC1ewXAK+AHQGCAAa2YVcddIj454dC4EmDjQ6jWapuvrKV+UsnrfGe0V
         mUbw==
X-Forwarded-Encrypted: i=1; AL+hErE1rTU5VvjyjbTMXVpmKelRq71125AMHpJdicbnm3wT/yqev0Vgy8ofRe6MHC9ponrm/PvEHYiF44uN@vger.kernel.org
X-Gm-Message-State: AB4q+uEXccN1Vtu3K27sbKsQf5gxnhxga3DgWMyIdJNFGuREqUlTwoGJ
	0zRvHlsPTKL9Xy0ZlZQFkgZVTh/d/kZJyswJITDNJ5Acz/8DcuEaRP4i7A2crjNUk+oDjLxX1gH
	VXbtIgv6xt3KduwGi/yYOlwsAHCXdzyN5lvT0bugEs1gzGe94p9nEzwJehFM=
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:1345:b0:71b:c1aa:6ea5 with SMTP id
 006d021491bc7-71f6a12d7a5mr2589526eaf.57.1797439040521; Wed, 16 Dec 2026
 08:37:20 -0800 (PST)
Date: Wed, 16 Dec 2026 08:37:20 -0800
In-Reply-To: <6a6f4b62.13bfb6d0.1ecdd5.0270.GAE@google.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b22be40.7c3e3350.2473ef.0000.GAE@google.com>
Subject: Re: [moderation] WARNING: proc registration bug in jbd2_journal_destroy
From: syzbot <syzbot+c9c72dac0af06fc4c94e@syzkaller.appspotmail.com>
To: jack@suse.cz, linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org, 
	rkun422@gmail.com, syzkaller-upstream-moderation@googlegroups.com, 
	tytso@mit.edu
Content-Type: text/plain; charset="UTF-8"

Sending this report to the next reporting stage.
