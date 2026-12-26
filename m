Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798323161;
	b=SbhFZ0ZgC3f6UVWp3d9tZ1LnsPeImVnzoAah7f/m5io94jcykymwDlYbgy/i8UoC68C5
	 GdhCiIJ6A3SdqMvQUSGG9NqXJFvOCmDBhpuo2cyWPcqGo9yc9fx1you+DJY0a3MgOtAjc
	 S5CLVT1SXI+Nr33B+eQ1QLZxCOUt/aZB1DWKDfq4pM31+bG2ESDwrt3IasAMAGFr5ZKRA
	 s3zr+LjitaZM8q+oEBaOtlIPbtXs08EXpOj1vf2ouUoue6vzsxyi3w+bLSNANp245EnXf
	 UCT9LZJ5xuFgo64B0EbySwglIAiEu0k8rMIS1Dcbo/87g1Hmjz/BeJ9fVnOHXvK8grw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798323161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=j8vt3Y3M+TfZfYLfug8XxcOPfjY+3Sqr2HhDE/u9EBY=;
	b=TbzYf92TtLXUUNY3aw3MlV/7f8SgewXI44vAckF2Dm/CSqywhYNDQIMN3OvEzr9/P/so
	 JHRsrMNVnuM8yvY9dbvRq+rk5RJUNqAgLt0cyh6caoJK/2Hp2RsqnfSVEnE7u4YX0ypyI
	 oYJJ+bBCVgBt+Etjs/kpn11CwrTDm3FdQVxK7D1jZYngweQjklXZ2dg16P+v3WRAQfesq
	 o0Q3KTTpVRvFTtzZKl5yO52ROCdZfeWSatxxq6GlV+hxYek6Qr3GhbgMRg07F/l2vCyvI
	 BDI1ZSjYw/M30+6ilWjdFahtEd62uAQHFxOn4ZB8GBgvKlI4z76aR5I80aHe6wF5S1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lYHeUj5p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C933F606A31A
	for <linux-ext4@vger.kernel.org>; Sat, 26 Dec 2026 22:12:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C933F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lYHeUj5p
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-86649c36fa0so3978075a34.0
        for <linux-ext4@vger.kernel.org>; Sat, 26 Dec 2026 14:12:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798323160; cv=none;
        d=google.com; s=arc-20260327;
        b=Oy/bzCRD3P6zpjZ8aJ9yT7NIENLsydctVZqQAH96pXo0hieUktLrlmo+/yrxwkNoN2
         PGbBR0BpkiWg/H/hDCl19uH1y3G2sktuhQTgyaCu5NlEo32i4NeCvKP749YLJKrVeDoY
         4mMy8LmwS4AO7rZZXSSnk5Wby4TCX4edaa0YrVTRtvrBP4rxWfTmJ77DhYhTPRdpTo5K
         c4A8KlajA0gkBH2an5/Y3liCLsA+LOWWgY/WQRy5fcDtnZgUiEn0/fdgH7zObnUzQY7L
         trYW83bW73Z1LTLx2t+nPAMDgRih6b1QsxArp8ZiHOaAIcGZdQR19yxlZhEqYaPEJ2uI
         nDCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=j8vt3Y3M+TfZfYLfug8XxcOPfjY+3Sqr2HhDE/u9EBY=;
        fh=tKQNt7T8SHmRqiS+mZS7/sZB/UqMqVhjucxB4mi8opc=;
        b=pWLEZP2m+BnafSLNXm8Y9DuhnrlwkxAoDgtsm6tZZc/ddAg3y6cgqtX1X3MhMllrqY
         W60DuL59e3CowEp/Vl+9QgKeO/i0qzVF2EDyk5ZP9SPEANJTXPxnf+l2Ht1TIHEwjGxU
         MQBQy6h6/MLS/7MOrXKsZ0XuMIpg28HCantlsoIZbtuuf+00N1igdqiJd1AoDNwoROfQ
         Tg3Dl2MrtdBTksnHd2mF1nK/cs7KH+Pv0HPu6zToZAZKDYQZzppZzgpN8Gi2D1eIjr9L
         eUjh6wSJ1jB66F6plBomN7HVMCFP9xZyl3SOZ1UF5A9TID7C4M3xt9nXr82QnqdVuSiB
         XEZA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798323160; x=1798927960; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j8vt3Y3M+TfZfYLfug8XxcOPfjY+3Sqr2HhDE/u9EBY=;
        b=lYHeUj5p01VeMYKzXgkFRE36BT9zH41fCjP7pgMJ5oKFzq4/dHPxJCok+ci6j8nYmM
         22gCP7p1c9AF5rMXFrS1vMJmL+1+KlkmvmwUoeCXoifCsH1umJrt6IwbsPctSR76W0yN
         FRXoYY2AT5Ieu+BABYTqcL6UmfwAUuxhgi6b+bSLcCukcY6H7H6avKdBJat2ZC0tAlpn
         Wf3a7SZsTyCxjemG6dtTbo4EYNc8rUtA/Sqw3ByAxbHEf2GD+JDo29eYwPj6qJQhkfhJ
         kEwDXooFi3sGxkGJ4kwuLOaZmtsVF7/2EFDTWew6rTY9wsgtUnqTTLpdejxzirE/lAts
         FC2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798323160; x=1798927960;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=j8vt3Y3M+TfZfYLfug8XxcOPfjY+3Sqr2HhDE/u9EBY=;
        b=JIG5K7Lc8s8KLR5C82t4tS5+um+h8rDd8AVdTzOutMiPhOQaCwO+8Oj7mz0cwx1rZ5
         /BUaJa3ZkiFRGi7Ep4pfpO+j8b1jBrizHB2d6V9LCtkO0MFxSwu+h4oGvqpB5w+WcMR9
         hPnOHV+EmXh+XtbpHE6s45SELiYng3kmK5e2luiLMWo4GiT6m5TtmIybJqDlN4yRtB3K
         oUKCncE5y0zpOwW9//ZRneriCdOa4qN9124qY2pTmjCPuPL/zMu81W75gCpWGkB2Jx6l
         EJwoQOaaAUd7a/sCdF6rFpIK3mqkmKGWn7YLFMMm/PcVQlHOyjwt4BhXSS7UnLnpZCKu
         pAkQ==
