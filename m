Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795900782;
	b=a7yNggcQg3qnK7BKojI82OI+riPLlYv9iRLv10RFQJQTU+vNcf35u3vxOwR3JdSgQI/w
	 SoQiPo19WS44Ler4WPUquagK3baqzkRfybggQgydYp+P3jO7o01hofISExqU/Y4y6QVSj
	 iNlP1pe/I89nXjJZm8XnZqDQZRTPdyUBdbkgMuJewnalLeDE3IYYe0aO5VYYINddVys1P
	 QOc9w5Mxsgtyll9/71Wb6SDL4m7X5oqAEjn/PR+BymYFC3prFxaO99dJfSWdJPY63lKUi
	 dUPyPgRR4g4OgbFJU051bLtVcYq0uDaaF/OA7uBpUxcMqlQzPJbsrrB6b3PtmU2tasg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795900782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=jJn/mIBvpFGze86EWeVJTlkFQhdCqhk98dRSKSw0xuo=;
	b=1h3pGDMEC0K2wCbIYfR8Ks34YNDgS0D43YtT9Qdh80qQ5rVSjcx/cf9DbFOOJVQ7BH0T
	 5UA7muwepu4abLLOASoVSMsf/IHgKdBF3GzYtSLrBDgU+c4ZDq1EIIiLaqRmpcVkzw1Zs
	 dtKWSmZbxOOcKbvkKo95cFqq/Cpo+l83Lw/z1cj4S0JoCGjtk3yCS8TX4Hxym+4KnP2ty
	 /+WS8QRrV6mz4VV9G5yaTufq33seS6eQo837AA8HQvCT4tZxOTk8LBhdJm2Cj/eSlZ0Jb
	 PNQL/YPo01BSK8phGisJADP+ZxlHrkFQ/oqzZX3jqh2xXbX6nLoIIqHCC/D1iN0U6QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=stmZcq69;
	arc=none smtp.remote-ip=209.85.167.170
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC8BF606A321
	for <exfat@lists.linux.dev>; Sat, 28 Nov 2026 21:19:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC8BF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=stmZcq69
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-4af81963f35so6495343b6e.0
        for <exfat@lists.linux.dev>; Sat, 28 Nov 2026 13:19:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795900781; x=1796505581; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jJn/mIBvpFGze86EWeVJTlkFQhdCqhk98dRSKSw0xuo=;
        b=stmZcq69qMjlhUJ/hA6Gyf3cHVfRSArGfNd340WNiALIfvKDkS8XEsn783O2iXqkQj
         C9OxooCFBnfnq2cEKM9D7JuLUDxKy8TUefmvisx/h++Fb3q0fvs1PbuEy3rtRsmO0KrV
         XxMntN4QE+UknDo6onuN0MohfuQi8rDjj5eJK7ZHckhnsTHdqmklWs+HAECF0KEdY8Xp
         0GuwyB6nhRgBAwK2UhGoa6vcbgqk7jLBGWe/XIZ1WgmW50YaNiuYlq5D9hRcfWrKLQ6B
         CESjromoHU1YOzu4CN04b7x6kWQ2LB+oJ38WBgouCDaq91OfI/bBBJqOqmYLhhQWlZG4
         RmIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795900781; x=1796505581;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jJn/mIBvpFGze86EWeVJTlkFQhdCqhk98dRSKSw0xuo=;
        b=fZ4C+c3SpcZIvLE7d55i42IXiwuMYn+KbtZuJC9nIm6ZGEoY0Ij6HMUF/iAYmG4ZUn
         f54brrMG4PbFg93VTbJ2qvuUfd6sT9YrSfNWItYbFU0AQda0h5C7SWmYg5XdNmnZSXUw
         /Z3tdGx0wTfaUfX2VOAzz14d5tnoLV29PTczBRskJaYgLZMKKZ8JWUFKVm5bkee5o6AN
         //CFszCklaqsdqN1/nqs1LoOtfVsMl8hR3Gq9NfUMgns8+T7449cyYY9rhRsl0Hx7aUg
         dviGaFSC8BXl8/2hbGwVbj4/zy/680NGGCIqMuvzAFunNjYZ5Lq4qlLHUuMQ6XFeOmrr
         Ij5A==
X-Gm-Message-State: APuU4Z+h3yH4p4i8B0swzjqNzbKa1BSgLk8wkDW1kiR+mJOV7ogAw4l3
	WkKWsrO5abE332PAmdDKnzFfbPQG+ki+tHq3qEyMsf5s1Em4Rn5mpoyV
