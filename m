Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.92.39.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797673336;
	b=Nwg4iS4BV6oDfjXC+EUPT0C2Z2CpmuAWupJ2xsUvZ9zA1gS7PcoX1dVLPDi75CeHlker
	 oLPRLSsOJLNTP7WIqzCdgie5VlVXR5QemOmjrqhYisbyigzknoJjqCSLVenYqimx8OeL8
	 S/5YI3IPhbTQegjjCth1ZyOMbTX33QfDN0j5OTV/0Jo57ZBUgnimHQuGjgE2AtMCeFjJX
	 4fcB7+G5A/RbfguCw1Olt4b502Mtw/jBgscLSDQlhZIZpO1R9ZXXR61yM45/tVlz2tAsm
	 IjAynGoq/rVc3IARRxsftUNGQrirSjwMiUMPNdIVKtMeL6g7TTgKFqn1TFiOXoNM53w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797673336;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:Content-Type:Mime-Version:Subject:
	 From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To:X-Mailer:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=9a4y3uMNeJUGXevyV9LVEPMCCP882lz0A7slqoqEmbk=;
	b=vEpiDGwchbP4ChBc1+qUe+MBpuiTtgJ238cFDY+KmgMcD90Nu3lJg/1E+OqyOZu+NXe2
	 Gx+1H8GhWH8wCHeToIy46/2QVjnxDcsf0exlD6g96ip4lAAhpzuImTVR0fntMDhnu4PbL
	 NU2StwYBvJebgvn21KmFBpCkabs5VqzO91X+29V+Aop3otBijeJDqT5mQUbIi7b3toww3
	 foh/YEHLxzAkF2duyDQ3/AFBqtqGv3yuF+eNJnuq5e9CzVhFtBjhVvILd2gXjw1SGMRH6
	 BXIwLZbFWc8qIG0bgZh96yPmtQTJ69X3HhrdyhK0/fSJjlH/GpfHC8f3BC7c9TuyesA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=m.fudan.edu.cn;
	spf=pass smtp.mailfrom=m.fudan.edu.cn;
	dkim=pass header.d=m.fudan.edu.cn header.i=@m.fudan.edu.cn header.a=rsa-sha256 header.s=sorc2401 header.b=BmXzEgHW;
	arc=none smtp.remote-ip=54.92.39.34
Received: from smtpbgjp3.qq.com (smtpbgjp3.qq.com [54.92.39.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED25D606A32F;
	Sat, 19 Dec 2026 09:42:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED25D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=m.fudan.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=m.fudan.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=m.fudan.edu.cn header.i=@m.fudan.edu.cn header.a=rsa-sha256 header.s=sorc2401 header.b=BmXzEgHW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=m.fudan.edu.cn;
	s=sorc2401; t=1797673270;
	bh=9a4y3uMNeJUGXevyV9LVEPMCCP882lz0A7slqoqEmbk=;
	h=Mime-Version:Subject:From:Date:Message-Id:To;
	b=BmXzEgHWt606DRY3/u82hIkSzXjjjpBXY0slLCGBWJmttXt+/1vb3Fx71vmAYZ8Ne
	 iZzglumPrY+Nqz3ueVLykM7rsZRsIzXxUNgzfWvTkzsF1hxdmIRTUQaBYYOIXwjI3p
	 i/ilFpIpPWtMV4wXND3rCIaWh65lIQlt8YnMh8Xo=
X-QQ-mid: zesmtpgz5t1797673262t07eb356b
X-QQ-Originating-IP: irhb0GJmOswwUsSmjy5cmaiUf1h93gkdluYyyv/iEEI=
Received: from smtpclient.apple ( [202.120.234.212])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sat, 19 Dec 2026 17:40:59 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 10108033013515021748
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.1\))
Subject: Re: [PATCH v2] jbd2: fix NULL superblock deref and lost error on
 journal load failure
