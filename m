Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580876;
	b=aELQYF7P6luXOLaPmkurPaR79j4fyr53uimGdy4rsB2336iOhiSmXOoyMnm8zA+f8VEu
	 Z9pn9hNTAP3i0pGxv7YOfUifZWPjKE/u7e8o+bK76dQHDatLawOHlYRwVoVvWbtvhDVEK
	 jQ8Gdfdh0jbCBaSV8G7lCx3tR8AXSo3b/K+Ve3K4TtmCoFZo0dykQE+07XqITyfRPTDiI
	 IsHzxDm7jbj/sBXcX0U974EU4HCsw+6YXrHYbfSSeR+aYZif92CLpuUZczAtc+QlrDJxi
	 msv9udMIQmbnpC2WfSMxrJd+icX6dEaPwJdiQnpp92EkMU++aWu2uJLJ+C07tP2Nt6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580876;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=urpIalz5SaTz4M8R7TvtPTtTca+afYru/FDvErJ0gtE=;
	b=ePGZname4tpAiN/4TNb68MJR+lGy+rG6iGTrqapCEpOXaQt9U67YNdldgSErBXD5NSIq
	 uXWhbamsiNQX2dopkgWymEGMyzqHaqV4PlnCThIAmmw9jhdlzfymuOMtl6zYTD2XielrY
	 0/m5JaGQI5zXN/NkYi03qm5mYpue46xcNEotZOYKpOtPNXP/FUPkg8/SFr3frBdI9tv75
	 swCO1t0j62DgvP23XNs+vj0Dwi2XuunlpHyMBXugSU+8oBNO9m1bgVppG8eKukYIhtjuB
	 0LYz5yS/0TSh7sEU9TdgDnPuySjFjhWsATNgrYXzGA0cIZMH3WPyNw+J1mqLGfL+7hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MBqBYqkG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48AE6606A32D
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 08:01:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MBqBYqkG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6D961F000DB;
	Fri, 18 Dec 2026 08:01:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797580875;
	bh=urpIalz5SaTz4M8R7TvtPTtTca+afYru/FDvErJ0gtE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MBqBYqkGTUpOIX9dypUOZKGf8MsNfp7LUsBXKfprNMCIbW3dWwSgZIVhSeEflXqss
	 VZnwzhNvDINoC1U6kN8NrPZhue7hZTedzemk0mI1bTRa8PDCz8FPVe+nvet6ZSM0vX
	 VUFPeiMbwwj6Xd2RAKhOuF5kDo5hAfk/MPzzzIyOvRrIh1DSrYO38aPztH1oKbyw/c
	 g9ZlfDHamZoxp7CXyXftIRQ4mZg91Vp0HGybvK4KadFnFMdtcEjgHuwA6qevuBC2Lx
	 iYyJQ3wPPjYFl3VTOQspNqIWUHIj1aeMsLVcIaoi/Qse82TRbEvpIzlDnIsAUaHWnJ
	 7djXYH1FDk2+w==
Message-ID: <sashiko-outbox-276962@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ext4: reject page_mkwrite() in emergency state
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julian Sun" <sunjunchao@bytedance.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261218075155.2338518-1-sunjunchao@bytedance.com>
References: <20261218075155.2338518-1-sunjunchao@bytedance.com>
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
Date: Fri, 18 Dec 2026 08:01:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ext4: missing Fixes trailer for ext4_page_mkwrite()
  emergency-state fix
--

commit cec0139d91be957b9e9a2c60e1c439829c8e12a7
Author: Julian Sun <sunjunchao@bytedance.com>

> ext4: reject page_mkwrite() in emergency state
>
> ext4_file_mmap_prepare() already rejects new writable mappings once the
> filesystem enters an emergency state (EXT4_FLAGS_SHUTDOWN or
> EXT4_FLAGS_EMERGENCY_RO), but ext4_page_mkwrite() does not check
> ext4_emergency_state().
>
> If a process already holds a writable MAP_SHARED mapping before the
> filesystem enters an emergency state, subsequent write faults can still
> dirty folios: under delalloc, block_page_mkwrite() with
> ext4_da_get_block_prep() neither checks ext4_emergency_state() nor
> starts a journal handle; under nodelalloc, the fast path for already
> mapped buffers returns VM_FAULT_LOCKED directly without starting a
> journal handle.
>
> Check ext4_emergency_state() right after sb_start_pagefault() in
> ext4_page_mkwrite() and return VM_FAULT_SIGBUS. Checking after
> sb_start_pagefault() also closes the race where a fault sleeps in
> sb_start_pagefault() during ext4_force_shutdown(EXT4_GOING_FLAGS_DEFAULT)
> and wakes up after EXT4_FLAGS_SHUTDOWN has been set and the filesystem
> thawed.
>
> Signed-off-by: Julian Sun <sunjunchao@bytedance.com>

[Severity: Low]
This fixes a missing shutdown check in ext4_page_mkwrite() when other write
paths were updated in 0db1ff222d40 ("ext4: add shutdown bit and check for
it") and later converted in 0a1b2f5ea987 ("ext4: add ext4_emergency_state()
helper function").  Should this include a Fixes tag?

  Fixes: 0db1ff222d40 ("ext4: add shutdown bit and check for it")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218075155.2338=
518-1-sunjunchao@bytedance.com?part=3D1