X-Gm-Gg: AZFdTZfYyxKHrDvIKC5uedzIDYcFqIlA4KVsrUGcob1Z7mh9XCsPa2nChNTdPHD6zV9
	gtOa2GE5IOiTXAwoxw1/2HPtF7cEpU8D+YGFzzgt8K8EMkzRoeUylZokLtNgo1Gkv9ge7VTG9EV
	Icfo6WYCCcNlY6JFRXoSfYqeimqgILCd/mOn3YeFV80i1Io2cMxcwYI3/nZdd2o8Wn9xc4NqenJ
	nzjHJcR4YAcrGgWh/F1A66BwGI+MdRq//c6/8hWD8lgGsMyMTaNuaiKn7q+mJzCG9q7gEuLwVqj
	I2NQCRRyy6c+1YeSRMOTyw+2ZvAZzhnfIUgevT/0Mr+j7vXOlzxaLA8ywxSNJkoPYt33CUkE0Uf
	LgDT1BhOIF3X6/K2JvZIMXMVcyHCcl3ZiwiS74oVuvXaJWG4ZEs165V8Xo9NYGhKYgjjR2rK+ZZ
	Go7XctfdvUGSbcDqgJl0PeVNJ6eUEcb+1p2qBqy3I5b1gk2RZl7UDCLPHs0g9fcHCMTM7w0wc0d
	z/KcoOzyREXXNOe0zq8qu5vo7lxDMZx+7zbCQB3AvWIBrY63QLEgyL0EciwEhG540t5B1ljzlte
	DoqO+2SxOPo+DCfpygMZRt0vHG1bnqFyfXRzwlKHHVJHqyBqi9dz5J5eylXq/G/FL1O+kl/pC8a
	1kcNVVleVbqt1giojkXadeaXUJpBiKTV9503bKdyGtWx5/l3eK1/QF5hrSR2fGUof+YYy
X-Received: by 2002:a05:6808:c236:b0:539:4d53:170e with SMTP id 5614622812f47-57a0bb79445mr30482954b6e.43.1795900780738;
        Sat, 28 Nov 2026 13:19:40 -0800 (PST)
Received: from Wes-PC.localdomain (108-212-132-20.lightspeed.irvnca.sbcglobal.net. [108.212.132.20])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a3485a164sm20219780b6e.10.2026.11.28.13.19.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 13:19:39 -0800 (PST)
From: Wesley Atwell <atwellwea@gmail.com>
To: Yuezhang Mo <yuezhang.mo@sony.com>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Namjae Jeon <linkinjeon@kernel.org>
Cc: exfat@lists.linux.dev,
	Wesley Atwell <atwellwea@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] exfat: free directory cluster when zeroing fails
Date: Sat, 28 Nov 2026 14:19:21 -0700
Message-ID: <kernel-7be3083ed7a0fec5-v1.atwellwea@gmail.com>
X-Mailer: git-send-email 2.56.1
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

When a synchronous exFAT directory needs another cluster,
exfat_find_empty_entry() allocates one and zeroes it before linking it
into the directory. If the zeroing write fails, the function returns an
error but leaves the new cluster allocated. The directory has not grown,
so the cluster is unreachable and its space remains unavailable.

In a QEMU guest on the exFAT dev tree, a tar extraction to a dirsync
volume hit a targeted block write error while extending a directory.
Tar reported EIO and the new file was absent, but the allocation bitmap
showed one extra 4 KiB cluster in use after remount. The default
fsck.exfat check and repair both called the volume clean.

Free the newly allocated cluster on the zeroing error and return that
error, as exfat_alloc_new_dir() already does for the analogous path.
The healthy extraction still grows the directory. With the fix, the
failed extraction still reports EIO but the bitmap returns to its
original free-cluster count after remount.

OpenAI Codex identified the missing rollback, drafted the fix and
changelog, and prepared the QEMU tar extraction tests. Both kernels
passed the healthy extraction. Under the injected write error, the fix
preserved EIO and restored the original free-cluster count after
remount.

Fixes: 5f2aa075070c ("exfat: add inode operations")
Signed-off-by: Wesley Atwell <atwellwea@gmail.com>
---
 fs/exfat/namei.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/fs/exfat/namei.c b/fs/exfat/namei.c
index 307a2130406e..d077051e7ea2 100644
--- a/fs/exfat/namei.c
+++ b/fs/exfat/namei.c
@@ -345,8 +345,11 @@ int exfat_find_empty_entry(struct inode *inode,
 		if (ret)
 			return ret;
 
-		if (exfat_zeroed_cluster(inode, clu.dir))
-			return -EIO;
+		ret = exfat_zeroed_cluster(inode, clu.dir);
+		if (ret) {
+			exfat_free_cluster(inode, &clu);
+			return ret;
+		}
 
 		if (ei->start_clu == EXFAT_EOF_CLUSTER) {
 			ei->start_clu = clu.dir;

base-commit: 36edb65f309977762fc001c17dcab748bad4b7c1
