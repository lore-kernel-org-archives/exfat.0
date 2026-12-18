Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588958;
	b=UuU0LonvoouJWkIM/S0Vt83sxhOFri2wWLa4caYPk++OPTaPDhkymL9mAdQpuU7/Nqne
	 gGPe9fZ3OQBUcZABLOCB/7DTGHFqLFb8akCg9idGi2t1SGgJ/bVuXaj6ou8+DHDfgBk4o
	 652vCYhvdEusn5eV9q0TyHn4I3nC7/VvaTDx3bYFW1UiCBXKQ2g2b3iy13KdbpvPqQwN0
	 es022G5B5lRcrlHo48v/7FmLv9D3Rnp4J3w+gIAnl4HItjk0L5L/EUK/374hGv4YRD3km
	 det49nnjIsquhY97KSjZAD7vpaLiTIZ9Z2tiyNd29fe81Q0rg+c3hAf7x+IGn2CnY/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=En3bqZd3NFo3cl5k+TuAZvOFg3Yu2lSmK+U0fIbK3A4=;
	b=NC5TMOitaiVBHwQorU4p/asCFcEjKeft3kAm9ra/CeW3FjlAw7ND3/kWNOZtwHzKSNf4
	 oMWV85MRzCAzAMni4LtVgqciff6aG+EZeDZfj9k9ieBewz1Jhmf6OGvNucUMqnh6AVd9Y
	 ngK/Pw4aLTLS8S4TfAp2UFjkpKSBOeEvPb5gD5tjs+KGq0H+xJAkaX2/jeO53zj/zw8SS
	 qD5CmeeIDE/iur+FRZgJ5p+r42POAFSRb38PEhFIa0fkjbBkxjlW70j+4GhPBTKjlqjXZ
	 iEzE7nSsba52sU3JynrcZP9vyEnX+lG0QIZjP0l9cvOgccnLRz3DEJ9cL4164jNFDTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ct1vwYx6;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D418606A333
	for <exfat@lists.linux.dev>; Fri, 18 Dec 2026 10:15:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D418606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ct1vwYx6
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b51284667cso110443a91.0
        for <exfat@lists.linux.dev>; Fri, 18 Dec 2026 02:15:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588958; x=1798193758; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=En3bqZd3NFo3cl5k+TuAZvOFg3Yu2lSmK+U0fIbK3A4=;
        b=ct1vwYx6wGy0U0KJKv7EWqbShe8TZG8dx2DQAMWFrQ5ZiifYi6grrYQEdAqyelNHK5
         oCZ42edW9i3H3hZ+a0J/heIjhpGdQc+6T5UFLfASpEQ6d8lfnAoUPmkTn2xnRWkX0Tqc
         poUlUQYUbe35nLhl2FrJa9d0k8KCyLkf3SAM1q06W4Z8b4ze884YpegNNd0Yq9LfDH5q
         ld1QtHywpl58xyOaVzjCP1EGrop57RrUJt1x95Cc5JP6OftdlcswiFfyBm0/1aau3amv
         GM/AUNjDA+tAk+VYWcOGm0xhTK90wIV9YArfJ8y/AjZtfQDRCkrltnrG6C9Ytzz344Sf
         /OdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588958; x=1798193758;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=En3bqZd3NFo3cl5k+TuAZvOFg3Yu2lSmK+U0fIbK3A4=;
        b=y33LNeuXPv2EDtnUQBQN+6UotCB5B3eS+TCHA5zQPg2o7cnSx3EIZdM1eRlVuAzFeP
         nEBH92XFqDYbPSJuz+aVJkUaApWw4bOIuZWR7UVXlwC4Z6uioa1CJf8rjfg53uP5OHy/
         L4qODO1i4yEUA5r5fBriTsCXzzJlc9zdlzQa1GyP0SqAtXhO2M8FJ2UnkoNC5HMPD1Py
         GMUNXtT9A/aBOBqH0jT916hFwJd5g5FyDkd75U0vR/NKnlkyReZzNUmII8W9zAYq4pq7
         ztpjI8eRj7MulVjl5EWPnkI3aedKfvXmqhRqHxyElDfM0FZpXwjLSBGcjPEof5VklPD2
         l2WA==
