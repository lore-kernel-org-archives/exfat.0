Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795960392;
	b=uj3pWQqbu/8jvOo1blRmhJu1RRv8WeTpebmoTj95IlId6+w11lY40gBL9fQ0eqjYSSJo
	 ivpUQNWF83XYJWJGXmqXNZMbXvE8KLPxVCiEmZdVvybjJNOsExeR1YvvPMJ67ymPfNvE+
	 7IWD3KQIjn9Xc44VJ9dgsvKZpv1o6okhll/aTHP509m5xla5YjVjqAlFAIHM4TJOuvkoH
	 CdUsWSJ5Sm3RGqELTXqTwn5UW0GjkPMSATaq5Via3RuP6B06ectE+ZdGvf2hT2X2w/9PW
	 TdKT1KCAMJyiZJ/wYXh9hvhZGmrw0OYEpIq9ai3iLN6/jon6sUw2N+Sx1VJhr8Vd/xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Hd886ewhcIGblN5lqGEujwhE7FiCd/dwRdIaN1TtJ+U=;
	b=X+frIGk84D0SpI66eXiK2Mn1UjNyJmb3OsKJBgVFyf4WznZb6k5npyhgR9ouk52NOWf+
	 Iuz1TVdwFylqHOfi+1/3PjQbfQEIFxUUqDVKsqjKUWLW2b5KlFP9QgY7cbWxwtZB6QUFQ
	 794Rf8BOfnYV4bu5Va7RRskYvb/KlhTR+Q57BGqryB16R2nydTniwTJQ0cxhb+hQj9zuG
	 VNCiQ1CWaPjHYppnBRt1oAwLPBQqWtJx1jLNgRf2KJBhwQOJ5IEXPG6EWfo5XaYEao6Ma
	 eE7ryX4YtPil74Ro7gMYvmCJptLkP2zoHzilrDCJpP5NskUvGYqtK7hWrqMwcKDjI5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Viq76L5M;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B973606A325
	for <exfat@lists.linux.dev>; Sun, 29 Nov 2026 13:53:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B973606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Viq76L5M
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-949680e6d82so999936685a.2
        for <exfat@lists.linux.dev>; Sun, 29 Nov 2026 05:53:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1795960391; x=1796565191; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hd886ewhcIGblN5lqGEujwhE7FiCd/dwRdIaN1TtJ+U=;
        b=Viq76L5M9qeVBFzwK4NxIeeVtID9TGfkS7htPULpWO7e593QG+jWmjL/IZotwVPrq8
         pZjGnuWACgnudFhQEhGMc8ESy7/WRoHjWqijHa+PXt3B119XYx6LC25FwdZ4en03tLkK
         xbmbWdpPZ0SMpR1takMnQEKNUDgu2OqoMgyurJrQ+I++zyJ3yul93N1TFbsHiWZHpzTm
         GeViqv+65ycQLVO4pV9vsnO+FDPptnhsWSup8a0nj/N4tkAYHrdSiUZy3AwyNloz2EXy
         8D/zfSKMbHEgiPpSGa63aEitLTdrh8+ta4nC3y+6bM3B5tDPNLLBB4xGsVp9GIBlTx4F
         lqsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795960391; x=1796565191;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hd886ewhcIGblN5lqGEujwhE7FiCd/dwRdIaN1TtJ+U=;
        b=KUWkeA3oC/CezYFK0gxaR0fSgyEaoLY56kex2MAUFD0EEPmfVU6JybXE1SrYd3nEsJ
         Sdr7IwsmxRtyESYoxW76pXIQHbrusb1FOxKYHes/RANdQspPLR1sWzVjtoDuJGsKrYIC
         5ytmQSeFmWJ0sFepnp7zKfDlbaImrrZBDBrsDjs2bcT7zMyKYCa3eguFHwHfolcDmKC0
         vjDc1Lk6iSULf0B4fg4mkeD59vdqGthddfuEHMhYszxIC6+uVzgbh9qlzHUDe8/NvlqU
         nPYYK98QRDaSelagbdP6TdlKNnj7jrF7ZoaFALHzfzD6k6DWyBXB9xHQTCb7QILkfoKr
         TpjA==
X-Forwarded-Encrypted: i=1; AL+hErFebfjRevj90Y++8dBBq9pq8HLq8dU3rccv52YWrbxLpVDDVwEvePzzFeiE9qajcqYgfcKANg==@lists.linux.dev
X-Gm-Message-State: APuU4Z/QOawR9P3nMB68wT9exs/JZFcWh9mIb+ObejF5SVYYbrHDTpYI
	m65oFgsE7lB8CoyQ6zCir3cVRBtYsaTfTLxr90tnrR2qldJuRn7LYY+mUcWHghgVy90=
