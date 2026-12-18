Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589009;
	b=cvn9nJkZA2UywbKFizC9zH690rH6j6h5pz7d7bF7McRCMawsjn9R4V+9+D1JtIJDLjL1
	 aukMg5xaqa3uN314ias7OJrpkBrCAF+YS2nTSPTHwAMS640Ffna0uSaW4PzwGi2iiQJhk
	 +rEbE4wTIjLz+UZE0QYjA2W+pXeosQoipyyzEIyLZAohDDv9KdHFygMYnA8fBuSX7VG7g
	 grQRugDjD2HaY2IVyCUZpbeDk9B/dzteuXWTelcMzOhG3J1oOZ5edYnw5FwMzXrz3KomE
	 ODao43etnPdeQ/MfyiczdeQW/IWfJGAlgfizi7l5zuOyyYmuVrip6czdlWa3AHvkX7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PSdvValAcH3ZgQQe7uQWSBCGVUA72dk4zn/bf/sXspI=;
	b=EOHLB7MAEwJ56l/Ex2umcUJOquVJ+f4H4DFqClKsMviuUlStwCHZXewGGnsLfzWq9n+O
	 EiuCssaEkV3KGIkChoDpby+FLrXCDhzC15cRplZaBQvywdHDgo/KevakrcwaLy2yQnAJb
	 jjlATZiod9M6OnaAuWHIRA9b5Jg50wszHR9mhseuqoYJyt87RZP7WbZ+7JN9W8pglZyXl
	 PCoaZ90ZUfXr5TrnNGp1ij4lcQaO9RgkRpL9SkN2GknetA3jnB1M7Gvia3Ix22s28c2lg
	 isofaqVGBIYvUmO3FoVefcYE7Sq8vU1H8Fzle6hFmfnCtMe5odJbsD2nFDCPSIyOnNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D8RNIdqg;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E727D606A32F
	for <exfat@lists.linux.dev>; Fri, 18 Dec 2026 10:16:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E727D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D8RNIdqg
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce1ded15e50so66701a12.2
        for <exfat@lists.linux.dev>; Fri, 18 Dec 2026 02:16:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797589008; x=1798193808; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PSdvValAcH3ZgQQe7uQWSBCGVUA72dk4zn/bf/sXspI=;
        b=D8RNIdqge+c958+Wx5j1LxKM+bsFyNxLtLNnrzvTkAd2C3dOE2/oGHc36pkh2ReXc1
         6WoVWVRANyu0v9zutvJ4A5ipBjUU9d3+/3JGqSgIR6u3s6fJa3bZf8rBUx2O7319LKNE
         a1eT9U4DVk9VW6SLuSWo6yhyd3bCADie512FIB4Xke1e0BPTwjj/JjmSpZFZDr8POmGu
         ld1MwQOtCnHEcpPMfo4gXtZFK9CIHolzitrjz9MIatpZEN7wrZKNLk7iSnO2QkkGtlBJ
         UB9LzhhM9/3KaJcThjOOyHBGadGdb9gcMTFyPggaXG60sAKHkMGMNT2zvqQBvv5JU5yz
         7+Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589008; x=1798193808;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PSdvValAcH3ZgQQe7uQWSBCGVUA72dk4zn/bf/sXspI=;
        b=Y7vKPIkW2VwvzM/Os7fHzl4LhXye6VAyE206zN0XEuUK+e9wjqs8rwWgHfByUzMPVM
         EwV+4QrQThkE2odva5BQlbuLsZtsWtjWb5ZvyaP9Zl1SZ6t9AtBUBbmv4kFkA3NoA+kl
         k4RDYMbOLLHnARFilnSrOoSWPGEep9Mr5QKjzIk/gnPUTMjuh0qfjubDquV7pOyeCvmX
         8IS2QIYbCBeOaYS0G7aNLeelFJufG0rOR+GiQ96Q4Vy8N1OXk0gJaz6G98N84VAi92dw
         Dcb3GNRNcK2PxuhHfd4wl2acvCoVdCWNG+Cl+pKvdtpFhMtubVgB4s/9Cw2hGCJ5hKJD
         5dfg==
