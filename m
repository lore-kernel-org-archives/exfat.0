Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798779865;
	b=puiXC3mQYFSelttvzhKzH8crUZtTHRlwOcEjM3Ho3ip4b1sqdTZk8SK1NDKyM7xIGNoo
	 +BjoIP4/EuSf0iMqdzerC51k3HQDv23fuhb/n3qy8Ryro6D9pWlETPv5TF9IU5J9dVZCw
	 pdgZcaki/Hq6NRGZIdm0IdcpwgXvoqYtqU9+JOZrRS8AuZ79PwL3emtWDbSiBg3junlrc
	 2gE2dkpYLyGwUKexQJZKHTykHmOWDUyeW4SkEzuAL9JYg9KJW7rmuTi7A3k6cRT72iRYn
	 qpKyly1sVOTXi/2tQrwD7Q1GqvqKO2Nz2c7yhsTAGgTDP2QZASv5Rh1HBLaNQHxIJsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798779865;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=eej8a6FA6STm3Z+RGJPg4DFJT7IYekKB6GjOPMnR+9w=;
	b=sxrOwsbHeXgiPlSrUmy5A5eOUlzJzOt14B82hvnRFbiu4pmQCDjZXhisWd1XR62TTtR4
	 /Q1hV6y+xnZoCzn0E1vxPc96fgVvXdJT1jUjO4Po220iP6CPPual54TTzIoZo3M3Uxc+H
	 RpKZNDLthlYGcww/C2O1PCVm6ZKoJX6c4nbYQBn8pLDBbxTTkwId/7W4L7MwKuR/WfDo8
	 9Ao2bL+meSq20pGOWRy9kl/V8bt5TyaA9TNI+z7YKAX3z2SZGr5BGGsaCMJ/zuFyxzFrW
	 Uj8VbECY4S7M2AkjWufYidJ0HeBSbnA7v/JBhmIZeCTx5tb9NlVYG4PY6JIf9zJHWqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=k+94aeAq;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2831606A31F
	for <exfat@lists.linux.dev>; Fri,  1 Jan 2027 05:04:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2831606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=k+94aeAq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ee
	j8a6FA6STm3Z+RGJPg4DFJT7IYekKB6GjOPMnR+9w=; b=k+94aeAqfRS4pJqCZV
	fcR6JZ6Jf76Nl8sdFs8+iGVDe6VA3Z7RW8JVRLQ1aJaXEx+QEAy662fa9lTv9tY7
	jxl3ZGsF2xhd7j/jVlW3daHGtSpj3oFLuahQ1cluszVMPR+QJF9vqiSH2UrBG5Ry
	qgWfbc9syFM2aOboXOe0Ym+Z8=
Received: from workspace (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgDXdiXIMzdraIZVPQ--.33976S2;
	Fri, 01 Jan 2027 13:04:08 +0800 (CST)
From: Chi Zhiling <chizhiling@163.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>
Cc: exfat@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Chi Zhiling <chizhiling@kylinos.cn>
Subject: [PATCH] exfat: lock metadata buffers against raw block device reads
Date: Fri,  1 Jan 2027 05:03:59 +0000
Message-ID: <20270101050359.715646-1-chizhiling@163.com>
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
X-CM-TRANSID:PigvCgDXdiXIMzdraIZVPQ--.33976S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZryxuw1UXFW8Kry5Cw1xZrb_yoW5Jw4rpF
	43KanYgrWDXwn7WF13Kr1F9a4Sv3s7Gr1UCrW3J3Wjqr1qywnYvry8trnavFsFy3sIvF1F
	vF1qgrW5W3ZrG3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jn9N3UUUUU=
X-CM-SenderInfo: hfkl6xxlol0wi6rwjhhfrp/xtbC2winRWs3M8jCNAAA3g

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
 fs/exfat/fatent.c | 31 +++++++++++++++++++++----------
 1 file changed, 21 insertions(+), 10 deletions(-)

diff --git a/fs/exfat/fatent.c b/fs/exfat/fatent.c
index ebeecbe45e61..645c966eeb1e 100644
--- a/fs/exfat/fatent.c
+++ b/fs/exfat/fatent.c
@@ -19,15 +19,25 @@ static int exfat_mirror_bh(struct super_block *sb, struct buffer_head *bh)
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
+	if (sb->s_flags & SB_SYNCHRONOUS) {
+		err = sync_dirty_buffer(c_bh);
+		if (err)
+			mark_buffer_dirty(c_bh);
 	}
+	brelse(c_bh);
 
 	return err;
 }
@@ -404,9 +414,10 @@ int exfat_zeroed_cluster(struct inode *dir, unsigned int clu)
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

