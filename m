Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798626609;
	b=HxIV+roCmrZdgc5YmuCEyut1c8flL1JqmcdqlGSnjjXVzfKJmL8gpFgDHSy2FymzOSyc
	 qmSySgP5UMnbT+5dW4cway0mmw8r9RIoPN0FW5l/M1li9GTlLzLtpm4Cy+vRQxjm8INX7
	 1jBLvxDLTv+tx8c2G9ON3N4iJl61vaK4yKOt/+lRutcNolXofjVK0vwGOIImG2rU/Yvie
	 IiCqrY0jLzBZoH0J06g6XqnnRzOJvovfFaeXtXsyo+vPJqqyXk32/I7W1W/lQ3hNuO63P
	 fCK8qdgFM9O7CduzdU+Ppvb5pfaK22J9NFm6u7NhJ07YLJ4TZzm8kGI3Wd4rVWHMPHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=GkSczwc7cuT8Vueqn+5BC0ijugKeheUu8oJtWGhwNEk=;
	b=GRhuwFpN/I84/dhkC7tha0i/9Nsb0Iqwq2dDVoLPN9sATf84us+XzFn2q1LcwFfwlXsT
	 Fhut8IJ0OP1KWvlxAvJeABQs85wJJVThP0pkra7rKUVjIudMAOEbuaOyGNtNV5VLhd0dc
	 d5EvR0U79x0uunFxnSShKfYWgfEByg+Zy+0S67ohTfGCoCsLQabK/P22k5r5YmotI7zR2
	 Yk336d68PWA5uqbKpy+l1QmAMKIOEgp2azD41Pb3+2QBM5SGOJjibiSP/53tZjf2Z8pOn
	 LUbztT5wOdUMSqTKBGZSdFxjuANfbNoh8pgGaSCI3cz4RWlpPoiEB+7KDOAoX/BFF3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Uv/ggvzV";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2221D606A682
	for <linux-ext4@vger.kernel.org>; Wed, 30 Dec 2026 10:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2221D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uv/ggvzV
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso3413826a91.1
        for <linux-ext4@vger.kernel.org>; Wed, 30 Dec 2026 02:30:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798626608; cv=none;
        d=google.com; s=arc-20260327;
        b=CDTzDY8tszmRN0Hd9WX/gMyvFB4kg9dL4URtpzk5ebjSGiSRiGmGZGkNTjx2q22BRS
         LrQhX7bS7/EmMFEqrwG1aeUrl2cJOMMxh/M8Nt6yxrGg8D35xqFRgvWoETNASlZsNWwn
         aDArgnY4Mg8CNgmTLvKngu7vED3YlZn8xiUr+JZ2GHOLyaeYYCSIo+RQ10p/65fBP3ir
         ZKLxPvaF/QmaR+88/9JmtAqYSL2FteRO1zDGtvknYwukuoSk5HCPCiaowS9HO0lL5G0t
         phKQ6Ya7lLJhB8XokIOPcqWflQaY4om2/fiaUNZ0804JHt0Xht1rS1nvTk6GoKkI/VD7
         6jUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=GkSczwc7cuT8Vueqn+5BC0ijugKeheUu8oJtWGhwNEk=;
        fh=V9RT0rZEIt2lS4ACVln/XLkLJ6/zJxQG4x4uDTEidUo=;
        b=XBv7MgYRW6dufmDxK7vGkkzmJx6KVHfdnjUQIu/XY6UX2m8uyEtVnjUB8oQzfAF+MI
         cdlGpjkQVmDGWjBJmWx5ow50EkyAoJWOBmQZkxBV1XJHI9B5SQU9Yo8DI0gT+ZdJGsv4
         sAVwsdE8diTcHYWazA69T1H7j2lAJ9TLIa9ZABQM38S1zSwTYbA34HPxbtnq2ZgdjpmI
         Ciu9jLfzN93y20iggin/bAw787Mer65+/ojZ5T+T1O+siil4lNDb1XgDM6Tkzreu1YsT
         pOxtwKaAo2KRsLKBfMCMfEQi3LI/CwI44GkxXGQIg2jNeG2Hafej4Cd1hV4lKO3uUOp7
         VjwQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798626608; x=1799231408; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GkSczwc7cuT8Vueqn+5BC0ijugKeheUu8oJtWGhwNEk=;
        b=Uv/ggvzVLmHdnaHPI5gP4x9QO7NVdL06117fNL5KCcI2lCjUq4CnLMyyER9VnK8DIg
         guzCxooADR1ed9D86mw5VW1v9h+r6Kbw/v58Wbic3FfNPpvJgPsa4ToR4/+rrfaJm6b/
         +lOpvQFXBHlHeWBItGcs0QfrGgALpubpfHp5b6zRSNR7+fHzd1ICSyu3xhatj5Hh/B6e
         TdWlVP8QW7g08CdijrgKWCiimfwntFKJ+6NmrDgc/f3sGCLBTp+ibcaH4M12pFAfmxIK
         YlYw4lTzXCTexAHky0v/ZZqstHOXFN+QwtMPVXL9lZcGFWDTF9DU2s+JHWZRGR+p9gWS
         pA+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798626608; x=1799231408;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GkSczwc7cuT8Vueqn+5BC0ijugKeheUu8oJtWGhwNEk=;
        b=Ge+N6EK3n4wkKd7UBssCQ52R9s0wuD47zZvX2frDskuHoewUi31nRSDQuT1cnQ36ua
         ee7IbfVqLAwBGJWsftKvy9AGsa/dLimMfdWInsOyRW2rWqa1zVvZGq6Y/JS8iiKwYG3/
         AeS4b+h+9dlXO8bV4CLLWJtSFpO7uMeAbpmBh/1kT7gumMIrHeG00C2wJlI53t5BMpAI
         ge6SXmbjSdYio3KVbE9gXvySUXEIDJJNfgy0seQpv8vDkycH7XFfLsxFbHxyt9qKndhA
         Jk/LdBzSEYMnE/g0Nb2mmF0Dn4vuyBeqCEZ7OYx2LJLM9nGsKg8IQbDLbl/UbFevKzgW
         VNiQ==