X-Forwarded-Encrypted: i=1; AL+hErFta9dhLNE7NOu3VPZCidOp3eSgKb+cpRNvz3T02FoJZ+nFLYuFd56Z9AkNj8d/zlMRonF4zw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHWU3EBXgoi/LnSE1Bp2L7+8muDU1nGX+uy3uSqdrLNSw/syOLD
	oibezuFFe9uoDK2bQCGwEQfcTeqJ43ZTMNH2Vran9cdeg+ZH2PnH9MkU
X-Gm-Gg: AZFdTZeO+R0MZSY4sn7IkX+PRBQKeZfmfTLIZqvvWseN4eSEhSXBWEdpZtILKY88ZGX
	b9cn0gOuvVo5Uu5fElLd9wzqOBU/u0P9iIztzPmpXV5CqTanNo2Pjr5NWrEizgTrO6auyEvxwus
	gA6VHtJ9VLDem//8HNKU2mD3yi5PcMuBeinF+Z8BlaGXnExAlDSLVDPVAshZoMOB2am3DyjA4pY
	C78uTe0Yl/aSuJ0q1n7rZc0VZLq+isrjDJg79c52liBBJmz0G0P7MPLenpuQFjDrckiCzvzGJID
	CNeVY/4jxhy2bjQiB/iZrM+wvYmAiy+cxkdKwenFKLA72hpZULcTWbPswVihIdeBdKVLL/7Zu+q
	N1BdjTd3SG9xep7VoW7bC8iKX7Lj2fZinS+WHZ3VWbxZR3Zuv4llWQ58OBXS9a1ldBQ7OiSB9Yj
	DF8l+fMxKsL/2e43HXM68dLhJArw7qpQRSHEPzLUbTcKgixlCKRbA7QUxS8peqW6VHZW2j7pZxt
	8xmzKUbpUr35JZOpDTblCxDHM1sbaz2xZchMo8AjO5R3/NwHH/5KiyUePhixn4bFuYW10x6UkTv
	5+Dkp3ONzRdLejOrHVRhX4IJFAoQQF93DwRynDfgvw1x3Tmv+6M9V8Lm0hZnf06ixbFcAC4kSbD
	k0OGc628M8meEVCWE51Fbsw23Rm10X8cFMK4aZI8=
X-Received: by 2002:a17:90b:2d8e:b0:3ab:a188:b898 with SMTP id 98e67ed59e1d1-3b96f5b7220mr6649371a91.2.1797589008261;
        Fri, 18 Dec 2026 02:16:48 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:47 -0800 (PST)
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
Subject: [PATCH 09/11] nilfs2: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:12:00 +0800
Message-ID: <20261218101202.241119-10-zwwe1f@gmail.com>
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

nilfs2 does direct reads with iomap to the block device it is mounted
on, and turns direct writes into buffered writes.  Add a ->getattr for
regular files that reports the alignment of the reads with
generic_fill_statx_dioalign(): the DMA alignment of the device for
memory, and its logical block size for file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/nilfs2/file.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/nilfs2/file.c b/fs/nilfs2/file.c
index d1bf52b00349..9baad1b8654f 100644
--- a/fs/nilfs2/file.c
+++ b/fs/nilfs2/file.c
@@ -190,8 +190,20 @@ const struct file_operations nilfs_file_operations = {
 	.setlease	= generic_setlease,
 };
 
+static int nilfs_getattr(const struct mnt_idmap *idmap,
+			 const struct path *path, struct kstat *stat,
+			 u32 request_mask, unsigned int query_flags)
+{
+	struct inode *inode = d_inode(path->dentry);
+
+	generic_fillattr(idmap, request_mask, inode, stat);
+	generic_fill_statx_dioalign(inode, stat, request_mask);
+	return 0;
+}
+
 const struct inode_operations nilfs_file_inode_operations = {
 	.setattr	= nilfs_setattr,
+	.getattr	= nilfs_getattr,
 	.permission     = nilfs_permission,
 	.fiemap		= nilfs_fiemap,
 	.fileattr_get	= nilfs_fileattr_get,
-- 
2.53.0

