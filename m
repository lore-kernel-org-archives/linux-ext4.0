Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355747;
	b=Q7HhTTu6Os3I19CjHy04TfaQEvcoevYZxrtPb8gT+XMD2mgLtljAZh98UK9fgK9B1c/T
	 PF1XzNN7akXTXuxoW+ayOtfFlU5UKVjLfzDUxgobWRzamCA9ZEBYSCopebcf+7BeU/NR1
	 ZdyoAHPKI2sHO+xtOmjn5g5Ft5MfHpqbwGXlqevGVw9jdKXye0eud1qKZwGvZBCNwZK6p
	 4xNkqIdibOsf/+813PfOaYDgIOOLIuCQN8oDp739AxPlnb7fbfESA9lUI6kvWexxLPw2s
	 wn7zTyPaBVCAiCI/YKrNhcHQNYHCMA2B6fM3bubpfk8jFG48qheEBhdZZy30L188JZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s2hat8MsmiQvE09lWJGnAKchVnPr2A7CZqKTNsSQfkg=;
	b=f9qTc45kdnBCVNSZFzjFyLlKlZpzvVlJrzM087aGOCtOXG52gCfjh1CEtobScHSA8Mbt
	 GdhauQ71/nAEHDuh27vewbqI4bR7zgA2QQHWJSqV9wn6DTvXB1f8KTZ6yxYaWBawUsY9V
	 6+kZ2j3PEH9UNwrJnj/0sRZV4gtt2F5Zail/FlWVcUvRgiDOssGiD2grDMd9ZZEzil7Fo
	 AbMO47IuL78gs/KI9nb+vrN9RVMAfauLAx8l4mkwzqHUn7tnKYkrmNKkFzuG6RfebjndY
	 0XO0h5WowxQ1UcV4KAPPMlNYo4I5adAprR5HU8rYORUr2mPb/Kk+oDnRfRT+qCKRUJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YHhrEu1T;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFA91606A31D
	for <linux-ext4@vger.kernel.org>; Tue, 15 Dec 2026 17:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFA91606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YHhrEu1T
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1a2761c69fbso1846036c88.0
        for <linux-ext4@vger.kernel.org>; Tue, 15 Dec 2026 09:29:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797355746; x=1797960546; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s2hat8MsmiQvE09lWJGnAKchVnPr2A7CZqKTNsSQfkg=;
        b=YHhrEu1TleqCw5KMaw+iIYnFpCoM4wqTc8hCwOH4gKRMMWswV4PuGtEb7/4W6vKQEG
         86dvh2A3fqSBJGCVq5ql9rVeEBIzaqxJWbAvJSQ9ArxjbzWRULyQImpLtjXOOK3ARdg+
         BIuyjBxoMh4JRIT5kyf94wBhcWvii0uICBBFryyXUUEcZB/4WNzGPsYzDTu+rRRatBbJ
         4M0i07XxMvluoFYfl6rfTcUXHSjZzvWKR0nKQcziqgYqH8R4eLMob6eOmZFbqygDF1SO
         0PHIOjU3QtDDPCAwDZJoG/oHo2dwR4BiF4CKTo3023eq2Xigaz7lpnFjxhCMV9imihjm
         xA0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797355746; x=1797960546;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s2hat8MsmiQvE09lWJGnAKchVnPr2A7CZqKTNsSQfkg=;
        b=GPvwKV9MVSQh7rCloglr0dh/18Tlub3Uc7AnAlC+FH9xslY4HMpWBJeYkxyqWkCkiT
         7wUrn2ROHyWCXdjN7ZCIVFdnzRed7muoBUZN9fqZoECuuiSkz9+eutdg2IUpchtAEiX+
         j+qpT98o54W7KG+Ob4u5AiPO/1EIUxBmnXlKQAMzEOTZ2bCPGnK5FECecsKdRGrjYeYj
         +Se/KXGuHmKTY9pbKYbFgoTy5tzMwEDWk/e7kELOkRXusSQ3tO71Lo9yfPu33563LJzo
         LmZgzLvcIoIpWuYartzS3JdzWRWHpQ2U2pXTU6Hh2nFD4SH95xCaX+AQsZDWmc2Uu7LI
         Vzkw==
