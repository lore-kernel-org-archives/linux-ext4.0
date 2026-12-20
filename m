Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797793910;
	b=dyo+2AXVCoZ///swduDjf1pNd8uEap24WPw42acf82Qu97LsnKDVVljCLyBOrJIDdb2D
	 s+/M+0ovS6yIK0zGcZIVGoB71IK/Tu27kFsFOPZfNkw2isveT5ACIhoUygvzvHDdtabNb
	 Uvq/NY021ZvVTADzj/A4f7lZc6PCb5u5ZanisX8XvJTYhDIQlwSPua77SFC68MtDhhYct
	 GV3JBv+B3vbUgc5RMDrjkSwLnIbAutwxbrX5riTR5K/u9+/qjdUtFBe32aVORQRiD/zFW
	 Gotv9fFOlXqJKmq9Q/QpuaL8GeclRYofLuwUzSRuu/NV8/AjDa3WRqkKV8bsF0N+9BA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797793910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=oqjz4IKq9hXghDt7GgrU4bQSi6vxaiYLfWBIIUzB2MY=;
	b=QPN1SixuS7NiOQB4cvmtUwI/ocWNormcckem2sVRSw6CO7K9Qba980i5xncRlVMkUIUV
	 zHSL9k/1r9bF6N59jy1Xo95yPhLrEDq7DStLshMa89JB9anZZyWg78daYolHSU4iwyYsP
	 MRMmuWmM95JbhjA5PsNSy/BmDt3ZuVMKYQtzuKj2kL9Bao4cJzrpC/eaqplTE6XH1QrKC
	 tCOD6xufx6Ly31KBVXRPMbW2b329MMbCZffYYa1WCD78bUK8QgMz7BeJUMSI6KoADwE8W
	 IztNEsmkppvvxTar241lb28d0Op8hn0tM8Q1BUpyFAGkEZCV3prKfq44VOksoF73o4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g77MxyEC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D5C5606A32F
	for <linux-ext4@vger.kernel.org>; Sun, 20 Dec 2026 19:11:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D5C5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g77MxyEC
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-681f81f3580so128980d50.1
        for <linux-ext4@vger.kernel.org>; Sun, 20 Dec 2026 11:11:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797793909; cv=none;
        d=google.com; s=arc-20260327;
        b=rSL95tskQkWfh7t0OWNh4hrUQbRLq42M3q+Nlyt0jKzcKJz+wDX5cwZxXkfVBnBIov
         b4T9Mgzoxa6UdWEbPDCX4l2l1KFPXgKu7UXpK8F2SyvB+2yd064w/EaByma6cCNZeqOy
         ZE1mZN9gyvBqlEqEyyIcD3AbtCubDzGNgkOEZgA2vfSpQkitoSpJ+dicKohiSfdEohbX
         /3kqhJLsOePz4TD4qP8A1g55xOqkGLyrZ+fOWexpJo6eXi6fDa2QMA4NMYEyUvlI5Urc
         yhgoPtSjIxCoPzQGYOcgZqTg8dE9QqItME1Wvdbgc2GAkhRTly7VJ2hgWUjDc4e3ogEr
         PSRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=oqjz4IKq9hXghDt7GgrU4bQSi6vxaiYLfWBIIUzB2MY=;
        fh=ZCslQbK9aoPDp2axw7eAo136Chjaf/w3xOtbvhwklsY=;
        b=AySGKKEVXTQVjVvyrh88ftRfB3aHssOu24II44NVDeAbMjbTjj3OAjoMZqtxCplX6q
         er5y5Fb2GFKwlPcAswxH20HpZWiLBFA2ep4OczA7Q3syQ7luBqy7RkE1iQvq14+VyLs/
         5YJ2/vgIuFDHp2W0CpEw579ZX6Ed7i41kyawpPGnwq0vnlneyOk7m+cqO/pAziOomR4m
         fwz/mJGCR7I52gKQy0znEcdoyVgZ2BgC5oEH58+qzjLdTxXu6NtFzhv330WC8pJnZ/wU
         Y9p9GPKw+ulDbVV0pO2ElMa286BPieeONdW6EQwfLEuAf6vPp9uaKqI+raxOccONK3gh
         TBaw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797793909; x=1798398709; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oqjz4IKq9hXghDt7GgrU4bQSi6vxaiYLfWBIIUzB2MY=;
        b=g77MxyECeRJ5QX/Cnrg82T3bPmrAm0ZB3bJiqg0bUEaL9bd86fO9vZ/ymAOmSBkpzW
         ztippYJttLmdyoefz/lSHyJ2Q6goSdMxJ0pXNSh44ivUWCOl5TuCLAQ4pcF4V51AtQOL
         SkeIucQfDEC5AwHpbfpeAO3fkeDePE5wU6SQn68S0wtzi0/qJgKmLHoqA0FWk3JspGmQ
         e0alFY7S3XAoL0MWWrDWFkEitxEeMrlPmQ4gXt182ihgbxvQgcqQsR/3Bc2UbmlRmns8
         Q53755R8Qr4pCV0FtNf0ThD+eeZ06x7JyQzLwTTYc+qPZrrfjDxV02fP2PSyBfkGKI/n
         2HAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797793909; x=1798398709;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oqjz4IKq9hXghDt7GgrU4bQSi6vxaiYLfWBIIUzB2MY=;
        b=zdQPtBSnLcjPFuFE7VL7P9KrBXu62wBhX3D8rM3EBQTdSak3EODPnpd/SXqBM0Qzca
         iyr45QomFeTypdx72YlcwIqjL8gDfHZ4ENm0ZPefSe7gV35LsU51bv41du6OcW5bCQI2
         Vivwm4H+1XxucuOJEcmKTzxiQL1fmKnDtvU98OP4OC6UGTN65IEiAG9qWZY8+qMWUxyq
         yLrrOpQrOUZbmbfQU2PHIYks3iX+vqkaBc5Ort82z107frdB874czuwENnnxIE99YizE
         EbCRJ/DFVuSV8GH4nrPQqfzOB2DJ3BXZZoroJP4fsT/1V/swHhI+DZgf+g4X0CvewFKE
         QoMg==
