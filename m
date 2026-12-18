Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589002;
	b=wQh5PoDYHFFAv+Vb78mjC7R429NM6nTHohDJqrgIET2H1c4iQrZ3yJJ1/b997rOssBNi
	 4KExtf8mARZWOoas2Z7TBss6fNYyIUX7iV4E3rkOebZcBPFZ85Ivsn/vfLSBm8wvsvA4z
	 zyCXYsrtfpz8P/yJQ56QnbB5DpWBsIofP8wfbPtRu9m5wiYCb/8gNGr9NLYoUpARlguVl
	 ctaSTy9QzOxLk5jgO1ZCrpBJz7e8dWnEffCagXOLstjuT3uChnOZGb1I+/Xm9pBTCnq/p
	 rX8X9RZzrWBgsGmTZLlSvaU//DikDqShXO75SbwYPwzj4T2ndTgZAxNxtXxzv0qRwvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ie8UncrtSSkceAWtJjwsMLPeE88qsfGLzuhbyI+vtuo=;
	b=Y8HlcJVw+yo5o3N17xCEtnQwYqE9BOTY1ofjQ5Iuoe4QMkKGgtxEx0hlgNwc2CxXJ6tG
	 rYbtgvYl0LeLdMVygLyLZ+vsSbwZNxMCDOLPrzUOCw/TKcwr14edd7lGsIn2iojN9bbnT
	 oF3BraxQkZd4909+o1NlOjy9z7S+1xg1HLGe1suFDMIOfbfKQWxHjTix9edd+WwVcv57/
	 u47x4A282Q4G3MgwkBXPI3bq4+x28JoYOB0SqaPnMKJX6VecGMva4d1crEHOT0qp2rdYN
	 rsRx98TJwu+PE9ndnKbgfwVeeDdLIAOrXFPja8PmOZ2JBXH3OSjJH6GJ9hXlYxbfuEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yF1ynzZp;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56E9C606A334
	for <exfat@lists.linux.dev>; Fri, 18 Dec 2026 10:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56E9C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yF1ynzZp
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce3f88b84feso62881a12.1
        for <exfat@lists.linux.dev>; Fri, 18 Dec 2026 02:16:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797589002; x=1798193802; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ie8UncrtSSkceAWtJjwsMLPeE88qsfGLzuhbyI+vtuo=;
        b=yF1ynzZpwWJTj/UFi2Vjqyx6tMy+2CphljW1VFMBQWYhNx7cAr5Iej32/hoevljuws
         D9dKc2xk3q0/D/Lxxql/BjB4iWPdXQW85fzinQ7oUCvOE9tP37gH07zxu+s8NXjmH8LC
         9Dciv8OOiq0KrlsJ7XJeyv+stF7iT/buizRpXqvz1dMUvN814Jx4gURwZxN/pOC9NP52
         Y/NmBzz/JWc1d05JlUQSKHsZ/ukAIL1ctwTVudPXfk00hos7eGhFnS9r8ZNQ+mQBQsA3
         mSqOX7t0Sn50kHCqrwamcUCA0S9i49hNAv8Q0MsMpdilT78KH+2LbNQHbEsuarxLmPNR
         hGBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589002; x=1798193802;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ie8UncrtSSkceAWtJjwsMLPeE88qsfGLzuhbyI+vtuo=;
        b=LhxHHPHV8Z1JvR33F92CZnpwQkns8zohvSUxhljwz+ws7tkagYA1TF2ZQI/XdjRPp1
         K599gmeeX4ZN2zv1w0NZwMBCbIs0Db8RVa+L0gDXokDCv5tAEX2Hk89LZUlUYNjygonQ
         IBWkD8u6FsU6SaqHgN4MSThBq/YsKM9zjQ6Rtk6jTVlLAT9tlrL0p2lEy3vSXSv+dfL8
         wKrHp6mlg6OEZQze+v0WGwyxdSZCw7pg/Gzvlv1f74vR8R6W1hblTMZL2/LzStCCTaRK
         zEBv9Tt6wbB/wUZuO//86j/UdP+OYr7J1SnJNqrR7fImuy6unlvYulYafUR/oy4M07vL
         nCHg==
