Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588986;
	b=W9D0bydrtjo3ZwgOB+15xP0hRU1bQTUzR4Qiz+sEV/O9Co6LHeN2Va1smpsYfL4/Zg6z
	 2s0pj6U/Eti75wmdnISmZf1wTrV5Cq5uHujMqFLlyQ0v2nA3n5u7oEq4BDUqh1kL2fLP1
	 efRsHV+QKac75UxrC4+nHE/IpWj5lAkZf9zcBcX2Gx1Pz0nVbNiUVBgxpgkAcfKVO2tY7
	 EUpZ2+E6QJ3Jvy+Yq61LGMNDjOo4Kqrgqlz+SnTuOwO8rGOAgHoFI/BBv6gIq27QnvOvo
	 sgVEYUDH7A540PvcDgjkH3SG7b6eUe+pzDRhlVHx/bguciQxUUcBVuwgnpWiQ2Re+DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c0gra5h3nHt2mmxx8JiCDv24m2aHx1tGR1O2lxkvWwM=;
	b=I5lNXi8ClQrFdRJYrIsum23GsZPHZCWImewePXH5JqnVE0z+6fbBFiVzl2jlbofUi6BB
	 swPAOD8nVws5bWzqzGBZJo8A8EYpyiSbswZl44UufKYvVEeBFJlsh5JzxYAiGoweqNLii
	 AvKo4sndU9Ql3+iuXwysxFuEc7/ny1Z5J64tE+fV+8xW2mYJ3C+Y3x2EsYUJc793BZkw0
	 5L33c4AFTrVZnXAQ0tJoKn+g1oV3Tu1exHXhSBB9gEmsOjgEQWAPqILMEIms3OHmFNV09
	 AurZVVSk/KY/sswvmGQLGyy1grnvrZXJOpddI+u5OKFOJG93m3C/XOoP7WJWAe+pj7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MktEIFKD;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13780606A339
	for <exfat@lists.linux.dev>; Fri, 18 Dec 2026 10:16:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13780606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MktEIFKD
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8f2288ffb7cso26876b3a.0
        for <exfat@lists.linux.dev>; Fri, 18 Dec 2026 02:16:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588985; x=1798193785; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c0gra5h3nHt2mmxx8JiCDv24m2aHx1tGR1O2lxkvWwM=;
        b=MktEIFKD2nNsysTiSN/wuSHqv6aVUXSLp8UPZVzNjXQXe6gAt4l3HsMpsmBKvMonTl
         IumLorP+HL/tT0/wBvKjb3gHPf8WuIHSSc7UCQQLmQLbZnandHdTYJc4e2faGCwyxHtl
         sq2bUwxESPYIEdqXLqB8ZAA1A+ArdtiisrAtGGH2R5oJIiZBM1ZYXpys7+8aajprTBjm
         hmLDIOfRdLlUE2CJZUNBwQ5VpuuuLak+xrLz3pL0VwdjxfhcX/5v2Ntqwtyz8onx1ZX7
         EKGwWo3lpHPrt1l/qV+X+JDWTFhIOWgMVCb/CfKTjrP4/xGMRuJEIxrsDPT77mwIfaxc
         oP+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588985; x=1798193785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c0gra5h3nHt2mmxx8JiCDv24m2aHx1tGR1O2lxkvWwM=;
        b=W0csZKlxKVOUxPA3aXBC6ObMwQbvZR6gJElTZNG++XHrnMTe+i70hTwmQFmDVtHlg4
         GCjymQ0CBT1FSgsgIlx7pFy/9HP+8S7VdJPBtyQOeBSGuUjsfg6fTN7npb7U3Nh5rA5v
         QtUPAGJtCHgbo+si8C6hxJnAQ8jjikGPr498UjhVEfnzkarrbrvs2oINliVn1pu9sc+L
         zFkUwymhh3U5BDSCDMBepT9Z0KyEjc0Bsu1Mz5IccgA0sZL2XFtWQWJS47BU5+3iGrnI
         m2bXOh9xJ2mxq0WNc3nrekSky7QcGiIPdsIkQdDaXD5ydGxE76GmHnTwXd3MidkwzlC+
         rvNQ==