X-Forwarded-Encrypted: i=1; AL+hErHFTjs6FZ8ju5nJzdLihCar7FIYD7djI4tnsKIaElssO8+7TvnM3BpnYw7c+zFYuf5O+aN/37hELlzC@vger.kernel.org
X-Gm-Message-State: AB4q+uEmO5f+0GARP/wZauHk21uxyUMHwAuhkgb0SE7NAAjLJthaMJFS
	QrUaqYvNrNXQMO56S0LmK4YbQpxohSkGsvIQ9YScF/s/8Lcge9pUI+Kfrisnq948UvpnmHb63fl
	PjYPUQmdBsZ4C6tm7jaSR/ynxhCOMZRY=
X-Gm-Gg: AZFdTZfJoNDd0LeWIDAk8fuwxh8o+G5WpOF7vuq9xG4P8Cz0eLGGYbZzRskRqab5upw
	bcZXi+ZGzlE54Y6/lDNLifevV9CIeH4UWSZmeAJSWl/5OHlVThXsGofmKxOIZQ8Cms1KGJKmbpb
	jsrl0aljznIV92R89MwBYtwODSvjqciTwAMJap3K2iIeOnhcS5Jkfg04+HLA9jUsK+CiXvZ3C52
	usxEtLB5td0OIZOiXcVU7GgSPdpoKGts62Y5bUueFefNprQE4eRBNFJNWZkc7T6hIdKAsNvn7Xl
	30U+kN6C5WeyL+LZRPOcsHWhjoskZb4uVcays8dUDywVGrMjVahAaiw5Lj1N7/D7Pj4J3VcyYc6
	+42MBZHw3Q9bP9a1UtUDVIVAR2vnuyNWTUElDUpFhMWxLzgGMYazm4+jL8iebDFywOjn8PNaR7R
	LVU0AymGheNg+6Cq0stlQmwCZm6ojBt4SUjC9Uj9MvDYM0AkRgAd52tM4C
X-Received: by 2002:a05:690e:4386:b0:67d:e6f2:bcec with SMTP id
 956f58d0204a3-681d9ea7646mr1015782d50.103.1797793909290; Sun, 20 Dec 2026
 11:11:49 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 20 Dec 2026 20:11:48 +0100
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
Date: Sun, 20 Dec 2026 20:11:48 +0100
X-Gm-Features: Aa3M54r9jSehD48jYtZHii3SeRqzHdrQxsoOWIyAtYRoEmm8cNzJu9_5yr-f4zk
Message-ID: <CAJiLh+3sAdrJoy6f-hJPGN-hLOALiu-wTVJtTNhC2oxbeRLpBw@mail.gmail.com>
Subject: Re: [REGRESSION] ext4: silent data loss when a split at I/O
 completion gets ENOSPC
