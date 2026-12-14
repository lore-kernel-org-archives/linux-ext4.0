Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267647;
	b=e5VOHmnhG1MB30MIhlmFeYelzAqXAK60DTp7FIRwXd1cTC0gVNaFhfPyt35Zfjam9D43
	 AIP5D9MqqrFiD/nUA4qxJ8oxYtvKXGgwT9J6rjB5Gd0NDl4Lqo6tW4TtEB2jqegUDqPxD
	 zdbyRfu4kyww1fGQSylMii7BVOyTG/hpz0dhT4JjumttISILMVvl2eMyARL2xuIUNMUED
	 QaS0XQodRuEFAg0G5i2ffu7JuAFBB+seir9GvyoTXxxeUkkZenwoMRD4UPDQfiw6jyJmb
	 U7jYhoIxoveLfBRevMHCoyjwZ7/n6/FotnLRTu33J+p6XxzL2Ck0PsaElAIgco1myHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267647;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PPLT923iGeJbb0wXLXx6AOpu/rJdRQNJ0Zq21I9Cs8I=;
	b=m6Bc8nPmBPmoINQFK4LD0C/1Ut6+obGIeHNTVUs5Ro8EENmd33hHjZ7xXMQxZZeCbgRn
	 32KfFDz5jpeA87H4N9DtdYTNwDQym5Sg6V36/KmGOFb7H973CBnK7niqw0xJYNqaXPGe0
	 Tp5awWKn7KoInaEvV7FQjpJDU1HcZTD2yFlL+31tmp/BKGyfLStYBGGtJTDsWsCEe0Bcc
	 hqiddFBI6OLcVvUSaxmLo7DhhuNIBmqUNSfvsvm1jlUHd5eoTRDYMNZMNySTDumSa0gZi
	 /m03XWu3x6MAIpWHGgTcyc5pzl1igjU9J1jNvQ/RiQcyfJhKsla7KNrdbezy8aR+x9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j6yY1wkL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71AF1606A32C;
	Mon, 14 Dec 2026 17:00:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j6yY1wkL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 948511F00936;
	Mon, 14 Dec 2026 17:00:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267647;
	bh=PPLT923iGeJbb0wXLXx6AOpu/rJdRQNJ0Zq21I9Cs8I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j6yY1wkLWw4mnLhf6llBU4Qeq3RLuYSBtmaTZo7ODBoZ5aE5hQsGiznW2rUQJb0k+
	 P0GrmJdMCEafP7YRzdGPQ3jBAOuRMbDS8O2idEFaMrcTaiWOfZKxpXTejpwEdekpZw
	 TKE5u5bcervgIto7eQNo8fiLCYY9r7Rg7M06ySzqxQVG0dE+8QsfFPa5EuhiRDjvFQ
	 5bHDK1tVkvge9UQ2jUarjTkzdR4t9xBrAJJL9sEw7UgeDmkqDZ20PDWeIhtWJOqrzm
	 +vWlfSvIY9xoRHhe5Y73Dfkh0f644qQLj1WV49RSTHKSP1TD75IQTwQqAyInSE/uU9
	 cPKYPLsMPcjrA==
Message-ID: <sashiko-outbox-269099@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 9/9] selftests/filesystems: add fiemap tests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>, "Jan Kara" <jack@suse.cz>, "Christoph
 Hellwig" <hch@lst.de>
Cc: "Chris Mason" <mason@kernel.org>, "Josef Bacik" <josef@toxicpanda.com>, linux-ext4@vger.kernel.org, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev, ocfs2-devel@lists.linux.dev, dsterba@suse.cz, tytso@mit.edu, "Mark
 Fasheh" <mark@fasheh.com>, "Joel Becker" <jlbec@evilplan.org>, "Joseph Qi" <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261214-work-fiemap-kbuf-v1-9-f7b64765130b@kernel.org>
References: <20261214-work-fiemap-kbuf-v1-0-f7b64765130b@kernel.org>
 <20261214-work-fiemap-kbuf-v1-9-f7b64765130b@kernel.org>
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
Date: Mon, 14 Dec 2026 17:00:46 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] selftests/filesystems: unaligned stack buffer cast in
  fiemap_walk()
- [Medium] selftests/filesystems: fiemap_test fails on unwritable
  working directory
- [Low] selftests/filesystems: hardcoded NR_EXTENTS misses 64K-page
  fiemap batching
- [Low] selftests/filesystems: probe FIEMAP before writing file in
  FIXTURE_SETUP()
--

commit a59582920c464c1a698923e1556f7128164d9fa6
Author: Christian Brauner <brauner@kernel.org>

selftests/filesystems: add fiemap tests

