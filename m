Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588997;
	b=vSsgOZo8nADNfPhoWFb17RfR8xwQOCQWU8mDq9WjA+tcTjAXqUErGdx4Ubpsnm6MplBW
	 7W3dknlnG+Cu6633bZqEpePKoK0k+kNrSssLshHZxIf9q9oYkb3PCbLGrn8ngrDxrYhlK
	 yCPHy665K2gVAIonFyx0bdwJx6zDQ0hPkAzyOKy/iqXVw7cSlgvv8+mVfE12/Hr0ePEP/
	 VvjMxLkFijFiMvr7klrlo5zStzc2OgRVBgdx7dPR/xnFcc+T821VPM/8qS3AJQTCRHe3o
	 FDDVLysghHLBBmWvi4mzan0GpxhvJsIXdCupxAo5CQqQcoADqqFdb7ixmst5zamB5BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sQVcGLo5FghjqI7ir2ldXGaoZs9Z/s4Z1qpQYx4Ohzk=;
	b=b4N6NPDpHEmRipmhzLxqMwDOBYfbA9NgEs5qXVnANgexo40HTMpMTxmSl4vpcWhNoE2D
	 DhxYDdE56UUTeWcWbLb+U/6zgGIyuZDb1Jxmw1ZRGVQ2FW3p7mafg3PFp6DgUpH7c35HR
	 glxo2hV9XoxOl3tz5Q5Zsqq29wyEIkLAbpo5xoGh0tKxF075zJtGmTHfuWgY6FkGVJJ2d
	 iOulJs4tlm06O7EzO0mLiwNaot+T6TkeEaXAn8i5coAVJK7XZ6VxaSVEIhXRHqEZNNjYN
	 NxeQURJgEAN2LXH4mAOh3XqLo7A7wDvK2t2zTvZr0V7k8xxKVWqylgi4eivi775Q30g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rW3Is8Yd;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEC7F606A332
	for <exfat@lists.linux.dev>; Fri, 18 Dec 2026 10:16:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEC7F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rW3Is8Yd
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f560026eb6so1403605ad.1
        for <exfat@lists.linux.dev>; Fri, 18 Dec 2026 02:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588996; x=1798193796; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sQVcGLo5FghjqI7ir2ldXGaoZs9Z/s4Z1qpQYx4Ohzk=;
        b=rW3Is8YdVNqoJ46+nnYyUIFmdjDoFxHUgwW0kGtaBMTlX0Y1aZ+6yV2ZCfNb7qmqNC
         WL8PyN37A3DLXOzN2tsa1Tt5UZxZHhwaBn0dw+tnDMkjPaq/UVpLqhBQC4XRBNiY1J0c
         NvpDpyeMOl2qWm22JVi4he2VQvmKeURf0lMiLOVz45N9bikrVU1eb1Tms41PIPhpcCw+
         +TI9wuLS/Bc8u+YYgbO5fvORcE6X6wm1W1KsMp9tnsB6GajQhvkbNr3vI4qItJ9oFN0c
         +KS/r6u7OjRUix6QCzb4vvuQUHnvdV9LooF8/hvYGeR4T9THs61WfwkntUSKKsdxm6Q2
         DW2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588996; x=1798193796;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sQVcGLo5FghjqI7ir2ldXGaoZs9Z/s4Z1qpQYx4Ohzk=;
        b=mYEs28L7v8hxZRkDsSwQv9kn61kRIGKCUqXGHWDe1S3bll6lvN/tumDi24LvJ3s0OR
         yOnMxG6X/HlnCML3ykcDu5yJNSDrotK9YzzrUgHQ4v/c0pbNDl+0v/U4J/JWkDJTD1sd
         uzXrNZ1nyucNCHct9cuoVLJYJ9ZI1MfOj/hU0DhsrbmLOgcqeZ4KlJlBBc+d+HEctEyu
         Y3bft5cDfdg99p9wrZFlpy7A8jl6GdQcNyWjj957yDxd9QD91LaKPNW1Vqc/LmvxQw9M
         JZO0BKptRP7/x/75xHMzEu7M8V0bVlqhvghQcxDdBxMPblqOYxfpdvVXTnvhNKdZxPAK
         wAsg==
