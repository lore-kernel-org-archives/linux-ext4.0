Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797648746;
	b=ZeVzMonnj11NGfYazZej+8eZ6CHWQ40lZ679yBdbRmD6HyfS6RcqaGS3CiZi795nT3pk
	 6yOa0Zq+qzRiHCLgNmjtNy4v0b7hpC5KVY2bxJl707mQWCQI7yPZ32VZokR+RuwYvL7Bg
	 tJfCdX0jn5A4yvtMmnnF/5ThONTH1URvNonFnkhxkyFTQcS21XMTpE/Rd7sWJHwdL7Y4X
	 tGplFRDizD1xbsvKmZ1JxZKbbl8OjG1u+zV7GavzfcQ4miwKUVz12Bop89ETyVaf/Horm
	 IyME4FY3BYmyx8WlyiTstYHI0iPWGUgVZaIHCfBujasGr7T85Z+bDHjXYVm9nG+U54A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797648746;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=//GXYj95lpCM7UCppcVKL1JfdWFi91qQaE3QWNnOKp4=;
	b=m/YetHAG9johjsRzmXqIJ6naPAatE2Lzf2U6nU5yq0vwMP7J37RUq1hEgZJyPrCwrdX/
	 x/taEwWGFq+zHJpcJ1NNKXfYhtS/tri0/t/KKoQ93lpnyrKcbDHVcQcailWmrtJXLZFFW
	 6xPB6h3IY6Uo8/F2JMSnDrcL8BtPoWfy7WUD8sCiXF0ew8kHR0x65f+oiMp0L7tCnUtXZ
	 Lhxm17PaBp8xnGOtM1w+J5kCN+edTvUKwy8WyO0brt71LLg3PuuG0CaL45ZD96hyK5iMf
	 ABIk6R6d+An9TBcGPsIFV6T4Do7DTNW2aJ4kOfKleaambeH91p+0mWw7v5bGOj8Rxqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=foXubM3w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1284B606A32D;
	Sat, 19 Dec 2026 02:52:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=foXubM3w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 656591F000D9;
	Sat, 19 Dec 2026 02:52:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797648745;
	bh=//GXYj95lpCM7UCppcVKL1JfdWFi91qQaE3QWNnOKp4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=foXubM3wBmwmwzXGFRkDC3GJ6ibg5sBwzbfVlsXbd08/IOq4Sk54Lc3ilk5VRXFEk
	 xplIt6HK/4pONUaDoHtqQRvxtUxYJVo5yA/fppD0AT44nURAlIfOJf5sJ8kYDF7nBf
	 FuAlwmgZkZ8++W1XYNxX4of0L6pzKVTMu5hz0B9KwxIPBVATKsxjnyt+bezC/BHe5W
	 W4VRJ8i2cwqSZU5E2qQx+qFxRMRhHGJ2PMTNrhVF5qJ2SZX7cS2Jd89EoSIQ8ljhK5
	 aJGOk0YyL2cBgYq+7AeZ0Gxg2JB+tBgijfKlZipj28roiB/QSVal5FymRxjHuDx0hp
	 ys+08hkUZl53w==
Message-ID: <sashiko-outbox-278936@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] jbd2: guard j_sb_buffer in
 jbd2_journal_update_sb_errno()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joseph Qi" <joseph.qi@linux.alibaba.com>
Cc: linux-ext4@vger.kernel.org, ocfs2-devel@lists.linux.dev, tytso@mit.edu, "Mark
 Fasheh" <mark@fasheh.com>, "Joel Becker" <jlbec@evilplan.org>
In-Reply-To: <20261219024256.504843-1-joseph.qi@linux.alibaba.com>
References: <20261219024256.504843-1-joseph.qi@linux.alibaba.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 02:52:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] jbd2: Fixes trailer cites wrong introducing commit f6f50e28f0cb
--

commit 5210adc5a2cde9ce779a18372acc7eb75d2a55cd
Author: Joseph Qi <joseph.qi@linux.alibaba.com>

> jbd2: guard j_sb_buffer in jbd2_journal_update_sb_errno()
>
> journal_fail_superblock() clears journal->j_sb_buffer when the journal
> superblock cannot be validated or reset, so that jbd2_journal_destroy()
> will not write back a bogus superblock.  jbd2_journal_destroy() guards
> j_sb_buffer before writing the superblock, but it first calls
> jbd2_journal_abort() when jbd2_check_fs_dev_write_error() reports a
> writeback error, and jbd2_journal_abort() -> jbd2_journal_update_sb_errno=
()
> dereferences j_sb_buffer unconditionally:
>
>   BUG: KASAN: null-ptr-deref in jbd2_journal_update_sb_errno
>   Write of size 8 at addr 0000000000000000
>   jbd2_journal_update_sb_errno (fs/jbd2/journal.c:2056)
>   jbd2_journal_abort (fs/jbd2/journal.c:2628)
>   jbd2_journal_destroy (fs/jbd2/journal.c:2179)
>   ocfs2_journal_shutdown (fs/ocfs2/journal.c:1126)
>   ocfs2_mount_volume (fs/ocfs2/super.c:1817)
>
> This is reachable when mounting a corrupted ocfs2 image: ocfs2_journal_in=
it()
> marks the journal loaded, then jbd2_journal_load() -> journal_reset() fai=
ls
> with "Journal too short" and NULLs j_sb_buffer; the mount error path dest=
roys
> the journal and, if a fs-dev writeback error is recorded, aborts it and
> dereferences the NULL j_sb_buffer.
>
> Return early from jbd2_journal_update_sb_errno() when j_sb_buffer is NULL;
> there is no superblock buffer to update in that case.  This also covers t=
he
> ext4 caller.
>
> Reported-by: Kun Hu <huk23@m.fudan.edu.cn>
> Link: https://lore.kernel.org/ocfs2-devel/0FA09DCE-DC1E-4E56-A460-4E540C8=
2A3AE@m.fudan.edu.cn/
> Fixes: f6f50e28f0cb ("jbd2: Fail to load a journal if it is too short")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>

[Severity: Low]
Does the Fixes: tag point to the right commit?

Commit f6f50e28f0cb ("jbd2: Fail to load a journal if it is too short")
only added the too-short check in journal_reset(), before
jbd2_journal_destroy() called jbd2_journal_abort() ahead of checking
j_sb_buffer.

Commit fcf37549ae19 ("jbd2: ensure abort the journal if detect IO error
when writing original buffer back") added that jbd2_journal_abort() call,
and 62ec1707cb07 ("jbd2: replace journal state flag by checking errseq")
made the NULL pointer dereference reachable on mount failure.

Citing it with Cc: <stable@vger.kernel.org> will target older stable trees
where this crash path does not exist.  Should this instead use:

  Fixes: 62ec1707cb07 ("jbd2: replace journal state flag by checking errseq=
")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219024256.5048=
43-1-joseph.qi@linux.alibaba.com?part=3D1