X-Forwarded-Encrypted: i=1; AL+hErHSBrLxKwKOtlb58H5aFhxMe6UeAocgdhKvGYgkBkeCKKYt245MaErvcG2ZRdI/3gyg14liktMH+j+c@vger.kernel.org
X-Gm-Message-State: AB4q+uHugnsW+a9y0HmXvBcEZSNkwRhWlOtiCJykOfo4pGF7awZywkMT
	9zLUi5oUqyLAXA74S8OdXPGXejGZu817uL4Aj2GsLx2WZfYvmNsRBjGx
X-Gm-Gg: AZFdTZcOa3qM00W4evLpf5ss8nIGxN2EO5MX3AUBthZ0do8AfOj9Lj8NbzWfEwHI2qI
	N/gAyhVbgN21YwHTSNr4eLnXw/wB3EbisjJXXbkU0yY/QrYWAanWE6P5YLYSYpRzwjwKEn6DmmX
	lLl3ZQt5XgQa6bM6D0vwLydEc+2Vh7y5uO+b8u8n2eByTk7zdVsdKqzqOQHmB2GULJJLA+Rx0wu
	qFBHL7GeJXdLe7TI7HEFnzluGH4NhNJ4HmMSP9M7DWRdFUwIcuy5MPjgBruHZqp5TZZ62cbVYjE
	pc5VpeDqdC4fZvut+lRyFwvXJkm+X3kwOcBGVKw/8d62X2IouZIkuZmUqJldVjVnM4A9w1/g044
	H0Qd3/TfmcyOzeTRe2weBNqqvZ6s15xeUbjE65owcS3ovxI7zvlf6CP7Gis6/jIyyAmFFaToP3g
	Gz9RzUyEqXOt+lqkwUna76GN4cq3456X5UApxnhZHwHL5K+uc9DTyIw6Apj1aVRd4RhSHCTk9bF
	82BDi81NYC/abQSw+beT8ogokAZvrWkTMQynci5ej8FRUj36CA2M00VgkPamTyDzEJNmJSW9pfr
	f/09qTQQ5CCC5nnxpq1ZD7JmzexF+vBUb/9dtQCCsTRwxeZGL2Q6JUWRfcZOJMifATpCWVsx6y8
	=
X-Received: by 2002:a05:7300:a985:b0:375:50d9:474e with SMTP id 5a478bee46e88-38a407cbaf0mr3593930eec.4.1797355745738;
        Tue, 15 Dec 2026 09:29:05 -0800 (PST)
Received: from DESKTOP-V28CTA4.localdomain ([103.11.62.235])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a51211590sm890021eec.19.2026.12.15.09.28.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:29:05 -0800 (PST)
From: Arbab Haider <arbabhaider649@gmail.com>
To: petr.vanek@e2b.dev
Cc: tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	jack@suse.cz,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	kartikey406@gmail.com,
	diasyzhangqing@gmail.com,
	linux-ext4@vger.kernel.org
Subject: Re: [PATCH v2 0/8] ext4: fix data loss in inline data conversion of regular files
Date: Tue, 15 Dec 2026 22:28:22 +0500
Message-ID: <20261215172821.8087-2-arbabhaider649@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214130526.1892040-1-petr.vanek@e2b.dev>
References: <20261214130526.1892040-1-petr.vanek@e2b.dev>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Petr,

Thanks for calling out the overlap. My local v5 keeps the delalloc
handoff fix separate. The synchronous fix will need to account for
regular files going through ext4_convert_inline_data_to_extent().

In patch 5, what happens if do_journal_get_write_access() fails after
block 0 has been mapped? Patch 3 restores the inline bytes on a
block_write_begin failure, but this later error seems to skip both
rollback and the old orphan/truncate cleanup. Is journal abort
guaranteed on that path?

Ted, Jan, would you prefer the delalloc fix separately and the
synchronous changes rebased on top of Petr's series?

Thanks,
Arbab
