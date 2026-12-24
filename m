Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798114530;
	b=W+PsurTPzkBOqlmz+7goEvPB5Q0maYqsDawjcdad4coQX7qvFb2ralojexTaRFEeGZwz
	 Hx69ENOrNcm1pAm6hh35RYRDDHYo9WK2hoiPJzdop0VH/hfzHaS4bHFOAdDCec3gwh5vg
	 iKQnfMZ2Zt5/guE/m/mBQ4QliFtPr8xSRB/MhLcv+v96quQ5OmlQC/x8YAiNUNKKmVZz0
	 h161VtpLjJ9r67XBhvNhp4QTH3xBdVhUV6YKs27YQIWZVnwAKjrLmRhjdC2T8YpiqLrJB
	 Q1B1+T+GkbTc0z7mnNUclzKcq1NZFWEVfGtVfkuGo3vegDKzirxiFpq+MaEKAnbSKhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114530;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+Qa91s41dZiwaKrNtF3YXQQNN/kJ4sy34se9lRGDmE0=;
	b=VDU23vBuEcGQKRysGUv8V0AzoJsGR+voXV3u1gVV3n/Iel1F7d+YmuOLIgp3FcVuH+x3
	 +3SsQSj00Iw2r73ICaWdUPeXL60GIdVrSjDcGSpaDYhK8IrcV8ZgOHxSXTrI/NzmlHPmQ
	 E8erRJp0m531DdoWkEURr4rinMf+zgQWyS8cQpA/fOjoGbbfvUbVw4f1Y9tjrvzElTuLn
	 qE1jUzILCoOsPznNFIf/Z3xcKTUFuyMPf146NotdZTQ1ewxCb1aD/tFNzlxj7XpyF8K0W
	 LFIFUN1NGoOuRNeGQD9PvNqfaQlBMA8ax8R0IcnpKXO62NUEYHQUWZ7oFieqJ3/luLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oa6NEqi+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F39B5606A31A;
	Thu, 24 Dec 2026 12:15:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oa6NEqi+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DDDF1F000DB;
	Thu, 24 Dec 2026 12:15:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798114529;
	bh=+Qa91s41dZiwaKrNtF3YXQQNN/kJ4sy34se9lRGDmE0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oa6NEqi+Eya+rLj4pE3Yt5uQTfYJxo1oaVdyhPjxHuw9XhuieVEjIgmKTvDHPiI/U
	 AVOhrfPRJVSgf35AqhO0op/U23RYGiUPMajB53ALc0jcbGg2a08Pw58LvrxSX6scT3
	 tm7OctUB9H5Sj0md52bkNqkGgBdsga4oDRpf+LND0AU+gVXdNwAlSEuuHPMXhR1zG5
	 hFmPtEH0bd20BSsRhNc52s847EN3H4GcsJKAB77WitNRJRR5Kem/9/Wt/bpiHd0M/8
	 MmLywRe6FfRhG06kcrHqLj70RhzPOucNQ1HheL5By2+uX0D2Hk5FuwUpKkEljL9AsC
	 zg176oUja6AdQ==
Message-ID: <sashiko-outbox-287294@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [f2fs-dev] [PATCH v4 00/12] quota: fix dquot lookup and
 acquisition against freezing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ye Bin" <yebin@huaweicloud.com>
Cc: ocfs2-devel@lists.linux.dev, linux-ext4@vger.kernel.org, tytso@mit.edu, "Mark
 Fasheh" <mark@fasheh.com>, "Joel Becker" <jlbec@evilplan.org>, "Joseph Qi" <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261223115636.275396-1-yebin@huaweicloud.com>
References: <20261223115636.275396-1-yebin@huaweicloud.com>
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
Date: Thu, 24 Dec 2026 12:15:28 +0000

Sashiko has finished reviewing this 12-patch series:

- Patch 6: no issues found.
- Patch 1 ("quota: pass read-only flag to ->acquire_dquot()"): 3
  potential issues (1 Medium, 2 Low)
- Patch 2 ("shmem: support read-only dquot lookup"): 1 potential issue
  (1 Medium)
- Patch 3 ("ext4: use read-only dquot lookup in ext4_statfs_proj..."): 1
  potential issue (1 Low)
- Patch 4 ("f2fs: use read-only dquot lookup in f2fs_statfs_proj..."): 2
  potential issues (1 High, 1 Low)
- Patch 5 ("f2fs: protect dquot acquisition against freezing"): 7
  potential issues (3 High, 2 Medium, 2 Low)
- Patch 7 ("ocfs2: support read-only dquot lookup in ->acquire_d..."): 5
  potential issues (4 High, 1 Medium)
- Patch 8 ("jfs: protect dquot acquisition against freezing"): 3
  potential issues (1 High, 1 Medium, 1 Low)
- Patch 9 ("ext2: protect dquot acquisition against freezing"): 3
  potential issues (1 High, 1 Medium, 1 Low)
- Patch 10 ("quota: use read-only dquot lookup for quota queries"): 5
  potential issues (1 Critical, 1 High, 3 Medium)
- Patch 11 ("quota: wait for thaw for Q_SYNC"): 2 potential issues (1
  Medium, 1 Low)
- Patch 12 ("ext4: protect ext4_acquire_dquot against freezing"): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 1-5 and
7-12.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223115636.2753=
96-1-yebin@huaweicloud.com