X-Gm-Gg: AZFdTZeosGZbGOcNYTb6s/9Jm0CRZnTixfjCIiPivNmwqfQQ1PN6f5mcbwnfQVS1Uh2
	Nuw+ovXZ+ivF4Z4hv60/XkAhHVvz0F7yD0arUxohjydehkGe8L0hetFMCrZhZa4NEU91zU19wdB
	wyvWSOFXkud1+p+6b+F+QdDEHviGMAdqcSgRVN1xivLApBIZWelr5/kLevI2Gi/3/i9TRXa2eh6
	OItqJk++zghISrAkZIZ6CNUy1QIXUJvgO+TvpXvUVVc7Mp4bWbzxYfZSZYwHSNYuW8WRTgn7AU0
	DtLydk1Tm3GpcZyCqkhQhX1y75bOZ8cuNpts236Fugr6Z1MMyHz1yX7Qh+z2jhuQ/UrX0DHgk7a
	97U9uReJ1xBtBmontO3dGncJ2LbrAGkOQUmW378wS0Ci1ZRhZZlNQ5lMo9YlFtJwcIPC97yYbL7
	T1jeq+f4aLNGK7iIkmb2FWwdxAnUNhtLaV08aWhYiVcIYAciD4TKXcFaOkBudM+8qYsdw4GKCdl
	41icijFKSYqw6YE0M5GyE3TpYU4ij0dhxOtvUsk6atjUk0OK/vi38M7sP4GZKLH4+WgdhAx0omu
	DG41e4lwIb/X9gOlfTBRd3qKRgt6naVRJ48XULE1YreaGe2qSsBV2p7u/UNwmwgyw6GpzSTcyJZ
	DwkY=
X-Received: by 2002:a05:620a:4146:b0:949:6841:60d4 with SMTP id af79cd13be357-949ba95e5eamr5414257185a.24.1795960391365;
        Sun, 29 Nov 2026 05:53:11 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:3c29:a645:a023:b4a7])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949ca6a0693sm2064327785a.20.2026.11.29.05.53.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 05:53:11 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>
Cc: Yuezhang Mo <yuezhang.mo@sony.com>,
	exfat@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] exfat: reject cluster counts above the exFAT maximum
Date: Sun, 29 Nov 2026 08:53:09 -0500
Message-ID: <20261129135309.80871-1-bugs@stellman-greene.com>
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

From: Andrew Stellman <astellman@stellman-greene.com>

exfat_read_boot_sector() adds the two reserved clusters to the on-disk
ClusterCount without a range check, so a ClusterCount of 0xffffffff
wraps num_clusters to 1, and the FAT length check that follows uses the
wrapped value. With a crafted 64 MiB image, a read-only mount got as
far as the allocation bitmap size check, which reported a required size
of 536870912 bytes, before failing.

Reject a ClusterCount above EXFAT_MAX_NUM_CLUSTER before adding the
reserved clusters. This changes behavior for images with a
ClusterCount above that limit: the mount is now rejected at boot-sector
validation.

Tested in an arm64 QEMU guest with KASAN: the crafted image now fails
with "bogus cluster count", and an ordinary image mounts with and
without the patch.

The issue was found by Claude running Quality Playbook, an LLM-driven
code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex) and this changelog with
Claude Opus 5.5, and both were reviewed by me.

Fixes: 719c1e182916 ("exfat: add super block operations")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
A reproducer is available on request.

 fs/exfat/super.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/fs/exfat/super.c b/fs/exfat/super.c
index 4943cef977418..762ebd14cb43a 100644
--- a/fs/exfat/super.c
+++ b/fs/exfat/super.c
@@ -444,6 +444,7 @@ static int exfat_read_boot_sector(struct super_block *sb)
 {
 	struct boot_sector *p_boot;
 	struct exfat_sb_info *sbi = EXFAT_SB(sb);
+	u32 clu_count;
 
 	/* set block size to read super block */
 	if (!sb_min_blocksize(sb, 512)) {
@@ -514,9 +515,13 @@ static int exfat_read_boot_sector(struct super_block *sb)
 	sbi->data_start_sector = le32_to_cpu(p_boot->clu_offset);
 	sbi->data_start_bytes = sbi->data_start_sector << p_boot->sect_size_bits;
 	sbi->num_sectors = le64_to_cpu(p_boot->vol_length);
+	clu_count = le32_to_cpu(p_boot->clu_count);
+	if (clu_count > EXFAT_MAX_NUM_CLUSTER) {
+		exfat_err(sb, "bogus cluster count : %u", clu_count);
+		return -EINVAL;
+	}
 	/* because the cluster index starts with 2 */
-	sbi->num_clusters = le32_to_cpu(p_boot->clu_count) +
-		EXFAT_RESERVED_CLUSTERS;
+	sbi->num_clusters = clu_count + EXFAT_RESERVED_CLUSTERS;
 
 	sbi->root_dir = le32_to_cpu(p_boot->root_cluster);
 	sbi->dentries_per_clu_bits = sbi->cluster_size_bits - DENTRY_SIZE_BITS;

base-commit: bb13fcd7f4385fdf64340e5561a26bd951bc3d78
-- 
2.53.0

