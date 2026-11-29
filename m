Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795991478;
	b=qyNtlJ2HVg43ujJYWHjRwDcL2aNLVnd7yS9shxN03W5FB08ztYG+kroQ9RmZHcNgtUr9
	 xWUE+w8/bfaah0TvtufXr8n9LB+NDyh3qwYIl9whXkgnS3G5uAyEiCm1BEf5DpQg/aKtZ
	 9T4+PwqJijFdPVt/h+EZpiw9Oh+0Q+DxpA58C6Xi60+ct0w2n0lNVMpH1YsCdk+jXJnRn
	 dNhlsdRJqx53QvpAhAL73XDE/b/KTs3kmJKKtabihdI9SovKeac6vLbZ5uglyp39RCafb
	 Uy1N8uGdUaF6F//3rLBaFuwlJeyYVGFgnNtgLYi3mvuq4G96pJoBwKTt2gO+594Jw1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795991478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+GxME5KWK0mepbJwajCdBSy6MXZTSYHW7Vvit9j4EXc=;
	b=qtFh/1vm3II0pYGU000GXPf1K/pJ3W7ZP1oM5enNEcN0Wd5z+Wy5LiDJkFHHh9pZTVBv
	 Yj+mTVcc6XmZV/TpyGqS1GQGfJ/Jar540NQ26c39gznzc9Z2lruOY//ISPEjkO57o7anC
	 5iXo4KuG6NZMnJJ97aLQfhUhiHbfRc2gYFERQ7G4ZunlX7Wxqpkv0bdUN2eIUMWUGH0E3
	 JgvHnqyMpVRgyHFPwBsoTrtJk/qja1xO73bM6KRXlhAE+Jhxke0+ew2dcBNtb8ZLyaiYS
	 tKEVLuCYof0Ya5PkaXOEdGCBCD+yTZ65YlQqpnMyriIaMDGwpsQlgvlQHC28t7PGyOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ilb9o9r7;
	arc=none smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23E58606A329
	for <exfat@lists.linux.dev>; Sun, 29 Nov 2026 22:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23E58606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ilb9o9r7
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-53ec92375d2so6058567b6e.1
        for <exfat@lists.linux.dev>; Sun, 29 Nov 2026 14:31:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795991476; x=1796596276; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+GxME5KWK0mepbJwajCdBSy6MXZTSYHW7Vvit9j4EXc=;
        b=Ilb9o9r7HCKgxA8G80Y5rvsnAHP+4qCCOLjKQxzgVe3hJ8lsZ9XOR92gHrgJ47M5p8
         BqCdt3GQyJywtPDrqU/t6AzUPjowHDa43RsdHHMIZSiQThMX/tr8PXavNLXu9cD+qgWG
         w5LGODFH0cGGRNfZZW55EyHcz9Fkl/dgRnWctcgL7VqyRDqLbgrOl7JZgWPuV8N4Rs3X
         9BaXMBVJAWaLgyCnprOw0dYoGOWK53fr/hFn6NyFFStxk/wSuuPgKOvjBJaRb8TCmM3a
         bWkj0XpVwyBfXaKe153gxFgxJBLMvwwG9yEN07JKPI+TEDS2tokQDveExISRaQjly69/
         lF3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795991476; x=1796596276;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+GxME5KWK0mepbJwajCdBSy6MXZTSYHW7Vvit9j4EXc=;
        b=dzTwdewi1re4B0/5ethL/ZBxREP6PT0WxT/bVBgWiCKXzCl2GX+n+K2m4dQC/6tVmF
         S7m27RHe0mPbdyOFe3umLhus8qVB5ody0H+e9kiDO8cXoXwi7WmzIvmBVmri6YBkQIIY
         /kQEqZE843E1mlLAcqEamB0Ib3L83wQKGqXjiv1xp8EC7gsbFD6k+2HKPZ/vv+DNKdq7
         h4iQUFn1PDtba1FbQ5XU9FilhmSJqET/VV/+ZaXVq6626Zt5bB78gpeo1tpQH6TchLK5
         yoe4RAHB5CzG3eG7jto33/Q9zpkfTAoej/XDgUhSbyCFuhJrL+v+xirx/HV5zin8V6k8
         btGg==
X-Gm-Message-State: APuU4Z8jBSD45yCf51UOFqQobtHQ/uOtQhcfYsWQd1XdUpvMXpmEzZD7
	bJus+VhTo/L7Wd9uQrGPEnZ2Vv/EhtIrOEh6CD+sSwnztGrEzT2Tg/aj
