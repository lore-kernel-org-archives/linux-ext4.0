Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796947380;
	b=wPRfJw8hpR5n3eq5uNzpzlwQPoxaV+Duw7gGLSh3J+kLhMXcenwMk4rA0kdmLlXEvwbU
	 osox6O4S3p1j2niOd+ZCppgWxnmGUH1BUkDFR5+tHdRgL/b7VAYyCJLQE/WE0mEV2yK3v
	 pe3vh+x0yt7qxTCdqbUZgu814NRZkVGCBtlNRfIcnAYltauJzLZof+l6JPEUQnIDj6p3W
	 Wc4ewnNPxifdYfxDLtJ+vmFjJlh7ZIJEuEr+B+fb6eVDIpC3XHZIb6Rk4ilZ6J+mxNaPH
	 w9DFtGYEGA2boE/tNeaVCSGsdmzhDVrH9l1/no1ikdfgc/JMX9hLJ6eJtBD23qB79Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796947380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=HFqkwM30E3hWQwP6/xB0BRSiaVkFumf7TH9+j0MmfWE=;
	b=jwew4aIijm8lc1UYGWPUkGbVWQhS1FoYUWW6bZcp+3ntsIwC5zCGtGAKNqFqFJ4FTJ2I
	 mgl0gHj9iehM3umgRGMFTIy49J81DOVBnPnR1Ow6dK4UC4bW99z39o7qJ9uA96bn+Bjm5
	 6XLs0DUHBOP0t3EF831vWtqz5c5rg9kbPBhGzyrdjrGBQ1MBIC6+VzoPD4TiR7Eoy+E5i
	 8VF36SrHzbjaTePcFsbd57uZeJYi0iFdUlktWl3CYAXCPkmBOH7a5Rlag5W0996Jop7j4
	 Ib41rfHscapOZiPcMwiPmMwnvXq6koBl65iXAADEj01TQwyp066kaFKQEdagJEwQ7ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FOapMXsd;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22CC5606A31A
	for <linux-ext4@vger.kernel.org>; Fri, 11 Dec 2026 00:02:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22CC5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FOapMXsd
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce170fb9dd4so304357a12.1
        for <linux-ext4@vger.kernel.org>; Thu, 10 Dec 2026 16:02:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1796947378; x=1797552178; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HFqkwM30E3hWQwP6/xB0BRSiaVkFumf7TH9+j0MmfWE=;
        b=FOapMXsdTbmqy9WuNhHMFXIQXJUwoBLJ0pt0UuEhhO63J0RGzgqwNGy/4dXMxsBOyD
         Gp4vWeu2h3xlzlar6mBfWLVvcc94vN06FN/vJUYK18bmve2kCCNa9cEgwApz5dP3UzZI
         9Bli/bE6cy241ci+D0s+hoZ4/lunWA8G+A7CnHIGW8xwOFslib2XLFQEzLoE2+MiDudv
         aYOweyGEYj45a++iuBri7lrplGxzUgZjO5K+vw9dZWPobZHmWD0GXgvzr8T9Ka9g4YZh
         CgNutDwwAWgeYU0cJohfb4I5kB9xs6uBh5H6rXinOJaAZvHQ5d4I0cboilvfpPvz2emZ
         mQbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796947378; x=1797552178;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HFqkwM30E3hWQwP6/xB0BRSiaVkFumf7TH9+j0MmfWE=;
        b=sc3Fy7tEFsvfuoh2jTVQkSjMoEjn/nsYWjJOkKYc9LZzANGAXC1879T2r/wpXkW32w
         isbTJkSUDuGMGUCZ51yCi59QcVr/3BjmqrAEAtq7XiqwcSuowTTIRgOdUQKTuHalDjVq
         m3driat4WHFDEa1D6f9xB/9572mhKPDLHSxLZJwvLPYvl100DgX9o9GOIYEHiAHKyUg+
         CYS/Oz8/2FFjJzo8XJOPUqPTgiwHO6kRuMbRMVOEaK+WGbR+xPLrGLdY107jWARkI82C
         VMe/oNKNZyEQxnGKyrg4QBzSQu7iiE4HdM5fcXfNmxvCsfmMowROB8xMEIzwynXacHu5
         Y5oQ==
X-Gm-Message-State: APuU4Z/Emwjfhy5RQZIv/etsaE4O4A+ivH8DhpuZxxz9v0ngzDyjFevc
	2rWnnrODHYMuO3n+fk6vNKNbkMpxmTtm6v2cuYZwhTX9zh4u2y44ZxZiTVNMLe1ufu4DMBmmyXx
	lxZed0qs=
