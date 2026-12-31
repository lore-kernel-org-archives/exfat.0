Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798679004;
	b=RKitRLEbwmRLQINvfdR+LzSQuNuWPgEqojaoOBiuSrycef4pXxI85kIxLoutdFADOtDt
	 u23XaA/mB2tURlqSEgtvO+oYHm/9uKavO/Tv3629EIh34CyAylVx1GaFk7NN5uxQxg59B
	 5Du8UPFuN33sS/aSBpXPbvhyqmUqiorZX7BevWjq/9p8iW4F1N14BdSHq6k1tt+c4W87E
	 hkazt0NtViKtUKPmAVTALPIzG1cAsC3hHIUacBNCymeGx+zBwoYwcv7vb1TsssL2IAQs4
	 MVXV3tQnLpSSZATrlGv2u5EuJSv4bvrr8jholrZsDLpMLP94+GzXuQw4LmE+OcGOLQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798679004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GZEwbsW29OsJ5HqZbW9MXnUQfWv+xNaW1aWmJl5SJ1c=;
	b=mLYITbLatbKcQHkQ8qE8A/N7zJy6ngS7xeAUwbsbLxcGvxQTyb0/OJy/lLc6Y8KfPEgR
	 yxk8LQzEMAbosUKeG32/0t5TjjdeYoG+PmfIydUaQZqOWwAOI4HgqTKA7qCiBh7VDRO0z
	 fv2OU7uOZSxgjWlqwyI3+LhJPSX8cVIztOjjMHhiWyLARA+zvD+3D5T9iQLFpaznEDb0Z
	 nsxzlijmE/ONIOdZ3UdtadJqKnu4vOKyMIHryw+XgDUxfS6c4TzP3tOJzGGYWPC7TiuE8
	 suduLtkZDWls1WAM9MNScNbphftciYPm3U3RH8d/B+WIK52FhB/8SOzSwNrvdLsEQ+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ep6jhDGu;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 245D4606A31F
	for <exfat@lists.linux.dev>; Thu, 31 Dec 2026 01:03:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 245D4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ep6jhDGu
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f843a0e381so14137115ad.3
        for <exfat@lists.linux.dev>; Wed, 30 Dec 2026 17:03:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798679003; x=1799283803; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GZEwbsW29OsJ5HqZbW9MXnUQfWv+xNaW1aWmJl5SJ1c=;
        b=ep6jhDGumNcf+bon4YSw5nHza3GBLXgSPCyaELupEqQYyWAaranuuSEL28w0fMY4il
         BNZN6XR1f/kRL7YI0A7j4A42xPoxDpLV8apaz43zEiwHBxOfsg5Xo9OUBcjFNk0Arut3
         F0/6QPc+vHwgUh39TZ2QGzwLa70OQPBgNYmtylyVcFSXqVweMV3N1VDfwEY13/9RylZI
         r0dWMXYkUMuNb0BrMejdLk5xX3zhSUDmkWf6A+yox7ytARLktf0pzt8XzhdAYF3QOg/+
         xZTu1IPmmrZg3RoULG0wOKGlHhJ8AQBWKmcUwXomwkyrisSbtPx8JoMFDPCwIYmKNbj5
         28lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798679003; x=1799283803;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GZEwbsW29OsJ5HqZbW9MXnUQfWv+xNaW1aWmJl5SJ1c=;
        b=zeXDJ1RrM4omxc0SQTHrVRphb6qND977ClMZtYM9kmTrcGNjXJB0Vt7rUzgaIECddp
         LwpZhRZmY5ncdeJVYIWig9iwbCc7We7M7jvv7ZJJki/l9liH/bhlLKf0fzukv0YuRnXD
         dNXKLQWNgra/KTr2BpiRdDaCTfPuPOTb2xVOv1eQ/+tWTMxbWSGgenE3Zr1914DYWG0F
         mWRB2MclX4zPT6mJ2xbdbNxzDEtSHKUpm1WYvavEkS67H+s1cwoFAjwAu7jW7hZUoWGI
         yj5ug4UCuHToX7BdMThoWxqXgKohS7PH0tVm1Am+8KCIxT1QWSG+3jG2tzvkr4MeWCkk
         q5cQ==