This commit adds a kselftest for FS_IOC_FIEMAP that exercises extent
counting, varying array sizes, sub-extent ranges, FIEMAP_FLAG_SYNC,
faulting arrays, and self-mapped file arrays against a single-extent walk.

> diff --git a/tools/testing/selftests/filesystems/fiemap_test.c b/tools/te=
sting/selftests/filesystems/fiemap_test.c
> new file mode 100644
> index 0000000000000..1d31616a32307
> --- /dev/null
> +++ b/tools/testing/selftests/filesystems/fiemap_test.c
> @@ -0,0 +1,297 @@

[ ... ]

> +/* Enough extents to need the caller's array filled in several rounds. */
> +#define NR_EXTENTS 300

[Severity: Low]
Is 300 extents enough to exercise multi-round batching on 64 KiB page
kernels?

In fs/ioctl.c, vfs_fiemap() sizes each batch with FIEMAP_BATCH_EXTENTS
(PAGE_SIZE / sizeof(struct fiemap_extent)), which is 1170 extents on 64 KiB
pages.  On those kernels every test finishes in a single batch and never
covers the multi-round path.  Scaling the extent count from
self->page_size / sizeof(struct fiemap_extent) would cover 64 KiB page
architectures as well.

[ ... ]

> +static int fiemap_walk(int fd, __u64 start, __u64 length,
> +		       struct fiemap_extent *extents, unsigned int max)
> +{
> +	char buf[sizeof(struct fiemap) + sizeof(struct fiemap_extent)];
> +	struct fiemap *fm =3D (struct fiemap *)buf;

[Severity: Medium]
Can casting buf to struct fiemap * cause misaligned accesses in
fiemap_walk()?

buf is a char array with 1-byte alignment, while struct fiemap and
struct fiemap_extent require 8-byte alignment for their __u64 fields.  The
64-bit stores in fiemap() and struct reads in fiemap_walk() are undefined
behavior and can crash with SIGBUS in FIXTURE_SETUP() on strict-alignment
architectures.  Declaring a composite struct (or aligning buf with
_Alignas(struct fiemap)) avoids this.

[ ... ]

> +FIXTURE_SETUP(fiemap)
> +{
> +	char path[] =3D "fiemap_test.XXXXXX";
> +	struct fiemap fm;
> +	struct stat st;
> +	char *buf;
> +	int ret;
> +
> +	self->page_size =3D sysconf(_SC_PAGESIZE);
> +	self->fd =3D mkstemp(path);
> +	ASSERT_GE(self->fd, 0);

[Severity: Medium]
Will FIXTURE_SETUP() hard-fail when the test binary directory is not
writable?

tools/testing/selftests/kselftest/runner.sh changes the working directory
to the test binary's directory before running each test.  When that
directory is mounted read-only or owned by another user, mkstemp() fails
with EROFS or EACCES and breaks all 8 tests instead of falling back to
TMPDIR or skipping with a reason.

> +	ASSERT_EQ(unlink(path), 0);
> +	ASSERT_EQ(fstat(self->fd, &st), 0);
> +
> +	/* A block of data, a hole of the same size, and so on. */
> +	buf =3D malloc(st.st_blksize);
> +	ASSERT_NE(buf, NULL);
> +	memset(buf, 'f', st.st_blksize);
> +	for (int i =3D 0; i < NR_EXTENTS; i++)
> +		ASSERT_EQ(pwrite(self->fd, buf, st.st_blksize,
> +				 (off_t)i * 2 * st.st_blksize), st.st_blksize);
> +	free(buf);
> +	ASSERT_EQ(fsync(self->fd), 0);
> +
> +	ret =3D fiemap(self->fd, &fm, 0, FIEMAP_MAX_OFFSET, 0, 0);
> +	if (ret && (errno =3D=3D EOPNOTSUPP || errno =3D=3D ENOTTY)) {
> +		close(self->fd);
> +		SKIP(return, "FS_IOC_FIEMAP not supported by filesystem");
> +	}

[Severity: Low]
Should FIXTURE_SETUP() probe FS_IOC_FIEMAP before writing the file?

ioctl_fiemap() returns -EOPNOTSUPP immediately on an empty file when
inode->i_op->fiemap is NULL.  Because each of the 8 TEST_F cases runs
FIXTURE_SETUP() in its own child, filesystems without FIEMAP support and
large st.st_blksize (such as NFS, up to 1 MiB) end up writing hundreds of
megabytes and calling fsync() per test case before skipping, which risks
hitting TEST_TIMEOUT_DEFAULT or ENOSPC.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-work-fiema=
p-kbuf-v1-0-f7b64765130b@kernel.org?part=3D9
