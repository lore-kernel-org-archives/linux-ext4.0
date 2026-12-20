Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797793899;
	b=Hh1neXDWdXBg/UmZOG85jrIqcmTu6k28aEdSLH8U1WnhfLz1y1HinD3vsmgDR9AdjQ0n
	 +1gBRfXJQ4b1aTwlk8RiPMvdxh0dmGPC0/j+jLd7iRyrHjdkamAKwRKZZ20iTF4IENYRI
	 rQ/e81f3t2Ai778B7T44nXz4foOwmlWAPGWkv4l8i3O1R9zkelQGPjnhvPZ3SOqqDtywF
	 tGvMGziCSJg6yrlL/Qh2P+sghzyU1EVmPxYJDuC2hu/UzdcjiHuIkdox4u0/SBNwH3oh5
	 ASr1HlfA+zZCjKTnox1dmD4lwGTappttgGHFcZvUMkBifvbnQuVQ1fG8l6EmJNt1Djg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797793899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Iy5otiWtcyVK2HXqoBmZnFQFu6zBEYBvJ4/MGMLECJU=;
	b=xw56Iw3DEYqkBqoJ/ZRLwW3RHnVfvl8/IjYortl+kLGsBnoM7qjN8YKh6Ji1tYNYyhZd
	 Kn4tKYchjos3XkRRppIvLZSGcgMCqkJC4DAqdoVWiOc6wn93S6kpi866sooqhhn2jesNV
	 2eCFZDrjzerhJx8Lg5KkKqNtNYSAoI+b4waEDMIfVVVe+sBt/wXdA4XvR6g2267zdqRZQ
	 b4yrbtuHhIwmBdRHAgxT2kae3JaGzgXcqky9tjK9lKn2kR3KqT/FUMKOFU4WoUoKHwsR4
	 T7KJWzXLEpLBuzVtKNpUAgih1cPxegtEM5iMOZ9AbNknmWfBCyXRfwOedtrImX/H/Dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0B5eJLJl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 726C1606A332
	for <linux-ext4@vger.kernel.org>; Sun, 20 Dec 2026 19:11:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 726C1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0B5eJLJl
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-68093fbb824so2650151d50.3
        for <linux-ext4@vger.kernel.org>; Sun, 20 Dec 2026 11:11:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797793897; cv=none;
        d=google.com; s=arc-20260327;
        b=fvBezCzYD1HS3gruT+ZUoxopDI8EG2cqICELAw47TN13fCUp8DdVk/ZCEVIOUyPunc
         TU5r11nzi0ANSlRWPW89DRTdhIGYMObkYX1wHZPgj4LfxxzIh401MMNJU9vWuFCZ/4oo
         MO6qeR96MKpictO/mN+r+HyYmoW32NSCCUmytf1kZnWieBESl1om2cLKtZm4LNDo41Zk
         1R42iMJLux6XH5JAfCtKQ9vHC+myYUrTsTP0i/3SlcApvlG9OAbZ3FS0R+1x29QAlEx3
         s0zPCzs7ICfzJDfSM4/IHPAd3nBUU2K6i/sDXtwC+ZdSu3dw3Yfn/naBDdblWwgeJpgi
         0EEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=Iy5otiWtcyVK2HXqoBmZnFQFu6zBEYBvJ4/MGMLECJU=;
        fh=8Ex0KnxcapwzQEryiVFQhM2+Yb0IrMZl4E6bV+OgobU=;
        b=ZoXiQ5YYwW1NRu2rCY1UchDYPsN0Oep6OXfxlqqnLT6EWmdLTiiYacqh/GXHgRFBD5
         Pp1IQEywQ1pqBOB8C3CVdcEUF1+AoJT/AxraZLEwbgOlJyXrK6HMQ6G5EZUrK6ysTYNN
         PCj6aMY09HolHn47ZuXzO+YIOhjKdJRmNjX9eVqnwC95CV2XI97O2t2iS7g5J8IuillP
         k2v2a3jJTtfmQ+nAbVj20PcosQBMzVvwkBimFBGYBZgwhW9mGH7CMzmrCJjWYLo/xUau
         tyS1Da6lKE30t6OwjExYXi40RQzW1FdwSjfbbA7NlNYrgjhrmMYAtBWUufOz96h79rws
         hd0Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797793897; x=1798398697; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Iy5otiWtcyVK2HXqoBmZnFQFu6zBEYBvJ4/MGMLECJU=;
        b=0B5eJLJlAy3oHZpm06sSGQBpTVyCN2NjC8VghpySIAEO0tw3rKa+gSXc6VvdgpZMSp
         KfWh1xxbJFix97dkEJEvZ1ilVTkKzPQGx5e52NN9s4j75vpLU3I5XfDF5aATu3Y0g5Mq
         4cRyLIxGoNsQ0eF3/IBfmKq4MQrv8pFwE0KLPvp1ARxYZYfaDirxvOzkBwoHI/IK6GgC
         uFJQrvQE7W0E6RSoQ565UwjNqSUJGAgyj/W29JnkH6So7TUQBiMvVjSPCh53xXEE9Lp4
         i1Y/8yPUWTEIAsmGVzqBECoGPB0anlafhsfBp3WsaGZGrSUuT0l2YbZyluoR4k01nQy3
         TkxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797793897; x=1798398697;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Iy5otiWtcyVK2HXqoBmZnFQFu6zBEYBvJ4/MGMLECJU=;
        b=CbGKzGjXIWFdchFErCjxl4lUbTlRfaSpaZ8Xihk9p/1pD9znVBtOxHQ05Np0cQSK+j
         6OmtO/S1K5zES7iIMc2oGX0F3gKl+OWVhHWt3+xmUDEBodfpvnVczJGKS1hxiCuDkBQ5
         9b1o20aDE+0oiAnQULqFhuyiJuJG/mhJlxEFwzMQSzFF8Z3YFfpxQxgBTEdFIePeh1oS
         Hft51gCzo0Fczb+snI+F//pjkfcszCRndsggQJ+gtduG74x9z2qg4IFazTulU6AatmnZ
         uhJwyJAhjnQWLPyXEiUdAZH4Pnz4ZGyHRXyNeRgm4Gb39sHsLTiLzFy+VC8KNExsaAUR
         4pNA==