X-Forwarded-Encrypted: i=1; AL+hErEYkRIkUS/lRcE4Wko2Fhf7Vw2xHFybiCeXvhmAGtuN2aWPCd01yu/+MpIsi8UxblBWYdn85w+0aK0F@vger.kernel.org
X-Gm-Message-State: AB4q+uFqmhquxgaCbfZNMNrRRpTfjaDN5EyXG+i3lZuz9TbpB9nyxHVk
	KoNEseoXAO/osMQs6+6+9NL/4M9NElpsuqcvASnKEhV9bbzw6T0NOJYSDpgu+e3paEz8bL5eHRm
	HxmOdgCUp9CzMRNTyYymiDYsQo9pcAcc=
X-Gm-Gg: AZFdTZfQ+XxSMIY9zFhOSLvvaod+l1m/PnknWSY7UF4PF9CyG9s0TuPPIBDPlp2SFde
	msq1aaWydV6NG3m3ED9SGlINwVCZIUAWhUz25wVHe567csotc6Kbl8kZFBv9t4AMEQybJNWBMU1
	cHj3r0fRC1E91t8nDYhOda3bTyqkzGI9WOu2IwUPefqmqGOadWTV5cpmqPEBRzQT2Dmk23W9qDD
	eYb5G7BPijdMcWP8oqgUCSM35X4Hahw63j1t3iteqlqGknpMm0F7N2uofiyZXwh6C/50dsndGIK
	xWXRicFVnDM7T9tu+swNZx1wcCmUPxHpXKAcUNNyWjpBdgqg0AHf7gyVZoIIAua7n+HLublY+zI
	Scmdz5UWjmFZGP9Rea6mTxBN2yh6C09nRB5/x4wG7q5O7P+HeqoCNuGz+iEi2zRNtoU+8oMkMLn
	NJ6/IkpmYa4VBIAZgpOQOgiSDGQ5OsZQ5pereJ6FAdohm1VYVr3/khTfcVD8k6a8RivqojlN/Iw
	2U2eMn4dUzf
