Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662357;
	b=KtDlqXBG+BIoRCc6lBVxVkm/T8zKIQmZC4dP7CVAG0AFSPfatqY2DxfJe+zMql4VAzk6
	 +5FsAj0yAvOKXCSnj4MSfns27Tp0WxkLxtYH0Dg2bfQ+oRh1vD10+DYftDW6GsNfQvTBQ
	 VOQ2/aW65WKnSCT/R5BoKkQasMdfDvC/MLnXp6J4qTkwuonIpNq0PLW3U4Fdb5CMP3b6p
	 6Ok3sVS3z34YpI4jpVKG39skKy8KRFna3Knn2mC60qlRH19wGjLldM/KaT7XyrcZDPWpU
	 rYaip2N8Vzbokgx4eC2Uy2YF45SzreZbnNd9pvq4p3FG9iNfP+2wt7+5W0ikfRtNgwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Hm8ctqcjyO0YBU0Xd0/bO1rDge9TK7dzwClJqaQh77w=;
	b=RIrIAoNw/4AcYTgfxc005W/PxvyKYjy4OZqc03xqC5vdFDcqj1mRTU9gwG9sj9qkgawt
	 tvLgHGID8uY7wuWQly1r59Vel6JjhLYu2+xD2eECJcTqZktyw5QCEmlpBVBvJFw1T7c3e
	 riprvydW8dN9HMO74EaZBu2e4gbgHL3L9CX7zIsvqkvQtDfHQujeo9GBrB9coSQeevCnn
	 jfZtZqh+0AoEHSNKvfUX9K61HQYBKPMbRFL1A1VnLkxCNNuyy44hN3ca6DwgAUb6HHSiX
	 vxZfNJ/wL9kk6z/AJIiLkvB0a/qTRrHwEm116wq05WfIkxY+VYUJBOYejZyn484CIQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b="m3IiV/Fh";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8D01606A32F
	for <linux-ext4@vger.kernel.org>; Sat, 19 Dec 2026 06:39:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8D01606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=m3IiV/Fh
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso1404145e9.1
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 22:39:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797662355; x=1798267155; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hm8ctqcjyO0YBU0Xd0/bO1rDge9TK7dzwClJqaQh77w=;
        b=m3IiV/Fh8CCb1B45yw6P7m/B7Osn3GKB3ESf2oNBsUNrJydzu9bYmnHchMrokz1EBv
         PMsupI43LFML9uhtDnspUz3RJS2AMZRAcC1r8Ynr9nINeyO0SXqfReEJSe4c2oxaTG7q
         VhhKBRKc7R23FG/CQF++OrG2SjvSnv58PJ9TjfrzKhiDb6HxpOX3NWPygjq9jOdfm7zO
         9HP9btTD/Ndxje85wwvYjRFFP46t9gV2y7UGfU7cu82/15kYuoLwReCVAYiJRgusLP9x
         q7g3OuOlE9JFFgZPXlYtqHkFcmevNF128oCAl2Bn1c6DEesS9axmmkUNsL8gP7IVFGh1
         QDWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797662355; x=1798267155;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hm8ctqcjyO0YBU0Xd0/bO1rDge9TK7dzwClJqaQh77w=;
        b=c0e3MhleHAeojzB5wvqQSQ7xqQDpZP+GBfDkxai1yq7BceZMkGibUnsHXWgJaNDOEx
         e5oDvx5eB0ykNstkEadY2sXP4GZMMYlY8bgVTHpE5YyfJrlMmF8jXCX+MzVhl9qVli86
         11PXzut3KDZJH3aUXRb0AOfK0bBUIOe3sf5hyBApRrtOcn7x+2f/b6LSxeygUmfkliWt
         K1nRCfUldkEeJvg/u+bdeMk46sr0fPiS1t3zZYDpKqVifRus12GxghlTQb85VJUTJhKW
         qzh2OSMCh+MD3CTJXeGIYII/J9jaluyoo2EARJc3fktKYF4cQeBj1ueXnxi3RC8S7ltZ
         6j7w==
X-Forwarded-Encrypted: i=1; AL+hErG68Plh1pg5u7/9EpssjFODePrIa557DOGkQYpYFUEb92BpDH3qcizHjIKb0Og+UW8A9gaxSD170R75@vger.kernel.org
X-Gm-Message-State: AB4q+uHzkDbuEO5TRJJHZ65P5qMqJAhsoFim3jmMSVyRFIPgRTt2+SQJ
	idtnFxd0ObzNjYeftOn1YVNMcztBkOWjFYIJvc9DcMKfctj0/efJLpoMdZvPkyRszDI=