From: =?utf-8?B?6IOh54Sc?= <huk23@m.fudan.edu.cn>
In-Reply-To: <20261219072958.1277992-1-joseph.qi@linux.alibaba.com>
Date: Sat, 19 Dec 2026 17:40:48 +0800
Cc: Theodore Ts'o <tytso@mit.edu>,
 Jan Kara <jack@suse.cz>,
 Andrew Morton <akpm@linux-foundation.org>,
 Heming Zhao <heming.zhao@suse.com>,
 Mark Fasheh <mark@fasheh.com>,
 Joel Becker <jlbec@evilplan.org>,
 linux-ext4@vger.kernel.org,
 ocfs2-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <4BA2885F-BB3A-4197-BBC0-BBCD51B4E279@m.fudan.edu.cn>
References: <20261219072958.1277992-1-joseph.qi@linux.alibaba.com>
To: Joseph Qi <joseph.qi@linux.alibaba.com>
X-Mailer: Apple Mail (2.3864.700.51.1.1)
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:m.fudan.edu.cn:qybglogicsvrgz:qybglogicsvrgz5b-0
X-QQ-XMAILINFO: OW4JKxETGMY2hLiNacAV8s9FyIn9Wk7H5mrlOWsEW5narTTz3I9WdT1A
	77K4utodgQ+jymJC3jXRoqMwLcgLJMNdrHp0bL+RgqDcah0e3zrkqmxPSvKjTDpWEC9HB5G
	nvgU4uRwBl2Qr08gQk/2iJlT6moqzn0mIEPB5SxSzdz2sUAoTBmf027ZDbdsPg/OvPMJYVe
	hWnw47g05zdzy8kHgzKxcJLIeu/ia6dhsWJcDkXicCarxci80LDNMLFD9DN8MyR0Q3PdGym
	L0QeJvUd14fEFliiWcfkp0+ciJ3vQKihVbhqNF1qHf+xfPlj6WTxBl6pAZJj5pC/ro5ID4L
	f8Zp1qjTXx5mIyoZU2DJnJC/Y8r9A8Kum1mX89S6/nOJqw0aDNApR0EobjT/rVrMvMU0dBh
	GAIg4+P8BxBrtuVY2jVhl/qRF+uvqKSyTuB15yprJlHnfA2oHdG1wYYaTr5lQVGy2Ucm/pA
	KeRX5KbknsO81i7noh2VMJ5G7BnJfytNiMFf4fnd5rReZJ7zI1sI0ya1KkIjkthI+5HpA9+
	Xx2/UvGutAT7B4xW29UYOWtey7sxczcEkMmboGT16X8YZf/DRAXsCRAD1Q4rLWHIpTGRJ02
	LbrQ+etbomZ4TI3VgCg1ZfSJf6W34MAYx6SYa/ZP3qynzWzuGJGSH2FcbKFa08TArWezamb
	K+b0lEOdkrRgYUpxkpvcIHHysmwtAEbS7CnbR/lElTqe8La9LV37vGjTzWSfx61DfhF0+CX
	QibXa2JEewcSKd8H/qxpOmdjQ8xRoeaV8TWwhhTklUrKYkMmg3JGHQuJkRrXLsAtCqJArGf
	kyANfZay2TvE769d6rRzDHbGGjWRbR/YuEhMR1fd7F3ycNMKbXDNCDW9Luj0UkRPlI3AAoA
	0uq58MfrSd/ZskHwQQZ9o38hYZmT/mO+HRxvBTk2DRKaWP8lsfXI6kAj0Hn1EXkWxEl8USg
	3cf7+mUelnt+vlBdf0ywK7Fmv+6peQDhgDvrDI6RaA85LJlaP5jS4+Gj+lJZwcmZddh6sSx
	nYsNlJE6pjpLjVL4V8VXs2Nn99oDbgWI8GQlb74PRb2thUD2BgwEy5VLOlH2s=
X-QQ-XMRINFO: M/715EihBoGS8mbXheYSJQXnZ85XmareVw==
X-QQ-RECHKSPAM: 0

Hi Joseph,

I tested this v2 patch on next-20261217 (4ec6bc80cce1)=20
by running the reproducer in a loop for 3 minutes. The
journal load failure and abort path ran repeatedly with no NULL
pointer dereference or other KASAN errors.

Tested-by: Kun Hu <huk23@m.fudan.edu.cn>