X-Received: by 2002:a05:6830:680c:b0:85b:895:a015 with SMTP id
 46e09a7af769-8667b123eadmr12341889a34.4.1798323159692; Sat, 26 Dec 2026
 14:12:39 -0800 (PST)
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: malcolm macdonald <malcmacd@gmail.com>
Date: Sun, 27 Dec 2026 09:12:03 +1100
X-Gm-Features: Aa3M54p2ylhATKrGWMt9cNr_bcGoL35SZEPIGAMRlQfTbRn_buTetp3dd8KfBtg
Message-ID: <CACmSc3idUVm1rm-EAoNO6PzWz0ugpX2F9MxeNiSHGBH9_ixnmA@mail.gmail.com>
Subject: Re: [PATCH] ext4: bound online discard scan and keep WAS_TRIMMED in FITRIM
To: maxing.lan@bytedance.com
Cc: tytso@mit.edu, jack@suse.cz, yi.zhang@huawei.com, 
	libaokun@linux.alibaba.com, ojaswin@linux.ibm.com, ritesh.list@gmail.com, 
	yebin10@huawei.com, linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

This is a reply to the patch at
https://lore.kernel.org/all/20261222113355.1448910-1-maxing.lan@bytedance.com/
(Gmail's web client can't put it into the thread, sorry.)

On Tue, Dec 22, 2026 at 11:33:55AM +0800, Xing Ma wrote:
> Because ext4_discard_work() shares this helper, online discard scans
> past the freed extent into adjacent trailing free space, amplifying
> discard I/O and temporarily marking unrelated free clusters used while
> discard runs.

I hit this on real hardware, and your patch fixes it there. Thank you!

The machine is an iPad mini 1 (32-bit ARM) running v6.12 with
out-of-tree device support; its ext4 is unmodified. The root is ext4
with -o discard on raw NAND, and the block driver counts the blocks it
is told to discard. Deleting 26,655 files (4.5 GiB) at once made ext4
discard 850 GiB in total, on a 6 GiB filesystem.

To compare, I write 500 files of 16 KiB, delete every other one, and
then the rest. That last step frees 1000 blocks of 4 KiB. Blocks
discarded for it, in three runs each:

  v6.12              159040    313488   1650992
  v6.12 + patch        1000      1000      1000

I also tested the same tree on x86-64 in KVM, with lockdep and KASAN.
There ext4 is on a loop device on tmpfs, so a discard that hits live
data reads back as zeroes:

 - The same kind of test with 4 KiB blocks, 1 KiB blocks and 64 KiB
   clusters (bigalloc): without the patch ext4 discards 991, 244 and
   268 times what was freed, with it 1.00 times in all three.
 - Four threads creating, truncating, hole-punching and deleting files
   while discards run, 3 x 90 s: all contents are correct, also after a
   remount, e2fsck is clean, and lockdep and KASAN report nothing.
 - FITRIM: a second run has nothing left to trim, and a free extent
   that straddles two calls, with less than minlen on either side, is
   still trimmed in full.

The obvious one-line fix, max + 1 instead of last + 1 in
ext4_try_to_trim_range(), also bounds online discard, but then FITRIM
misses that straddling extent. So the separate limit is needed.

The patch applied to v6.12 with offsets only. I haven't tested it on
current mainline. I saw no difference in run time, but my tests are too
small to show one.

