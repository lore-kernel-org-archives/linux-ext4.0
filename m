Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044958;
	b=u/DyhD6Ct6Q0pg5A1MAc0yr7jF1cNcbes6xl+4Fu//hM/BhvK9Fezn6NkHdL/mJLam8K
	 QaueFUN10iAdafe3WDhX2TXFxEUALmI0j0ZnSaGdcpj+bXJz7S5aId+ifN5XiCkvOkQVM
	 14kLgNugmD00By21ma6MZ9YOjNoQG33+FnpnaTX+GgGywbbz647ZWiZXISBm2GxnYVpfw
	 aVJq0LfO1MYPrKhS7wLNxQivWUV+mW00QGyK1zfkcfsKgX2CCKlx/S1VBKVxFO561IaB3
	 /+ekXI55sjzcJPI2XZbZSMUgcqd/K+bzhggOWVfRoA6PqGzSCz/Q3OJAmB6OCkSFcKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044958;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Yd1CT0FXG2GmEqkhDz3TSalQuAjdQpz2rJDWPdVUQaw=;
	b=RarpNjP3nixH+oMJofelMcKqRBrScw8nkQWUMkBE1981brx3xtuQqzoHVNbFanUFu4RN
	 zvri+sL3qxWBm8A35D1qPurCCw/KZunZ9CAN0RPY1Cpsc9vkh7ORuvkf8f28daqpxTffb
	 mAsktWL2eeVXTuQE6q6Q6KiJzPOI+NDWfYxRZ/RSpo6UgmadpL8YLSDFIW884lagZcS0n
	 FD0D3OUZp87kuVIJJzdxQvOYrVN6tTLpi23InIDBw3URgEo5mclH7bzZG4R584QAPrE4y
	 te7pucZgw3+7fX5aCVyRMBSn5/tczIPsqG30gURDhxNrJx3CCbcgtQaCkI0OENSOYpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EBsPWFlJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90FE8606A33C;
	Mon, 30 Nov 2026 13:22:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EBsPWFlJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 127A01F00923;
	Mon, 30 Nov 2026 13:22:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796044958;
	bh=Yd1CT0FXG2GmEqkhDz3TSalQuAjdQpz2rJDWPdVUQaw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=EBsPWFlJo31qtgIV84mesXNp76bReIQz7VGUCXsgiKcUhkqhTAL7ivq33FNqLOTPS
	 I0Rqw+CCG+wZ2DWmp+qzaPhDvdjwZKEO+ePZ0oaSta5NAndriZ6byNKn43QehV6R45
	 f9603DkiSRzWFWQUd4bG3DwCzqs5rCnO38FmynXLq3WoMPdeTbibFspeO7b5FSbEIX
	 E5zd9znD/EbFcSMC9R+DjPFgmPZ4dnDmobuMistCpN8mJMQGROfH7b++Z7jTANHAmK
	 rKj6bNlm6iFC+3CuuPyvx6lF4d86hhnQoFhoiryzIMLrOo0e746l4dY9OR7Vbhf6rs
	 GTR/kFvxKSGKg==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 30 Nov 2026 14:22:13 +0100
Subject: [PATCH 1/4] ext4: don't lose the result of ext4_ext_migrate()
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
Message-Id: <20261130-work-ext4-setflags_migrate-v1-1-80f1875cfadc@kernel.org>
References: <20261130-work-ext4-setflags_migrate-v1-0-80f1875cfadc@kernel.org>
In-Reply-To: <20261130-work-ext4-setflags_migrate-v1-0-80f1875cfadc@kernel.org>
To: Theodore Ts'o <tytso@mit.edu>, Jan Kara <jack@suse.cz>, 
 linux-ext4@vger.kernel.org
Cc: linux-fsdevel@vger.kernel.org, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-04696
X-Developer-Signature: v=1; a=openpgp-sha256; l=1675; i=brauner@kernel.org;
 h=from:subject:message-id; bh=AxBczpBA3LnXGt5sq3LGh4Mh7KsmDJNNwmR5KXUZT6A=;
 b=owGbwMvMwCU28Zj0gdSKO4sYT6slMWTzVkzJTvoV3VRs/zWh8smuixOkH3gLeZ60S99z3UfKZ
 s69RJGJHaUsDGJcDLJiiiwO7Sbhcst5KjYbZWrAzGFlAhnCwMUpABMRu8jw3zlg4nXJzMzXRnfZ
 781/L/P98IoLuiWSs8/fYZ5ZIqU9+zwjw6HHlXsjq/46nJoyPdrdVW9ta7lfp/MjxUPb5DQm/tT
 PYQMA
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Since commit a413036791d0 ("ext4: Provide function to handle transaction
restarts") ext4_ext_migrate() overwrites its result with the return
value of the final ext4_journal_ensure_credits(). So if building the
extent tree fails, e.g., with ENOSPC, or ext4_ext_swap_inode_data()
returns EAGAIN because a block got allocated in the meantime, we report
success and the inode stays block mapped. And if the handle had to be
restarted we return 1 to FS_IOC_SETFLAGS and EXT4_IOC_MIGRATE.

Keep the result of the migration and only return the error of the
credit check if nothing else failed.

Fixes: a413036791d0 ("ext4: Provide function to handle transaction restarts")
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/ext4/migrate.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/fs/ext4/migrate.c b/fs/ext4/migrate.c
index 09931d3ba2c6a..be48456fa76f3 100644
--- a/fs/ext4/migrate.c
+++ b/fs/ext4/migrate.c
@@ -410,7 +410,7 @@ static int free_ext_block(handle_t *handle, struct inode *inode)
 int ext4_ext_migrate(struct inode *inode)
 {
 	handle_t *handle;
-	int retval = 0, i;
+	int retval = 0, err, i;
 	__le32 *i_data;
 	struct ext4_inode_info *ei;
 	struct inode *tmp_inode = NULL;
@@ -567,9 +567,12 @@ int ext4_ext_migrate(struct inode *inode)
 	}
 
 	/* We mark the tmp_inode dirty via ext4_ext_tree_init. */
-	retval = ext4_journal_ensure_credits(handle, 1, 0);
-	if (retval < 0)
+	err = ext4_journal_ensure_credits(handle, 1, 0);
+	if (err < 0) {
+		if (!retval)
+			retval = err;
 		goto out_stop;
+	}
 	/*
 	 * Mark the tmp_inode as of size zero
 	 */

-- 
2.53.0