X-Forwarded-Encrypted: i=1; AL+hErHY/Bt0knp2fDaBgmAPE5IXLBSJDzbMUpQx4qTbaX6Egd0J/KpLb+djo4dRRgQKYrOPLl54cw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGHGC27VKUc2Trybpv73lPdZPbD1Js39UoFsPc8vLXInfgcnylT
	9lLE8iRkeu520XFqWgnfn36yK2EUB4Y6vnptx8QWY3ksbCxdfm6Z3fCG
X-Gm-Gg: AZFdTZeCoCpmV8OH86+iYd0YuG+z8QOpF8KcbkUbo7KZRkNwf/AdCkvPb5YOAeTwSc7
	keScDM8FUk22RKbqBCnumoYERjoS2RGB5wz5SNonPQyGK3lZPcF0eNktrqOYkafJ+33wSg9XVQC
	CiDO0QWj2Pn59VttJIjOnMaJMmIKwSu3iHIB/mIUOsgzHf9By2YhOIEWyjecs5CMvMNUGLjRjAT
	PazynSmZVOnnWAGyAteE/IfrNq5o9PgWFO4ZahuUUyDV2u5464VieR2GORyUg46LvjfqQOdBnaX
	6/rpOuXytrXKiPrnUXW+RPTBKA+ihd3w4g0LWaWwxi9B1VNn+u50UoXDr2ldFZPO8+9dIYEJ4g/
	JGlc8e59Y29acCHtza68Px/XJU2qSxN6NHFYmm5mcaWtJXe1CB+dKhUXMt2iC9FKTwvNNLN498x
	Jrdcx/5+ignJ/hv7hLLLMfbmPclQblEYxyHTn53hVSTnCbHiB+iF4TCZtnX5KpW1Z+cH4Mb0sGP
	fozX0Ej0yReZ5VMpN/qm/C94k3ryDMwHXapj+mAwDAIGZbPPdoUd6XlYoYwgMCkzCSfdCI1Y/HU
	mNoI7JPQutNREdilhe4ZWRcyXdRSrm7anWEjYKvfysUtmsV2jTC2Un96DnNVtzm+LTgJ4xWtMWi
	ejp38jzb9LPgxXKo5tuRVBwFf0ljgRdMPAd8+
X-Received: by 2002:a17:90b:1802:b0:3b0:9a3e:bf8b with SMTP id 98e67ed59e1d1-3b97013b327mr6645105a91.6.1797589001586;
        Fri, 18 Dec 2026 02:16:41 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:41 -0800 (PST)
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
Subject: [PATCH 08/11] jfs: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:11:59 +0800
Message-ID: <20261218101202.241119-9-zwwe1f@gmail.com>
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

jfs does direct I/O with __blockdev_direct_IO() to the block device it
is mounted on.  Add a ->getattr for regular files that reports the
alignment that needs with generic_fill_statx_dioalign(): the logical
block size of the device, for memory and for file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/jfs/file.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/jfs/file.c b/fs/jfs/file.c
index 2f5bb79c0591..23628e5aee38 100644
--- a/fs/jfs/file.c
+++ b/fs/jfs/file.c
@@ -131,9 +131,21 @@ int jfs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 	return rc;
 }
 
+static int jfs_getattr(const struct mnt_idmap *idmap, const struct path *path,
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
 const struct inode_operations jfs_file_inode_operations = {
 	.listxattr	= jfs_listxattr,
 	.setattr	= jfs_setattr,
+	.getattr	= jfs_getattr,
 	.fileattr_get	= jfs_fileattr_get,
 	.fileattr_set	= jfs_fileattr_set,
 #ifdef CONFIG_JFS_POSIX_ACL
-- 
2.53.0

