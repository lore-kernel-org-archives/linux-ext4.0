Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797758232;
	b=K+WKV+tuENviWTk1Qr2oIrKED5Dklk9HV10MNN9ErKnhR3ckNVwPSAEpB7zR+9J7J8lk
	 hYgkjtFgEoG62+b89loNOJa7N+KLk/ZMPEb3NL+UA9rg6WuUd9ByqwqB83+57iaG9sWNV
	 jFLoyvCLhWzVLa3GGtpRjP9AlcbUn5cXzRjMq8Jld9dFO3ypEyBvdS3u214PBgAyH486T
	 27tMQUfvJ3NACa/5t1qvWxaFPqDA2BnWYp8HG4mc26ezDNYlp1MfdIhMb7h4jMUrw/A0g
	 uOlhVqU6po7ft5akYsiybF9WpWYbMxptVgE9XIjajSbt9QEgIp+h7ymedBG/NTdBEUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797758232;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=i+yUBUDaU1AaIHgx8Ofo+Qp7BtPinqJ1BiqWj4z+jz4=;
	b=C4HeQhtStOsuuNpqsJ5py39EX74/A2PeFUGBzF9S6rPhTTycOwX0Az45chZwCMP3nwXs
	 Sv0ljkT24yDLTr26OZ1KwwSCrjko5b394wWRwMo0qM+6/y+hKdH6npzttSXb7nwpLhrhG
	 0qMCG9NbiMdwEeHpqwls+xCXzGgftlRp2PDGCp8mTVQPYSxsu4Nrmkv03yqhSpJLodH9P
	 FR9YpaTUSL13C2IoZcStH44vtA+oO1LnwiuvIEA8REHXFCA5ihKXUCyLvQqsT36syK5Z+
	 xOdtNxFnLMKgbUSKQYVRu8xwxcTLJTSSxVHlz15hxOVXyQlPhaqsSwD/It18pePyCKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S2vQQ8Z8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E95EB606A332
	for <linux-ext4@vger.kernel.org>; Sun, 20 Dec 2026 09:17:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S2vQQ8Z8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9BC31F000DB;
	Sun, 20 Dec 2026 09:17:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797758231;
	bh=i+yUBUDaU1AaIHgx8Ofo+Qp7BtPinqJ1BiqWj4z+jz4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S2vQQ8Z84Uq2On5bx2sxp7JexGabU61mYgBHk/DsM6Ko/JDMQVJTy/jXduRQ5/oXy
	 TEYcqtf63dFQw4N3xmwVMcodL/Dv0zBo592ZCWdYv3pfw3Sr+G7ODSxZsAdmkG8UEG
	 2W9Oqyonumuxn3iAUzM21BDzAT2mZkUsOm3NQJdmYUI5vrOWi8axnfJ8+tHn1lLWyN
	 wX9P6QP9855E0qfuOdsLCuIoXFvJ1BPFW1bXVPx/VGJRl55CS7oCnewic8bZv5HPtN
	 V5bnZ7HolaA/r72oQhz2UGQFUrdkx/nUVo1EgHw8lTq0CLi1UAWgYF632PMv7UmlJR
	 lLGLqT+c9GXlA==
Message-ID: <sashiko-outbox-280214@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 00/14] ext4: fix endio zeroout corruption by tracking
 to-be-converted unwritten IOs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ojaswin Mujoo" <ojaswin@linux.ibm.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
References: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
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
Date: Sun, 20 Dec 2026 09:17:11 +0000

Sashiko has finished reviewing this 14-patch series:

- Patches 5 and 6: no issues found.
- Patch 1 ("ext4: disable zeroout fallback in ext4_split_extent()"): 1
  potential issue (1 Low)
- Patch 2 ("ext4: only drop es cache if extent changed during split"): 1
  potential issue (1 Medium)
- Patch 3 ("ext4: introduce CONVERT_PENDING extent status type"): 1
  potential issue (1 Medium)
- Patch 4 ("ext4: reset resv_used and pending variables on retry..."): 1
  potential issue (1 Low)
- Patch 7 ("ext4: add support to track convert pending ranges in..."): 6
  potential issues (4 Medium, 2 Low)
- Patch 8 ("ext4: add tracking for unwritten to-be-converted ran..."): 7
  potential issues (3 High, 4 Medium)
- Patch 9 ("ext4: add tracking for unwritten to-be-converted ran..."): 5
  potential issues (3 High, 2 Medium)
- Patch 10 ("ext4: add tracking for unwritten to-be-converted ran..."):
  3 potential issues (2 High, 1 Medium)
- Patch 11 ("ext4: don't zeroout if conv pending ranges are present"): 4
  potential issues (1 High, 3 Medium)
- Patch 12 ("ext4: add tracepoints for extent split and convert"): 2
  potential issues (2 Low)
- Patch 13 ("ext4: drop extent status cache when zeroing extents"): 1
  potential issue (1 Medium)
- Patch 14 ("ext4: re-enable zeroout fallback"): 4 potential issues (2
  High, 2 Medium)

Detailed reviews have been sent as separate replies to patches 1-4 and
7-14.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-ext4-endio=
-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com