To: Zhang Yi <yi.zhang@huaweicloud.com>, Ojaswin Mujoo <ojaswin@linux.ibm.com>
Cc: "Theodore Ts'o" <tytso@mit.edu>, Jan Kara <jack@suse.cz>, Baokun Li <libaokun@linux.alibaba.com>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Ritesh Harjani <ritesh.list@gmail.com>, 
	Jose Fernandez <jose.fernandez@linux.dev>, guolingxing <guolingxing@tju.edu.cn>, 
	Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, linux-ext4@vger.kernel.org, 
	linux-kernel@vger.kernel.org, regressions@lists.linux.dev
Content-Type: multipart/mixed; boundary="0000000000005820c10663158315"

--0000000000005820c10663158315
Content-Type: text/plain; charset="UTF-8"

Hi Yi, Ojaswin,

Follow-up to my build/boot-test report: I built a parameterized fuzzer
around the same near-full ENOSPC-pressure setup (concurrent O_DIRECT
writers plus a background grow/shrink filler churning the allocator)
and ran it across a randomized sweep of file counts, file sizes,
filler counts and filler sizes, on the unpatched v7.4-rc7 tree.

To avoid a false positive, each writer records whether its own write
and fsync calls reported success before the image is remounted and
checked, so a corrupted file can be told apart from the two different
cases:

- "expected" corruption: write or fsync itself returned an error, and
  the data is correspondingly short or wrong. Not interesting, and
  not what this report is about.
- "silent" corruption: write and fsync both reported success, but the
  data still reads back wrong. This is the actual bug.

The fuzzer reliably reproduces heavy "expected" corruption once the
image is pushed into real ENOSPC (for example one trial lost 65 of 80
files outright when writes themselves started failing). It has not
reproduced "silent" corruption in any trial.

I then redesigned the writer to run several threads per file, each
racing interleaved stripes of the same inode, instead of one thread
per file writing sequentially, on the theory that genuine intra-inode
write concurrency is closer to what the fix's retry/commit-coordination
logic is addressing. Across 32 total trials now (17 with one thread
per file, 15 with 2-8 racing threads per file), still zero silent
corruption, with explicit ENOSPC corruption continuing to reproduce
reliably in both designs.

I don't have a theory left that doesn't involve either a reproducer
design I haven't tried, or needing the exact allocation/journal timing
your own report and traces capture. If either of you can share your
actual reproducer or a trace of the race window, I'll run it directly
against both trees.

--0000000000005820c10663158315
Content-Type: text/plain; charset="US-ASCII"; 
	name="0009-reply-ext4-enospc-fuzzing-followup.txt"
Content-Disposition: attachment; 
	filename="0009-reply-ext4-enospc-fuzzing-followup.txt"