X-Forwarded-Encrypted: i=1; AL+hErGo4Xr9iDw6SxvsR41PsxRLIC38vGmrWLSUUqYFLnEargmS9TMl4YLg16j6az0PY0Ml6GW4vVGYwDew@vger.kernel.org
X-Gm-Message-State: AB4q+uEmRobuUt/j2yK20mmcsibK3/cmuwxldt23QiHi+F2IOMo9mN3h
	DcTN/mCv3Ny7nZi36MSSku8JBn3f9XfJUemKbeVoXuDWT+B+DQKDOtSK5DRwtFGEYycToTZjNyU
	fLeykchnGaV65DqAXw81dGo1My+7dqvUTWy1CDHsWSQ==
X-Gm-Gg: AZFdTZfM0EowbsKttWjnU5eFYKHJ/zdITeLAVtgMt/if6IMf6mJ5j5LZrRTjrKmrT1q
	mL9yLSj8HZ6dUihIQbrwk2f4ieXDtDXxi+CNgJmy64MiWN4hgP+KN8rn2oRkSFwYbCMaenRUtrN
	KDtZZcFx5Gd5xI9wzgIGzNchE+hPR8Ig9RNcjLktb0svP/e0bBLDyKoKnUclf6rIwDgJBwY3JPr
	njln7oQw1WVp9hrv+h56wqoN4ZQf4aaCTSEGq02sbGSy5cie30/hzBL4bDy+qBmyT3aILViCZ2t
	gwV8AXl897d8hrZmP4UmK6SRARLuYzgTATR9N/4q9uyV8/sgTnIyBrZoEGSx0pkHdCYPLG7cPQt
	LQXr3lVPNBaxvgT4z3UIh42p4cwq7h/LoVcM2HdKzcncF8u3Blnrj07Kz8Rw=
