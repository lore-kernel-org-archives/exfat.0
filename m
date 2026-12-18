Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588971;
	b=JBLjHBqjPv+Upmm91qmGLog+ZOmmbgeIr2IwA0kUnPxoJiQlEYLYSjKpuVFcWkwXkn5n
	 BC4jkUYfFnPKj4b0ongZthk9UYEoYOFT80zK/0pMNtMlndptqSVswr5n7qZMaIf8jrXMv
	 jz8bMZH29YKsvPojtmnH4FIXZkW/aNz3VpR2WLJgoeBwwNeraiaDzlY2lkSa1TmcCZ8GW
	 DDRyYUbbBBZauc/6l7bFutyIAwvOkXsZ6ZHwhjRU3kg6mRWVfZPlj9+DuaJD/jmQuNfOK
	 axwg/B5xC8Tfd/lA/gSg9ucKI3aTaOXqwu4K/xCEPdfdzNenoruXeMUZ34s3d/53s9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QSXI+Qip6OeT4y6YYwMLOYtNtJv1LBxeSuMySUAoHCI=;
	b=UwEy4O25aANsYrZAKnTi9Y19qn0FoEsVi7kjbWPhJ90E8WefhJE6sD/3eBJwOMAfqGCf
	 hEFJJgKu9fBHHOl2V4TaKkr6tZqsKarNLC3Xk5SjJ951yG+TH4xPHu/3E5afJVMc7PlNb
	 YeYQlH0d3W2Ur6scdNQdXv06RUULe4VPfCAHs1SEG6uZwFZyzm50yaGHM+jPEDK+DZCSj
	 EaH2YXAYKe5IFwY9AWkH/BO5NnmcgW6H2bPQXBqCB9qxe70lzkWHnZnSKYVIrfZQLnd4L
	 +C9Rl9VpUCRhr1A6CGcHvxB1SBDYoWzpRdSSHI+W3ySOT7dsyl+tVJmdicmOb/limqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rc2dq6nu;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C46A8606A334
	for <exfat@lists.linux.dev>; Fri, 18 Dec 2026 10:16:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C46A8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rc2dq6nu
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b959916493so219050a91.1
        for <exfat@lists.linux.dev>; Fri, 18 Dec 2026 02:16:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588970; x=1798193770; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QSXI+Qip6OeT4y6YYwMLOYtNtJv1LBxeSuMySUAoHCI=;
        b=Rc2dq6nujIee5EvlWMHWAPkBxkxfF8DnxShGwkZveJZuq5MztkyjegVIfa+N3+ZziX
         dothJPGslF17YQRbQnMr8be9XnxIr0JqZP6ppYQaPTK5maAPvkhtYA0D79qv3m0e3NJt
         tP4NOlu/1lxbieFfhQQcTbn7xLrX49Y1lYhkCIJrynmFvs/R3w0CvYLDbwNVkvPeNvo4
         a1GbJP7d2t3amZULQ7/0c4GqIVrl20ynA2cYnBvL9uQQZjQRaH4yZiixsk8haFFpmg/Y
         Bs1+A/1KNRTrq1S493OdiCbgMdWotbZbHDSDMgSLd64FSA4vV/gMeDsOE7zZU8dKlKyO
         xsfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588970; x=1798193770;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QSXI+Qip6OeT4y6YYwMLOYtNtJv1LBxeSuMySUAoHCI=;
        b=XIonUU17nJBDtDmKAVwfdJG2yUE5jsEab5SMjOo/67f3So+AeqhBqHAeWH6sqmxH/E
         bbQehj7hSP6NMeBjABb9laz+VjyFqsBkLpbHTevQAZP5Wj+2b00xCc9PEVe2cQTTuIBY
         Tax5s7D33TTq2hb8dq/tiPKzmK2r+fNokshIl/mJINY911B+vXSDOBEzw68xt/oRQeFQ
         26J0O34xYZSinGmPvmj5NDaKvVGFeXmYCv3MN0LGxrWMDX9MBwX8Abxs5LKIckRAnILE
         pb6D/TMtgVnKs2czi+yjsiSJsv6k3uzgmMzpLZ2LYIcnUd+RfjY2VBMBFCKg/vTsH6Ia
         uJnw==