X-Forwarded-Encrypted: i=1; AL+hErGnf8oxg9pRLjYrlZXWwryDEf54nG8tj4bRnumcUBDSsBJ7SZ1tqKtY7ghZiQLY714XAm8Y4A==@lists.linux.dev
X-Gm-Message-State: AB4q+uGx7uljWHhq0tIvxoZAuE0GHBp6bmYerrh2L1/0g9x7v7XZhVMw
	uSJTm/FdPnk1luCi4AlVPMhxg905nLrI+ee830F0Dc4Isl9shw/lYXBO
X-Gm-Gg: AZFdTZdjbygANgg5EKNLzAH6Po/o6EWD3UVGDBW260e8fnGZoq8siuEIYq92xSSfg9J
	ABFYMF/6nDQxMhq5Qyfe/00sVH+TdD/eCcB/frUI97WNhFo6/tJUwhtTSfTjvOmWaYk0m9Bx/Yq
	79IF2ol9Zu0ctyH7BIYOTdj1Bds+Kt9EvUma84ehkKV1J97tU/1p/OJ2P9Xg2O05dBTrm6Ih4jq
	WdpSIa0t4l2iFHPc7P3AffbzlVzv5RVrDn2a5NDEBRW8WcUzNHU+fmc1iLkvFrVn9o/qDDssrjJ
	LzEs98IgoD9Ha/KjJow98MYwEbUW5Gmh4RrHK+gjhRV/uh4p4wMrf0+CHmx0yDMOd85UbYhntb8
	9TSjzR5LJIZIqMECxCYJhtXNSg0mA+HAL9QXTkLHQuugSYXzEdT65b11CeebqBX0Pc6b0M60osf
	JEsLrLPpJjVmYN+5ytV3d0KFSk2qpR3DrxdL4bs7ePZ0IyCnsJhZFet/+b6OXLFROwH5iN5MHgR
	y4YvYFIaikIdlJSH/bRqgRWYOn2IHAg/h8VyUDpjVADIFfUweM/4fnY1PLiacH/zamatMrKq9Ee
	KDXMAzxhE8rm0j19aL/WVanW0Zo7I5KgYpNGz7g06PHTEHU8seB+FyToWR1ioBDgchm19sUSQ0C
	LOmjMeT+7xk7yZoUptp6RiLaoSeggrZhjDgn7
X-Received: by 2002:a17:90b:52cf:b0:3b8:adae:e1d2 with SMTP id 98e67ed59e1d1-3b970165039mr6161006a91.4.1797588957662;
        Fri, 18 Dec 2026 02:15:57 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.15.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:15:57 -0800 (PST)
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
Subject: [PATCH 02/11] affs: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:11:53 +0800
Message-ID: <20261218101202.241119-3-zwwe1f@gmail.com>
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

Files on FFS do direct I/O with __blockdev_direct_IO() to the block
device the file system is mounted on.  Files on OFS have no ->direct_IO
and can't do direct I/O.  Add a ->getattr for regular files that reports
the alignment for FFS with generic_fill_statx_dioalign(): the logical
block size of the device, for memory and for file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/affs/file.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/fs/affs/file.c b/fs/affs/file.c
index 23e088a7ed4f..0774cf7401f9 100644
--- a/fs/affs/file.c
+++ b/fs/affs/file.c
@@ -1012,6 +1012,20 @@ const struct file_operations affs_file_operations = {
 	.setlease	= generic_setlease,
 };
 
+static int affs_getattr(const struct mnt_idmap *idmap, const struct path *path,
+			struct kstat *stat, u32 request_mask,
+			unsigned int query_flags)
+{
+	struct inode *inode = d_inode(path->dentry);
+
+	generic_fillattr(idmap, request_mask, inode, stat);
+	/* OFS has no ->direct_IO, only FFS can do direct I/O */
+	if (!affs_test_opt(AFFS_SB(inode->i_sb)->s_flags, SF_OFS))
+		generic_fill_statx_dioalign(inode, stat, request_mask);
+	return 0;
+}
+
 const struct inode_operations affs_file_inode_operations = {
 	.setattr	= affs_setattr,
+	.getattr	= affs_getattr,
 };
-- 
2.53.0