X-Gm-Gg: AZFdTZfRwFjBYjNjPfFzdo43fmTd6W/cnNurHcGEBPdVsku9A3aSEUWTST2JtmjUvd1
	h60BDUoEZW6wdqThWBN++lajaOHGGLhAzSdroIYzomMNfMnZq2j+YwwBKtssQbSCO+Qe9YNhzgl
	j5+Itc79TVP21255oOcHW4IxAUQX9yVzmbLSs+kaIO7cQB6wSAtfhVQl8aAuH9DRckq0MvTsfzB
	B3ssNeHji91gRnFG4Visz+cZK0NEnomv7Uq/pdW8cZPZ4CYJ0Xs9NhPukfXuibrvzQxH1M1VJnZ
	dfxukcoMsqnHIm6qGsCyGtAd0IHacmzM5q8c1qXK9dGy/Z9uMBmTNl/ThJgraWvoCaVdBFlpcu2
	9lg8ZGKYYn55jcP5NISUh2Zibo9fFr6/o2tSXoWFjiO/QQxVWLWyQ/Cz3aybfZj3FQfS/ZD+6Cz
	aE2hkGHJdyh8UZAgsKTiA5EktFg1LqTUToExd9/QSzX5qhTpTlK1sQcDdAiPNoVF0Y5aLkeDXqW
	pRZm8G61xkU1flDmd7XARhaqG7Lh5DaqLJjYua/FTd291KkqxafiBBZbXvukqr2y0LD/HVsYjpz
	h23xYCdUo/tFUUkZ+yVZYarOUyuC8cFxYl/5aQ+9yylJEJq9mhj37348//Zd8XANZghTOrvGwM3
	U//ZO2JqvLbIUA2bCkdTVP7nmqIH8+juEZXLO5B69Vy65sefz
X-Received: by 2002:a05:6809:27c8:20b0:57e:c3b2:d6c5 with SMTP id 5614622812f47-57ec3b2eb20mr1122923b6e.53.1795991476045;
        Sun, 29 Nov 2026 14:31:16 -0800 (PST)
Received: from Wes-PC.localdomain (108-212-132-20.lightspeed.irvnca.sbcglobal.net. [108.212.132.20])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5f7ae7dcsm26131648fac.8.2026.11.29.14.31.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 14:31:15 -0800 (PST)
From: Wesley Atwell <atwellwea@gmail.com>
To: Yuezhang Mo <yuezhang.mo@sony.com>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Namjae Jeon <linkinjeon@kernel.org>
Cc: exfat@lists.linux.dev,
	Wesley Atwell <atwellwea@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] exfat: free directory cluster when zeroing fails
Date: Sun, 29 Nov 2026 15:31:09 -0700
Message-ID: <kernel-exfat-dir-growth-error-v2-002dfcf028dd@gmail.com>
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

Free only the newly allocated cluster if zeroing fails. Allocation can
mark the temporary cluster as a FAT chain before it is linked to the
directory, so set its flag to ALLOC_NO_FAT_CHAIN before freeing it.
Return EIO as before. With the fix, the failed extraction still reports
EIO, but the bitmap returns to its original free-cluster count after
remount. The healthy extraction still grows the directory.

This contribution was developed with AI assistance.

Fixes: 5f2aa075070c ("exfat: add inode operations")
Link: https://lore.kernel.org/all/kernel-7be3083ed7a0fec5-v1.atwellwea@gmail.com/
Signed-off-by: Wesley Atwell <atwellwea@gmail.com>
---
Changes since v1:
- Free only the new cluster when allocation switches to a FAT chain.
- Preserve the original EIO return and its callers' errno comments.

v1: https://lore.kernel.org/all/kernel-7be3083ed7a0fec5-v1.atwellwea@gmail.com/

 fs/exfat/namei.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/exfat/namei.c b/fs/exfat/namei.c
index 307a2130406e7..f7cc1b4f391cd 100644
--- a/fs/exfat/namei.c
+++ b/fs/exfat/namei.c
@@ -345,8 +345,11 @@ int exfat_find_empty_entry(struct inode *inode,
 		if (ret)
 			return ret;
 
-		if (exfat_zeroed_cluster(inode, clu.dir))
+		if (exfat_zeroed_cluster(inode, clu.dir)) {
+			clu.flags = ALLOC_NO_FAT_CHAIN;
+			exfat_free_cluster(inode, &clu);
 			return -EIO;
+		}
 
 		if (ei->start_clu == EXFAT_EOF_CLUSTER) {
 			ei->start_clu = clu.dir;

base-commit: 36edb65f309977762fc001c17dcab748bad4b7c1
