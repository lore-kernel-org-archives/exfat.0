Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588752;
	b=xoXu9C3XZms+b/3imORII4ReWXP4kavKGCc5rGzYIuaxLtQ7EVjSzeWuSjDyzNfT8B90
	 jeY1UrZo7N0Jh+x5LHTOvMyShSxIX5I/oE/jXhUa592KfCDx4fcgSyn4jHOsaNZJXWUC3
	 dvpBUvW2werDgpA2FU5TMSgbchGbDYfksG2O8vlPJPIlJLdzS6RtNkq+KZIeDAqDVq/wU
	 XMe7/saMcKJtZOjxvyqZrwv96FW+OYlthuJXQH62EIbVqwpUbAUl1OhRZegy2+B/yKwJ7
	 cihDCaofLt5L4v6kJ1CasrLZOStTqiW+jJiE3kMOxAbLTnu8F51+6WsLVqhGDOUd75A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=svoSBpFmFGIXaK4LgTZROVQBJscTxBN/QSi082N9psw=;
	b=13Xs+dj4NDtjPQKvo3HQXYENfRKc6rsvXXZjEhbpVzgImnwu+PDOGTH2FuOhKEMnRnnE
	 t1lFBp2d8SXKqwTBEWov09tFQFC8kPGtCcWXSrqLkXJY7PknCIHK39Z0pYcwiLrEHDmhJ
	 1IA//wiKZKp/42adv23VCzBmByGB2viX3uQGaLj0NVUgYyn4MGGQTOuDn5ZzBPlGGY/eF
	 3cKS27nqxl6HD3m8Af7wFv20XMjQjbpOxu0+/8FuwOlPW4H59ELrOp/JBjFYGNZAhW7Nd
	 yPbvu8eGW/FOhwqbvvmI3WG+E8j01M9+4pKEkuhKGuGuTseouSaAdHHrMHoUjGzUGNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T4QG23xX;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D62606A331
	for <exfat@lists.linux.dev>; Fri, 18 Dec 2026 10:12:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50D62606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T4QG23xX
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f560026eb6so1398445ad.1
        for <exfat@lists.linux.dev>; Fri, 18 Dec 2026 02:12:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588752; x=1798193552; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=svoSBpFmFGIXaK4LgTZROVQBJscTxBN/QSi082N9psw=;
        b=T4QG23xXegjFZrccA/gRu79aXPY9h6csMS9CHJLBa7/xBVLaMTcdLyezHaHzngPAc7
         0nFBwBCROY28mTMmIwONn6d4pkoR0YL4iOtRxrW9R0Rs2f4hlLh7nV7aSCBiVauvFen2
         VbHNtlrLGCut11bHossa4YgzYiszqiC5mlVRP7vyD7xlJ5OblAm24yvPzunsGKAIXugq
         F4dt09cnHyr3hf91l9nYvaPWynGPS/m9jWFoASCfzG1jxI8gpUPiU41dfhgQJmMriJmT
         K9/uQbRVkplFJJ0VCIZBUC4ubDQjFBmwz+WcQC3vhjEzb3zTOC+rIXFkfAXfBMC5hYGr
         2pEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588752; x=1798193552;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=svoSBpFmFGIXaK4LgTZROVQBJscTxBN/QSi082N9psw=;
        b=a/UdQi8cXnq9/vA9/ZEZhXCsPWA3JklWr1f2u8UdFj6Z/Re82j9bliiIh1YZQmFnW+
         0iMz53l904fhBRoYphPL8vurej8kwycR8+NHLWTXXkyUAivE8TPA00lEUGrXV7dF+68S
         Fj8HTEN2sheG0JDWHwB4xrQFWbIWzVEvvrCa0KNqURbSdl0XqQvFKyADR4agesjdwAFr
         hk6bMTnvM8pHY7T1XhOGCnJC5j380PZHIONh7pSWS1CPuzj9egjglDj2XgfBUIOcKdpw
         T68I09/UL7QZoQ6XF+4oyWbFLlP4MjnVcvaQ0asS5Y25tCNcvXf52ebBO8tLRayVtbyA
         XFAQ==
X-Forwarded-Encrypted: i=1; AL+hErFnDYmUXEjC7rMyf24Mfx35jgwwOydjHg3P6XaOJfwr9+huMlngzAymspQWNcxoW6NKRC7MDQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHMiEIPY7zgzJUdyTi2xOH5Q2Zkh9mVudeInFH3Yva8OkpaZATL
	2xwYj1MyjDi11iW11HyvdAKAoW0p/236P37ptKYlsDoKnFDe4fG9kdeh