X-Forwarded-Encrypted: i=1; AL+hErHzB7ShilEYdBoKJeSM62G6U7mm6oPRDyMlbKOW87zQMk19vkBjRmavs/p3N6FLJhnjBc7M+A==@lists.linux.dev
X-Gm-Message-State: AB4q+uGQO3ZfUFMPWJbNpRaffd7XC8CT3l+gOce43npQu59vS7OwQU4g
	ofNraUpghiXBrs2WuoFoAgVwVctB/1RMN+bWvcZ0SO7vLz5LxbATsbwy
X-Gm-Gg: AZFdTZe0Xp9iQF1Pjgef3G+s9XbJ+1qRDKtWFhqDqY2AVE4R+XV1Uo2kVPVYzpD05f7
	evRJEcEwro+6Aqhymo4o9XnPyEcaIwaF1y4Zbj2V0T9gwSZ3VW+SQV1I8Gk3FScV9cCfAUnGSd5
	UOGfHRkWVU8XiY56o1nVVTt7iqCw3Qs3o7Z2WOuj+7DfGQ8wiW5qLgVBorGTZ38Z8+0L2S/IVb/
	sFq7L3P8DcsWEDpf6wqNaPAjKJKU/jQJZMVlWbyqniEV7j61h1Kt8IcJxFwLwSRqSlSr2dULwr/
	mbB+BlwJEhawQOCroMnDW8EfcH+DHIpR14hGf50uVV1GENp4YRI27Taxq+RhOyYziUVzLxVKRl7
	Rue4BggLpWVEHwyBmpcuYxTyLOJJlPWRoHVcIWzjNCUql91hw279g+RMW5l+QeSNzLnCAyfdyHi
	7896yx4G2Z/UXJAk3B/VEh41+mdfovck6YfHh0rTxroGn8EYbAXnWXaUhDo7xg9EbNwUTaQYPSo
	rzvcFjNflBOF9yKS62Xib7CV+bi9v7/Ed7jJKWNIepj+bKxFrTfszgBDI4iAEEL0G+8JDY2ymZQ
	khALWdtFpwh56jVMch4F8Pe+ErZEAQO5/Pi5vpRLHFpXvUxpMfy37uAgv2QJQc8y
X-Received: by 2002:a17:902:cec3:b0:2f7:5d3d:43b8 with SMTP id d9443c01a7336-2f772127291mr217544515ad.28.1798679003350;
        Wed, 30 Dec 2026 17:03:23 -0800 (PST)
Received: from localhost.localdomain ([112.10.199.210])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cbb5sm26107793b3a.38.2026.12.30.17.03.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 17:03:23 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: linkinjeon@kernel.org,
	sj1557.seo@samsung.com
Cc: yuezhang.mo@sony.com,
	exfat@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	hch@lst.de,
	preichl@redhat.com
Subject: [PATCH] exfat: support FIEMAP for regular files
Date: Thu, 31 Dec 2026 01:03:18 +0000
Message-ID: <20261231010318.257832-1-xqjun0315@gmail.com>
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

Allow tools such as filefrag to query the physical layout of exFAT
files with FS_IOC_FIEMAP. Use iomap_fiemap() as suggested in the
discussion of the earlier generic_block_fiemap() proposal.

The seek mapping reports a hole at the exact valid data length, even
when the rest of the file is allocated. FIEMAP would skip that space.
Clear IOMAP_REPORT for the lookup, as swap activation does, so that
fully unwritten blocks are reported as FIEMAP_EXTENT_UNWRITTEN.

Round the lookup out to filesystem block boundaries since exFAT can
return mappings trimmed to the requested byte range. Take the inode
lock shared for each lookup and drop it before copying extents to
userspace.

