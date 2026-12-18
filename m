Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589015;
	b=Q3nhF0E1vDR11djzkg87KNOf3k2C5T4IKlaAI1+3XXWWhRu061vZ856498HV9e9pLkLU
	 VXtegIXCvFJ06iJat4DOpxOwtoq8KpbYAvrlzrWGiFqdc3Phoe8aHT8K3jjG+y/3kN9s3
	 d32/EFwIzCs51rAXW6/XPI4tOTiU39CVyH1cNV2yI4EYrEh87qBJNDXSHTz3U+ECiz3ju
	 v9rCvK57cNVabbB7LaKzbqZFnsVEe0Y2itmTcunUOR0ROT72rnSpy2Xtf1FPrg+Knl+4+
	 nV8zlLDAzmErdx+DMkXrXLt3pjKyUe0Z2cqkBhP0fon76JBCpPpZqf3qNwzI62/xJRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=esZgHOATCGSMguiXdPR0PXEFGKl3aX9HuyerVsIlp84=;
	b=MmVRuFtTW9/CdcscBlS/5jB/5IRo0kod9GKHHhdlHDAO+99VowLWvOvzKP7OX240SyPa
	 k47pM0BFE3+EJTOjtclTnMtmPSeLM4Ii0jkoEXfYhMtfPRFM+frYEQtoi4x7sbsj0sSu+
	 Nv/5yloK3zazTUHv7V4MYtsW0gG8ILFqzltrh9DhDSONfrBvpAPmbF+t61dCutB9+IX+v
	 ol3by3yE3KakgSVpNh1ZllqxLbrCG8yZYk/WKGkcqZ9WwSqTqOwVK9irRUxm4NKzR3L7Q
	 ytMDvIrbPuhFQgnpd9lmHsqF3XCoxflfGX9IGN+ukf/plnaUxdTLSQF+VsMSNR6E4pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f+hVJ+te;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90039606A68F
	for <exfat@lists.linux.dev>; Fri, 18 Dec 2026 10:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90039606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f+hVJ+te
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce1aea1b463so163195a12.1
        for <exfat@lists.linux.dev>; Fri, 18 Dec 2026 02:16:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797589015; x=1798193815; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=esZgHOATCGSMguiXdPR0PXEFGKl3aX9HuyerVsIlp84=;
        b=f+hVJ+teVHZHqTvunrw7ttZWUBn48kPRbHTrL5NKPZIUWMVPdfEkch1TUjydYNoogX
         TugSuPK9YxCaVPZHE6BygHwx7WTK9mGY9UcfBI6mlOsigvhxnEwPHEwItGzEYAEoLnp8
         wf8SrVyIVZ05xdSO84hUgt3LWEvZPR3PHLC1SomQahcYSD+/C0g2HI6OnQkmL3D4bT2e
         VKnUAjDcu61HHhzGqRm+UeAT5Vc3Q7ACf8Q2lmffO7VA/pj+wHXyHw8HpzgpiPpMymdD
         7a14TZcukQMG+HvlBzms+40cW2J/x2ahNR990cnXUQIerPw527H1y8btZXhVyOcUlYXJ
         pHBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589015; x=1798193815;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=esZgHOATCGSMguiXdPR0PXEFGKl3aX9HuyerVsIlp84=;
        b=RB2EUcEB9O8foaV8EJ1Lu7Pd41hUYgfkh1kuy67ELP18Px6j69PyP9aZBIqErYMeU8
         zD9iBybYEWny+iET4HpEjjUWAd0WWISDReLyKsTFUsuw/eIKHrkAA9eyw21FqmS9Hvit
         RacNGLMbp8JQDVUG3Y1LUlI+gqO2Aoks/rtyHYZrXvWduZmskWUZdBuT8w0MDm0IKjen
         W0RkvN3oGIq9pDdvuu2uwmuhg0XSuDeOwMfA7DC6SC+g1GsRpPmXbevdF4cAu3Az5xNL
         inBKk8xc/EvJctiKJUKRE+UptbMKhCSZ2RMn5EVY+ExpYplj1hnvX+zzmlAw8cHY0qxa
         0/7w==