X-Forwarded-Encrypted: i=1; AL+hErGw4Aa2utr7UDMmXoApGMU/x5wWRFp5TXcjCyvH9DAJtHvQ6zDhzapp8N1OTBJ8JHLXwc8cMiY++MjO@vger.kernel.org
X-Gm-Message-State: AB4q+uHpAuKTiy5J8mzwoLJeU+ujnZUpuUB1QRneT1eoVIfUR0uqSx3R
	myQ87KUFT92G+9wKTd8bfgyZEBNnBawv8QTBshzg9xV9Z3hKG9Ce/YWpPr7oxU/OVSEXcDUZ5Ol
	Z/tMSvCWwPvKq6k/6EFNjNVmVrOsfEx0=
X-Gm-Gg: AZFdTZf0jZuBB8Fl+guDXHFz/tmnbaEqcykNGeVNFaPGvgq6GIXm/C9lMg9v+skCcPX
	+BoKPWNXn+lUzeKbcqsqVtJslrP9lr7Bk5QiBrmoowEQ8+v7mS9759ildiAmjdvP3N1HNGRtBVh
	5iqOxQURh0Q8450lso5+AC713mSQQ8csxEosKFrQVIJhtFNuZr/rrJ013Gd7NvAjl6jeeJD6V5N
	TnEkCk5Y8Z0UH0JgXqgyov3DUTFny40N8MwXciwm+MUm1AbRAxHV7dJR+XEHPXkIlC0oKkUhzGz
	rePDfqP4/e4j64fzvSxaEIwGdurR46/CqA/ViPbJbnb63kEvzZlIA8F02/t5jbfpkcbeIYXBO7P
	cdy5NViG6z3taQnmVFt7KRsNUOBU1Reh6J9orjOJeBGfS4/1ol6bgvfLoq9SomjoJXePCt7Dtdz
	ilTVjGcLHBXo59/P4nrYrc2zJILFfGl2phl4YYoA==
