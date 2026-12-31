Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678942;
	b=N3ZQVSXLP7vxudpBTVoSjZVobhpRMKcTLS2nB+MH3WyFK3kwhZ7GijAcKkygshUpOPVJ
	 5Qe6SdTx+hSbaqE+X16Sry74yKKai1kkgU8TV60svPQYnr8P3LgW+bJPAkEzLAXot/lnv
	 au6HoN9SOWokbayDv4XEChBw8KK23C/Ljx8QMASmtkQ0Z8cxtmb6ZCSFN6jdcXvOrsAYx
	 OTpu8tC8jTKQTjkoLHTguYL0pqnaZi89L8mbCQn5UT9N66dGApskQtd81YjCHjLiF10oC
	 KYvyDMVHZ3qMYRlTnLSmtUSZGHDK1XzFIa0AXJt60J+rypTJMny5NLJ2m6lRXWPIPxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sI67EGGUAvQpSlp/v+6/XMa85NKkaM+nnnTdS7L4B4o=;
	b=HhljABEyjZphf85udS46bjHgskQtz32r26DHxcj/xoRNU7W2QZ/Qv+RKhxoBLwNeyVQ2
	 G0aLVi31kvWYGGzIpEye+uUm+GgpnQo6KtVyBsN23TBLNjfZFhXMRaeOBWZLbK1BLjb+y
	 U4nUSKn7MYpw7q4OKbpjgm3y73EiybQ3nWvQdgqrppt9NNlivXLcFyP1e+HGY0x+Clc/7
	 C90WHRv10/faa5dKGgFHXiD23Hbm4HbS2StcEk926SGOYUVANf0r88ppphiMccGhQIEqa
	 gvzcoYU4B/TbMZf59Hz6nvUr3O1Kr3Hqau0qFquF9t/xuSHzaIY12ax+oU+BHC0Xfcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V3h5O39k;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C707A606A683
	for <exfat@lists.linux.dev>; Thu, 31 Dec 2026 01:02:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C707A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V3h5O39k
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8f29820c39fso2447812b3a.0
        for <exfat@lists.linux.dev>; Wed, 30 Dec 2026 17:02:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678941; x=1799283741; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sI67EGGUAvQpSlp/v+6/XMa85NKkaM+nnnTdS7L4B4o=;
        b=V3h5O39koA48a+/lsvfopGKDbo34j56LUc8KPLHlwow8Af2JzBjZk3mH7sOMJzEI+M
         DkpcWhgRjIGAD4/63p4zvARyTCKI/MU6/i6eizH+U5S8K0700f+G7nU3+RTFIbBB/771
         NNKoaDUWQbM09Ruj5aHIhh4M3a9crrOaT8hutTu7SbreBqQLOw0Ao8VbfMa1BJAga5DH
         5e+sw6E4FzXeBomaGVNb8CemVFK+13PfOkZaSc9SdumXjPRi+qP5zs12N87hNHe7/jA7
         dbcomRVefaT1fJbV48iPeLlREFE2WKln7nNTlRRQlGoG1h81FZhc6t6dyt3XBxKfxJWs
         WB1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678941; x=1799283741;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sI67EGGUAvQpSlp/v+6/XMa85NKkaM+nnnTdS7L4B4o=;
        b=JLUnRKqvgQ0mOjtzL4oyNY75zdOMvhQHJZkNnTCyUBbOboK+Cpo6/3543Y3722f2tT
         UgbqSHd1loG/MaP1RCF/fE9VMDF8X8lHy9zYtnnMB0vm5z9dz77iZd2Ndbs4fnsh1Fmb
         3fmqy4NwuOk9GnfOK47q7gMDNQ5luIRxac1TW8kE6oDasKCN4Yaau8qPuf11gG8J3/fI
         cfdKlA0sJBoLn1v9/lYixv3XtKDnDkfFC5znYHaUlxKMwG08+YvSobCdyFD9i7gQzei4
         M5P4KZOrpI+3wT9Y1RsOKESHIlKLG3MJHo4RjIwrptTwbz3KzJp6nbjJq/sMLnSlHvPt
         g+Ig==
