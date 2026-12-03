Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.45.100.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292397;
	b=kn7MugySeJ57x2dUxdtQFRBPd+Xd8ZbWQ7ucNMDRtaMezbxCVTIpIPhYfyqxdYaY9scJ
	 mzcbHKSoQC0anUsys0NJUiBFxc3wYcTHuwMoqtG/aEmNFY43Nwjg2UTMSHaGkOJDiyIiU
	 opneShNY16NGDAU3/zrnxsReZaD7bdUB5GlcJb/QP1uvA2GB4mkfcBJYb+TDznCQmkQTK
	 OwxWZ1DnQrZ/wvlyzvd4e3Kd3dyl729eqVf85kNJk0nR8JqgbvbsPV4trj8MyQ4qxD6wh
	 VebwtH417RgfKpBqTZCwCcKQgSofZD0kpWt/y2D4E5QdzueMcCIl/Ys1DxpeDZpE3sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292397;
	h=DMARC-Filter:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ot2zeo+FP90CzaiJxfnWY06ueMUTOx3t/tJjSW0prmE=;
	b=KaHQgMqHde9U49vmqs9vRTxLVgDbwis/HRpjp03inANfnFrtpCJ1ZfNAQLbJRvImKhT7
	 mRSzd1lXqixbK0TwP2Y+yxoUz1+R9Xcf4WOD2mBNed8DollQEn064xSA/nKXO91ubSo1Y
	 XKSYoTBuC5QKA0SpcOips1bh9/p3d4JZkIJlTKpapY77UFBJFmztBaxXiWEc1pYT4oO84
	 1RnduXBquyIKrCW0QNsjCeLoJFHYXXfUsa/LBUSMOq0glNdOK9zXIXcIMP3RxkHe23BHC
	 fVz8DGxZ/tfc58qjJBTS7enTuue0XQyqag7if7Pqbng37f3Ml2euEdAHneBMzK7paug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=geekplace.eu;
	spf=pass smtp.mailfrom=geekplace.eu;
	arc=none smtp.remote-ip=5.45.100.158
Received: from zulu.geekplace.eu (zulu.geekplace.eu [5.45.100.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F4EA606A32C;
	Thu,  3 Dec 2026 10:06:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F4EA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=geekplace.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=geekplace.eu
Received: from neo-pc.sch (unknown [IPv6:2001:4091:a245:83c3:34fb:50ff:feac:591b])
	by zulu.geekplace.eu (Postfix) with ESMTPSA id 284364A04E1;
	Thu, 03 Dec 2026 11:06:32 +0100 (CET)
From: Florian Schmaus <flo@geekplace.eu>
Subject: [PATCH 0/2] ext4: fix data loss when reading during inline data
 conversion
Date: Thu, 03 Dec 2026 11:06:28 +0100
Message-Id: <20261203-ext4-inline-readpage-v1-0-1dd69e69f53b@geekplace.eu>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIACQ/EWsC/yXM0QqEIBSE4VeJc52gJhW9yrIXZlOdCDe0IojeP
 bcuP5j5T4oIjEhNdlLAzpF/PkHlGbnR+gGCu2TSUpdKy0LgWI1gP7OHCLDdYtPGSFmrylUGqqB
 0XQJ6Pp7s5/s6bu0Et/5bdF03BSV4THgAAAA=
X-Change-ID: 20261203-ext4-inline-readpage-400817c74e13
To: Theodore Ts'o <tytso@mit.edu>, 
 Andreas Dilger <adilger.kernel@dilger.ca>, 
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
 Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Zhang Yi <yi.zhang@huawei.com>, Tao Ma <boyu.mt@taobao.com>
Cc: linux-ext4@vger.kernel.org, Florian Schmaus <flo@geekplace.eu>, 
 =?utf-8?q?Ulrich_M=C3=BCller?= <ulm@gentoo.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1515; i=flo@geekplace.eu;
 h=from:subject:message-id; bh=7igjg+JBxitI6y/QqYwX0Wcab3RdHKZ/xSkADIxHupU=;
 b=owGbwMvMwMWoZLn8xddWhSDG02pJDNmC9uqVVsc1fi6oWcR7o0TlZMOOpcdnnOL3tmw3NuwO2
 bAwRd+gk3E9CwMjF8NMMUWW6aWs860U7zzMfvJ7HcwgViaQKdIiDQxAwMLAl5uYV2qkY6Rnqm2o
 Zwhk6BjFQ+T0GDQyi4tLU4t00wqKHPLySxJLMvPzivXyC1LzCtIL9NIy00oyMvKLilOBRujlpZZ
 YmpubGphauhk7Ghm6OLsamjm5mrg5OboaGRlbOpq7WriZWpgaGZgaMXBxCsBcI5HOwbCqYfnLaM
 Og7qyJs0QOLZLh99URWnHy6dmLX48oLkm/dWDlp21lrKZnakNb1p5rqw0Xm1QnIrfva+LUz2vFh
 BJuRftMEts30WvazaNPVrrN2OP0siEuRqfyjNa5Kzxh5gaZbhPFMp6WXj/Mnqh1ffu2+hKLms9P
 Jydevj/t2/XJiuFtbOlzuOY9nylQo7iqZoXQmqlX8m0OHPnVMzG7LudH1uF7yoLXBZWm/E5a9Ce
 3zjsx6dhH1VlRd603Tzq3+cUS7+9fm9q8L+5L0VMt21J4bhJfFbMF93XrnXqb18w8svRhzHQji7
 UXslVzDlr8PSvnaBn+tpPB+fNWU7eCd+pFnJpuIptOr93Cui3xsIUFAA==
X-Developer-Key: i=flo@geekplace.eu; a=openpgp;
 fpr=1357B01865B2503C18453D208CAC2A9678548E35

Ulrich reported that on ext4 with 1 KiB blocks and inline_data, files
written with many small writes can end up with NUL bytes at the end [1].
Gentoo's portage ran into it once Python 3.14 started to read files with
a larger buffer.

After a delalloc conversion of inline data, ext4_readpage_inline() keeps
handling reads until writeback, and it zero-fills folios that already
hold written, uptodate buffers. Patch 1 fixes this and is tagged for
stable. Patch 2 adds a KUnit case for it. It is not tagged for stable,
as the inline data KUnit tests are new in 7.4.

Tested on 7.4-rc5 with files written as in the reproducer from patch 1
and read back through read(2), mmap, splice and sendfile. Without the
fix, all of these return NUL bytes, and the zeroes end up on disk. With
the fix, none do. All 562 ext4 KUnit tests pass, and the new case fails
without the fix.

[1] https://lore.kernel.org/ucxrjwzcv@gentoo.org

Signed-off-by: Florian Schmaus <flo@geekplace.eu>
---
Florian Schmaus (2):
      ext4: don't zero uptodate buffers in ext4_readpage_inline()
      ext4: test that ext4_readpage_inline() keeps uptodate buffers

 fs/ext4/inline-test.c | 36 ++++++++++++++++++++++++++++++++++++
 fs/ext4/inline.c      | 40 +++++++++++++++++++++++++++++++++++++---
 2 files changed, 73 insertions(+), 3 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261203-ext4-inline-readpage-400817c74e13

Best regards,
--  
Florian Schmaus <flo@geekplace.eu>

