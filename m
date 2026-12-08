Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719960;
	b=Og9G1roG0yg3T0c4PLDk2rDufm78JABjsRCBU6WxZSFDkugivrlvuvSLEMBJk41QXSc/
	 RdSjviH/GIG639pJl09VfQbyMAhWRoLuW6tGX7L3e9/G5Y9BIYGEL+WPJN85ge1QfcfOP
	 sk27U4K89QmH1GHO8GwC9Til93qwfsJJgPMXwxj276DzHiU3MiggPKKxg04YiYAh1Hdtp
	 d5vA+dUWxtQDfrE9+9KUCb4S3G1Jca3fSWkgc/SaEKKQFaegp9iFO+9U8noxUxQnIcM53
	 xWdFf7nE9YMK7eN3FMZbznvkrIRjQsL8wBoM0Q9OKR9RaydBv/yXL8WJn/8rWVIFPyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719960;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gQ0/LvwCZ/hv1MAqZE6kFEmvdIRtgsb9FyTJuO7se7s=;
	b=HlP4tJBtfifc7RSI9Yduud4Zi41f4K8B2GrRKPyylq8OKFNsp2E6GXmS48Ngh7wztIty
	 OrlShlfokdj9ryT94ayLD+cHH6KAZjQVvn9SmpmvZJOEZZaD8qsu46xHkr/FuM218t8CE
	 2Qkj2wfZz4kuut6viVYw4ZR4hs9LwjRRzKqRA7N93ZolwSataAak/VhvpoOSKz0fz7LuA
	 ySSbGMY5sWUuUp+YHNmk2aNIaS4wf3dC2672tglyThvv9AX1rwfDwpixMnv6AZocVzpIu
	 rmXbCX41pFhH3bKZ4ppKZJ04f0wyUazYKpKkJrpJYt/A9xdoRA3znXZpZ6lWV5Auspg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDnNHQy1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34849606A31D;
	Tue,  8 Dec 2026 08:52:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDnNHQy1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8793D1F0092B;
	Tue,  8 Dec 2026 08:52:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796719959;
	bh=gQ0/LvwCZ/hv1MAqZE6kFEmvdIRtgsb9FyTJuO7se7s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gDnNHQy1O9iwdnwq7QmjWws+6BVr+8dnB9+138CdttMrO/0rapAM1Zt+L6WZKsCiq
	 /4ndWAa8imoSJQweFZAIvMafXUT06UdICooQ7QECchmEvx4YPRQBaGfw0qTPZ9cqkT
	 S+t1Pn0zfGQdiURfk2BaQ9gV1GPzIaEFqmLaF+Pm4ZTgFMcKJJwDkGUFgtD2RxDu9l
	 /vxIwmaciqrUYKhO9HDSA+gkWMDkgW0YXIHSu0dJWISPtvbFSzamtHDXlYDR1QBi0B
	 Mtf9bIOQZPysNrVPU97JMTadiObjWn8vkFg/5UVccxEotq1nu7FbPvcTOuKB02k4ZY
	 LbzfinLkZy+vQ==
Date: Tue, 8 Dec 2026 09:52:34 +0100
From: Andrey Albershteyn <aalbersh@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: sashiko-reviews@lists.linux.dev, 
	linux-ext4 <linux-ext4@vger.kernel.org>, Eric Biggers <ebiggers@kernel.org>, 
	Carlos Maiolino <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>, 
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com, dsterba@suse.cz, tytso@mit.edu
Subject: Re: [PATCH v21 03/23] fs,fsverity: add I_VERITY_BUILDING inode state
 flag
Message-ID: <axfDPJkhim0t5mU4@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
References: <20261207171031.147822-1-aalbersh@kernel.org>
 <20261207171031.147822-4-aalbersh@kernel.org>
 <sashiko-outbox-254754@kernel.org>
 <20261208071850.GA29145@lst.de>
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
In-Reply-To: <20261208071850.GA29145@lst.de>

On 2026-12-08 08:18:50, Christoph Hellwig wrote:
> On Mon, Dec 07, 2026 at 06:39:29PM +0000, sashiko-bot@kernel.org wrote:
> > [Severity: Low]
> > Should I_VERITY_BUILDING also be registered with TRACE_DEFINE_ENUM()?
> > 
> > I_VERITY_BUILDING is an enum constant in enum inode_state_flags_enum rather
> > than a macro, so TP_printk() stringifies it literally in writeback event
> > format files.  Without TRACE_DEFINE_ENUM(), userspace parsers such as perf
> > and trace-cmd cannot resolve its numeric value or decode the flag.
> 
> Yes, it probably should..
> 

well, none of these flags is registered, I would prefer not to
include it

-- 
- Andrey