X-Received: by 2002:a05:690e:441c:b0:67d:ab75:a921 with SMTP id
 956f58d0204a3-681d9eaa63amr682649d50.34.1797793897522; Sun, 20 Dec 2026
 11:11:37 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 20 Dec 2026 20:11:36 +0100
In-Reply-To: <awqdYlGwS7SHDiII@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
References: <awqdYlGwS7SHDiII@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: No Thanks <lord.xidious@gmail.com>
Date: Sun, 20 Dec 2026 20:11:36 +0100
X-Gm-Features: Aa3M54rjOWSSPX_WSIp9pHI--ZjzLtc1Uo19oj6Px32GtH9DwbxXGI-B7EniYNU
Message-ID: <CAJiLh+0+J3YYhcTdDY7-2-BfJgXc+EY2vWz8aLDfKX4NzWbVGQ@mail.gmail.com>
Subject: Re: [REGRESSION] ext4: silent data loss when a split at I/O
 completion gets ENOSPC
To: Zhang Yi <yi.zhang@huaweicloud.com>, Ojaswin Mujoo <ojaswin@linux.ibm.com>
Cc: "Theodore Ts'o" <tytso@mit.edu>, Jan Kara <jack@suse.cz>, Baokun Li <libaokun@linux.alibaba.com>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Ritesh Harjani <ritesh.list@gmail.com>, 
	Jose Fernandez <jose.fernandez@linux.dev>, guolingxing <guolingxing@tju.edu.cn>, 
	Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, linux-ext4@vger.kernel.org, 
	linux-kernel@vger.kernel.org, regressions@lists.linux.dev
Content-Type: multipart/mixed; boundary="000000000000a47b580663158246"

--000000000000a47b580663158246
Content-Type: text/plain; charset="UTF-8"

Hi Yi, Ojaswin,