X-Gm-Gg: AZFdTZcGG0wUJk7lW16TC1KFjdmf7xfxoEA/oQrNIs7KCxVJlpKNTgLk3U9Zt53ky5i
	DihDBcH1PFIIEYVECO4YH7ZueWmKdn6FSlzKov1PZrcUhhvmshhJjMa3vjQD+VcTtq2j6yTnQwY
	fnOsJD37PN/9LBGqTjnejJGRgl37aybLtWXcWnCW3PhJzn7Jhx+5R1mf6VThEY7UDJuo6BNsBrd
	53C7QG8bCRxq7h1HdEfYOhDCQXk4S1FVNdWVDOR4CMXyTW6NAxJQqmgRmEabvqGCqSTb3yCCExB
	Qq2ICK4yoCjWT+rGQdie/WZRgiYB2mg4Fv7vjO6KYixCQXarTjuixqr64oSSeoZ8h/isoSl0/Lo
	Bsnrc7+2FGwSWOqHrWxsqv4ccrzhXHSYiMk9ToY0YAaPtpkHpvAfVliP3aEKv311vtdA3Qjda3H
	qhtqbDEa02uJQsni84A8CcXxSbIh+BlIWm7kJuwYWWhzQrFXQbxntyqwis6GTdkesMpvTEbfFly
	ocZ6E+q7PtMdN99YYOm8FFEHuG+AY7NJpGi/UBTXILHuDf3rtxO6CPy7+WEgwvO82e8k3Vher83
	vpPp1TghyPXv4cNPC6xJz86kWv8lls0MEFNogDrQbWbTKLAzs0RNGT5Si9QMR3waOIxtUN/njWS
	DWysgygXqmUUhrK6huYAN0g48AKHG0yFdPiV5P4I=
X-Received: by 2002:a17:90b:3b45:b0:3ac:9c37:9422 with SMTP id 98e67ed59e1d1-3b96f5b0d0amr6794320a91.2.1797588751647;
        Fri, 18 Dec 2026 02:12:31 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.12.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:12:31 -0800 (PST)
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
Subject: [PATCH 01/11] fs: add generic_fill_statx_dioalign()
Date: Fri, 18 Dec 2026 18:11:52 +0800
Message-ID: <20261218101202.241119-2-zwwe1f@gmail.com>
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

Kernel users that do direct I/O to a file need its alignment: loop and
zloop set their dma_alignment from it, and the NVMe target needs it to
use direct I/O only for commands that meet it.  Only a few file systems
report STATX_DIOALIGN, so loop and zloop fall back to the limits of
sb->s_bdev for the others.

Add a helper that reports the alignment for a file system that does
direct I/O straight to the block device it is mounted on.
iomap_dio_rw() needs memory aligned to the DMA alignment of the device,
and file offsets and lengths aligned to its logical block size.
__blockdev_direct_IO(), which file systems call from ->direct_IO, also
checks memory against the logical block size, so report that for files
with ->direct_IO.

Suggested-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/stat.c          | 30 ++++++++++++++++++++++++++++++
 include/linux/fs.h |  2 ++
 2 files changed, 32 insertions(+)

diff --git a/fs/stat.c b/fs/stat.c
index 8662eac8375e..4427b3967ace 100644
--- a/fs/stat.c
+++ b/fs/stat.c
@@ -165,6 +165,36 @@ void generic_fill_statx_atomic_writes(struct kstat *stat,
 }
 EXPORT_SYMBOL_GPL(generic_fill_statx_atomic_writes);
 
+/**
+ * generic_fill_statx_dioalign - Fill in the direct I/O alignment of a file
+ * @inode:		Inode of the file
+ * @stat:		Where to fill in the alignment
+ * @request_mask:	STATX_xxx flags requested
+ *
+ * Fill in STATX_DIOALIGN for a regular file on a file system that does direct
+ * I/O straight to the block device it is mounted on, with no constraints of
+ * its own.  iomap_dio_rw() needs memory aligned to the DMA alignment of the
+ * device, and file offsets and lengths aligned to its logical block size.
+ * File systems that do direct I/O through ->direct_IO use
+ * __blockdev_direct_IO(), which needs the logical block size for memory too.
+ */
+void generic_fill_statx_dioalign(struct inode *inode, struct kstat *stat,
+				 u32 request_mask)
+{
+	struct block_device *bdev = inode->i_sb->s_bdev;
+
+	if (!(request_mask & STATX_DIOALIGN) || !S_ISREG(inode->i_mode))
+		return;
+
+	stat->result_mask |= STATX_DIOALIGN;
+	stat->dio_offset_align = bdev_logical_block_size(bdev);
+	stat->dio_mem_align = bdev_dma_alignment(bdev) + 1;
+	if (inode->i_mapping->a_ops->direct_IO)
+		stat->dio_mem_align = max(stat->dio_mem_align,
+					  stat->dio_offset_align);
+}
+EXPORT_SYMBOL_GPL(generic_fill_statx_dioalign);
+
 /**
  * vfs_getattr_nosec - getattr without security checks
  * @path: file to get attributes from
diff --git a/include/linux/fs.h b/include/linux/fs.h
index 016eeea5da5b..7dbffcabc963 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -3224,6 +3224,8 @@ void generic_fill_statx_atomic_writes(struct kstat *stat,
 				      unsigned int unit_min,
 				      unsigned int unit_max,
 				      unsigned int unit_max_opt);
+void generic_fill_statx_dioalign(struct inode *inode, struct kstat *stat,
+				 u32 request_mask);
 extern int vfs_getattr_nosec(const struct path *, struct kstat *, u32, unsigned int);
 extern int vfs_getattr(const struct path *, struct kstat *, u32, unsigned int);
 void __inode_add_bytes(struct inode *inode, loff_t bytes);
-- 
2.53.0