> 2026=E5=B9=B412=E6=9C=8819=E6=97=A5 15:29=EF=BC=8CJoseph Qi =
<joseph.qi@linux.alibaba.com> =E5=86=99=E9=81=93=EF=BC=9A
>=20
> journal_fail_superblock() clears journal->j_sb_buffer when the journal
> superblock cannot be validated or reset, so that =
jbd2_journal_destroy()
> will not write back a bogus superblock.  Two problems remain on that
> path.
>=20
> First, jbd2_journal_destroy() calls jbd2_journal_abort() when
> jbd2_check_fs_dev_write_error() reports a writeback error, before it
> checks j_sb_buffer.  jbd2_journal_abort() -> =
jbd2_journal_update_sb_errno()
> dereferences j_sb_buffer unconditionally, so a NULL j_sb_buffer =
crashes:
>=20
>  BUG: KASAN: null-ptr-deref in jbd2_journal_update_sb_errno
>  Write of size 8 at addr 0000000000000000
>  jbd2_journal_update_sb_errno (fs/jbd2/journal.c:2056)
>  jbd2_journal_abort (fs/jbd2/journal.c:2628)
>  jbd2_journal_destroy (fs/jbd2/journal.c:2179)
>  ocfs2_journal_shutdown (fs/ocfs2/journal.c:1126)
>  ocfs2_mount_volume (fs/ocfs2/super.c:1817)
>=20
> This is reachable when mounting a corrupted ocfs2 image:
> ocfs2_journal_init() marks the journal loaded, then =
jbd2_journal_load()
> -> journal_reset() fails with "Journal too short" and NULLs =
j_sb_buffer;
> the mount error path destroys the journal and aborts it on a recorded
> fs-dev writeback error.  Gating that abort on the fs-dev errseq, =
rather
> than the checkpoint IO error flag, is what lets it fire on mount =
failure.
>=20
> Second, that writeback error is passed to jbd2_journal_abort() but not
> to the return value, and the only other place setting err (-EIO) is
> inside the if (journal->j_sb_buffer) block.  With j_sb_buffer NULL,
> jbd2_journal_destroy() returns 0 even though it aborted the journal.
> ocfs2_journal_shutdown() then treats the destroy as successful and =
calls
> ocfs2_journal_toggle_dirty(osb, 0, 0), clearing the dirty flag so the
> next mount skips recovery that should have run.
>=20
> Return early from jbd2_journal_update_sb_errno() when j_sb_buffer is
> NULL (there is no superblock buffer to update; this also covers the
> ext4 caller), and propagate the writeback error to
> jbd2_journal_destroy()'s return value so the caller does not mark the
> journal clean after a failed writeback.
>=20
> Reported-by: Kun Hu <huk23@m.fudan.edu.cn>
> Link: =
https://lore.kernel.org/ocfs2-devel/0FA09DCE-DC1E-4E56-A460-4E540C82A3AE@m=
.fudan.edu.cn/
> Fixes: 62ec1707cb07 ("jbd2: replace journal state flag by checking =
errseq")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
> ---
> fs/jbd2/journal.c | 8 +++++++-
> 1 file changed, 7 insertions(+), 1 deletion(-)
>=20
> diff --git a/fs/jbd2/journal.c b/fs/jbd2/journal.c
> index a1d87655dde4..1351d6d012cc 100644
> --- a/fs/jbd2/journal.c
> +++ b/fs/jbd2/journal.c
> @@ -2053,6 +2053,10 @@ void jbd2_journal_update_sb_errno(journal_t =
*journal)
> 	journal_superblock_t *sb =3D journal->j_superblock;
> 	int errcode;
>=20
> +	/* j_sb_buffer is NULL after journal_fail_superblock(); nothing =
to write */
> +	if (!journal->j_sb_buffer)
> +		return;
> +
> 	lock_buffer(journal->j_sb_buffer);
> 	errcode =3D journal->j_errno;
> 	if (errcode =3D=3D -ESHUTDOWN)
> @@ -2175,8 +2179,10 @@ int jbd2_journal_destroy(journal_t *journal)
> 	 */
> 	if (!is_journal_aborted(journal)) {
> 		int ret =3D jbd2_check_fs_dev_write_error(journal);
> -		if (ret)
> +		if (ret) {
> 			jbd2_journal_abort(journal, ret);
> +			err =3D ret;
> +		}
> 	}
>=20
> 	if (journal->j_sb_buffer) {
> --=20
> 2.39.3
>=20
>=20