Since nobody had built or run the combined POC yet (the free-cluster
accounting fix plus the fsync_tid fix from Yi's November 24 message),
I built and boot-tested it, to at least close that part of the gap.

I rebased it onto current torvalds/linux (v7.4-rc7, tip
96cd683746dc). Three of the seven hunks needed adjusting by hand
because the surrounding code had moved since the POC was written:

- fs/ext4/extents.c: ext4_split_extent_zeroout() in this tree returns
  errors directly instead of through a goto out_unlock label, so the
  new SPLIT_NOMERGE branch was adapted to match that style.
- fs/ext4/file.c: ext4_convert_unwritten_extents() in this tree takes
  4 arguments (handle, inode, offset, len), not 5; the retry loop was
  adjusted accordingly.
- fs/ext4/ext4.h: EXT4_GET_BLOCKS_NO_CONV_ACC was not yet defined
  anywhere in this tree, so I added it at 0x2000, the next free bit
  after EXT4_GET_BLOCKS_QUERY_LAST_IN_LEAF. I did not find anywhere
  in the POC's own diff that reads this flag back, so as far as I can
  tell it is currently set but unconsumed; flagging that in case it
  is supposed to gate something in a part of the series I do not have.

The other four files (balloc.c, inode.c, page-io.c, super.c) applied
with only line-number offsets, no logic changes needed.

It builds cleanly against v7.4-rc7 with no new warnings in any of the
seven files.

I ran a concurrent-DIO-writer stress test against it: 140 threads
each writing a 2 MiB file via O_DIRECT plus fsync, racing 12
background threads continuously fallocating and truncating 3 MiB
files, against a 340 MiB ext4 image with ~317 MiB usable (about a
29 MiB margin against the full 280 MiB of writer data), in a 4-vCPU
QEMU/TCG guest with no KVM. I ran this both with and without the
patch.

I have to report this plainly: I got zero corrupted files and zero
write/fsync errors in both runs, patched and unpatched. I was not
able to reproduce the original race in my setup, even after tuning
file count, concurrency and the free-space margin twice. So this is
not independent confirmation that the fix resolves the data loss,
only confirmation that the patch builds clean and introduces no
regression under the load I could generate. My synthetic churn
clearly is not landing in the same timing window your private
reproducer hits.

If either of you can share the reproducer script off-list the way
Jose did, I am glad to run it against this build and report back with
something more useful than a clean negative.

Thanks,
David

--000000000000a47b580663158246
Content-Type: text/plain; charset="US-ASCII"; 
	name="0008-reply-ext4-enospc-poc-build-test.txt"
Content-Disposition: attachment; 
	filename="0008-reply-ext4-enospc-poc-build-test.txt"
Content-Transfer-Encoding: base64
X-Attachment-Id: 247e3e62fe8321b8_0.1

U0VORCBUTzogWmhhbmcgWWkgPHlpLnpoYW5nQGh1YXdlaWNsb3VkLmNvbT4sIE9qYXN3aW4gTXVq
b28gPG9qYXN3aW5AbGludXguaWJtLmNvbT4KQ0M6IFRoZW9kb3JlIFRzJ28gPHR5dHNvQG1pdC5l
ZHU+LCBKYW4gS2FyYSA8amFja0BzdXNlLmN6PiwgQmFva3VuIExpIDxsaWJhb2t1bkBsaW51eC5h
bGliYWJhLmNvbT4sIEFuZHJlYXMgRGlsZ2VyIDxhZGlsZ2VyLmtlcm5lbEBkaWxnZXIuY2E+LCBS
aXRlc2ggSGFyamFuaSAoSUJNKSA8cml0ZXNoLmxpc3RAZ21haWwuY29tPiwgSm9zZSBGZXJuYW5k
ZXogKEFudGhyb3BpYykgPGpvc2UuZmVybmFuZGV6QGxpbnV4LmRldj4sIGd1b2xpbmd4aW5nIDxn
dW9saW5neGluZ0B0anUuZWR1LmNuPiwgSm9zZWYgQmFjaWsgPGpvc2VmQHRveGljcGFuZGEuY29t
PiwgQ2hyaXMgTWFzb24gPG1hc29uQGtlcm5lbC5vcmc+LCBsaW51eC1leHQ0QHZnZXIua2VybmVs
Lm9yZywgbGludXgta2VybmVsQHZnZXIua2VybmVsLm9yZywgcmVncmVzc2lvbnNAbGlzdHMubGlu
dXguZGV2CklOLVJFUExZLVRPOiA8YXdxZFlsR3dTN1NIRGlJSUBsaS1kYzBjMjU0Yy0yNTdjLTEx
YjItYTg1Yy05OGI2YzEzMjI0NDQuaWJtLmNvbT4KU1VCSkVDVCBMSU5FOiBSZTogW1JFR1JFU1NJ
T05dIGV4dDQ6IHNpbGVudCBkYXRhIGxvc3Mgd2hlbiBhIHNwbGl0IGF0IEkvTyBjb21wbGV0aW9u
IGdldHMgRU5PU1BDCgpCT0RZIFNUQVJUCkhpIFlpLCBPamFzd2luLAoKU2luY2Ugbm9ib2R5IGhh
ZCBidWlsdCBvciBydW4gdGhlIGNvbWJpbmVkIFBPQyB5ZXQgKHRoZSBmcmVlLWNsdXN0ZXIKYWNj
b3VudGluZyBmaXggcGx1cyB0aGUgZnN5bmNfdGlkIGZpeCBmcm9tIFlpJ3MgTm92ZW1iZXIgMjQg
bWVzc2FnZSksCkkgYnVpbHQgYW5kIGJvb3QtdGVzdGVkIGl0LCB0byBhdCBsZWFzdCBjbG9zZSB0
aGF0IHBhcnQgb2YgdGhlIGdhcC4KCkkgcmViYXNlZCBpdCBvbnRvIGN1cnJlbnQgdG9ydmFsZHMv
bGludXggKHY3LjQtcmM3LCB0aXAKOTZjZDY4Mzc0NmRjKS4gVGhyZWUgb2YgdGhlIHNldmVuIGh1
bmtzIG5lZWRlZCBhZGp1c3RpbmcgYnkgaGFuZApiZWNhdXNlIHRoZSBzdXJyb3VuZGluZyBjb2Rl
IGhhZCBtb3ZlZCBzaW5jZSB0aGUgUE9DIHdhcyB3cml0dGVuOgoKLSBmcy9leHQ0L2V4dGVudHMu
YzogZXh0NF9zcGxpdF9leHRlbnRfemVyb291dCgpIGluIHRoaXMgdHJlZSByZXR1cm5zCiAgZXJy
b3JzIGRpcmVjdGx5IGluc3RlYWQgb2YgdGhyb3VnaCBhIGdvdG8gb3V0X3VubG9jayBsYWJlbCwg
c28gdGhlCiAgbmV3IFNQTElUX05PTUVSR0UgYnJhbmNoIHdhcyBhZGFwdGVkIHRvIG1hdGNoIHRo
YXQgc3R5bGUuCi0gZnMvZXh0NC9maWxlLmM6IGV4dDRfY29udmVydF91bndyaXR0ZW5fZXh0ZW50
cygpIGluIHRoaXMgdHJlZSB0YWtlcwogIDQgYXJndW1lbnRzIChoYW5kbGUsIGlub2RlLCBvZmZz
ZXQsIGxlbiksIG5vdCA1OyB0aGUgcmV0cnkgbG9vcCB3YXMKICBhZGp1c3RlZCBhY2NvcmRpbmds
eS4KLSBmcy9leHQ0L2V4dDQuaDogRVhUNF9HRVRfQkxPQ0tTX05PX0NPTlZfQUNDIHdhcyBub3Qg
eWV0IGRlZmluZWQKICBhbnl3aGVyZSBpbiB0aGlzIHRyZWUsIHNvIEkgYWRkZWQgaXQgYXQgMHgy
MDAwLCB0aGUgbmV4dCBmcmVlIGJpdAogIGFmdGVyIEVYVDRfR0VUX0JMT0NLU19RVUVSWV9MQVNU
X0lOX0xFQUYuIEkgZGlkIG5vdCBmaW5kIGFueXdoZXJlCiAgaW4gdGhlIFBPQydzIG93biBkaWZm
IHRoYXQgcmVhZHMgdGhpcyBmbGFnIGJhY2ssIHNvIGFzIGZhciBhcyBJIGNhbgogIHRlbGwgaXQg
aXMgY3VycmVudGx5IHNldCBidXQgdW5jb25zdW1lZDsgZmxhZ2dpbmcgdGhhdCBpbiBjYXNlIGl0
CiAgaXMgc3VwcG9zZWQgdG8gZ2F0ZSBzb21ldGhpbmcgaW4gYSBwYXJ0IG9mIHRoZSBzZXJpZXMg
SSBkbyBub3QgaGF2ZS4KClRoZSBvdGhlciBmb3VyIGZpbGVzIChiYWxsb2MuYywgaW5vZGUuYywg
cGFnZS1pby5jLCBzdXBlci5jKSBhcHBsaWVkCndpdGggb25seSBsaW5lLW51bWJlciBvZmZzZXRz
LCBubyBsb2dpYyBjaGFuZ2VzIG5lZWRlZC4KCkl0IGJ1aWxkcyBjbGVhbmx5IGFnYWluc3Qgdjcu
NC1yYzcgd2l0aCBubyBuZXcgd2FybmluZ3MgaW4gYW55IG9mIHRoZQpzZXZlbiBmaWxlcy4KCkkg
cmFuIGEgY29uY3VycmVudC1ESU8td3JpdGVyIHN0cmVzcyB0ZXN0IGFnYWluc3QgaXQ6IDE0MCB0
aHJlYWRzCmVhY2ggd3JpdGluZyBhIDIgTWlCIGZpbGUgdmlhIE9fRElSRUNUIHBsdXMgZnN5bmMs
IHJhY2luZyAxMgpiYWNrZ3JvdW5kIHRocmVhZHMgY29udGludW91c2x5IGZhbGxvY2F0aW5nIGFu
ZCB0cnVuY2F0aW5nIDMgTWlCCmZpbGVzLCBhZ2FpbnN0IGEgMzQwIE1pQiBleHQ0IGltYWdlIHdp
dGggfjMxNyBNaUIgdXNhYmxlIChhYm91dCBhCjI5IE1pQiBtYXJnaW4gYWdhaW5zdCB0aGUgZnVs
bCAyODAgTWlCIG9mIHdyaXRlciBkYXRhKSwgaW4gYSA0LXZDUFUKUUVNVS9UQ0cgZ3Vlc3Qgd2l0
aCBubyBLVk0uIEkgcmFuIHRoaXMgYm90aCB3aXRoIGFuZCB3aXRob3V0IHRoZQpwYXRjaC4KCkkg
aGF2ZSB0byByZXBvcnQgdGhpcyBwbGFpbmx5OiBJIGdvdCB6ZXJvIGNvcnJ1cHRlZCBmaWxlcyBh
bmQgemVybwp3cml0ZS9mc3luYyBlcnJvcnMgaW4gYm90aCBydW5zLCBwYXRjaGVkIGFuZCB1bnBh
dGNoZWQuIEkgd2FzIG5vdAphYmxlIHRvIHJlcHJvZHVjZSB0aGUgb3JpZ2luYWwgcmFjZSBpbiBt
eSBzZXR1cCwgZXZlbiBhZnRlciB0dW5pbmcKZmlsZSBjb3VudCwgY29uY3VycmVuY3kgYW5kIHRo
ZSBmcmVlLXNwYWNlIG1hcmdpbiB0d2ljZS4gU28gdGhpcyBpcwpub3QgaW5kZXBlbmRlbnQgY29u
ZmlybWF0aW9uIHRoYXQgdGhlIGZpeCByZXNvbHZlcyB0aGUgZGF0YSBsb3NzLApvbmx5IGNvbmZp
cm1hdGlvbiB0aGF0IHRoZSBwYXRjaCBidWlsZHMgY2xlYW4gYW5kIGludHJvZHVjZXMgbm8KcmVn
cmVzc2lvbiB1bmRlciB0aGUgbG9hZCBJIGNvdWxkIGdlbmVyYXRlLiBNeSBzeW50aGV0aWMgY2h1
cm4KY2xlYXJseSBpcyBub3QgbGFuZGluZyBpbiB0aGUgc2FtZSB0aW1pbmcgd2luZG93IHlvdXIg
cHJpdmF0ZQpyZXByb2R1Y2VyIGhpdHMuCgpJZiBlaXRoZXIgb2YgeW91IGNhbiBzaGFyZSB0aGUg
cmVwcm9kdWNlciBzY3JpcHQgb2ZmLWxpc3QgdGhlIHdheQpKb3NlIGRpZCwgSSBhbSBnbGFkIHRv
IHJ1biBpdCBhZ2FpbnN0IHRoaXMgYnVpbGQgYW5kIHJlcG9ydCBiYWNrIHdpdGgKc29tZXRoaW5n
IG1vcmUgdXNlZnVsIHRoYW4gYSBjbGVhbiBuZWdhdGl2ZS4KClRoYW5rcywKRGF2aWQKQk9EWSBF
TkQK
--000000000000a47b580663158246--
