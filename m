Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797907915;
	b=cFj8sey3jKa/r8G7Itv+eADJNpVKo5wOjVQYM2Tc7iYY57mzjMoDrohvRKSWJnJ/5Nrd
	 DqYhVuBJzaeJYh/l+LSfUL6B5u8tKnhA1F0UL6C5MhN2oH1swE+eVdZPJmxkfI6kosjzE
	 /ykjR+fLptezUG97JJJ5TfO8QYkkh7mmWpnp4D0XSkcGZbnJMg4pN0oPAAYQKsmNaTFP7
	 lZeXuaKGUBx7emBCltJmaGs2MJr1syO94FRy2bKFtOD0Y+e53ZfNn+e3W1D35NzfNKjY5
	 TQllx4wxVBVKAmXUJAhznxYBmEEQ1NI+P18KZqU4Oi9PbGQxKWtRdz3NKuLEr87i0NQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Turr9eiPC41Kxrr+3Ea7KDonwWsDs9DnBPdg7vvE9DY=;
	b=0F2FM1X8I/0b/ze8zk3gvmkrGsHZZV5FF8xLEVZJwxIhderXeuXd/rJuOS62YV865ZUC
	 EiENYdPNbdr3pmPPhW/2XQj9I4X7ZZry4pH4xWRYGz6xmMmgUpoeDKsPSA/D+3Egjr3/Y
	 MS9vFY1OjSRsfYpYuwISfrACeJIhRaX7E+x89VoVQgwFzjEBPmLrwj2zTH1pc/7mFYWp+
	 ORLSIRUz+/omDK4/n/MzNMytCNwgnPTX7cA7YBmhUxAVmMAsZ4bLT86PmCXjcsGWBjNKC
	 rfRJC9RblCsnFGwaI6FSrBqiwPMLHXbzhdRGW3m3fN3KIQhgaW0i4vExJOIdqETQzwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=northecho.dev;
	spf=none smtp.mailfrom=northecho.dev;
	dkim=pass header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tMUD2MTW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4965606A682
	for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 02:51:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4965606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=northecho.dev
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=northecho.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tMUD2MTW
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-86656172266so56413a34.1
        for <linux-ext4@vger.kernel.org>; Mon, 21 Dec 2026 18:51:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797907914; cv=none;
        d=google.com; s=arc-20260327;
        b=YSuu7I4ESi1sCBHcb9FNWC3pv7ujf0jXXPIY+CwhZaap3Oh8PcqnObj/v8qBGKTLe1
         lQ9GNm4hWWTxmKAQolqRlJtr3AJ/WUua6RDRbxExPQBvrHhIIIu5lGVVoi1/jfYMsyMz
         ApWhgmH8jyBFrI48KL84hBZay3EqQDbMW7KOwOLZKrdamXhRs9EmDnWdOtByrDQGZmmI
         1hicqvHsh0clfXlHQv5hffkBtxpMheS0YskMuT10fpPc6UAHqEYeS4jnL1CC/qncw+SR
         1aIihRPlF6M4cXxPaSxoXz4FfgyA8oDpQG8DOBiJ96dtA+O3jaFvMBDinoH6QchsD+ql
         cbtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Turr9eiPC41Kxrr+3Ea7KDonwWsDs9DnBPdg7vvE9DY=;
        fh=NffGspn/MXCeYHykTCXuOjb95stCr8+eFc0xHXfWB+Q=;
        b=LvTQDAJq+F1A0Kn8fpents3T5arDuadsQ3xPUo+gNH18llFApV9f0w0Uwksm2XRTC0
         +arUj5pw6d1xFYNm/lzJ9dWaf82OdaIMJKyfPy+Cveqha6SE9qkbsz7XbSyL5G64fO0N
         jF4crC/wQpsJaK20mDCWawuR7Nov7Fi1x7w4PsMeE7OqZhMMADoBgyKHF5Ub/UuqwB9N
         YWN3oWsW9jcmrcvsQB/4jldD8f8Yp5gc6X/S0pBIEkWP+liS17tQLM6xGzhrBmb7hVG0
         w5p3pczGUtL5/DnsmEyWsTdskAdD287km0VQrFRSDWJpki4duKphK1D4sXoxXr5v0+ac
         wVPw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=northecho-dev.20260707.gappssmtp.com; s=20260707; t=1797907914; x=1798512714; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Turr9eiPC41Kxrr+3Ea7KDonwWsDs9DnBPdg7vvE9DY=;
        b=tMUD2MTW7TlvA0dOEckgTA16MfB5jyeCrkdSLUFrwbMt0SDR5EZnkSOYetJnQZaAJ6
         fla6YuhA8bxCbJuMphyWVo+DRoU+G3u1KV6qGxzOSBDlOLLjdjodmQQhNhjz3vnCZZC/
         /bJPPlBl0z6R3U5kqAAPqelIR1kklJzPAQYu9kI0koPjMQQ4Rz31LTbIbiezIn3HeNtq
         5mXS1OgajJP8AA91dl8NJQgikADcy/VSDHK6Hlx0sN1QMSB7KzTu48oyGaGspNkJlFmF
         kQkwx4nkQwW08FrxZmBeoLe8CN4dQ0ERl8JsGOfluaOiJKBduASpaG9YfMHLrknhUS2Z
         bTyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907914; x=1798512714;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Turr9eiPC41Kxrr+3Ea7KDonwWsDs9DnBPdg7vvE9DY=;
        b=SZpZmqQPuDW61Lp6AfAn4OeIoWG9oqeSGC5tTA3md+8mHoDfJXaUobbBhecvIvWo7n
         O5xLjP7pB7lbNumIXlcEnPK9yzmTrMIh/FHDlTRB8tdcbrL3esGiTTrozL56udHuvjj3
         viuPi5QJKBxDpArqkZcdb/hCyqbiC1MxcjGkvT2i3tYzIRyM8bh4Fzu+SWfSpU3Sa19f
         xZEwu0h9AaOxe1/pvrHhdRhbd3IQ3c6/MIkCB40HJRPCp6W46YE1DuxG45ErNbnGc7SY
         blnsNWQcai/MN5lPrnZuvD3kQWeUQbqNKovRInK1EqjVpNTbajICb/vAnu1VgtVQDLMa
         je5A==