I used an AI coding assistant (Anthropic's Claude, run through Hermes
Agent): it traced the bug, found this patch, wrote and ran the tests
and drafted this mail.

Tested-by: Malcolm Macdonald <malcmacd@gmail.com> # v6.12, arm and
x86-64This is a reply to the patch at
https://lore.kernel.org/all/20261222113355.1448910-1-maxing.lan@bytedance.com/
(Gmail's web client can't put it into the thread, sorry.)

On Tue, Dec 22, 2026 at 11:33:55AM +0800, Xing Ma wrote:
> Because ext4_discard_work() shares this helper, online discard scans
> past the freed extent into adjacent trailing free space, amplifying
> discard I/O and temporarily marking unrelated free clusters used while
> discard runs.

I hit this on real hardware, and your patch fixes it there. Thank you!

The machine is an iPad mini 1 (32-bit ARM) running v6.12 with
out-of-tree device support; its ext4 is unmodified. The root is ext4
with -o discard on raw NAND, and the block driver counts the blocks it
is told to discard. Deleting 26,655 files (4.5 GiB) at once made ext4
discard 850 GiB in total, on a 6 GiB filesystem.

To compare, I write 500 files of 16 KiB, delete every other one, and
then the rest. That last step frees 1000 blocks of 4 KiB. Blocks
discarded for it, in three runs each:

  v6.12              159040    313488   1650992
  v6.12 + patch        1000      1000      1000

I also tested the same tree on x86-64 in KVM, with lockdep and KASAN.
There ext4 is on a loop device on tmpfs, so a discard that hits live
data reads back as zeroes:

 - The same kind of test with 4 KiB blocks, 1 KiB blocks and 64 KiB
   clusters (bigalloc): without the patch ext4 discards 991, 244 and
   268 times what was freed, with it 1.00 times in all three.
 - Four threads creating, truncating, hole-punching and deleting files
   while discards run, 3 x 90 s: all contents are correct, also after a
   remount, e2fsck is clean, and lockdep and KASAN report nothing.
 - FITRIM: a second run has nothing left to trim, and a free extent
   that straddles two calls, with less than minlen on either side, is
   still trimmed in full.

The obvious one-line fix, max + 1 instead of last + 1 in
ext4_try_to_trim_range(), also bounds online discard, but then FITRIM
misses that straddling extent. So the separate limit is needed.

The patch applied to v6.12 with offsets only. I haven't tested it on
current mainline. I saw no difference in run time, but my tests are too
small to show one.

I used an AI coding assistant (Anthropic's Claude, run through Hermes
Agent): it traced the bug, found this patch, wrote and ran the tests
and drafted this mail.

Tested-by: Malcolm Macdonald <malcmacd@gmail.com> # v6.12, arm and
x86-64This is a reply to the patch at
https://lore.kernel.org/all/20261222113355.1448910-1-maxing.lan@bytedance.com/
(Gmail's web client can't put it into the thread, sorry.)

On Tue, Dec 22, 2026 at 11:33:55AM +0800, Xing Ma wrote:
> Because ext4_discard_work() shares this helper, online discard scans
> past the freed extent into adjacent trailing free space, amplifying
> discard I/O and temporarily marking unrelated free clusters used while
> discard runs.

I hit this on real hardware, and your patch fixes it there. Thank you!

The machine is an iPad mini 1 (32-bit ARM) running v6.12 with
out-of-tree device support; its ext4 is unmodified. The root is ext4
with -o discard on raw NAND, and the block driver counts the blocks it
is told to discard. Deleting 26,655 files (4.5 GiB) at once made ext4
discard 850 GiB in total, on a 6 GiB filesystem.

To compare, I write 500 files of 16 KiB, delete every other one, and
then the rest. That last step frees 1000 blocks of 4 KiB. Blocks
discarded for it, in three runs each:

  v6.12              159040    313488   1650992
  v6.12 + patch        1000      1000      1000

