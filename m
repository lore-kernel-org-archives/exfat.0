Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798784523;
	b=HtmJ1CrRbaqiZ1RpfO1u/zpa3KXJMHekXXJRoLNjhk+Dp5qSyMcyFgiEjZv/ovsLpeHs
	 Qzts6gDgYKoMbgVkhruopUdux9+ODWqHPMAtMctm7sqkPH4bpn8PpDSEhs93jwVLAbOZg
	 GV4U0dw5/zNlS6P6M0u8HDNzTKq4VcMYbVzZTaGqLXeYx8Zne7uXxFNVPVX58+bkMK/wL
	 NbdXNqcnpj2puyGXQNrUzwccRrzS4lTRWlFjBxSPfgVB6+ss47wD5A3rF0Mawi43KDFTL
	 pubVtZCRnPoI9gmuh0bKDhODUXPoXYDncgQ0yQr/HFI2yaV2PR6sJE/u/SkA6Sf/q6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798784523;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=9SAHoQFGxMx2EkjZAhgeW+rVMXLbvxZlnPvXQrmBYFE=;
	b=bssfiyuzFogXMtnGU7dlOxY6HM3qPzd4ZSgOKiaFB3UPsN0g7FAfWJlG5abnVMopma/B
	 Sc3d1OfW3RpIYHIR+4dM2oG52173oPYLSBeVZLFrXrZlDyeiwABulEeRmzS2UDeCRg/M2
	 HwcQ4IW94impQRoygdUnizVmp0n0/UltcH1vNMjJWM6EtNS+J5FukFdFnTlB3SHjZIGI4
	 sDznaNWervsrqPnVeC9NFHn5eM2i/rQXsuXYh+/dBDxTGq/zV///0s4woSveX/z7rS/C7
	 Mb5ySyEoS5aauCUQGdJT+xtWHbMq8Fs++fw1uAEdTQ4rNuaigGiqJyzUiXSYw1TjW3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lx1TZIyM;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FDC9606A31F
	for <exfat@lists.linux.dev>; Fri,  1 Jan 2027 06:22:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FDC9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lx1TZIyM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=9S
	AHoQFGxMx2EkjZAhgeW+rVMXLbvxZlnPvXQrmBYFE=; b=lx1TZIyMUwQnyFIVxq
	ATwgDOB4btInZm4z16gZ28FEMfnf3W5dFbZiXZDxMReYZMDP8B7S4zSqxmfCiqnk
	Vh7a7S7q5WMmO74iOcZpFILvndG1ARZsLo6SwoksEwzXMVv9ncTWYBQ9fA2NPRR4
	SwYbKxxArX6CaGghAvnnwSX0Q=
Received: from workspace (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgDXSHD2RTdrhcLNPA--.22822S2;
	Fri, 01 Jan 2027 14:21:43 +0800 (CST)
From: Chi Zhiling <chizhiling@163.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>
Cc: exfat@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Chi Zhiling <chizhiling@kylinos.cn>
Subject: [PATCH v2] exfat: lock metadata buffers against raw block device reads
Date: Fri,  1 Jan 2027 06:20:26 +0000
Message-ID: <20270101062027.730998-1-chizhiling@163.com>
X-Mailer: git-send-email 2.53.0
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
X-CM-TRANSID:PygvCgDXSHD2RTdrhcLNPA--.22822S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZryxuw1UXFW8Kry5Cw1xZrb_yoW5GFWDpF
	43Ka9agrWDXwn7WF13Kr1Fva4Sv3s7Jr18C3y3G3Wjvrn0ywnY9ry8trnY9FW2y3sIvF1F
	vF1qgrWru3ZrG3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jnF4iUUUUU=
X-CM-SenderInfo: hfkl6xxlol0wi6rwjhhfrp/xtbC2xk41Ws3Rfl2oAAA3Z

From: Chi Zhiling <chizhiling@kylinos.cn>

exfat_zeroed_cluster() and exfat_mirror_bh() write into buffers from
sb_getblk() without holding the buffer lock.  A concurrent raw read of
the block device, as exercised by generic/076, shares those buffers, so
an in-flight read completion can overwrite the cleared or copied
metadata before the buffer is marked dirty, and the stale data is then
written back.  Freshly allocated directory clusters showed

  ERROR: /p0: other entry(type: 0x58) follows unused entry

and fsck.exfat reported a corrupted filesystem; the FAT2 mirror of a
two-FAT volume could be corrupted the same way.

Hold the buffer lock across both updates, marking the buffer uptodate
and dirty with exfat_update_bh() while locked.  The optional
synchronous write stays outside the lock because sync_dirty_buffer()
locks the buffer itself.

Fixes: 31023864e67a ("exfat: add fat entry operations")
Signed-off-by: Chi Zhiling <chizhiling@kylinos.cn>
---

Changes in v2:
- Fix the error that Sashiko reported

v1: https://lore.kernel.org/exfat/20270101050359.715646-1-chizhiling@163.com/

 fs/exfat/fatent.c | 30 +++++++++++++++++++-----------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/fs/exfat/fatent.c b/fs/exfat/fatent.c
index ebeecbe45e61..4583b2a28bdb 100644
--- a/fs/exfat/fatent.c
+++ b/fs/exfat/fatent.c
@@ -19,15 +19,22 @@ static int exfat_mirror_bh(struct super_block *sb, struct buffer_head *bh)
 	sector_t sec2;
 	int err = 0;
 
-	if (sbi->FAT2_start_sector != sbi->FAT1_start_sector) {
-		sec2 = sec - sbi->FAT1_start_sector + sbi->FAT2_start_sector;
-		c_bh = sb_getblk(sb, sec2);
-		if (!c_bh)
-			return -ENOMEM;
-		memcpy(c_bh->b_data, bh->b_data, sb->s_blocksize);
-		err = exfat_update_bh(c_bh, sb->s_flags & SB_SYNCHRONOUS);
-		brelse(c_bh);
-	}
+	if (sbi->FAT2_start_sector == sbi->FAT1_start_sector)
+		return 0;
+
+	sec2 = sec - sbi->FAT1_start_sector + sbi->FAT2_start_sector;
+	c_bh = sb_getblk(sb, sec2);
+	if (!c_bh)
+		return -ENOMEM;
+
+	lock_buffer(c_bh);
+	memcpy(c_bh->b_data, bh->b_data, sb->s_blocksize);
+	exfat_update_bh(c_bh, false);
+	unlock_buffer(c_bh);
+
+	if (sb->s_flags & SB_SYNCHRONOUS)
+		err = sync_dirty_buffer(c_bh);
+	brelse(c_bh);
 
 	return err;
 }
@@ -404,9 +411,10 @@ int exfat_zeroed_cluster(struct inode *dir, unsigned int clu)
 		if (!bh)
 			return -ENOMEM;
 
+		lock_buffer(bh);
 		memset(bh->b_data, 0, sb->s_blocksize);
-		set_buffer_uptodate(bh);
-		mark_buffer_dirty(bh);
+		exfat_update_bh(bh, false);
+		unlock_buffer(bh);
 		brelse(bh);
 	}
 
-- 
2.53.0

