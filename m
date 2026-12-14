Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266201;
	b=09XJPiHrgP1EUhfhlE/9hC451SG/gwMPJnZy6uVAymmTuvuUC5/4UYJkg/RVLFGuo61w
	 4ZXWoD7boUNdgc8IBP4ETxWckUGzag7hLqLhREqfct27aNX+rD24+aBkGmY9b1EjXZTn8
	 DFp4MRe4vKHst86y4FiovZVCkIaDBjVaSae3uUCdunoC/9Oj+Nf2xfqEW5+rQ7Z0SyzPX
	 K+lvkze50f0q5ZBYmAdGPc+Va2zSeoXZTT6Oa8ETqur4/zwlfRHJRJdj1yWhd5nTdNcoC
	 FFx0KLsT2kCi25W97DNTAwnovo16T52x13Zkoo/6gaObnhUdwdqY0rlToqbNAFMDR+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266201;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=E9c/GX4E6aUndypEohjqeeWdkLzLjrYGHusRD/GC/ck=;
	b=PDA33MXQjUHdd7pLKQzFAQhg91Kz/fS+BHHsIziN/waeybtznZG/OIUL9TOdY5cH4Kjm
	 HBfE7nhm0+O2yQHa+jkTsq7vJ6BHnU0pfq3zsoxWpns3oLTdDBbkuVLLn5Y2M/uiwXEf9
	 pk0XUjRigjw5YwewZVFylrPfMvddCdtcBsmbSNeZ9GsJdSiPlrbBsPnOlkqGdfcCQL913
	 Y1r0QHNaofIBiZ5CpLrHyLcNW6tdGFkU53o4NlkiIv21rmgqrDQ9JmMQaiMm2bjLqCBaR
	 Zg6xV2aXTNM/N1XkQOBaNXXV7vdfPEqXqaRDbImClK25k/cRxJSs7Rq/rapnOeGH5EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LJ24/zNL";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A7FC606A33A;
	Mon, 14 Dec 2026 16:36:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LJ24/zNL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA6501F01565;
	Mon, 14 Dec 2026 16:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266201;
	bh=E9c/GX4E6aUndypEohjqeeWdkLzLjrYGHusRD/GC/ck=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=LJ24/zNLNd+WSVeoHDgW1j+HBfZw8yfhAIuAnEaoZD57ciDL6JdgcIGdps855SWHR
	 mFPDEWajg5yyTBCLtt7kqszhqHqowNykj/DwWz3dktv3Yx+QIRply3nca6/jCuwdST
	 PSBIbViK1JdSwo2RO4RWpa+lNIBmtxaPU2tHKvKQqvKMkU51uiocpnIIy1Y0IcW6z8
	 R7QCvE4eYPNyQMLqaZg1q1aRVeSRQtYYFkWaPocm9a51/kEiE+ePeCuzfbNVaULHaj
	 x1M7TTdhcAH8xXqd5wASwPbKab/VYfn54QHQQEa03aEum3T46eMFBz6qmMc/GCHtln
	 yfPheMRtVjVQw==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 17:35:50 +0100
