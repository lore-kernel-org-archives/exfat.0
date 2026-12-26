Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798268010;
	b=aROXnDGNRKkqR5t/uRvs16Finr/dv6t+4G1FaO1uUndtQce6wgF4b+adhnC7NiicSoq7
	 9g7SOzlNUgC6wGF6nsShhx5HEblu0d5oboWa99i4qKgVRXTEFWNaozsYTdZtvI00d6v1M
	 OHhTUcXeizCnevNvuYdsw+Gx+dE8N637/PBj8NpLnUzY19tGYouP/U2GjPbYdwpt9sXJn
	 KGWeFy4VqfnK3VZzCHhdLbbEYGv2Zwc8vLZL715AZooNbwQ7gHi3vF95pIm72cM/Y60hc
	 aIWDht7Fr2VnB6HCC2EOpPWUHRtjv7ZHCwxj60n48guWdQbu59Vqsl42Yw9epsuwZEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798268010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nKFPbSHrBIW7dd99blASAlYsVvOXQBLWjdGcwkUFkQw=;
	b=glMwQi6XLy3xVMUK9bhK1g6QYHs85HILpOPVsHeIeAf+G823BJMt21Y7BYTm4qRFjhuq
	 OQr7YCn/g8zoTulPW/1qZI5MYF38a+6Gb/vC18RPYEKVVGGbst/OFEjy25ehq6pRpbtD/
	 BbGuhMjv1rRPIZWMHPh65plPmjroB+8zF/qZF/d81RQnZZdvWEOMaujIiN6OLb52JOu1I
	 3+/jXQ5dX1brw91ySJxbn3GY0byrItGlsOM5f+h3MrVP+ZRixoH7G3536skPwFt8CfmDE
	 MJuXRClLRaQqRY4PekuGckd85gL9TFh0pD/ACY6PN7KRmSBoylFDbzlbMkxhYjnSkaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=opnrY3WW;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E10C606A31F
	for <exfat@lists.linux.dev>; Sat, 26 Dec 2026 06:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E10C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=opnrY3WW
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3282db206d3so5044006eec.0
        for <exfat@lists.linux.dev>; Fri, 25 Dec 2026 22:53:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798268009; x=1798872809; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nKFPbSHrBIW7dd99blASAlYsVvOXQBLWjdGcwkUFkQw=;
        b=opnrY3WWP6LnxhNRI8VNQPIR+Es7Nz5FMruriokqYPL6lN3jrBYikrxOUUUWaW2Ari
         zzIQ9GCHg9o/Hp+2XiySwoqNXSEtUNcH6ev3ncrFdB0tA2MKVDNCs/BGHYs7JvGpzPJ0
         SMoFrhNXvLu7+1z4DKj7p7oF3p6ge7GTqtmwh/rSLBAM7qllXEONEmAVL5B74O7hmHWw
         ayNK0bXaQCktVZ76vFe3z2vo3bTp3K7OtdrebbmkXz551LGgnHm3pjx1MvmhSVamo/xS
         xulWtgx3N6wyJxdW+7CtlVmNZTwKuoOoT+uB0yEgb1YY9szdFJx15XzzDT6R9FOFvbwv
         sZqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798268009; x=1798872809;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nKFPbSHrBIW7dd99blASAlYsVvOXQBLWjdGcwkUFkQw=;
        b=VTYYaqrIIbyw14QuhJv+QKyNXEDCahvxDQ5Z4R24O73Tia2IEwa+RxKA/71XmaFaGD
         S8R0aC45jdC/bdleu2I8kgedqhuy4n3SZr697C8jjsL3NNpUZopvWU0iLPtX3eZ5dpxK
         isDc/UlMeotEmgaCQUiaE9Eu671rH3Rw/IhSEJTVablC3jRFiT+VEpZN8SIfQ3W9Dh8i
         +/7yQUOP53G95Xo4LTPsELtis+YQSTtImyA/IiOaaaDyvbVQxJD7nME0b0oNAsvwHiCd
         PyXl026oIt3DxFaCvJZ4TUWleU3m4ZwTPX8BCZaKQ0ckAxSvbGMIuTJuVp04M3DBlYD2
         VNeQ==
X-Forwarded-Encrypted: i=1; AL+hErFQLQcKzTwWsFBS+QwXm9jg8AI5EMeRcftiXCnzXPXzoB7gIic03RnJJGJWORvbolRBZDm7mQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHGqvmJIId6VtuJsqixLVHnQ2WiorJ2TB/u6qPwSHjl01e/ca3T
	XeZFjLFAFJg8Cqun4lfInUo4OXAqkV2JGpYzo9sohJ5LN47HS0uqio+1
