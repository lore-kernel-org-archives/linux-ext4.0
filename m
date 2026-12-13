Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797194026;
	b=byarqBFIpPUKccbF+YlaO0OKGXG5u5P26+lUge0wTivGFIWi7sFj5i4tIOqQ7FGA59vP
	 QQ4x/0QeSQvkwtQ1YOryGcEiUx5us5HPqcuQbU7MJVK4RNRDIQaHXHBx6mKtobfyCfuh3
	 YCJRfIh43fx9M52I9CrvrIA+0c3aTPqrOK159a4TdTORiKfTQGRb+V85OiqsWXFsLFvLN
	 4SeQliMqGUhOQuC0E4L7eJxU/tK/WYCoFRS/ywPzdk8uvE7sO7iUOHlyDyrVP4UwULcho
	 Nnod4fJFt/8yAUP74uWayJjjNH0pMNYNwCata5KDjjp+DKGnZyWVN9puodvCZ3nUOUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194026;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 MIME-Version:X-Received:Date:X-Google-Appengine-App-Id:
	 X-Google-Appengine-App-Id-Alias:Message-ID:Subject:From:To:
	 Content-Type;
	bh=9x+zOWHsQM0JqlVTd/pw4odimlm+kJQEr7FxuZXN5Us=;
	b=L2bGStVAg1x1DMFW0jPlNCXRDWj/lM8W55etBlPtjgqY6BmI6TybkXz0Eup2tf7yh2/E
	 eyDUbUlw2NcmDG43M5K36zwadCjN9YH/ZLq03sBtvPyw3ZzI7n/ZKxlPGE6tiPkzgJDaI
	 nrQ+xiuqTHNbMYTL566J25zx07KO/JbFdRUpd6McrG8wBV8AWvTRzCamuEmj6N6L5e/nf
	 dafnZ06K0hT+t7dJPnKfvNXLnaEGJ1Fco1Jxb6Lu9inNTy7AYr+jznMP9kSxbs2z7JGQs
	 6/bqRZHYNFMpkotEBzuS6aR2USOcTNbzzNDVFH5UM/My0NltYJ4sObTRebZD00+VenA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A139606A331
	for <linux-ext4@vger.kernel.org>; Sun, 13 Dec 2026 20:33:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A139606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-84c4dce8182so2918910a34.2
        for <linux-ext4@vger.kernel.org>; Sun, 13 Dec 2026 12:33:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797194025; x=1797798825;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9x+zOWHsQM0JqlVTd/pw4odimlm+kJQEr7FxuZXN5Us=;
        b=KZto2mTUw6uyPO0YQ1t8CEBgXYKbiO3Dj/rVcSJH1CqHUuih404CpUZ6HqNkY/IswC
         gGePPhoQ09dg6ExGFAV7rAgylC1SUcdkU27pkIy64N+0nYZIJU77gWOC7ewmaDryRYbE
         N2luB7+YxSAc+mi14pTxKy7C5HjV9xezgHgrM2qtHOkvF5BR6jQsMkpt0hNOXCcRJNHo
         kdKM3aOpchW25p1bUJtIOXQvY4zIw81ZtoUXFCYcVqlthE61RRLIph+gQpLC3E+ishqM
         MWLYyb6QYjMJ/m5AhFumr01rk6E5DdEepLtExFeokjGrCGYjzL+6vzaPQAYY7H/vlkh3
         lRyg==
X-Gm-Message-State: APuU4Z/CdqQL1Hkc37b6sfKq+x8kyKihrobzJRmWl22YysNvwhtc7CUa
	90gpDzmbVAlvqegJ3UPfbRJlyNp+oi0aURVoDaDioquF1HqQE1kQSl6i58bcNrnGQHZG46BYJog
	3MnlNffXpqCoPIUt8CmsWNMb+og/+qGLjQkrJzGngCf2aSCz8O9F3ZZ+TAZ8=
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:2205:b0:53e:42e4:47c with SMTP id
 5614622812f47-57fe9a68d56mr6529505b6e.34.1797194025223; Sun, 13 Dec 2026
 12:33:45 -0800 (PST)
Date: Sun, 13 Dec 2026 12:33:45 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b1f0129.77af066b.f53e0.01af.GAE@google.com>
Subject: [syzbot] Monthly ext4 report (Dec 2026)
From: syzbot <syzbot+list99ad3ec3bace16b1e0cf@syzkaller.appspotmail.com>
To: linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello ext4 maintainers/developers,

This is a 31-day syzbot report for the ext4 subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/ext4

During the period, 1 new issues were detected and 0 were fixed.
In total, 21 issues are still open and 194 have already been fixed.
There are also 19 low-priority issues.

Some of the still happening issues:

Ref  Crashes Repro Title
<1>  8256    Yes   KASAN: out-of-bounds Read in ext4_xattr_set_entry
                   https://syzkaller.appspot.com/bug?extid=f792df426ff0f5ceb8d1
<2>  6127    Yes   kernel BUG in ext4_do_writepages
                   https://syzkaller.appspot.com/bug?extid=d1da16f03614058fdc48
<3>  2045    Yes   INFO: task hung in user_get_super (2)
                   https://syzkaller.appspot.com/bug?extid=ba09f4a317431df6cddf
<4>  752     Yes   WARNING in ext4_mb_load_buddy_gfp
                   https://syzkaller.appspot.com/bug?extid=fd3f70a4509fca8c265d
<5>  741     Yes   BUG: unable to handle kernel paging request in jbd2_journal_file_inode
                   https://syzkaller.appspot.com/bug?extid=9c29b92a3b6500bb347d
<6>  577     Yes   kernel BUG in ext4_mb_use_inode_pa (2)
                   https://syzkaller.appspot.com/bug?extid=d79019213609e7056a19
<7>  361     Yes   WARNING in ext4_iomap_begin (3)
                   https://syzkaller.appspot.com/bug?extid=626aa13bf52efc3aa86e
<8>  92      Yes   WARNING in jbd2_journal_dirty_metadata (4)
                   https://syzkaller.appspot.com/bug?extid=e8180f5590685cbc9037
<9>  72      Yes   INFO: task hung in __start_renaming
                   https://syzkaller.appspot.com/bug?extid=2fefb910d2c20c0698d8
<10> 80      Yes   INFO: rcu detected stall in wb_workfn (4)
                   https://syzkaller.appspot.com/bug?extid=5b4f4f81240931b16844

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