Subject: [PATCH 9/9] selftests/filesystems: add fiemap tests
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-work-fiemap-kbuf-v1-9-f7b64765130b@kernel.org>
References: <20261214-work-fiemap-kbuf-v1-0-f7b64765130b@kernel.org>
In-Reply-To: <20261214-work-fiemap-kbuf-v1-0-f7b64765130b@kernel.org>
To: Jan Kara <jack@suse.cz>, Christoph Hellwig <hch@lst.de>, 
 linux-fsdevel@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
 Alexander Viro <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev, 
 ocfs2-devel@lists.linux.dev, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=11210; i=brauner@kernel.org;
 h=from:subject:message-id; bh=nhJNahJH2c9BbwTr+l/K9UNrbPk1+ffKbLnGCub4a3g=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIBr5mD9YWarQuKbWKsE9UVny8op+HM6HMtVRW
 V7zv9pwZyWJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayAa+QAKCRCOsFbVPuyx
 LaR5EACvyulgOgtDfE9MVDvQvg7hGOtUjYshX0GmsfbfMqZPdWvo627M1lDecJTJanVrkSe83+T
 u0w8aSONkFCi9jB2kP/ueYqUMhAtgeK6VBLf5YBstJ05cTiR9PDyx36smr8Im7d32JliqecMCqQ
 I2sOLrAFMLP8GsDnNpg7bqihtavTg7eATdx/IZwlSUBmFlRxhp/KFaZPBTiSULJfLTw4LZBd9F7
 6GxwHxetLcK0vDINx0bQMEHGlLLU7yAzgUsKs+vbsYMTlJ38JFF9KsE+96bk6QVzDdTCUmhsFBs
 vsegW72zf3NhSNlaq99OnzHqOSuQD8e9C6FKZxy3tkzJ2hrPSd7hIK5nrCoIngaQqeHrrWm/g6s
 kenfRdM7AEn3fAB6eviCDL5K4Fg5/FYt+d5ZiszaZKGuQSukPUgVdztCpFHFDkvnVwiEpzQYRAs
 cHB2+SGxlfPCche/GSVxegNkVbgVYCzFBKSeJh+vx+6c5T2c4UiTgnVOBdfrtfqDyfT1VdowL84
 38eJezspDBxU6v5OCl9Wu7K28g0IEwE2m62Y+MsuLJpkfoMoUPleT3RPLHz0T82aABa9kAFvnj4
 g4TR0xrVQqMUVd9rU/wrz9OC1/BcPxWYUk0uLmOgro1pjjgM5z5g+05xVOod6RW6kP5bFfXrXgj
 Mklgao+9CIWuPHQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Test FS_IOC_FIEMAP on a file with 300 extents:

- only count the extents
- extent array with room for more extents than the file has
- every array size from one extent up to all of them
- range that starts and ends inside of an extent
- FIEMAP_FLAG_SYNC
- extent array that is too short or read-only
- extent array that is a mapping of the file itself

Verify that the extents are the same as the ones we get when we map the
file one extent at a time.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 tools/testing/selftests/filesystems/.gitignore    |   1 +
 tools/testing/selftests/filesystems/Makefile      |   2 +-
 tools/testing/selftests/filesystems/fiemap_test.c | 297 ++++++++++++++++++++++
 3 files changed, 299 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/filesystems/.gitignore b/tools/testing/selftests/filesystems/.gitignore
index cf79000e4092..18866c61680b 100644
--- a/tools/testing/selftests/filesystems/.gitignore
+++ b/tools/testing/selftests/filesystems/.gitignore
@@ -7,3 +7,4 @@ kernfs_test
 idmapped_tmpfile
 ustat_test
 rw_hint_test
+fiemap_test
diff --git a/tools/testing/selftests/filesystems/Makefile b/tools/testing/selftests/filesystems/Makefile
index fbd5c27505ef..ef8a6d52f824 100644
--- a/tools/testing/selftests/filesystems/Makefile
+++ b/tools/testing/selftests/filesystems/Makefile
@@ -2,7 +2,7 @@
 
 CFLAGS += $(KHDR_INCLUDES)
 TEST_GEN_PROGS := devpts_pts anon_inode_test kernfs_test fclog ustat_test rw_hint_test
-TEST_GEN_PROGS += idmapped_tmpfile
+TEST_GEN_PROGS += idmapped_tmpfile fiemap_test
 TEST_GEN_PROGS_EXTENDED := dnotify_test
 
 include ../lib.mk