Made with an AI coding assistant, reviewed by the submitter.

Link: https://lore.kernel.org/r/YPao+CL6Cm1ZetBs@infradead.org
Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
Based on the exfat dev branch. Tested under x86-64 QEMU with lockdep
on six sector/cluster size combinations. Checked filefrag output and
compared the reported physical offsets of a fragmented file against
the unmounted image. Also checked unaligned requests, preallocated
tails, SEEK_DATA/SEEK_HOLE, concurrent truncation and swap activation.

 fs/exfat/file.c  |  1 +
 fs/exfat/iomap.c | 29 +++++++++++++++++++++++++++++
 fs/exfat/iomap.h |  2 ++
 3 files changed, 32 insertions(+)

diff --git a/fs/exfat/file.c b/fs/exfat/file.c
index 302e404ba..4ef5bde10 100644
--- a/fs/exfat/file.c
+++ b/fs/exfat/file.c
@@ -1381,5 +1381,6 @@ const struct file_operations exfat_file_operations = {
 const struct inode_operations exfat_file_inode_operations = {
 	.setattr	= exfat_setattr,
 	.getattr	= exfat_getattr,
+	.fiemap		= exfat_fiemap,
 	.fileattr_get	= exfat_fileattr_get,
 };
diff --git a/fs/exfat/iomap.c b/fs/exfat/iomap.c
index 2479840c6..191761400 100644
--- a/fs/exfat/iomap.c
+++ b/fs/exfat/iomap.c
@@ -192,6 +192,35 @@ static int exfat_write_iomap_begin(struct inode *inode, loff_t offset, loff_t le
 	return ret;
 }
 
+static int exfat_fiemap_begin(struct inode *inode, loff_t offset,
+			      loff_t length, unsigned int flags,
+			      struct iomap *iomap, struct iomap *srcmap)
+{
+	unsigned int blocksize = i_blocksize(inode);
+	loff_t start = round_down(offset, blocksize);
+	loff_t end = round_up(offset + length, blocksize);
+	int ret;
+
+	/*
+	 * Unlike SEEK_HOLE, FIEMAP needs whole blocks and must report
+	 * allocated blocks beyond the valid data length as unwritten.
+	 */
+	inode_lock_shared(inode);
+	ret = __exfat_iomap_begin(inode, start, end - start,
+				  flags & ~IOMAP_REPORT, iomap, false,
+				  exfat_get_valid_size(EXFAT_I(inode)));
+	inode_unlock_shared(inode);
+	return ret;
+}
+
+static DEFINE_IOMAP_ITER_NEXT(exfat_fiemap_next, exfat_fiemap_begin);
+
+int exfat_fiemap(struct inode *inode, struct fiemap_extent_info *fieinfo,
+		 u64 start, u64 len)
+{
+	return iomap_fiemap(inode, fieinfo, start, len, exfat_fiemap_next);
+}
+
 #ifdef CONFIG_SWAP
 static int exfat_swap_iomap_begin(struct inode *inode, loff_t offset,
 		loff_t length, unsigned int flags, struct iomap *iomap,
diff --git a/fs/exfat/iomap.h b/fs/exfat/iomap.h
index 4b3cadf40..cae9e521f 100644
--- a/fs/exfat/iomap.h
+++ b/fs/exfat/iomap.h
@@ -22,6 +22,8 @@ extern const struct iomap_write_ops exfat_dio_gap_write_ops;
 extern const struct iomap_writeback_ops exfat_writeback_ops;
 extern const struct iomap_read_ops exfat_iomap_bio_read_ops;
 
+int exfat_fiemap(struct inode *inode, struct fiemap_extent_info *fieinfo,
+		 u64 start, u64 len);
 int exfat_iomap_swap_activate(struct swap_info_struct *sis,
 			       struct file *file, sector_t *span);
 

base-commit: 5dc3ce679ee3f4328953a3c9cb9ecdb6220adddb
-- 
2.47.3