X-Forwarded-Encrypted: i=1; AL+hErEzD7U9ylrLRIaXfpxE732zVUI4C2BGXkxQci2DKINfUdhWkvBfMuHFd/1QpTU59fv/c682Kg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHCYsqlht/l9KHATbzvR9nsUQFfVSRB2KvqIUk8/02bBaGMIuI7
	zPmYngK44lHFccFvGjdU1mCwI5CqrCHejCx2ZS9fPt3SXhtic3Fj5Y5v
X-Gm-Gg: AZFdTZc7Uj1GImYGWHj/UxdS5kQR+vrT8l7rQArNvyuukkmRcciuPd6nn+Jg+6Z7V/a
	Xf3b7L4tXGNjs8Pd7xBlYAzEsYYCopPnGkq6RSvQF6PxbufJExS8h2TpObm9BagkrxTZyvzsLwi
	fSf0O9flGmVsAZh2l5W6b1FESvHWv6vVZSsAYS4mMRwM8Ah7Z+kdr4yipyWChcBd+M34uqZKEkx
	aaEeCFvV93idpPSY4/zADpBUrHUBu5mJDr8iXPjNUqtkjyS9vfOSCSfNvJlSvhSbFCgGz49HFaq
	zgJ25I0I2FgivXKTotS14nnYC0bMGnoi+fTlNEELRRXaFboDvBiX5btbiKFidxGHx5p7JILAfSV
	6LmnKFgRlYnLBMtihIvllgsOQE26qJ3zLkJS80XCvZrrIsPqux4Vdw3zT1/EihkRLWD6Cu2HwE9
	UXl0A/ZsOg1yQ5CZLgHac1FdQ9H0kwcXG8+VfLEv6qPa5TLizl20Gd6cPz20YwJZV6oNgPY7Fna
	yHAjk8LDcZhV0lFMukUli/SifMt9FMvzhG0LSmQVSKEFWx4eJO+JWlVxGZlOdbZfkuTY5RkfRV6
	w4RQyJsQY2nwF7qAY2e4VLcBqNc5EFP6fvK+OPMSqqcRbXBuPKS2Y6CcBKB5bSmLTpopaglkmSy
	MUyznLJ81adSpp3HtA92KFcuoxRW5n+RE5Vii
X-Received: by 2002:a17:90b:590f:b0:3ae:629:ca12 with SMTP id 98e67ed59e1d1-3b96fe7c6e5mr6702401a91.3.1797588996138;
        Fri, 18 Dec 2026 02:16:36 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:35 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>
Cc: Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	David Sterba <dsterba@suse.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	Dave Kleikamp <shaggy@kernel.org>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	linux-fsdevel@vger.kernel.org,
	exfat@lists.linux.dev,
	linux-ext4@vger.kernel.org,
	jfs-discussion@lists.sourceforge.net,
	linux-nilfs@vger.kernel.org,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 07/11] hfsplus: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:11:58 +0800
Message-ID: <20261218101202.241119-8-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218101202.241119-1-zwwe1f@gmail.com>
References: <20261218101202.241119-1-zwwe1f@gmail.com>
X-Mailing-List: exfat@lists.linux.dev
List-Id: <exfat.lists.linux.dev>
List-Post: <mailto:exfat@lists.linux.dev>
List-Help: <mailto:exfat+help@lists.linux.dev>
List-Subscribe: <mailto:exfat+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:exfat+unsubscribe@lists.linux.dev>
List-Owner: <mailto:exfat+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

hfsplus does direct I/O with __blockdev_direct_IO() to the block device it
is mounted on.  Report the alignment that needs with
generic_fill_statx_dioalign(): the logical block size of the device, for
memory and for file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/hfsplus/inode.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/hfsplus/inode.c b/fs/hfsplus/inode.c
index aed0866499b2..13837b4cb7ef 100644
--- a/fs/hfsplus/inode.c
+++ b/fs/hfsplus/inode.c
@@ -358,6 +358,7 @@ int hfsplus_getattr(const struct mnt_idmap *idmap, const struct path *path,
 				 STATX_ATTR_NODUMP;
 
 	generic_fillattr(&nop_mnt_idmap, request_mask, inode, stat);
+	generic_fill_statx_dioalign(inode, stat, request_mask);
 	return 0;
 }
 
-- 
2.53.0