I also tested the same tree on x86-64 in KVM, with lockdep and KASAN.
There ext4 is on a loop device on tmpfs, so a discard that hits live
data reads back as zeroes:

 - The same kind of test with 4 KiB blocks, 1 KiB blocks and 64 KiB
   clusters (bigalloc): without the patch ext4 discards 991, 244 and
   268 times what was freed, with it 1.00 times in all three.
 - Four threads creating, truncating, hole-punching and deleting files
   while discards run, 3 x 90 s: all contents are correct, also after a
   remount, e2fsck is clean, and lockdep and KASAN report nothing.
 - FITRIM: a second run has nothing left to trim, and a free extent
   that straddles two calls, with less than minlen on either side, is
   still trimmed in full.

The obvious one-line fix, max + 1 instead of last + 1 in
ext4_try_to_trim_range(), also bounds online discard, but then FITRIM
misses that straddling extent. So the separate limit is needed.

The patch applied to v6.12 with offsets only. I haven't tested it on
current mainline. I saw no difference in run time, but my tests are too
small to show one.

I used an AI coding assistant (Anthropic's Claude, run through Hermes
Agent): it traced the bug, found this patch, wrote and ran the tests
and drafted this mail.

Tested-by: Malcolm Macdonald <malcmacd@gmail.com> # v6.12, arm and
x86-64This is a reply to the patch at
https://lore.kernel.org/all/20261222113355.1448910-1-maxing.lan@bytedance.com/
(Gmail's web client can't put it into the thread, sorry.)

On Tue, Dec 22, 2026 at 11:33:55AM +0800, Xing Ma wrote:
> Because ext4_discard_work() shares this helper, online discard scans
> past the freed extent into adjacent trailing free space, amplifying
> discard I/O and temporarily marking unrelated free clusters used while
> discard runs.

I hit this on real hardware, and your patch fixes it there. Thank you!

The machine is an iPad mini 1 (32-bit ARM) running v6.12 with
out-of-tree device support; its ext4 is unmodified. The root is ext4
with -o discard on raw NAND, and the block driver counts the blocks it
is told to discard. Deleting 26,655 files (4.5 GiB) at once made ext4
discard 850 GiB in total, on a 6 GiB filesystem.

To compare, I write 500 files of 16 KiB, delete every other one, and
then the rest. That last step frees 1000 blocks of 4 KiB. Blocks
discarded for it, in three runs each:

  v6.12              159040    313488   1650992
  v6.12 + patch        1000      1000      1000

I also tested the same tree on x86-64 in KVM, with lockdep and KASAN.
There ext4 is on a loop device on tmpfs, so a discard that hits live
data reads back as zeroes:

 - The same kind of test with 4 KiB blocks, 1 KiB blocks and 64 KiB
   clusters (bigalloc): without the patch ext4 discards 991, 244 and
   268 times what was freed, with it 1.00 times in all three.
 - Four threads creating, truncating, hole-punching and deleting files
   while discards run, 3 x 90 s: all contents are correct, also after a
   remount, e2fsck is clean, and lockdep and KASAN report nothing.
 - FITRIM: a second run has nothing left to trim, and a free extent
   that straddles two calls, with less than minlen on either side, is
   still trimmed in full.

The obvious one-line fix, max + 1 instead of last + 1 in
ext4_try_to_trim_range(), also bounds online discard, but then FITRIM
misses that straddling extent. So the separate limit is needed.

The patch applied to v6.12 with offsets only. I haven't tested it on
current mainline. I saw no difference in run time, but my tests are too
small to show one.

I used an AI coding assistant (Anthropic's Claude, run through Hermes
Agent): it traced the bug, found this patch, wrote and ran the tests
and drafted this mail.

Tested-by: Malcolm Macdonald <malcmacd@gmail.com> # v6.12, arm and x86-64