Content-Transfer-Encoding: base64
X-Attachment-Id: 3675527164826220_0.1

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
IGdldHMgRU5PU1BDCgpCT0RZIFNUQVJUCkhpIFlpLCBPamFzd2luLAoKRm9sbG93LXVwIHRvIG15
IGJ1aWxkL2Jvb3QtdGVzdCByZXBvcnQ6IEkgYnVpbHQgYSBwYXJhbWV0ZXJpemVkIGZ1enplcgph
cm91bmQgdGhlIHNhbWUgbmVhci1mdWxsIEVOT1NQQy1wcmVzc3VyZSBzZXR1cCAoY29uY3VycmVu
dCBPX0RJUkVDVAp3cml0ZXJzIHBsdXMgYSBiYWNrZ3JvdW5kIGdyb3cvc2hyaW5rIGZpbGxlciBj
aHVybmluZyB0aGUgYWxsb2NhdG9yKQphbmQgcmFuIGl0IGFjcm9zcyBhIHJhbmRvbWl6ZWQgc3dl
ZXAgb2YgZmlsZSBjb3VudHMsIGZpbGUgc2l6ZXMsCmZpbGxlciBjb3VudHMgYW5kIGZpbGxlciBz
aXplcywgb24gdGhlIHVucGF0Y2hlZCB2Ny40LXJjNyB0cmVlLgoKVG8gYXZvaWQgYSBmYWxzZSBw
b3NpdGl2ZSwgZWFjaCB3cml0ZXIgcmVjb3JkcyB3aGV0aGVyIGl0cyBvd24gd3JpdGUKYW5kIGZz
eW5jIGNhbGxzIHJlcG9ydGVkIHN1Y2Nlc3MgYmVmb3JlIHRoZSBpbWFnZSBpcyByZW1vdW50ZWQg
YW5kCmNoZWNrZWQsIHNvIGEgY29ycnVwdGVkIGZpbGUgY2FuIGJlIHRvbGQgYXBhcnQgZnJvbSB0
aGUgdHdvIGRpZmZlcmVudApjYXNlczoKCi0gImV4cGVjdGVkIiBjb3JydXB0aW9uOiB3cml0ZSBv
ciBmc3luYyBpdHNlbGYgcmV0dXJuZWQgYW4gZXJyb3IsIGFuZAogIHRoZSBkYXRhIGlzIGNvcnJl
c3BvbmRpbmdseSBzaG9ydCBvciB3cm9uZy4gTm90IGludGVyZXN0aW5nLCBhbmQKICBub3Qgd2hh
dCB0aGlzIHJlcG9ydCBpcyBhYm91dC4KLSAic2lsZW50IiBjb3JydXB0aW9uOiB3cml0ZSBhbmQg
ZnN5bmMgYm90aCByZXBvcnRlZCBzdWNjZXNzLCBidXQgdGhlCiAgZGF0YSBzdGlsbCByZWFkcyBi
YWNrIHdyb25nLiBUaGlzIGlzIHRoZSBhY3R1YWwgYnVnLgoKVGhlIGZ1enplciByZWxpYWJseSBy
ZXByb2R1Y2VzIGhlYXZ5ICJleHBlY3RlZCIgY29ycnVwdGlvbiBvbmNlIHRoZQppbWFnZSBpcyBw
dXNoZWQgaW50byByZWFsIEVOT1NQQyAoZm9yIGV4YW1wbGUgb25lIHRyaWFsIGxvc3QgNjUgb2Yg
ODAKZmlsZXMgb3V0cmlnaHQgd2hlbiB3cml0ZXMgdGhlbXNlbHZlcyBzdGFydGVkIGZhaWxpbmcp
LiBJdCBoYXMgbm90CnJlcHJvZHVjZWQgInNpbGVudCIgY29ycnVwdGlvbiBpbiBhbnkgdHJpYWwu
CgpJIHRoZW4gcmVkZXNpZ25lZCB0aGUgd3JpdGVyIHRvIHJ1biBzZXZlcmFsIHRocmVhZHMgcGVy
IGZpbGUsIGVhY2gKcmFjaW5nIGludGVybGVhdmVkIHN0cmlwZXMgb2YgdGhlIHNhbWUgaW5vZGUs
IGluc3RlYWQgb2Ygb25lIHRocmVhZApwZXIgZmlsZSB3cml0aW5nIHNlcXVlbnRpYWxseSwgb24g
dGhlIHRoZW9yeSB0aGF0IGdlbnVpbmUgaW50cmEtaW5vZGUKd3JpdGUgY29uY3VycmVuY3kgaXMg
Y2xvc2VyIHRvIHdoYXQgdGhlIGZpeCdzIHJldHJ5L2NvbW1pdC1jb29yZGluYXRpb24KbG9naWMg
aXMgYWRkcmVzc2luZy4gQWNyb3NzIDMyIHRvdGFsIHRyaWFscyBub3cgKDE3IHdpdGggb25lIHRo
cmVhZApwZXIgZmlsZSwgMTUgd2l0aCAyLTggcmFjaW5nIHRocmVhZHMgcGVyIGZpbGUpLCBzdGls
bCB6ZXJvIHNpbGVudApjb3JydXB0aW9uLCB3aXRoIGV4cGxpY2l0IEVOT1NQQyBjb3JydXB0aW9u
IGNvbnRpbnVpbmcgdG8gcmVwcm9kdWNlCnJlbGlhYmx5IGluIGJvdGggZGVzaWducy4KCkkgZG9u
J3QgaGF2ZSBhIHRoZW9yeSBsZWZ0IHRoYXQgZG9lc24ndCBpbnZvbHZlIGVpdGhlciBhIHJlcHJv
ZHVjZXIKZGVzaWduIEkgaGF2ZW4ndCB0cmllZCwgb3IgbmVlZGluZyB0aGUgZXhhY3QgYWxsb2Nh
dGlvbi9qb3VybmFsIHRpbWluZwp5b3VyIG93biByZXBvcnQgYW5kIHRyYWNlcyBjYXB0dXJlLiBJ
ZiBlaXRoZXIgb2YgeW91IGNhbiBzaGFyZSB5b3VyCmFjdHVhbCByZXByb2R1Y2VyIG9yIGEgdHJh
Y2Ugb2YgdGhlIHJhY2Ugd2luZG93LCBJJ2xsIHJ1biBpdCBkaXJlY3RseQphZ2FpbnN0IGJvdGgg
dHJlZXMuCkJPRFkgRU5ECg==
--0000000000005820c10663158315--