X-Gm-Message-State: AB4q+uHpZbY5Gqq+kQeJxjCSf0xuZPFkkjgroaqaxHET2FLfQlwM0W/e
	bCrNF+zP0KiAd7iPtaWPQigR1xIrbF9Kx1qpYAPpe4jxqw7sN8FdGsuZ7tojp323GP+LJnkFKFI
	0LVbcJ5EX4Bbzj9rZ1OyWnBs3y0WWHBG1l8H70VIt1Z6FochXHBpI+C+4t0Q=
X-Gm-Gg: AZFdTZdpw0pF+sG6X8ORdbfGyrDM9W2eDaeOdmEOiu/7qr1mr8PSTVhGlD2bpmPjPvt
	bPUZohFIdhDE8D3DsBpXWJfRfM6g7z6sfxTRnBSUpSBxfBHjD8sXQu1HE8MN4SapvIOSfMRCKMy
	kua6dar68jl0ErFdBrrzCrI/4QpjY60KmHjNMojbBUuJSqx8/oBz0JaVuhtK0JRPYo2gT4HvxpH
	9Gttc/x0RQp/R8zZ+4ud9T7t+wmTqxelJJ/aY9voS4gB5Kg7jyBZyYYfFFqtBrMWGSIyAoszxGM
	ko5dKXlRJvsjoRwJ+0Bb69sPQciOdj7jwsu06/s0OkreiuQMl99zs6UYrrYJ8m/EaEMfnHJVs5X
	o6SgURPLw2PCeEuvP4Hb60K/fjtcEIcUP6L18IMHmhfrvaRJmuQpnn016
X-Received: by 2002:a05:6808:1a02:b0:587:6567:e7 with SMTP id
 5614622812f47-5899cdb87f7mr1153985b6e.4.1797907913811; Mon, 21 Dec 2026
 18:51:53 -0800 (PST)
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221-generic-kill-zeroing-v3-1-b916184ef4cd@northecho.dev> <sashiko-outbox-283617@kernel.org>
In-Reply-To: <sashiko-outbox-283617@kernel.org>
From: Christopher Lusk <clusk@northecho.dev>
Date: Mon, 21 Dec 2026 21:51:42 -0500
X-Gm-Features: Aa3M54oPxYFfKcBKkSjXfnNmQrS5qsIOCf-QLiwLRkf4KuHd6ANFJEOnu7iYMWE
Message-ID: <CALgo1C-ggJJhpbSVo1xA41oN97fDfy2Qq+10oT5SeW4pF=+6=w@mail.gmail.com>
Subject: Re: [PATCH v3] generic: kill a truncate just before it zeroes the EOF block
To: sashiko-reviews@lists.linux.dev
Cc: linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, tytso@mit.edu, 
	zlang@kernel.org, fstests@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 22, 2026 at 02:14:18AM +0000, sashiko-bot@kernel.org wrote:
> - [Low] fstests: writeback race between pwrite and dmsetup suspend in
>   generic/816

Right, this is the one from v2 that I left. The window is the time
between the pwrite and the suspend, and the test fails rather than
passes if it's hit. I can retry that step when the truncate doesn't
block; I'll do that in the next version if there is one.

Thanks,
Christopher
