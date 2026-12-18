Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588964;
	b=eGTIqRipmkUTc9B6GInXjfTqWdRbDar3xeKFwXzWG+CbmAXmMEc5CqGkj7+NMd9U4DXm
	 hTbckcmBQbhhrscl8imQmGo6LdN5RRMZzhQpyI1FstHJlDPcjWqL23kQyt4RvRLIR53zI
	 raGQE9R/9hqACsQljFI/0zP0q5WhiCTIGDt3mx/Dlaqndhgvs5S6oOg28WhwpyeW1ZYqp
	 1R0sUZ/oHDsQsOk+gsjIcoju4/mgNaWtEzXbPrgCMsyCj3tRFpFf9ZPtpa/COn4pKJuwf
	 SDPAck7JCkAodiNdWwV79dzi1wL30QVbB5TueQknHeu0fmoLQPtOHnj0DdBxWiiPHxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DgivRFIKxmSTVl/rSyuATqjK4D4jKpB9kC9TcM1fUL8=;
	b=oIGvXLQFyaphJw57RbOt05mv0Bv9k32hMmVrt7f9QRcam7corR+G5TxBszWk2yFfdsMJ
	 gjymi2X+pGmXqgwjFzRFI2MNpP1O60LxBhXaUIe+3EbhDHwDgfTLiblOX97FWZZfx7ntC
	 +Pl4NZoWpNSxt16nVssjDoE9do4nXN/Dmap/TvIoEx0lwfrX5Ff2YDTidG2PYAdTUOGt9
	 OjUcq4NzvVzdIjWBjQLqtfDcPVf38vRzZQ69a8A69Obfz/Qpj2PhVbP/DQov6kznj7vYZ
	 Tos3XO37VrM0fcjEi2BIsvMgkiW6v59qEQTi7aXhmR6kIzGQFEhJ7EJA62sHga/Lw0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p3wMlVLQ;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EB87606A334
	for <exfat@lists.linux.dev>; Fri, 18 Dec 2026 10:16:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EB87606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p3wMlVLQ
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f5147ff0f0so2534345ad.0
        for <exfat@lists.linux.dev>; Fri, 18 Dec 2026 02:16:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588963; x=1798193763; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DgivRFIKxmSTVl/rSyuATqjK4D4jKpB9kC9TcM1fUL8=;
        b=p3wMlVLQ7tPU9lDK5v0nP1LjVTBsINfr5ThBAu1pgjIUDzVsQYTul37qGhzakyHoKQ
         LrrBbvvHk3A+1UAAmFt2aCkSX15u97fWxnjN/8vV2O0aIfwmOt9U61YOaAmfLIG1Rgg9
         vb4yuv3fcZgLAusI4CSjHirVwO5j/+WSfWzBB3nBfpiv4pJm4T2ejMtJL7iysvnYjwuW
         041AfGCIMgWSuxhe442rzDNlJk0Rt5dNVsl6H/tP9jbADHxBEh8iTBpccoD1Hb9p2Z3n
         SWCxoZ+ZavRBN2oxEVALAJJwFw2gEqAHC76o0nSSJMhA3EBNw+bbXk17T7hOgNbzCauo
         m/tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588963; x=1798193763;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DgivRFIKxmSTVl/rSyuATqjK4D4jKpB9kC9TcM1fUL8=;
        b=GSdTllqHNVM/Gt9RJXPFXzaV8P2fNRfog3SciWYjv17CdylTC9DeRSr/7DJgw5XgdD
         Kw1setdLdGpzBK4n8PWQegOy0joDenrmjMDPpm1UzOpMVKLBMYr7+ghEpE5ZkTvHF7T3
         JPoGVGxiPdS58dFOp09hP9xCpBwSEjEEsG2zhFNIqatWNoE7MTS9+l06UHyjxKyLc5Tl
         XA/G2ishoAFy2c22LVZqMfPbiIowDlxcNIdGLLxhH1B1ClmqfPyS62OfGeAtMZ80ssWK
         Jhe/JJfyI147xz92dW4p8hMxThG7cQnLlHvOpx6eTuyzAuKvfyqVNlwuDE6W1yGSCqSn
         FcLg==
