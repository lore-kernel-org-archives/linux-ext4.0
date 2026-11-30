Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796061299;
	b=3i0jMnFl5FHRzXg6JyOhKolP5PXURhIImIQUwNQXy69Ds7+Q7xkou2iQi6ItVMnDwAyt
	 tGv4yCEM+z6e0BmrcRU1dkzeMmXfDe1+qG/elzq8//RLvMsDjcDIpwFrPhzShKrgqljQY
	 fSWZG7jVJtI0EUkyPD12ixUJpmi+mCWofXkC+aDLts49etvrit0zU3TPains5ugdIPCuK
	 3J5b6X7tMEC9ZB+sQOUCsE1nx8WZpj20yPCoAnLcjc7WAQcQU98tSrqgP3BKCmm4yNi5b
	 SUE5kfwAryim+2C3qnf12S8RuXJIFVv8pJQkHybIWOr3utKp0C8Jqjnlw6krVa3Al5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061299;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=EDkpCCVAxUXrIQPNhy1TDRRg/TTaWsWc+/HNlyTG1iw=;
	b=VqFqMO8IG5HDOKUGFX+eGiqFf6gVvj4ZZPgbKgMCyvouJBr2wtHMmrihXZ01wOCD0nG/
	 UgMIKJacrAmXG7p/5oTjbngjs7joA4/a+sB6LNmji2DaeTIBAR0dsWIltbtNnDAdvmwET
	 GTIf2jSqTgUnjxMMkIa+ZxFK55FPIPBXDITF0hepTBx+F623eaS6Ca36ERT3K6vtC4e3c
	 zuWJRmUVtAclynPinRjUvIXOh+rR/eVH3uBX9O8xWWLqc9idd/ADaCNHi6kpAhHDAf19G
	 yro4DnBrsPvstdmRxPvc4v3tAtV+rEpPNFnHyS+3kR9r/IzbI92lXoIu3yJ7auYSm/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S+oV8ixS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 576BB606A31C
	for <linux-ext4@vger.kernel.org>; Mon, 30 Nov 2026 17:54:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S+oV8ixS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14B001F00897;
	Mon, 30 Nov 2026 17:54:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796061299;
	bh=EDkpCCVAxUXrIQPNhy1TDRRg/TTaWsWc+/HNlyTG1iw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S+oV8ixSh3gMl8SO5rW1PGkUmlPBCF8bAvlGTRO+Jey8gbkBdg5jnNrkDZcrrxKOw
	 sJsh56psGMlVDuj8rRATLFXgAElhTq8FWRUFAEMtVATilWEWyf5pxUwF6etZPdEnDZ
	 CpG/T8fVL/gFY3f9OaimzU/V/YKsrNJEMusVE93vzqIfOaU6pNmLazDuG481MLXDJn
	 M83VYCB1yu9HvZPXo0hAx/b2iHV+GSxD/yqQ5SocfKTqnzMLxNhVnVFT/IEPPOyxdd
	 1o0Gxf32ApEUAivlWx3sRUvnj/8a9DGq3tx+gn/U+P440rHFiL/VBFH5MgJ7f2Dg6V
	 uztWrGpgWK9YA==
Message-ID: <sashiko-outbox-241755@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] ext4: fix fast commit orphan inode replay and
 truncate range tracking
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xing Ma" <maxing.lan@bytedance.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261201013742.1563067-1-maxing.lan@bytedance.com>
References: <20261201013742.1563067-1-maxing.lan@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 17:54:58 +0000
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("ext4: track truncated block range in ext4_truncate()..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201013742.1563=
067-1-maxing.lan@bytedance.com