X-Forwarded-Encrypted: i=1; AL+hErG3vtIJJ771iDfEzPCKGBTckfjLqcq5Qv3FVQ9Pv7W8z/1UW2A4IdRnqRnSnAR+8MgUQCh+fQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uE0idUeLmO0uBhTgCyHeWr4+djcnI3/P2bKBs5qjjGa+cxT7eNR
	UBKxPydImifaJy8Ao/s10GrgQfGC5JYH2f0QMPHLRoR5iM3fhpTuQ4fW
X-Gm-Gg: AZFdTZfsol7mNdGXL0VC2KUzgR1CYVeRK1BOmL80heC2eSLM2UYwkhrb1TPulucZkWd
	0pocVAVgZQT5OdHEL9EBbo7EIaDeo0U5812uCeNNCAI3hXJs+xd5tYiI8X5cGVWc5MbE+/voj9T
	rGdx9XyJNmIdlshLdO8+Ldq0sCkQoS58v9TPIyV2rGKLZEqjVssa9cNjgV9Pj/p8LtTT2CTpqlP
	AOSwuhMnsyFsK0H2hcVcfTVa4dU/95a8xGbEfjWMkjwqvThO9/pV+GDTFTK7lRLgIjcgfad0555
	EZGwTmlAPnlv7G+6nR2/hUUdXPp7lq8UwQAw7e1Xjy5rQ0SUlggDBNh1l9ul8dNngYkvaxUdvUN
	5tMB+16HuYnl8eyy7tj4KeGJ672MymGAozF+l/+czlVMYziFMcIyf9RR1r5Us89V9W4U6wvaOad
	UgCWLQ3rS4n7pD6S3Ik3RTeUfjrMgJuDGt/zYvzIUFZM8rlHtyoHJjcVUSnvctjpWApcDdoskSp
	RJPns19mRRCuVJkSwWRNoqlxcBsd2e7V8lyh3b2mfQTdT5A16IBO6XN0v6VpGoqwQC3sEddhroQ
	wAmEYUBoMii/jWyHc5qErMG0pA4Sxghmj791g6B5k1ykaEGEWJ95iAbeQk/rEW0N
X-Received: by 2002:a17:90b:2d81:b0:3bb:af15:1bcd with SMTP id 98e67ed59e1d1-3bbbb7bffaamr21198793a91.34.1798678940921;
        Wed, 30 Dec 2026 17:02:20 -0800 (PST)
Received: from localhost.localdomain ([112.10.199.210])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcad1da1bfsm7067715a91.3.2026.12.30.17.02.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 17:02:20 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: linkinjeon@kernel.org,
	sj1557.seo@samsung.com
Cc: yuezhang.mo@sony.com,
	exfat@lists.linux.dev,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH] exfat: support FS_IOC_GETFSUUID
Date: Thu, 31 Dec 2026 01:02:16 +0000
Message-ID: <20261231010216.255199-1-xqjun0315@gmail.com>
X-Mailer: git-send-email 2.47.3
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

FS_IOC_GETFSUUID returns ENOTTY on exFAT because the superblock UUID
is not set. Use the volume serial number from the boot sector, which
is also the identifier that libblkid reports as the filesystem UUID.

As on FAT, register the four bytes in on-disk order so the generic
ioctl returns the same identifier regardless of host endianness.

Made with an AI coding assistant, reviewed by the submitter.

Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
Tested on x86-64 under QEMU with lockdep. On seven exFAT images with
512 to 4096-byte sectors, FS_IOC_GETFSUUID on files and directories
returned ENOTTY before the change and the four on-disk serial bytes
afterwards. The cases included a zero serial and a volume with a
Volume GUID entry. The result persisted across read-only remounts
and fresh mounts, and statfs reported the same f_fsid as before.

 fs/exfat/super.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/exfat/super.c b/fs/exfat/super.c
index b6e826e4a..052f88e45 100644
--- a/fs/exfat/super.c
+++ b/fs/exfat/super.c
@@ -565,6 +565,9 @@ static int exfat_read_boot_sector(struct super_block *sb)
 	sb->s_maxbytes = min(MAX_LFS_FILESIZE,
 			     exfat_cluster_to_bytes(sbi, (loff_t)EXFAT_MAX_NUM_CLUSTER));
 
+	super_set_uuid(sb, (const u8 *)&p_boot->vol_serial,
+		       sizeof(p_boot->vol_serial));
+
 	/* check logical sector size */
 	if (exfat_calibrate_blocksize(sb, 1 << p_boot->sect_size_bits))
 		return -EIO;