X-Gm-Gg: AZFdTZcdnmkSN3tzWOHccY51gqCkeRAa9Eng9OhW4i5wQro28osOwrPvAYtM6rfKJCM
	GkaK0QRO/S+Mh097NrGW7l9lC1BuZyRlaI0SHZHSRNTJ8t0+pACahm9cmjjzzg4OBbzE2JoXc7n
	ARzLmMAxAWAfLeUTI07IMOWaXONY/pZEYBEP+gpMl8Q2HbskU8fwEx6tui/tUchLeNI77F5sltV
	gu9Y0OKowpem9GbclUMeHbafzuEQmYhvNVOUJeLoJFT8QyT6XUwgC/7SjJcCBl7GdRBQiEIubS0
	qWD+Je8l9tF2T/n6xu3K8N+yrdBAj8d/e+BSSBCiKE4EtMLil42vZ/eaY8bTIVefBokCmraA11B
	+NVX47XB9rf0scFEVeO92wwGqsAzRTOp4Egv8AFNNORyuHbXx/rAzOGgBKllf4klJfsTqEko70T
	yeer4PGyPuBv92hZm/77nT568IQpl/15bNNYrtOT/neiRzh6NLbVEefT+xVvzb5EML+FePUI6WU
	g4pt+v6at6rcg99E8yjVT0aRJtlWKJc5NCD7m2eT/WebCG3q6OyTDzCu1RN4uCM9Q5Ltaqruha8
	H4Y1lDGzyiZctP8MOhgyis2GcT4lRNvOMxqB/hJv9k6kMcjah5Lax4QXnawQchPFnBRGsOPEo92
	eZAH2BZ0s2zM=
X-Received: by 2002:a05:7301:9c87:b0:38a:bd7d:df06 with SMTP id 5a478bee46e88-38b2791031emr21758822eec.17.1798268009335;
        Fri, 25 Dec 2026 22:53:29 -0800 (PST)
Received: from localhost.localdomain (104.194.92.52.16clouds.com. [104.194.92.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm44796842eec.15.2026.12.25.22.53.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 22:53:29 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: linkinjeon@kernel.org,
	sj1557.seo@samsung.com
Cc: yuezhang.mo@sony.com,
	exfat@lists.linux.dev,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH] exfat: skip same-block stream lookups in exfat_readdir()
Date: Sat, 26 Dec 2026 06:53:25 +0000
Message-ID: <20261226065325.379610-1-xqjun0315@gmail.com>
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

Commit 6b151eb5df78 ("exfat: code cleanup for exfat_readdir()")
stopped reading valid_size from the stream entry. After extracting
the name, exfat_readdir() still looks up the stream entry only to
drop the buffer without using its contents.

When the two entries share a block, the file entry lookup has
already checked the cluster bitmap and read that block. Skip the
redundant location lookup and buffer acquisition in this case.

Keep the lookup when the stream entry starts a block. This preserves
the bitmap check when crossing a cluster boundary and the readahead
at page boundaries. The entry set validation is unchanged.

Made with an AI coding assistant, reviewed by the submitter.

Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
Tested on x86-64 under QEMU with lockdep, using 512-byte to 4 KiB
sectors and 512-byte to 32 KiB clusters. Checked getdents64() names,
types and offsets, including seeks around block and cluster boundaries.

With temporary instrumentation, one scan of 512 short names on a
volume with 512-byte sectors and 4 KiB clusters made 32 calls to
exfat_get_dentry() for stream entries instead of 514 (including two
retries at buffer boundaries). The eight readahead calls targeted
the same sectors. These are helper calls, not physical I/O counts.

 fs/exfat/dir.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/fs/exfat/dir.c b/fs/exfat/dir.c
index 46514b13be..1c9d9ce982 100644
--- a/fs/exfat/dir.c
+++ b/fs/exfat/dir.c
@@ -140,12 +140,15 @@ static int exfat_readdir(struct inode *inode, loff_t *cpos, struct exfat_dir_ent
 				dir_entry->namebuf.lfnbuf_len);
 			brelse(bh);
 
-			ep = exfat_get_dentry(sb, &clu, i + 1, &bh);
-			if (!ep)
-				return -EIO;
+			/* Keep the location check and readahead at block boundaries. */
+			if (!exfat_block_offset(sb, exfat_dentries_to_bytes(i + 1))) {
+				if (!exfat_get_dentry(sb, &clu, i + 1, &bh))
+					return -EIO;
+				brelse(bh);
+			}
+
 			dir_entry->entry = i;
 			dir_entry->dir = clu;
-			brelse(bh);
 
 			ei->hint_bmap.off = exfat_dentries_to_cluster(sbi, dentry);
 			ei->hint_bmap.clu = clu.dir;
