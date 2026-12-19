Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797666337;
	b=4rXVCOMBhlPpVud1ZZ6x0FRDP25xa3CTpf9TGjo/i8btlQsLDpgfPJrRDWZEYAV4J0dw
	 xycITS3XJ6VjsuwWEOYzankNZtcYPcEF3HeQHi+l8auEu2oFmrs7in9Imq3XQuywg7rtA
	 xi0GTYFIIyGFIzdLtbdKa/yLWa6oj9hQa7xatsvin0OessxgYP8MwDybUxfqXRa3sKk5u
	 QX5uFpOZ9qtBiBBBJmb8Nnb4qTYrfRF6bBfndlh6tNYSCSkyEJi4bbX3mekEt/71W7Pjq
	 avrlaR2qLnWLjKEK9siHPuPQL8fiuGnc6JEyH+s6tCCMQNcAUTDQoDpK2m/ah3Fj7tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797666337;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0MJCs4e44znS1Obw26+L5vDofIGspjBXS7swe55Zee8=;
	b=St0vm0i+3n/z3n3R7dYeU4Cxgw67UkJyO1uaiGw+vr5fcEk/kT+JRHMSOaUhnr2fxceI
	 qKLuxzegDbD1y+J41X4COjYiZN16dhB9/bgzkbvFPToZgPI8K4auw3fwcZf9QGwDLk9mL
	 7S5YBwnuNHGPkzZfH+0ljSjxjB20Ibm4Sfh2UctCNbX/G+KozYwMPjDTaL70OAHcqjZZm
	 r8xggXbUm6i+QcMaW1K8fab2IOIpbvk0+6Rl0ezsywhEdsbKH0/Cta+vLi5cIoELeayLV
	 xQaIFgyS845DxAJpGkWyBnk0T1vTHrHpsBjVpFBq9vW0AeBLwk+BcYTHwM8xV2S92/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n8UtnvK3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF4C6606A331;
	Sat, 19 Dec 2026 07:45:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n8UtnvK3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24AE71F000DB;
	Sat, 19 Dec 2026 07:45:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797666337;
	bh=0MJCs4e44znS1Obw26+L5vDofIGspjBXS7swe55Zee8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n8UtnvK3VhxnDG5R5gOxKl3tr5SsUoJFnPFgoilwUz/Klhz12xpVAS9/ENrBYR7NG
	 cBRSbGUA8CRkEOA98QLhEtHWIW7F3liGiesRMX6zO5LZQVTQTJLBT7bzVi1DvvPdbh
	 VRaSeYc1lA7e9naA1HW4X1eJ6XZn6rI7ALFMKqMazSBr0HiBq28aubo8r0rl5Eimd0
	 /3Ck3bOZTc3XlQ9OkhEI+HG3fSrZSkPJkD1LO1qe8UQ4HBjeXSKfsPr/7dqNJ6g1UG
	 NqxzVtfeg6OVYLbeD3kV4AlAzWzzojLNUvbPulNyMJGF+AEacsrspWK92p0x0EBUAC
	 0qrSR9HlrWEtQ==
Message-ID: <sashiko-outbox-279197@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] jbd2: fix NULL superblock deref and lost error on
 journal load failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joseph Qi" <joseph.qi@linux.alibaba.com>
Cc: linux-ext4@vger.kernel.org, ocfs2-devel@lists.linux.dev, tytso@mit.edu, "Mark
 Fasheh" <mark@fasheh.com>, "Joel Becker" <jlbec@evilplan.org>
In-Reply-To: <20261219072958.1277992-1-joseph.qi@linux.alibaba.com>
References: <20261219072958.1277992-1-joseph.qi@linux.alibaba.com>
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
Date: Sat, 19 Dec 2026 07:45:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] jbd2: jbd2_journal_destroy() overwrites writeback error ret with
  -EIO
--

commit 15638d3b672fe4f68eb3f2efc5f3dcfca8bfa034
Author: Joseph Qi <joseph.qi@linux.alibaba.com>

jbd2: fix NULL superblock deref and lost error on journal load failure

This commit adds a NULL check for journal->j_sb_buffer in
jbd2_journal_update_sb_errno() and propagates the fs-dev writeback error
from jbd2_check_fs_dev_write_error() into jbd2_journal_destroy()'s return
value.

Link: https://lore.kernel.org/ocfs2-devel/0FA09DCE-DC1E-4E56-A460-4E540C82A=
3AE@m.fudan.edu.cn/

> diff --git a/fs/jbd2/journal.c b/fs/jbd2/journal.c
> index eb8e944f1f9e6..a8e4623aa00a2 100644
> --- a/fs/jbd2/journal.c
> +++ b/fs/jbd2/journal.c

[ ... ]

> @@ -2179,8 +2183,10 @@ int jbd2_journal_destroy(journal_t *journal)
>  	 */
>  	if (!is_journal_aborted(journal)) {
>  		int ret =3D jbd2_check_fs_dev_write_error(journal);
> -		if (ret)
> +		if (ret) {
>  			jbd2_journal_abort(journal, ret);
> +			err =3D ret;
> +		}
>  	}
> =20
>  	if (journal->j_sb_buffer) {

[Severity: Low]
Does the if (journal->j_sb_buffer) block below overwrite err =3D ret with -=
EIO
whenever j_sb_buffer is non-NULL?

Because jbd2_journal_abort() sets JBD2_ABORT, is_journal_aborted(journal) is
true on the next check, so the else branch unconditionally sets err =3D -EI=
O.

On a normal unmount after a non-EIO writeback error such as -ENOSPC,
jbd2_journal_destroy() loses that errno before returning it to callers like
ext4_put_super(), which passes -err to ext4_abort().  Guarding the fallback
with if (!err) err =3D -EIO preserves ret consistently.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219072958.1277=
992-1-joseph.qi@linux.alibaba.com?part=3D1
