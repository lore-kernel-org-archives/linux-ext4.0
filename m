Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058602;
	b=3V/8ALlGCrfzS5a+fP4Gzsk8Hp1FzBpY/3AYjwkZlIhAfaLa73PudFSODZloV465j0YD
	 O0dhjI1cZnC2nwOEp8+KbddVmToaOUI5bbeo923qp0A6vK+iyzHriaBpcUZME24kaDfeP
	 S9uDCaFyA7L8bsOWT8LZoxXR4re1HUpBeHfsQPPqhg5iV7uO6vC+TlPrQlczrWuXMl/dT
	 KlNfss6YBkQkvG7mRc4Tf22H7tqRLkegR6KnG4wCSKj4POEt7031yFn8RUUs+5FxM9rfo
	 7Z5dcE0lLPV5ZVC41hWuldLzYSuBJXsLBOer6GxwMlJyoIkWIoXf/MdsXDFRObUs6lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058602;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=wkvOaY5Oqh90vNjmv+TVG0bBgHnz/jSaWIMF0Yhwp3E=;
	b=toouwtcm2NPezwXOiNsrHzIcrDwSd4nsnL/tMKgHRuPP9cRYMwf1zdWAbWQ4BB/jQVNe
	 Nvfb+Ggcw9e0kIr17P5GbF+iszeflZ4A0LLcF/My1Mss8Y4hClSJ8BwpcT73PIsqCXERr
	 XO9Vty1aS/5eED2rcP0XTCiZ7sVTk6o/hrD/ZrXH3rIp4Fjk2xbFQtCNoDCno9aLt6Re5
	 Qk2ib+s4laLa9JQyeSaCGi3eDXp0Oxhpvse620BJ2iVO/v8n9zNLvvzR2+1ov1i0Pd9Il
	 U0ORLQTYMyl87HqdzSEIoDo3fdEiIuSEi2FkVZCXN/XNaN1X9yCEtyWapTEhwSIs6lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mw04wJxE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 728E2606A33E
	for <linux-ext4@vger.kernel.org>; Mon, 30 Nov 2026 17:10:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mw04wJxE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 844AE1F000C1;
	Mon, 30 Nov 2026 17:10:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796058601;
	bh=wkvOaY5Oqh90vNjmv+TVG0bBgHnz/jSaWIMF0Yhwp3E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Mw04wJxEv85jA19KhJWTijc8X8KTOg5VX2KED+Unkr2+1EvTDJdtw7hMQowOp4NlV
	 EdT+zdpF8XXs5fZnMaMWBRd3hP2XzyvQmKzYlJPVk9omEg8BGg+wS41VC88CcsR0vr
	 Rov4jXkKI/lyP1ZGfQknPDsLRyTLUv5+ivGa1igNdgm7pzql155yCRft0r0tv4sgxK
	 DRC66nMlR7LHz/0MS7Zot28cuzh6HvcvjkJKMsI3T/QCszdaAsPkCPB0VsTwRxSeMK
	 Ru9VyR4DM4im3J5+CZoJZa/wQq8wf4lh1XEKvLBOTsgAMc+D1BUpn9tvvfiP/5wlHv
	 zM/NBODaGyk8Q==
Message-ID: <sashiko-outbox-241666@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] ext4: fix fast commit orphan inode replay and
 truncate range tracking
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xing Ma" <maxing.lan@bytedance.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261130163929.14058-1-maxing.lan@bytedance.com>
References: <20261130163929.14058-1-maxing.lan@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 17:10:01 +0000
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
- Patch 2 ("ext4: track truncated block range in ext4_truncate()..."): 2
  potential issues (1 High, 1 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130163929.1405=
8-1-maxing.lan@bytedance.com
