Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962730;
	b=gZji9SaPRoegx8XXIpLbCf28Yo2bwBu9LlRFXt4IacN1TqGmn1rvRGLFpdzrLDFpZPrt
	 1jRGpvypH7E24jvybm2RL9EhdPfPWkuBD7KC6TCObKURpp+c209xxc0MwVe+V08HSvxPh
	 Q8YIbxlOwsvm4Zw6G90ejwBTSlscGDUwjTw5GFioFwmtAUO4O6kwu4STPEHhpKSJ9knLH
	 +fBQhNiHPqGDEznXaayvW8LWiIlo/GizZ19j36T64FKUIN6p3/sQWaaQl87omAI4NZccy
	 dy46X9bpOaxjmjWpKdYhi73yd6uvBUDE7l4JIy7GSoxBr7U73sj+0mJjam0Wur0XbaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962730;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=8h/dr+AjNOVIs17AXEzojPNTDOsq5afK4m1yKVuvcsA=;
	b=YZ7FtbnrZG+BLKG6O65kSL25eTo0aDryyIHbCQbQKyseuspanSKPR9rO1kvzXXE7QKLJ
	 2vAZtdkpj3izOwQiMI6UeMj29s1DpUc+xDvhidRTlQmvkQcE5erc08BR0/Y1VgfHX9S0I
	 CnPmLwccSzm3TB45F6CzG90nDq/3lbb/BoJI+/L+05qEkiiqSHBI3EfCVgcsPz7/EGhn8
	 D7HPoX1WGuYh0xVdNuAg4MrftOMVOzADkTPexHWYcuJL81n1SFGcHv+avyBFXQ83laOjo
	 IZ8NchXB7OYXExVFfxgo/g+RcsjywsoXfF13+5ccUMg2FlZyDnmeLFULZ0Fe3ZwtHrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c51BPrnP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E57A606A31A;
	Tue, 22 Dec 2026 18:05:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c51BPrnP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BD441F000D9;
	Tue, 22 Dec 2026 18:05:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962730;
	bh=8h/dr+AjNOVIs17AXEzojPNTDOsq5afK4m1yKVuvcsA=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=c51BPrnPh+VgqeLelSd3MQPU+oMBETRfKvdYF7oQhWG9U0Oaz44ofn3aG1KmJ8Ywr
	 rEAU3igfaSLk6XxmVZZgOnLjHb0x+Ep4w3k7RmGivsfVwcR/d4AMKeEvR27y6JoOA/
	 DKCgp6wr5qAXM+rhCmFp6jow5kBbsqyJ6IPD9Mrme+d0ITVZhprkiftIxyxNr2X5rX
	 lcVDT83b7sm+FhpjGaBMZv/dMzDrYHZT2HAA0VCIqZSF2Nf8uqV8bgQc5uDDM8mPYD
	 xog3yonrpcAT4A5xz1p8Xa2YrIoANiJsRf8x0brE6cb7lX6ElqcnZw5n03hWBi5YUy
	 ln+4lxPRsBodA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32A283808236;
	Tue, 22 Dec 2026 18:05:30 +0000 (UTC)
Subject: Re: [GIT PULL] udf, ext2 isofs fixes for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <coco42p2txooobr56vm6fyqs7jegq3t3tg5pafugvs54ubxccn@c22vqspsy7la>
References: <coco42p2txooobr56vm6fyqs7jegq3t3tg5pafugvs54ubxccn@c22vqspsy7la>
X-PR-Tracked-List-Id: <linux-ext4.vger.kernel.org>
X-PR-Tracked-Message-Id: <coco42p2txooobr56vm6fyqs7jegq3t3tg5pafugvs54ubxccn@c22vqspsy7la>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/jack/linux-fs.git fs_for_v7.5-rc1
X-PR-Tracked-Commit-Id: acf32cdf5058be25f8d3e45be268b6a9518458e0
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: a423c71ee1bd2ae117a71146e4ce3cb1f24ad191
Message-Id: <179796272867.1050280.2612731907521666517.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 18:05:28 +0000
To: Jan Kara <jack@suse.cz>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-fsdevel@vger.kernel.org, linux-ext4@vger.kernel.org
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Mon, 21 Dec 2026 16:56:04 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/jack/linux-fs.git fs_for_v7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/a423c71ee1bd2ae117a71146e4ce3cb1f24ad191

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