X-Received: by 2002:a17:90b:2ccf:b0:3b9:2b58:e5d7 with SMTP id
 98e67ed59e1d1-3bbbb49aeacmr18966062a91.47.1798626608233; Wed, 30 Dec 2026
 02:30:08 -0800 (PST)
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Yi Wen <shicenci@gmail.com>
Date: Wed, 30 Dec 2026 18:29:59 +0800
X-Gm-Features: Aa3M54qOubDeO6zXEG5mhDkDS45xmB32awxJ243x1X0m503Gizl3YZPL00tNGZg
Message-ID: <CAPHJ_VJ0Wgfe=jTJj2hm7oX2dSfjCd2CkkCsOmZ=1+YZ0ko3tQ@mail.gmail.com>
Subject: [BUG] ext4: KCSAN: data-race in ext4_fill_raw_inode / ext4_orphan_del
To: tytso@mit.edu, linux-ext4@vger.kernel.org
Cc: Andreas Dilger <adilger.kernel@dilger.ca>, libaokun@linux.alibaba.com, jack@suse.cz, 
	ojaswin@linux.ibm.com, ritesh.list@gmail.com, yi.zhang@huawei.com
Content-Type: text/plain; charset="UTF-8"

Hi,

I am reporting a KCSAN data race between ext4_fill_raw_inode()
and ext4_orphan_del() on Linux mainline
v7.4-22496-gf69035c81d743.

The issue was initially observed on Linux 7.2.6 and was subsequently
reproduced on mainline using a standalone C reproducer that performs
concurrent file and directory creation and removal on an ext4
filesystem.

KCSAN reports a concurrent 4-byte read and write to the same
memory address during inode eviction. Both accesses occur through
ext4_evict_inode() in the unlink path.

The race appears to involve the i_dtime field of struct
ext4_inode_info, which is also used as NEXT_ORPHAN(inode) for
orphan list management.

ext4_orphan_del() updates the orphan list pointers, while
ext4_fill_raw_inode() reads ei->i_dtime when updating the raw
inode. The two accesses appear to lack sufficient synchronization.

Reproducer:

C reproducer: https://pastebin.com/raw/FjUNSdnA
Console output: https://pastebin.com/raw/tF0nN3fC
Kernel config: https://pastebin.com/SSFZa7zH

Kernel:

HEAD commit: f69035c81d74357401522b7e4275fa6d7f482a85
Git tree: torvalds/linux
Kernel version: 7.4.0-22496-gf69035c81d74 #1 PREEMPT(full)
Architecture: x86_64
Environment: QEMU Ubuntu 24.10

KCSAN report:

==================================================================
BUG: KCSAN: data-race in ext4_fill_raw_inode / ext4_orphan_del

write to 0xffff888013dcc47c of 4 bytes by task 5606 on cpu 1:
 ext4_orphan_del+0x569/0x700
 ext4_evict_inode+0x9fd/0xbc0
 evict+0x425/0x6c0
 iput+0x6c9/0x760
 filename_unlinkat+0x210/0x420
 __se_sys_unlink+0x2b/0xe0
 __x64_sys_unlink+0x1f/0x30
 x64_sys_call+0x18ee/0x2550
 do_syscall_64+0x164/0x4a0
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

read to 0xffff888013dcc47c of 4 bytes by task 5608 on cpu 0:
 ext4_fill_raw_inode+0x1fa/0xe50
 ext4_mark_iloc_dirty+0x317/0x1180
 __ext4_mark_inode_dirty+0x3b9/0x500
 ext4_evict_inode+0x7e2/0xbc0
 evict+0x425/0x6c0
 iput+0x6c9/0x760
 filename_unlinkat+0x210/0x420
 __se_sys_unlink+0x2b/0xe0
 __x64_sys_unlink+0x1f/0x30
 x64_sys_call+0x18ee/0x2550
 do_syscall_64+0x164/0x4a0
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

value changed: 0x00016001 -> 0x00000000

Reported by Kernel Concurrency Sanitizer on:
CPU: 0 UID: 0 PID: 5608 Comm: repro_006
Not tainted 7.4.0-22496-gf69035c81d74 #1 PREEMPT(full)
Hardware name: QEMU Ubuntu 24.10 PC (i440FX + PIIX, 1996),
BIOS 1.16.3-debian-1.16.3-2 04/01/2014
==================================================================

Please let me know if any additional information or testing
would be helpful.

Thanks