diff --git a/tools/testing/selftests/filesystems/fiemap_test.c b/tools/testing/selftests/filesystems/fiemap_test.c
new file mode 100644
index 000000000000..1d31616a3230
--- /dev/null
+++ b/tools/testing/selftests/filesystems/fiemap_test.c
@@ -0,0 +1,297 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Test FS_IOC_FIEMAP with extent arrays of different sizes and placements. */
+#include <errno.h>
+#include <fcntl.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/ioctl.h>
+#include <sys/mman.h>
+#include <sys/stat.h>
+#include <unistd.h>
+#include <linux/fiemap.h>
+#include <linux/fs.h>
+
+#include "kselftest_harness.h"
+
+/* Enough extents to need the caller's array filled in several rounds. */
+#define NR_EXTENTS 300
+#define NR_SPARE 16
+
+FIXTURE(fiemap)
+{
+	struct fiemap_extent *ref;
+	unsigned int nr;
+	long page_size;
+	int fd;
+};
+
+/* Place the header and @room extents so that the array ends at a guard page. */
+static struct fiemap *fiemap_alloc(long page_size, size_t room)
+{
+	size_t len = sizeof(struct fiemap) + room * sizeof(struct fiemap_extent);
+	size_t map_len = (len + page_size - 1) & ~(page_size - 1);
+	char *map;
+
+	map = mmap(NULL, map_len + page_size, PROT_READ | PROT_WRITE,
+		   MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	if (map == MAP_FAILED)
+		return NULL;
+	if (mprotect(map + map_len, page_size, PROT_NONE))
+		return NULL;
+	return (struct fiemap *)(map + map_len - len);
+}
+
+/* Place the header at the end of a page and a read-only array behind it. */
+static struct fiemap *fiemap_alloc_readonly(long page_size, size_t room)
+{
+	size_t len = room * sizeof(struct fiemap_extent);
+	char *map;
+
+	len = (len + page_size - 1) & ~(page_size - 1);
+	map = mmap(NULL, page_size + len, PROT_READ | PROT_WRITE,
+		   MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	if (map == MAP_FAILED)
+		return NULL;
+	if (mprotect(map + page_size, len, PROT_READ))
+		return NULL;
+	return (struct fiemap *)(map + page_size - sizeof(struct fiemap));
+}
+
+static int fiemap(int fd, struct fiemap *fm, __u64 start, __u64 length,
+		  __u32 flags, __u32 count)
+{
+	memset(fm, 0, sizeof(*fm));
+	fm->fm_start = start;
+	fm->fm_length = length;
+	fm->fm_flags = flags;
+	fm->fm_extent_count = count;
+	return ioctl(fd, FS_IOC_FIEMAP, fm);
+}
+
+/* Map one extent per call the way userspace does with a small array. */
+static int fiemap_walk(int fd, __u64 start, __u64 length,
+		       struct fiemap_extent *extents, unsigned int max)
+{
+	char buf[sizeof(struct fiemap) + sizeof(struct fiemap_extent)];
+	struct fiemap *fm = (struct fiemap *)buf;
+	unsigned int nr = 0;
+	__u64 next;
+
+	while (nr < max) {
+		if (fiemap(fd, fm, start, length, 0, 1))
+			return -1;
+		if (!fm->fm_mapped_extents)
+			break;
+		extents[nr++] = fm->fm_extents[0];
+		if (fm->fm_extents[0].fe_flags & FIEMAP_EXTENT_LAST)
+			break;
+		next = fm->fm_extents[0].fe_logical + fm->fm_extents[0].fe_length;
+		if (next <= start || next - start >= length)
+			break;
+		length -= next - start;
+		start = next;
+	}
+	return nr;
+}
+
+FIXTURE_SETUP(fiemap)
+{
+	char path[] = "fiemap_test.XXXXXX";
+	struct fiemap fm;
+	struct stat st;
+	char *buf;
+	int ret;
+
+	self->page_size = sysconf(_SC_PAGESIZE);
+	self->fd = mkstemp(path);
+	ASSERT_GE(self->fd, 0);
+	ASSERT_EQ(unlink(path), 0);
+	ASSERT_EQ(fstat(self->fd, &st), 0);
+
+	/* A block of data, a hole of the same size, and so on. */
+	buf = malloc(st.st_blksize);
+	ASSERT_NE(buf, NULL);
+	memset(buf, 'f', st.st_blksize);
+	for (int i = 0; i < NR_EXTENTS; i++)
+		ASSERT_EQ(pwrite(self->fd, buf, st.st_blksize,
+				 (off_t)i * 2 * st.st_blksize), st.st_blksize);
+	free(buf);
+	ASSERT_EQ(fsync(self->fd), 0);
+
+	ret = fiemap(self->fd, &fm, 0, FIEMAP_MAX_OFFSET, 0, 0);
+	if (ret && (errno == EOPNOTSUPP || errno == ENOTTY)) {
+		close(self->fd);
+		SKIP(return, "FS_IOC_FIEMAP not supported by filesystem");
+	}
+	ASSERT_EQ(ret, 0);
+	self->nr = fm.fm_mapped_extents;
+	if (self->nr < NR_EXTENTS) {
+		close(self->fd);
+		SKIP(return, "filesystem maps the file with %u extents", self->nr);
+	}
+
+	self->ref = calloc(self->nr + NR_SPARE, sizeof(*self->ref));
+	ASSERT_NE(self->ref, NULL);
+	ASSERT_EQ(fiemap_walk(self->fd, 0, FIEMAP_MAX_OFFSET, self->ref,
+			      self->nr + NR_SPARE), self->nr);
+}
+
+FIXTURE_TEARDOWN(fiemap)
+{
+	free(self->ref);
+	close(self->fd);
+}
+
+/* Counting doesn't touch the extent array. */
+TEST_F(fiemap, count)
+{
+	struct fiemap *fm;
+
+	fm = fiemap_alloc(self->page_size, 0);
+	ASSERT_NE(fm, NULL);
+	ASSERT_EQ(fiemap(self->fd, fm, 0, FIEMAP_MAX_OFFSET, 0, 0), 0);
+	ASSERT_EQ(fm->fm_mapped_extents, self->nr);
+}
+
+/* One call with a large array returns what the walk returns. */
+TEST_F(fiemap, large_array)
+{
+	struct fiemap *fm;
+
+	fm = fiemap_alloc(self->page_size, self->nr + NR_SPARE);
+	ASSERT_NE(fm, NULL);
+	ASSERT_EQ(fiemap(self->fd, fm, 0, FIEMAP_MAX_OFFSET, 0,
+			 self->nr + NR_SPARE), 0);
+	ASSERT_EQ(fm->fm_mapped_extents, self->nr);
+	ASSERT_EQ(memcmp(fm->fm_extents, self->ref,
+			 self->nr * sizeof(*self->ref)), 0);
+	ASSERT_TRUE(fm->fm_extents[self->nr - 1].fe_flags & FIEMAP_EXTENT_LAST);
+	for (unsigned int i = 1; i < self->nr; i++)
+		ASSERT_GE(fm->fm_extents[i].fe_logical,
+			  fm->fm_extents[i - 1].fe_logical +
+			  fm->fm_extents[i - 1].fe_length);
+}
+
+/* Every array size up to the number of extents, each ending at the guard page. */
+TEST_F(fiemap, array_sizes)
+{
+	struct fiemap *fm;
+	char *end;
+
+	fm = fiemap_alloc(self->page_size, self->nr);
+	ASSERT_NE(fm, NULL);
+	end = (char *)&fm->fm_extents[self->nr];
+
+	for (unsigned int count = 1; count <= self->nr; count++) {
+		fm = (struct fiemap *)(end - count * sizeof(struct fiemap_extent) -
+				       sizeof(struct fiemap));
+		ASSERT_EQ(fiemap(self->fd, fm, 0, FIEMAP_MAX_OFFSET, 0, count), 0);
+		ASSERT_EQ(fm->fm_mapped_extents, count);
+		ASSERT_EQ(memcmp(fm->fm_extents, self->ref,
+				 count * sizeof(*self->ref)), 0);
+		ASSERT_EQ(!!(fm->fm_extents[count - 1].fe_flags & FIEMAP_EXTENT_LAST),
+			  count == self->nr);
+	}
+}
+
+/* A range that starts and ends inside extents. */
+TEST_F(fiemap, range)
+{
+	struct fiemap_extent *first = &self->ref[self->nr / 10];
+	struct fiemap_extent *last = &self->ref[self->nr - self->nr / 10];
+	__u64 start = first->fe_logical + 1;
+	__u64 length = last->fe_logical + 1 - start;
+	struct fiemap_extent *ref;
+	struct fiemap *fm;
+	int nr;
+
+	ref = calloc(self->nr, sizeof(*ref));
+	ASSERT_NE(ref, NULL);
+	nr = fiemap_walk(self->fd, start, length, ref, self->nr);
+	ASSERT_GT(nr, 1);
+
+	fm = fiemap_alloc(self->page_size, self->nr);
+	ASSERT_NE(fm, NULL);
+	ASSERT_EQ(fiemap(self->fd, fm, start, length, 0, self->nr), 0);
+	ASSERT_EQ(fm->fm_mapped_extents, nr);
+	ASSERT_EQ(memcmp(fm->fm_extents, ref, nr * sizeof(*ref)), 0);
+	free(ref);
+}
+
+/* FIEMAP_FLAG_SYNC is reported back and changes nothing for a clean file. */
+TEST_F(fiemap, sync)
+{
+	struct fiemap *fm;
+
+	fm = fiemap_alloc(self->page_size, self->nr);
+	ASSERT_NE(fm, NULL);
+	ASSERT_EQ(fiemap(self->fd, fm, 0, FIEMAP_MAX_OFFSET, FIEMAP_FLAG_SYNC,
+			 self->nr), 0);
+	ASSERT_EQ(fm->fm_flags, FIEMAP_FLAG_SYNC);
+	ASSERT_EQ(fm->fm_mapped_extents, self->nr);
+	ASSERT_EQ(memcmp(fm->fm_extents, self->ref,
+			 self->nr * sizeof(*self->ref)), 0);
+}
+
+/* The array is shorter than fm_extent_count says. */
+TEST_F(fiemap, short_array)
+{
+	struct fiemap *fm;
+
+	fm = fiemap_alloc(self->page_size, NR_SPARE);
+	ASSERT_NE(fm, NULL);
+	ASSERT_EQ(fiemap(self->fd, fm, 0, FIEMAP_MAX_OFFSET, 0, self->nr), -1);
+	ASSERT_EQ(errno, EFAULT);
+}
+
+/* The array can't be written to. */
+TEST_F(fiemap, readonly_array)
+{
+	struct fiemap *fm;
+
+	fm = fiemap_alloc_readonly(self->page_size, self->nr);
+	ASSERT_NE(fm, NULL);
+	ASSERT_EQ(fiemap(self->fd, fm, 0, FIEMAP_MAX_OFFSET, 0, self->nr), -1);
+	ASSERT_EQ(errno, EFAULT);
+}
+
+/* The array is a mapping of the file that is being mapped. */
+TEST_F(fiemap, array_in_file)
+{
+	size_t len = (self->nr + NR_SPARE) * sizeof(struct fiemap_extent);
+	struct fiemap_extent *extents, *ref;
+	struct fiemap *fm;
+	struct stat st;
+	off_t off;
+	char *buf;
+	int nr;
+
+	/* Append the blocks for the array and drop them from the page cache. */
+	ASSERT_EQ(fstat(self->fd, &st), 0);
+	len = (len + self->page_size - 1) & ~(self->page_size - 1);
+	len += self->page_size;
+	off = (st.st_size + self->page_size - 1) & ~(self->page_size - 1);
+	buf = calloc(1, len);
+	ASSERT_NE(buf, NULL);
+	ASSERT_EQ(pwrite(self->fd, buf, len, off), len);
+	free(buf);
+	ASSERT_EQ(fsync(self->fd), 0);
+	ASSERT_EQ(posix_fadvise(self->fd, off, len, POSIX_FADV_DONTNEED), 0);
+
+	ref = calloc(self->nr + NR_SPARE, sizeof(*ref));
+	ASSERT_NE(ref, NULL);
+	nr = fiemap_walk(self->fd, 0, off, ref, self->nr + NR_SPARE);
+	ASSERT_GT(nr, 1);
+
+	fm = mmap(NULL, len, PROT_READ | PROT_WRITE, MAP_SHARED, self->fd, off);
+	ASSERT_NE(fm, MAP_FAILED);
+	extents = (struct fiemap_extent *)((char *)fm + self->page_size);
+	fm = (struct fiemap *)((char *)extents - sizeof(*fm));
+
+	ASSERT_EQ(fiemap(self->fd, fm, 0, off, 0, self->nr + NR_SPARE), 0);
+	ASSERT_EQ(fm->fm_mapped_extents, nr);
+	ASSERT_EQ(memcmp(extents, ref, nr * sizeof(*ref)), 0);
+	free(ref);
+}
+
+TEST_HARNESS_MAIN

-- 
2.53.0