X-Forwarded-Encrypted: i=1; AL+hErFnCBpSuT4ODnjHCfCrZYPLEWHwllVd3sxo+kDHDI+I22iQnvmS/zoSFvWf8nc5AnZzgFTWNQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGDpzN+AHxE+PtU91jUxKowxcHRVruEnMuQ0wXGJ5je3QjuxUT7
	Qax8gtrVZwKzFwqTvfzd74XRRsC69yxI8Zaw8gfxlT9YbwbtQvPKgLZU
X-Gm-Gg: AZFdTZfKbbtShY+4aZiQ0U4O6jhXxzpOMoRpsMAnmjX+Tov+GoAwrU7CilmpXC70v3O
	JYjT7XjxpYIo2l/SIfhri2niNYS0jiyiR/RRJmjOAAHchyyug5vbYCSeAWpCXyTwzu/6CpeKEkO
	/FvNlZ0dz1LsrF0mfInXnl8i4I7fARjer0ueic53f9k3ZDXOqnNuwlobocaQIcurnz0sNTThgwn
	AgT6BiD3yonvmwkFA+//ZZ6l3HIihsXQBG20sZgjNDuV/Edd2R2Q6GCzAJAf80hBoj+d6x9/g7L
	GRMKukViqTbqFFlpCvgiSnKCXgoxnAfeTudEqdrLhiI77ZAsXVlca73A83/Qr2BNE1okzKwE1WM
	9nH3n4Ip+rvjLqD0gaSRvcWYFJJzXJUK03qxGIwA34JP/cUoaiKnwPieLax/cokvG/CMJui3Bf3
	meCDmbGeP5ve5Coxl8NhF6zS5R43YmxgSZ3hjs0sKmhgPlnf3p8ASSIs5HuJ1p5F30N7opFf08A
	UmDsye7epH3h/iJw9JUwZvwU62RmDdjqzrIS3x/Q9clhdBh+CcrUHRq9/YM98qLInVjySvLM/dl
	pZYu6tVnO3jIa5H/9AELBky4uSrOygUNHUdylWyNRMIARy2QDHkTKN1htaNfu6r4A7CsQ+WSssW
	pZ6AL37zpfhK5TN8mHPbFKlwXzl+zZswMHWKs
X-Received: by 2002:a17:90b:5291:b0:3b4:22d:e072 with SMTP id 98e67ed59e1d1-3b96ffe6a65mr7021625a91.5.1797589014890;
        Fri, 18 Dec 2026 02:16:54 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:54 -0800 (PST)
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
Subject: [PATCH 10/11] ntfs3: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:12:01 +0800
Message-ID: <20261218101202.241119-11-zwwe1f@gmail.com>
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

ntfs3 does direct I/O only when the file offset, the memory and the
lengths are aligned to ntfs_dio_alignment(), and turns other direct I/O
into buffered I/O.  ntfs_dio_alignment() is the larger of the sector
size in the boot sector and the logical block size of the device, or 0
for a resident file without delayed allocation.  Report it in
ntfs_getattr(), for memory at least the DMA alignment of the device,
which iomap_dio_rw() checks as well.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/ntfs3/file.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index f72e8483a833..5e6200b10baf 100644
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -297,6 +297,23 @@ int ntfs_getattr(const struct mnt_idmap *idmap, const struct path *path,
 	stat->attributes_mask |= STATX_ATTR_COMPRESSED | STATX_ATTR_ENCRYPTED |
 				 STATX_ATTR_IMMUTABLE | STATX_ATTR_APPEND;
 
+	/*
+	 * Direct I/O that ntfs_should_use_dio() turns down goes through the
+	 * page cache, so report the alignment it checks, 0 if it turns down all.
+	 */
+	if ((request_mask & STATX_DIOALIGN) && S_ISREG(inode->i_mode)) {
+		u32 align = ntfs_dio_alignment(inode);
+
+		stat->result_mask |= STATX_DIOALIGN;
+		if (align) {
+			struct block_device *bdev = inode->i_sb->s_bdev;
+
+			stat->dio_mem_align = max(align,
+						  bdev_dma_alignment(bdev) + 1);
+			stat->dio_offset_align = align;
+		}
+	}
+
 	generic_fillattr(idmap, request_mask, inode, stat);
 
 	return 0;
-- 
2.53.0

