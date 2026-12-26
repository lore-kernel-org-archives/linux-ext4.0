Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798292499;
	b=WqGEqehypvFnR04w5GplpNf2FzgTV5hwCQ7U/VaNfuI5o7O74ukvwOwBmuVsQxLcqC5/
	 OKexg6LZrXoDFdjBV45SvJGIfzBAvnJ53ipKrvpWAen6ZA4o7kaXUCg1DedhFXT6PZ6Zy
	 wv9ekaDUzkdjqH8fFakiWB4qM9dOhl58LHZgcDY5sVdJ1l8pu3jwDT0HjcvVODN2YcGXO
	 18nMeCDRdYbOPPtumjEXg3cZ7/L2lg2Chn54Gent/6vkZi/0ZG3S3Avy6bkHuVkrLJUj9
	 YY/7bNYFkLYgaw6VyrxLIqmsMKM1qSSgKrMO80xQN8gWdaRDLrLKxUw0deuhlBtBHmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292499;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HMX70vt2TQp+qwlh7ORf42wB4AiRjiWqyuIPd3Dumiw=;
	b=N8NpsrLH4wxvlurXDvFQzEwOtZnRzhRsWpbqH9jjacpGU8hM4HYtk/O9/rW7rXUHXT5H
	 PCTFOYoTlF/Tvjcii+ZMpInnWM8DErHv7NrkeBmTOiKQQM1f2TB+SlTtYj6Q28hg1mITO
	 3HojhmQB/Q34CXybRiBSX6wKiJiLw5qdFXk5a209A87Zg+RhUdK3XTCS4JFq4j+rrDyu7
	 UDm/HcbOrkd52RgFLBaoRWv9r0t6nNFpYwyZ+/FEnxlnygvlQlin8SKtg+V0H2KSdbjt6
	 t1sSBPxham11ilWBHSzCpihN/c/HChQoSVFPX8u1/CoQ6I0MJ2jTF7sOanBn7curQVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hQHEJSpN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 867D0606A31A
	for <linux-ext4@vger.kernel.org>; Sat, 26 Dec 2026 13:41:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hQHEJSpN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0676A1F000D9;
	Sat, 26 Dec 2026 13:41:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798292499;
	bh=HMX70vt2TQp+qwlh7ORf42wB4AiRjiWqyuIPd3Dumiw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hQHEJSpNv8MG+KyoHbmydUJ4SK5wHnMDsO4p7/qcyTQWWKSV3aVPRhvx/4Tmo657H
	 afgji6Z0Jt/egrhE7p+Zxikg/YXSbFUfSLMeT8YRJ4NdocZMvn7ecgCe/+4zARWD0D
	 Kih41EenmpridPkZGZo3pTkL3r0ygooD4jws/ob9xGpy9Cfwg3DtQaijmQhNpo5dFV
	 cq8VWNOb4gPc/EbGlPwOB59rnJjuu7d6Kz46HAyZh+HBrctOQoLoABK97XQT7HQ5eN
	 oavveM1u023jFolzpQqoo0LhmJHocboeMhidzuObMy3UNKniVE7E7y544RlgGtRkaP
	 Vee3i9GqB6L+A==
Message-ID: <sashiko-outbox-288982@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] jbd2: treat a torn descriptor block as an
 interrupted async commit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Miroslav Cimerman" <mc@raidlab.org>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261226132951.290114-3-mc@raidlab.org>
References: <20261226132951.290114-1-mc@raidlab.org>
 <20261226132951.290114-3-mc@raidlab.org>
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
Date: Sat, 26 Dec 2026 13:41:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] jbd2: tid 0 breaks info->end_transaction sentinel in
  do_one_pass()
--

commit e7c15408d7801a1e19b4ea17c27010103945577b
Author: Miroslav Cimerman <mc@raidlab.org>

jbd2: treat a torn descriptor block as an interrupted async commit

This commit changes PASS_SCAN with journal_async_commit to treat a torn
descriptor or revoke block in the last transaction as an interrupted commit
rather than failing recovery, unless a block of the next transaction is
found.

> diff --git a/fs/jbd2/recovery.c b/fs/jbd2/recovery.c
> index a87917e347cc2..e78d05f021052 100644
> --- a/fs/jbd2/recovery.c
> +++ b/fs/jbd2/recovery.c

[ ... ]

> @@ -902,8 +903,20 @@ static int do_one_pass(journal_t *journal,
>  			 */
>  			if (need_check_commit_time) {
>  				if (commit_time >=3D last_trans_commit_time) {
> +					/*
> +					 * With async commit, the commit block
> +					 * can be on disk although a descriptor
> +					 * or revoke block is torn. This is
> +					 * corruption only if a block of the
> +					 * next transaction is found.
> +					 */
> +					if (jbd2_has_feature_async_commit(journal) &&
> +					    !info->end_transaction) {
> +						last_trans_torn =3D true;
> +						goto chksum_error;
> +					}
>  					pr_err("JBD2: Invalid checksum found in transaction %u\n",
> -					       next_commit_ID);
> +					       info->end_transaction ?: next_commit_ID);
>  					err =3D -EFSBADCRC;
>  					goto failed;
>  				}

[Severity: Medium]
Can !info->end_transaction misclassify transaction 0 as unset?

jbd2_get_transaction() wraps 32-bit tid_t through 0, so 0 is a valid
transaction ID.  When transaction 0 has a torn descriptor or revoke block,
chksum_error sets info->end_transaction to 0, leaving it indistinguishable
from the unset state.

If torn transaction 0 is the last one and jbd2_trans_incomplete() returns
false (for example, a torn revoke block with intact data blocks), done
overwrites info->end_transaction to 1.  PASS_REVOKE then applies unverified
revoke records from transaction 0 and PASS_REPLAY replays it.

If a valid transaction 1 follows corrupted transaction 0, its commit block
re-enters this branch instead of failing with -EFSBADCRC, overwriting
info->end_transaction to 1, clearing next_trans_started, dropping
transaction 1, and replaying corrupted transaction 0.

Tracking whether info->end_transaction was set with a boolean, or checking
info->head_block (which is always non-zero), would avoid colliding with
transaction ID 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226132951.2901=
14-1-mc@raidlab.org?part=3D2
