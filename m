Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588979;
	b=EjNen9MuqhFc8onZzz2QFTGE/hoWaW6/93UQaL+r0tp9gnHwaRO97OPaVg71kYGjw9np
	 8z8NTKODDuce5Ile32nZEOzVK0f9ivQYQPe7TiJ+M71qpEaQjwm9efGTFb07lvrvLQZCg
	 vjn2ry4izDasssOoLxmJq65tVNJi5Sx9qs+KQ2ljaGCtpmDPa8sXghvZllTymKsaoIITP
	 2u55WoPOIukQzPqj5SlxciQlp7bpPp9rhbngPoVsixJXhBP2mhOx+ZtiFwSI9asGY3sG9
	 Nx2ub8HwOqsHWlJx2gUslZ7OqROJ+v3iWFEyu7aCfDuYayavECNJ4SEqimW6QUKngjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wwdaX6FFCIIPk2KdY3sMal7RvcUxdSM6IqDxfcPu51M=;
	b=OC1zIzCK0a6RWmyzAaVgpBRskDfJtBPxKInoYBWLM9LrLKZpgLDZ/4HWxjD3UizDFy5e
	 9N4lYsLT4ii+uHT9CKNAGBbZPWYhfDxXQRMwzdu0P29mO0RUrnVppl/O5l73jcYhcPJ6r
	 gQl1My/BLuGB+XH1/8LIGHgr8Z6sfvZPpRzuZXn44nOEkkpoDIWoc23qrLt/519/uHV5S
	 cuCAj0UA9YQreGg3MQfuSdOM7bFsAiuzxb95nCVpN7ksLIddMlPoe+kig6gVgZ4HPbttE
	 cq7OkHMRViL4LAjB28Tp5gJg4g3ahALS7LTDKB0trCQmFDHgP5rkwFpvNwUF9S8J+Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PAdGsRrV;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E283606A32E
	for <exfat@lists.linux.dev>; Fri, 18 Dec 2026 10:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E283606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PAdGsRrV
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b5912156e9so254033a91.2
        for <exfat@lists.linux.dev>; Fri, 18 Dec 2026 02:16:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588979; x=1798193779; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wwdaX6FFCIIPk2KdY3sMal7RvcUxdSM6IqDxfcPu51M=;
        b=PAdGsRrVwuYkqnnGpARZCYJo56eMguZ0qXqG2FiJOhgZP15k7fP0ms8nQA8BB3RrRz
         ZxOt2w+hpU3DhxQmwFYChrafXJKeNQicn/3lTpinoJoo7uKIkN75foOThpVlcQeeY3Cu
         TK7iH/7SS/Y1LgENS8DWSHOkomNjLI1HiqcH7hwpRcdxHyIKqeqGfVfCMFFOtsnZM+wm
         gTVDRp1d9Ep8KOvXI+149FUchZ8kPTYwD53QsDdiW8nxWTgNjWtXMKYiZhQsb1Pq3Cgr
         Kc0+Da2Ox00dlWQbasI40Ys9l+VJxhOCE4xJmOx00nN67NLONcFTSLkKZ34cQbV4MzvA
         R1LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588979; x=1798193779;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wwdaX6FFCIIPk2KdY3sMal7RvcUxdSM6IqDxfcPu51M=;
        b=c958u9Oy192B/2GpSDBlbM5Vz+CEP4UKuA4ZD84ZHeKAhF9RPTloh55h+lL0WI+6WU
         LqNjtFdJaieMO9hAWGKGChISQQbHwZA639X68vrdFQgujidZQqanh5fO3wEjjiP5jq4Y
         8+yadMn4MxGBP7CALYXzSfUs+EZ1ksu4EOZHdOO9gOVaEN4+fRGK+3dFUM88wfKLatpD
         fFxuVVyfbMmQpXa5yLIJmBFPgF/HMTnDL3Xd+HEBsGqllcBHauXk4bfI6K/fssLzW/C8
         kGdiueDD/bolP8hrJq0AY7sHNszVG9B96rRddGrv3V/KKVwZc51iVB7/+AhQm8uaGDeh
         VT8w==
X-Forwarded-Encrypted: i=1; AL+hErH5taUtlUIqxdirALkgu47ryCeP5JF68T2yw7j2q7buwoS5YKpLN/lHC7HA54EBzPpHHOEeEw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGXwb07JdSrRH1aR6wY1InnL5m9Z8+HHfHFs0Te4CvKLS6GYFZ5
	9uYxcbUi9pmXP5PMQw3AcbQutw5Q8mDfK1Alswq21I5q7uEMnlNXWHRd
X-Gm-Gg: AZFdTZf0GQCpT0Alqtpfhh26ZTM5knERzgeM+uLMUhvpovtPFxXj8G91f07APY2eeC+
	H4O82tEea3lTrMx3DCQbNctz8/zlwJW+lZIMea/oIyOSzSjZexDFAoeyRxpgqr3/tFOGfC8vVUi
	Q2kqdY6az3Sy3A+TwtEQO+SZaUCVRgnPbBdaqlpprHuvdOCANtE54p1v2pgOE+Kxs/hyN8TfT20
	a/FA+CoVnBUQnYP+f3fwZtWYrfXNN93+m58woCwWNd9GauT7oiAzffpSG63NBd0RzQTFk4+9iCd
	lz+9igHQcHrROcj04halAdVEO2YTe9AoLZhZ7jB0aXds0N5JEgibdxnq/k8WKQ6+TfJa2TQgus1
	ZUs8CnJEamctvxVSVzMr1hp3bQN/OxD5MJhIUosOAli1HhfSThc7kKoaygWDab5ZqfskYHw6Rmj
	s1JeaPxwFJd19yMnEg6hed6wl0YshZq+pu98s0iiOsNhb+A2v1oEOJIci7UlYAgHElLdxsVR5rN
	7jwPupgmrkkgxsz5WZAR1HCDeldDhOYN4bWk6Bgl51NHXWUmH6lno7RZyAHDAmIwTqZbf8/0vZb
	b9lFJGBEXXaV+5B9YM4+l12tx88hjRlD1ELnKgy+oFTo7esFXzFDxT/ieo4e7FSM61lRzy/qLkF
	uloQXpWKeA03fd7F3XoUI2zndocilENe6Z31O
X-Received: by 2002:a17:90b:1642:b0:3b5:dd3e:8fc8 with SMTP id 98e67ed59e1d1-3b96f197969mr6556722a91.0.1797588978835;
        Fri, 18 Dec 2026 02:16:18 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:18 -0800 (PST)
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
Subject: [PATCH 05/11] fat: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:11:56 +0800
Message-ID: <20261218101202.241119-6-zwwe1f@gmail.com>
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

fat does direct I/O with __blockdev_direct_IO() to the block device it
is mounted on.  Report the alignment that needs with
generic_fill_statx_dioalign(): the logical block size of the device, for
memory and for file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/fat/file.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/fat/file.c b/fs/fat/file.c
index 70583e791bdc..24d49991f04d 100644
--- a/fs/fat/file.c
+++ b/fs/fat/file.c
@@ -470,6 +470,7 @@ int fat_getattr(const struct mnt_idmap *idmap, const struct path *path,
 	struct msdos_sb_info *sbi = MSDOS_SB(inode->i_sb);
 
 	generic_fillattr(idmap, request_mask, inode, stat);
+	generic_fill_statx_dioalign(inode, stat, request_mask);
 	stat->blksize = sbi->cluster_size;
 
 	if (sbi->options.nfs == FAT_NFS_NOSTALE_RO) {
-- 
2.53.0