X-Forwarded-Encrypted: i=1; AL+hErFi7FuEmY0o3g0Zct/3fS5a8kFBGrDXP+4sItU+lB/tgA6PuBLwEUvxiGhoK0+rJLU3AVFdRQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uF+O2Q93N7p6zZXNA9lokATHxgO+zZ/SztxmWBtu1ZgtqHvjc3Z
	lAjLeL7y/VArMBDLcidPsnHzf0JiZIMmrJ0DmRbL2kbG6/lAsMjdIZQd
X-Gm-Gg: AZFdTZf9hAhH9q/v0j+ZqEPqz4rFF0UJmaliXdZzDgWh4Q4sbhXks/mkQc2JRduxpz5
	DZS1JHIgIDTxrYreF0RYfofJHZDyB0T2tXGcjhoaMjnPB0nyqG3oDzc5hkdeRxEya9/aeuznHhn
	s0Ro58Es+ufsAWrYpXJm31ZcNVZ0rD521b1hR7ejq0qgljiszkxSwAw8OM1jiqNMhisF2qVXWEw
	vU340ecfztWDXxfaQEiER3OuwNqM0NtrgB8MHwTxUyGBg/YGIPEoOMkTqXMBSqWcw+yE+YxY20N
	X1Rf5kbbqkH8Qv2IU7IfnUcBVFbsR6bfUbxi8XpTWGrreD0j2d7QIldITFUA+EgnxdFVfQIHteH
	8Y5B3q4k3Lcy1Q6jS1p4FoR6BJmdX20ZItuh2CCZU55ILqExB6nV0THE0EHaSH9nTOE4YP2DDBJ
	rkN/npYgipjOTJoIRvviniDqEoDveP2i/nXPtxzUI4Po9+o9l3GOCWq3qVBYdmkO3OXupUTAoLc
	f1TZwwcIbhFFvbkyfUth2jP/WYVE6sEUXAKyXR10Cvh2vGK0ixE0Ll72Y7u62qVcw/ob70nR4Tj
	4P1ED9/5bt0QFz56dHjoSlzHOihXobzM9AtfWGL6CiH1cSsV4wj2+M4qNWvsLRoMU+4TgMIc+2W
	5DdHwWChm54xyhLl23cltDEwK7KzcqWzEQhkB
X-Received: by 2002:a17:90b:35c7:b0:3b5:29e:11bc with SMTP id 98e67ed59e1d1-3b970027898mr5907397a91.6.1797588985346;
        Fri, 18 Dec 2026 02:16:25 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:24 -0800 (PST)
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
Subject: [PATCH 06/11] hfs: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:11:57 +0800
Message-ID: <20261218101202.241119-7-zwwe1f@gmail.com>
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

hfs does direct I/O with __blockdev_direct_IO() to the block device it
is mounted on.  Add a ->getattr for regular files that reports the
alignment that needs with generic_fill_statx_dioalign(): the logical
block size of the device, for memory and for file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/hfs/inode.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/hfs/inode.c b/fs/hfs/inode.c
index 40c169d67664..8e3ad35cafe7 100644
--- a/fs/hfs/inode.c
+++ b/fs/hfs/inode.c
@@ -744,9 +744,21 @@ static const struct file_operations hfs_file_operations = {
 	.release	= hfs_file_release,
 };
 
+static int hfs_getattr(const struct mnt_idmap *idmap, const struct path *path,
+		       struct kstat *stat, u32 request_mask,
+		       unsigned int query_flags)
+{
+	struct inode *inode = d_inode(path->dentry);
+
+	generic_fillattr(idmap, request_mask, inode, stat);
+	generic_fill_statx_dioalign(inode, stat, request_mask);
+	return 0;
+}
+
 static const struct inode_operations hfs_file_inode_operations = {
 	.lookup		= hfs_file_lookup,
 	.setattr	= hfs_inode_setattr,
+	.getattr	= hfs_getattr,
 	.listxattr	= generic_listxattr,
 	.fileattr_get	= hfs_fileattr_get,
 };
-- 
2.53.0