X-Gm-Gg: AZFdTZcuf1YbJncQBVb8qqVa6mRKGyREYsbmjKKm61piauLaqayYlbtXlkexjNckIhf
	O8EVCqtZrg2sUtHYworBbWRYUAgTOlSQI+iYpNMKafFGSbXVqzcQJ+rMfdVpFDg4TUZ5hevLp60
	unhoEnk2AGVduywmO15fE3Y9qCJRgXu+fJTRLcRPs6ZUspiAkCxZ3c9ssY045opbDHgGXkgksQ7
	oOj3aXrH70VW1cNGUF78SacLp03aQzNcG9dcKNpFriJwhn5+uhyfdBxYZ5iZGdHXvQKmEl7uYwE
	XkpedArUttBxTHjfvsFoooTdRva+xfYtXm4IxG8JTUFfdimhd/+NpLK3Po3kxN6aRcum1PAYFTc
	1FgUlVtxn1vCJdabJVqg2j/eyhZfaO/y5tALadd3pi4whDs8rzIgVRWZAOmEzl0KzhBl6zWLIiH
	i/P8m7Cg07aYUBwQnklZY9NrCAiTPuXEI+4MEg7uLJqCA4H9l6bb8ZIkyJZOoQ3WZEfSUd3ajyd
	TVt4ptKkr4bvqCOh1vCffUuOOhVcWNKowmMFZzi0oh/v/n7F3I7GSRRVI0K2LCUYKSgRQLCIvRU
	r3eu6ArNRJndQCjCcdo/kCuYHd8/0JYX4HAvVwazKlbrb56AAZCdPymnHEYnLwzVMlhNBpHOjjo
	a1udG3O8D
X-Received: by 2002:a05:6a20:c899:b0:41e:d33a:1c15 with SMTP id adf61e73a8af0-41f32c8e2femr830597637.65.1796947378024;
        Thu, 10 Dec 2026 16:02:58 -0800 (PST)
Received: from smtpclient.apple (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195ca9578sm266119a12.23.2026.12.10.16.02.57
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:02:57 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.3\))
Subject: Re: RESEND: Implementation plan for a dedicated block cache for ext4
From: Andreas Dilger <adilger@dilger.ca>
In-Reply-To: <axq8kK3EtMiOcS8o@mit.edu>
Date: Thu, 10 Dec 2026 18:02:50 -0600
Cc: linux-ext4@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <E9DF069C-1729-4943-B709-0F3C1A7430A7@dilger.ca>
References: <axq8kK3EtMiOcS8o@mit.edu>
To: Theodore Tso <tytso@mit.edu>
X-Mailer: Apple Mail (2.3864.700.51.1.3)

On Dec 10, 2026, at 08:56, Theodore Tso <tytso@mit.edu> wrote:
>=20
> Hi all,
>=20
> I sent this out right before Thanksgiving in the US.  I suspect that
> between the upcoming and the flood of AI slop security vulnerability
> and syzbot fixes, this got lost in the noise.
>=20
> I would really appreciate on the question of whether supporting legacy
> tune2fs which write directly to the superblock is worth adding to the
> plan in section 7.

Hi Ted,
I saw the original document posting and read it, but don't have a ton of
feedback on the implementation details.  My preference would be to keep
the journal data mode, because I think it will be useful for =
implementing
small file journaling on SMR devices (which I'm planning to investigate
in the new year) and with hybrid NVMe/IOPS filesystems that we are using
in earnest now.*  However, I also recognize that I'm not working on that
code. so my opinion doesn't carry much weight in the matter.

In terms of tune2fs, we generally recommend users upgrade to the latest
version of e2fsprogs when they are recovering from any serious =
corruption
(after a read-only e2fsck) since it is generally true that newer =
versions
will handle more corner cases better than older versions (and rarely =
have
regressions, thanks to the solid test suite).  So removing the "legacy"
interface should be done with care.  That said, we also follow the =
distro
kernels, so it is unlikely that users would be running anything older =
than
el8.10 (4.18.0+many patches) so that would give an outside 7-8 year =
window
for the new superblock APIs to come into effect.

Definitely it makes sense to try the new APIs first, and only fall back =
to
the old ones if needed, and newer kernels can block the direct access =
sooner
than the tools can, on the assumption that anyone running brand new =
kernels
will also be running newer userspace, but I don't think the reverse is =
true.

Cheers, Andreas

[*] I'll send updated patches to the list for the IOPS groups if anyone =
has
an interest, we are into the 1.5-2PB hybrid HDD single ldiskfs =
filesystem=20
range, and it is also proving useful for large QLC flash filesystems as =
well.
Patches for new-ish kernels at https://review.whamcloud.com/69716


> From: "Theodore Tso" <tytso@mit.edu>
> Subject: Implementation plan for a dedicated block cache for ext4
> Date: November 20, 2026 at 09:21:11 MDT
> To: Ext4 Developers List <linux-ext4@vger.kernel.org>
>=20
>=20
> As I had discussed on the ext4 conference call, I've been toying with
> the idea of creating a dedicated block cache for ext4.  With the help
> of AI --- I won't say AI Overlords; I'm conficed the AI Intern, or
> perhaps AI PFY is more appropriate :-) --- I've come up with a
> high-level design and implementation doc:
>=20
>   =
https://github.com/tytso/ext4-artifacts/blob/main/jbuf/implementation-plan=
.md
>=20
> I'd appreciate comments.  I'd suggest reading sections 1 (Goals), 3
> (Architectural Decisions and Hazards), and 7 (Block-Device Superblock
> Coherency) first.
>=20
> Nothing here is locked down.  One of the things that I am still unsure
> about is how nasty including support for data=3Djournal mode is going =
to
> be, and whether we will want to drop support before proceeding.
>=20
> I expect we'll be doing several rounds of design reviews before I ask
> the AI to create the patch series.  For people who prefer to look at
> code first, feel free to wait until later.  But I do think this is one
> place where debating things at the detail level of the implementation
> plan is more efficient than having reading throguh 37 iterations of a
> 20 patch series.  :-)
>=20
> - Ted
>=20
>=20


Cheers, Andreas





