Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669313;
	b=1WBSjw82LY0isSdu8m+JJNoeQ5YMDTwkaOG2rlq9+jVOgNJYA1e+7rqN726zY+nHqkZH
	 gqclpj+/9bWItkgIEKXe3fgu3/yQJdGMO40lveKrABJEO4KTCiOnOIgpDMwxb8FPW3XRv
	 M75bYJDtwnLGxJYOvI+6PQE9bEkPlQuJsM2aA9zikaC7Lzj+vyVp3qou9584is2KQ4NsW
	 HmPXL7zWxaJQiWxYuqs/VHPXjjWctx/A9JrldET/w9rsyHhDXvmpWd3N/IWqqxDfvehjH
	 vPfcnUVljt8/bc+UX2kdHyvTFknvv3Cqfaf5cTZhOz+9mexYra7DPaD0YFiWAcALwLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669313;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=mX+45MXwamzBYUCBu4Gnp43JJ0ovAjWCtu/j37lSMIk=;
	b=eVGje72+CsdK/KrlI0pTTJL6auzvBsebhzVucqSkGUZ4xqoNURA4C9SO/0WvF1xemkzm
	 X+WHwSCjuJm3mzIJDK1FznPoDsnyX2YhKnu0cy5v3pB5jqVQmJB+yclQEGjdc+eXT+CBT
	 wydhrsM4ho9ykom1zUOWr47HHNSqQbkOBkts2vkncj3ljr36kDjH/AG1OYIYxdSZ5m6iP
	 j6m0pUA7BA6ti6zI1KB1i4OlEKso2sxDXHAiyKvCJSl86k8Ok2iFGg+Rg2lgO10jU6qCe
	 zSCY4tLd2vUSxffkBLn+JpStteKCqWIVNOzZ3sV2le9633Ukj+g1slQAe6tOvGLYjHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jdI041KR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08861606A32D;
	Mon,  7 Dec 2026 18:48:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jdI041KR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F41C1F00936;
	Mon,  7 Dec 2026 18:48:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669312;
	bh=mX+45MXwamzBYUCBu4Gnp43JJ0ovAjWCtu/j37lSMIk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jdI041KRx9SWePycV0lDTmA7tO77qC2h3aEY/ui00gyxWup6KmrjpNzAqPaNWSQNc
	 CHT4zrceYpcrAIVxPrugQm+eg2lzxioNDNPWiK9k3+UeWsEMMEsEA0teXs4cSV1T+K
	 wmOcrBi8WvmJ4HLef+CrbhA92ozZ23i7d5uEhVSekwvswJAapxnAvUzxGX6qBtGOa7
	 bj+mr2iNYtgYz/TyqFIf+5hLf8U+Q4fomYUgA8K0S3R3w8trJnIhwjApBc5+Nuxe3w
	 9o4q9vOVe06SFZfUZe5wvdWE0s/OOf7v/7t2jL4IAHOR+aefNmUzgc3XqJIm33rABm
	 lO9CAJ+6eHtbA==
Date: Tue, 8 Dec 2026 02:48:26 +0800
From: Zorro Lang <zlang@kernel.org>
To: fstests@vger.kernel.org
Cc: Theodore Ts'o <tytso@mit.edu>, linux-ext4@vger.kernel.org
Subject: Re: [RFC PATCH 0/4] check: add --loop* family options for repeating
 tests
Message-ID: <axb8X6xo7IPmBN2y@zlang-mailbox>
Mail-Followup-To: fstests@vger.kernel.org, Theodore Ts'o <tytso@mit.edu>, 
	linux-ext4@vger.kernel.org
References: <20261110170920.3302511-1-zlang@kernel.org>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261110170920.3302511-1-zlang@kernel.org>

Friendly ping here! Any thoughts or review comments?

On Wed, Nov 11, 2026 at 01:09:16AM +0800, Zorro Lang wrote:
> This series originates from Ted Ts'o's RFC:
> 
>   [PATCH RFC] check: add new option "--loop <n>" which runs each test multiple times
>   https://lore.kernel.org/fstests/20260415213248.1795275-1-tytso@mit.edu/
> 
> At the time, we didn't reach a consensus, and because the argument parsing in
> ./check was quite messy, I decided to refactor it before introducing more
> options. That refactoring is now complete:
> 
>   https://lore.kernel.org/fstests/20260826102857.3224318-1-zlang@kernel.org/
> 
> so I think it's time to revisit this RFC and the follow-up changes.
> 
>  --loop re-runs each test unconditionally, fixing two problems of "-i
>  <n>": per-run artifacts (e.g. NNN.out.bad) were not preserved, and
> result.xml was rewritten for every test set, losing cumulative junit
> statistics.  That RFC predates the check argument-parsing rewrite to
> getopt, so patch 2 was rewritten on top of it, generalizing the -L
> rerun state machine to support multiple loop modes.
> 
> Per-test looping options (mutually exclusive; repeating the same mode
> overrides its count):
> 
>   --loop <n>              run each test <n> times.  Artifacts of every
>                           run are stashed with .rerunN suffixes, the
>                           junit report gets one testcase per run, an
>                           aggregate pass/fail line is printed, and the
>                           test fails if any of its runs fails.
>   -L, --loop-on-fail <n>  rerun a test <n> times after its first
>                           failure (<n>+1 runs in total).  Existing -L
>                           behaviour, now with a long name.
>   --loop-while-successful <n>
>                           run each test up to <n> times, stopping at
>                           the first failure; handy for bisecting
>                           flaky tests.
> 
> Whole-list iteration gets long names as well:
> 
>   -i, --iterate <n>       iterate the entire test list <n> times
>   -I, --iterate-while-successful <n>
>                           same, but stop after the first round that
>                           contains a failure
> 
> The short options -i, -I and -L keep their existing behaviour and
> remain available. Maybe we can remove them one day, or keep them.
> 
> One open question about the junit report: with --loop each run adds a
> testcase to result.xml, but the testsuite tests/failures attributes
> still count unique tests, consistent with the "Ran: ... / Failed ..."
> summary.  Before this series the two were always equal, so report
> consumers that assume tests matches the number of testcase elements
> would see them diverge for the first time.  We kept the current
> semantics for now; comments on whether the attributes should count
> per-run testcases instead (a follow-up common/report change) are
> welcome.
> 
> Thanks,
> Zorro
> 
> Theodore Ts'o (1):
>   check: add --loop option to run each test multiple times
> 
> Zorro Lang (3):
>   check: add long aliases --iterate and --iterate-while-successful
>   check: add --loop-on-fail long name for -L
>   check: add --loop-while-successful option
> 
>  check | 153 +++++++++++++++++++++++++++++++++++++++++++++-------------
>  1 file changed, 120 insertions(+), 33 deletions(-)
> 
> -- 
> 2.56.0
> 
> 