X-Gm-Gg: AZFdTZdDX/1rgTEdTH5BY+Xv9EcJCb5d8dj1U3E41EFIBY07jrpLbvAth7tOt9rN7xP
	f6CPub4hp62yaKIvADWsm0GnAy5RbUu+dH/TweKhf/RMPpNCMFEvL85FS5fotmpxBb+h5M+tpL/
	TyXu+fYeZ0J5sxgs+eKdYL+CnsXK5bjd+iuBOwyBJ23lFuK3zZkGKQZeMal8+N02XMIZ57XiBll
	EpW7mMxeQYyyFf9g7zIPc7oHCIJWqs5sa4oq/VisZ3kzAOBueQ2mZgpO9BVdTntTvwA38redkHd
	3b4xP/sJ1ifNe/nN3xvAJECg5GqfJF5KxADzGIJBK6VQSbZifmuNAprm58ySxNKtnLeEhcpcP+A
	2jlUdngrVQz8qEZZdKG4JchYv9/LHwGN+f1fSBwwSXrVI5HEk6jRh+nMzQBuYocfh2T/qxpiZ6Y
	TycbEGmZK4t0SGZcN6bnhz2z5brhtJRuOLCHexPe8NI7ZIe0tajPwBZjT91ASR+X/ANDi1z8gTO
	IbgN27TUZg4OQqVNNZ8SFgWtl+9ADO4yRzIn4IHC1JSGZTv2Oej7f/1aOuZW48t/tOnYYidGTED
	E5hZQkWbuNYyjZbhC5JD9c3y/oukAWWg6s/DdtXxlE1oGiORm3M9GJtJ3oZfgZwZ954ujJzktef
	bCqEVu67ebWxZZoC+My90RsluM4UZdrhdTzykjkbdZMpxsJuiDwveL5zH2obH6/ovUPBqSVzSYW
	NSN4q/Bk/dhVeMLfTd5lLZbuWEMwhB8A==
X-Received: by 2002:a05:600c:621b:b0:4bd:92a2:7456 with SMTP id 5b1f17b1804b1-4bdb28d1e20mr7846245e9.32.1797662355023;
        Fri, 18 Dec 2026 22:39:15 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51aadasm5217975ad.57.2026.12.18.22.39.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 22:39:14 -0800 (PST)
Message-ID: <5b0403a9-66a5-4b9c-8d87-3b2b2b69d12e@clyso.com>
Date: Sat, 19 Dec 2026 07:39:08 +0100
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] ceph: return -EPERM on inconsistent encryption
 context in ceph_atomic_open()
To: Chao Yu <chao@kernel.org>, linux-fscrypt@vger.kernel.org,
 Eric Biggers <ebiggers@kernel.org>
Cc: Jaegeuk Kim <jaegeuk@kernel.org>, linux-ext4@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net, linux-mtd@lists.infradead.org,
 ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261218120533.2866891-3-chao@kernel.org>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261218120533.2866891-3-chao@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Chao

On Fri, Dec 18, 2026 at 12:05:34PM +0000, Chao Yu wrote:

 > In ceph_atomic_open(), when fscrypt_has_permitted_context() fails, err is
 > still 0, so jumping to out_req returns 0 without calling finish_open() or
 > finish_no_open().  This triggers the VFS warning
 > "->atomic_open() left file->f_path.dentry unset!" and returns -EIO 
instead
 > of -EPERM.

Reproduced on ceph-client testing (52117d176e39, 7.4.0-rc2, KASAN) with
a vstart cluster.  The child of an encrypted directory got a different
ceph.fscrypt.auth through libcephfs (another master key identifier, an
empty one, a 1-byte one, or an unknown cfa_version), then an uncached
open() from the kernel client.  The same happens with -ENOMEM injected
(failslab) into fscrypt_get_encryption_info() of the child.

Without the patch, every one of these gives:

   ceph: [...]: Inconsistent encryption context (parent ... child ...)
   ceph: ->atomic_open() left file->f_path.dentry unset!
   WARNING: fs/namei.c:4399 at atomic_open+0x32c/0x510

and open() fails with EIO.  The fscrypt.auth cases fail like this for
both a regular file and a directory.

With the patch, open() fails with EPERM and there is no WARNING. There
was no KASAN report in any run.
.

Tested-by: Xiubo Li <xiubo.li@clyso.com>
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
- Xiubo

