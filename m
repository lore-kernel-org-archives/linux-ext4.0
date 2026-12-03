Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=18.9.28.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311371;
	b=YSHQj/WOdTcVejPZLeTFMyg7jTSuP17dH0PyIOc7aUbLPDIgbu4lRTTWi7SkxUrnYtmc
	 YipnbBUTKL7Orb1WHMoKTS6rIqe0dXHiGJmoGvYFnnsYDc0sc7n6VWeRoazkPnwbo6dRT
	 IOxwShQZFLPi4h1XydSw3s0FjS1U4hr9XyLoFPreQ7V0N1ZBhkRoa+pJgvGMm7/B/kLM8
	 WaINF5onYZCkZJx9INjMG72IjlIdBrCwOFOdIlJQiqq+OBjio/dRaV61y8E33e2yFdRlp
	 1RWw1StEQrRy9kpVetv63eTCKiLaaBC5w8gmTCfXrJGYTxulAgyYdsT+ZXBI+GBCvkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311371;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=aAtx4lH63fZ4b83wQfTqNe2Pqp9y+A+HprttIJG9GTg=;
	b=OL289pK7vNs1jR37+Ih/F23K+skkNHdUu6ByQplM3C/I0TrsJCKfcza9lMrKr7bhX8Gk
	 /U5+hkWOoBRFmbGUngnIW1oNCA2+JAhhO8So/NVEjCpeLWM44/nWvPDgM3tqiAI+/7RBT
	 zF1Ex7leuH0JMMTBCZ1C9jVuECUzvTOxyvz8+j09wQ6dQcjbGXWs9Y5zSvf1szJXo7wny
	 vlCEhERzuRyexpwwjIYHa/XGn1RaYIZ5vEC+TibSzDRIpNs0AD9pVt9+06pDhZqPMyPPa
	 lBzsbylAx8SuHd8vSBzg0S8rNfV6JyhiIu75aog5VAxTrqOHPp9EM7kNAJ4iiYqp7Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mit.edu;
	spf=pass smtp.mailfrom=mit.edu;
	dkim=pass header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=Wt0jog4B;
	arc=none smtp.remote-ip=18.9.28.11
Received: from outgoing.mit.edu (outgoing-auth-1.mit.edu [18.9.28.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1F94606A32C
	for <linux-ext4@vger.kernel.org>; Thu,  3 Dec 2026 15:22:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1F94606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=Wt0jog4B
Received: from trampoline.thunk.org (pool-108-26-156-184.bstnma.fios.verizon.net [108.26.156.184])
	(authenticated bits=0)
        (User authenticated as tytso@ATHENA.MIT.EDU)
	by outgoing.mit.edu (8.14.7/8.12.4) with ESMTP id 6B3FMW4V004324
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 3 Dec 2026 10:22:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mit.edu; s=outgoing;
	t=1796311354; bh=aAtx4lH63fZ4b83wQfTqNe2Pqp9y+A+HprttIJG9GTg=;
	h=Date:From:Subject:Message-ID:MIME-Version:Content-Type;
	b=Wt0jog4BdXESzR8UIuObk/Ez6KhFdgixe52Z3C/DuHRadVuoKJKTD7OzSVFVf0Zh+
	 Jx03uDEyNQFk1v1iFupfbM/+Jh6b9sWau2jDfTz1KCk72YoLrpgAqHw5WKhQWqiUSG
	 6khXDYmTfleCudDHrk6s0yYD8Zn35k0+fnsnBN1vv4jW7GJzBcagQ+NNnfODuAubSE
	 YOrMmZz6aZuNa60XGPMqAdHzmcYZaqMopJ2kg6Say5DqUWmyBnVNK/2K8nRIgAHnHL
	 DUzDuukxZxKC927Tm1LzrRH93UpCNHPqTnUwplPSKQRVqWqxFhtELzVqG1A+co3fcJ
	 T3VBB6DlC/gRw==
Received: by trampoline.thunk.org (Postfix, from userid 15806)
	id AC9A32E011A; Thu, 03 Dec 2026 10:22:32 -0500 (EST)
Date: Thu, 3 Dec 2026 10:22:32 -0500
From: "Theodore Ts'o" <tytso@mit.edu>
To: "Darrick J. Wong" <djwong@kernel.org>
Cc: linux-ext4@vger.kernel.org
Subject: Re: [GIT PULL 1/4] libext2fs: fix some missed fsync calls
Message-ID: <axGIuXplVC_Am4Ub@mit.edu>
References: <178919524436.1033422.10456355774295658458.stg-ugh@frogsfrogsfrogs>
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
In-Reply-To: <178919524436.1033422.10456355774295658458.stg-ugh@frogsfrogsfrogs>

On Fri, Sep 11, 2026 at 11:41:43PM -0700, Darrick J. Wong wrote:
> Hi Ted,
> 
> Please pull this branch with changes for ext4.
> 
> Darrick J. Wong (4):
> libext2fs: always fsync the device when flushing the cache
> libext2fs: always fsync the device when closing the unix IO manager
> libext2fs: only fsync the unix fd if we wrote to the device
> libext2fs: fix count recomputation in ext2fs_punch_ind

Thanks, I've cherry-picked these commits into the maint branch.  One
change that I made was to add unit tests (lib/ext2fs/tst_punch.c) to
the last commit since libext2fs now has a full set of unit tests.
This seems to be really helpful in our brave new AI era, and just
simply creating the unit tests resulted in the AI flagging a large
number of minor issues and corner cases.  :-)

						- Ted