X-Forwarded-Encrypted: i=1; AL+hErFn3MPNirvU7Qt88fWqOAaSh36aPr5xKbRllNq6GKjLHPOecS6QkwCJ16BtnXXuE5qQBa/isw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGWdd/GnVHodNykS9aHVEQyXtx6A4sIW6012ff4m5B26AtV5nH0
	3dZlQZwtROhNjK7t4BFlrSryTYJe+eGq4Y108dfbwI6w7Y5AKr4M2vDP
X-Gm-Gg: AZFdTZcf7mH34EtQz/QWli1TxZ/S94gmdrEMX9CRZ8ro8wbps5v3EDLJ82gzCkj+b9U
	wbOzxLF8qz+lPpjJUHzFtGcuD+vyum0jwyRWkv4VZrcixu69HgSEqGss+DojefF4PySRPBnQrOg
	WmaA9Iv6CXIfq4HdR4pusbbf5PpuuSx1TlqwazmwtbCpEEG8UP8sGFJay6Ylx9ZUYCf7q1EPNZ1
	x6DtGXfoCh5mayGBLV8Q8XcNMB+f8M6uG7D1CxUI+eNVC5RqAmNMglA/6BvLDg1YNyygKaHdcLa
	j1FByoL/5pejizTKFD0hkh3vbBohB67Q5PGkreY7vCKVzkEa0w19fEKOvUUJ7Plwn4ntxhUcQ+r
	PAyMni/TPZqL/4e/TziuupJv+WeL5nqPOb2jhlh6bwNR929Z7ptNOlvqJmKz0tQcWZ7wlHzUaVL
	Yf3sRhl1KVeT9ZsrHHzBPXRLpOZdMjXAxjnSGIn3Dia2Zwvc3MtCCeKNZEHec/hdMDXHEgL+XSu
	GkrwW+zsJ5H+zLgYbl7Tb97pd/e/fZN1H0faQPEp9FV2nU+gM0mBk2RSpr6X/S4qJxjxkt0AYYS
	4cHD1RFR4HAmOo29pTZjmCCEM73qCEO3Wjhl1J4jA8F3jj9475h6cUE1TM/5GK6ngDSf3iirzld
	9Rkb1LS478KVmqQwCJep4PaLR1bBJ4Dz9Yh3Zwmwv7olbZAMLauXI5FkWmA==
X-Received: by 2002:a17:90b:4a50:b0:3b3:cb03:8740 with SMTP id 98e67ed59e1d1-3b96ffe48e7mr5939307a91.5.1797588970036;
        Fri, 18 Dec 2026 02:16:10 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:09 -0800 (PST)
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
Subject: [PATCH 04/11] ext2: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:11:55 +0800
Message-ID: <20261218101202.241119-5-zwwe1f@gmail.com>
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

ext2 does direct I/O with iomap to the block device it is mounted on.
Report the alignment that needs with generic_fill_statx_dioalign(): the
DMA alignment of the device for memory, and its logical block size for
file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/ext2/inode.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/ext2/inode.c b/fs/ext2/inode.c
index 9a5416fcd8ab..7db0d4f90837 100644
--- a/fs/ext2/inode.c
+++ b/fs/ext2/inode.c
@@ -1628,6 +1628,7 @@ int ext2_getattr(const struct mnt_idmap *idmap, const struct path *path,
 			STATX_ATTR_NODUMP);
 
 	generic_fillattr(&nop_mnt_idmap, request_mask, inode, stat);
+	generic_fill_statx_dioalign(inode, stat, request_mask);
 	return 0;
 }
 
-- 
2.53.0