X-Forwarded-Encrypted: i=1; AL+hErGHh2phXB+2Zh2yT7YHGnXLsNC7YQLF0rSKpwuYYhNSbUw/TyMdN3BKgE1P2X8VfYH9cEkqjQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEIAYy1pqKAv74rcsDRsFyM7UzwVxFxyq/8W4r2qoq3Eb2Yn23Q
	exWyKFBLrUzG5RYrdMH1POB2YlVxPDYUX2+ahz51QjdPw4gvB9yFOQRR
X-Gm-Gg: AZFdTZf0RTh1wBLot4eIHMq3vUznLzISwjejonOhMh2yOWDK///evplhfvOj4Oy6glk
	cPL6G59T3KmbOx3gsHOiD2F9cpy4NbW//PrXcJDcQV6TE0OiGLBqAe+VlPNWNWinKIjQtNK93Cu
	BqI8CxRynsfUTMt35GRl2Pr1Tj7E+iSeEanAt0DmeJJBr1HVHNVI91rYqSKwQ0tD4f+Nkv0ll6J
	cPFi7x+lrng1+OCpvyV3z9yjwRA/tNWvM2/2t9TSdtbtY+6NVE8/mT4OY2HtxHLEk2I7Fa6fn21
	We2zhJ5/g5+Texri16kaxmLMRNlZmu3PYwE7ubOhuwNYli1xQmsajrqnQfbLROdnB718eUy1yA7
	+quqejItMFmR9L/A+88VZB7UeEacN9YX6QaTh9APrv+zcVSOx9R9M8+IJ1MSm/l/x8dexw51ran
	O+dwHJJM1FXMZ/O9UcHRdxuP+NoALKSp+ivStVjVopOubpGykdCda08crz+BS+FgtOgHJcbG8mQ
	pORRxQOE4v5PSjFmXdUU3mblactjl95aKGiTZkDCVWkBNY7e637yfp8gwjCUzdsQ/ZwkRtZqwj4
	dD8Bqn+neBDHHydPE6AMEDijSUIQcJt87QMLrbL7pSXAUA3yAbjjV0gCgg71iLdAV5Vz6yAGUp/
	LzCa/ULM5siCItzRplwIydBM1kefhp7j9GhFU
X-Received: by 2002:a17:90b:3b45:b0:3ac:9c37:9422 with SMTP id 98e67ed59e1d1-3b96f5b0d0amr6806287a91.2.1797588962879;
        Fri, 18 Dec 2026 02:16:02 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.15.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:02 -0800 (PST)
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
Subject: [PATCH 03/11] exfat: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:11:54 +0800
Message-ID: <20261218101202.241119-4-zwwe1f@gmail.com>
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

exfat does direct I/O with iomap to the block device it is mounted on.
Report the alignment that needs with generic_fill_statx_dioalign(): the
DMA alignment of the device for memory, and its logical block size for
file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/exfat/file.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/exfat/file.c b/fs/exfat/file.c
index 435bbef288b8..cc6baba4fc2f 100644
--- a/fs/exfat/file.c
+++ b/fs/exfat/file.c
@@ -388,6 +388,7 @@ int exfat_getattr(const struct mnt_idmap *idmap, const struct path *path,
 	stat->btime.tv_sec = ei->i_crtime.tv_sec;
 	stat->btime.tv_nsec = ei->i_crtime.tv_nsec;
 	stat->blksize = EXFAT_SB(inode->i_sb)->cluster_size;
+	generic_fill_statx_dioalign(inode, stat, request_mask);
 	return 0;
 }
 
-- 
2.53.0

