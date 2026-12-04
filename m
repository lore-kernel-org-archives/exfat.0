Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393924;
	b=F0XSrV32hmMHCuwJWc8SXIA2S7YQDslJEG1APKaFTHO8aVrwG4JH829CuCjbr80qCT3i
	 RKsfuxcqO9+Nuv65UZ85g62OniQnBrS1bbZzE0EB8JeY4LztTZ1PScE+jv5Bak3xO/mCd
	 xhMnagLFSc+sFvyT/tWuKl1p/DLxe0drd9C1P6I9eC089ct1t4oQ+61++g5kbqqWLsp37
	 A6XzwdHxQdtnKh+Q042YC0VKPx0oeuW3hauiauuGywIG/3huL9ojX3o9OQOpO1y2/sa7z
	 n9far3ynprnEJPNvj+lPV3In1KqER6iORkWC+ZB2+AAXmAIAjoG8vdkEGUFrmegd2Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=grveix8FmNi/BhDpmhape2Yewlm0nxFWvTyO8u5m9Wg=;
	b=5TszOZsn4FxGzxcXE/xRPKaoXfyM5qonAh3PsOu/DmPMH950benLeOM2qBzJmiQf0BJ/
	 v9gAc6xPbKp7//GXFeS4HHul23xWwYnOLHEJQ19L4VPq4/1/VF9UmdTjDajvzwPc0ew+p
	 mwAUVJ/mQmR6p6IfZvNmUikmuJsa+GSTQGvbJRs19HkLJxL9HDAEp3mGeNPdV0C8XNToX
	 VR0zygLUjM7c+3SKEAj0HtNBl3sLLsySblGlaDbNVIATvJ5b0dv/Pd+Qjq/z0yf8m1AQK
	 xmledeH1t8sOl0hPIhedyeMMMLCtuo/gY2vzxRn1p5/kUtLbq7HOqA3VIAOQFF8VJcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="NeTJ/Pbs";
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DBB9606A322
	for <exfat@lists.linux.dev>; Fri,  4 Dec 2026 14:18:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DBB9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NeTJ/Pbs
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f0426a65e0so6331235ad.3
        for <exfat@lists.linux.dev>; Fri, 04 Dec 2026 06:18:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796393923; x=1796998723; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=grveix8FmNi/BhDpmhape2Yewlm0nxFWvTyO8u5m9Wg=;
        b=NeTJ/PbsSefrdpVWLT5pXFIXmOalzUdcu0Dj+eTZmGkuFdNmV02CCR4sEx6ejKj+a8
         OvmR5/ILZfXWVTmH+mEtmg9lmwQlf2GMF6kPyoPlurRqzZYcB7/0zzd4ihEj0vRTPHH7
         P5Wxui2lGS6A+0LTTFkgfUFpjz8Bv7AGOuL/ueOJiUFNeKALmLEmFarqewsHmCP9WXPz
         BvVo6qKP1xnOwNQFcmP9Vi08qRvzHuDNf3qgykAZOKtc9aKiisPzoof4Ay/hip/qzmsr
         k84FEa2ke6UyULXnuMAi2DTCkxS9w+mAoRMdS6YZeiWcLaOdTH4GR1zKSA3erjEA3BBA
         RCbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796393923; x=1796998723;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=grveix8FmNi/BhDpmhape2Yewlm0nxFWvTyO8u5m9Wg=;
        b=K9x0rkabY7HL6yENt3qoeWZHQUv7B02S/b3z4LsvYNJaPJBAkFKA78cxnhgLWuGY0v
         zFsXfRxPJh6nHMI+RrNggl/74LEi7clpc1Qv3xUsKNAkJ5WFcU1b+B1CFMpNMa7JYvjb
         Vxe5R1s8CEYXdFH+skvlwNOp1zLeqBhTw+hSbPvROrjxNi+ouCpBYmKnZuk3YBrn1GUo
         5nZj3wPZjttv429L+Hs7d/Pp0SonXq+opr6rOf3QFGV/jB4LIGJor8KfTJIZVMq47WkT
         /i1f8EniwEkDeJ9jQO9ybtsXMqNWhXq7/8301tm5PO1zineum9CkOofIBgT55bPK6ky8
         lvjQ==
X-Forwarded-Encrypted: i=1; AL+hErHG9jWU/lA9FVkYQryQhB4z7ZggT1KZCAqFt009PzsFIdQKui+sdeSu35vG4+R0a+bfDDN+DQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8R990zvXw2FQjfN5WwAAVo807m8/hYE6F9lgLqCvp8Tg7jHNEj
	suzYwgMqRxhkLdAOSft88GwjZr488i0WFYyGW4ipfMCVJewyXpLUxudM
X-Gm-Gg: AZFdTZcu5Kr6StpRVeX+GcdDJ89JGGihR/yjHbE6ufK8/M8leQ+7a66io+4tCsqZaNT
	gc9/KpJH+lLs3oDuSz0ZMsIPx1nonsVs9ZTMu+nn/vmxLkNv0RJiU36xjleiyF0swlvKDxLdR6V
	XjsfdinDvaJnCfvEgR4JIhqmAxZdSHevpQqlOn/nQTW7U0AXLITPQMGNMUi4KOzbiaxqEUEZp/M
	gZDdywJz+NhZzbbUrwFeW33/Xnfzh8R6Jy4JC7IbSoqRKENgAfErhaUy3ybMvtHkomS48B+rAfz
	HHBANKmQVsrB5qqsJHS3WbwjFw8ttOoEm+b4NSRsdXrHjJhLy+jGVJdo6A2oHm4TOozIyIhkuhX
	4ix/a3bPXUpeOfHJ4OgUPu/AZgNNToEhyEUfT8xkkjXtkSZK6qc68pN3UjV2sVTd9bacBPVaJ3b
	aOFbomwSe3iSnsoYSLJQi2kbMqCSpObTXPESL53F9F5rPIvBiUSrYRCIwVS1jy9Lo6x71WcoP07
	eyHXhYT0Cjd9IJ53cEBWvFulyjllkxl1lXOOGNnQ4+yY0y4AcFvruPo0VbqaWOrnw+ecskef1Ct
	n8rEKTSJqxcPRrgLPhDwnAZ6i2lG8YLTLYUQ9RglnNA=
X-Received: by 2002:a17:902:d2cc:b0:2dd:ad73:c98b with SMTP id d9443c01a7336-2f1ba12c05dmr18495185ad.35.1796393922797;
        Fri, 04 Dec 2026 06:18:42 -0800 (PST)
Received: from localhost.localdomain ([47.100.192.162])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79412c1sm12943855ad.50.2026.12.04.06.18.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:18:42 -0800 (PST)
From: Yang Wen <anmuxixixi@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	dxdt@dev.snart.me
Cc: yuezhang.mo@sony.com,
	exfat@lists.linux.dev,
	Yang Wen <anmuxixixi@gmail.com>
Subject: [PATCH v3 1/2] fsck: detect case-insensitive duplicate filenames
Date: Fri,  4 Dec 2026 22:18:11 +0800
Message-Id: <20261204141812.2939068-2-anmuxixixi@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204141812.2939068-1-anmuxixixi@gmail.com>
References: <c08193a0-6488-40af-8bed-ba81e016695f@dev.snart.me>
 <20261204141812.2939068-1-anmuxixixi@gmail.com>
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

exFAT file names are case-insensitive, but filter_lookup_file() compares
them with memcmp().  This makes fsck miss duplicate names that differ only
in case.

Keep memcmp() as the fast path and fall back to the volume upcase table.
Add a regression image for case-insensitive duplicate names.

Signed-off-by: Yang Wen <anmuxixixi@gmail.com>
---
 lib/exfat_dir.c                                 |  26 ++++++++++++++++++++++--
 tests/duplicated_name_casefold/exfat.img.tar.xz | Bin 0 -> 3808 bytes
 2 files changed, 24 insertions(+), 2 deletions(-)
 create mode 100644 tests/duplicated_name_casefold/exfat.img.tar.xz

diff --git a/lib/exfat_dir.c b/lib/exfat_dir.c
index 9b63b04bef5a7355e99858ba4bf76907ff170622..bcea7f4c10e778043be8aa01da4d0d596b343740 100644
--- a/lib/exfat_dir.c
+++ b/lib/exfat_dir.c
@@ -551,6 +551,7 @@ static int filter_lookup_file(struct exfat_de_iter *de_iter,
 
 	for (i = 2; i <= file_de->dentry.file.num_ext && name_len > 0; i++) {
 		int len;
+		int j;
 
 		retval = exfat_de_iter_get(de_iter, i, &name_de);
 		if (retval || name_de->type != EXFAT_NAME)
@@ -558,8 +559,29 @@ static int filter_lookup_file(struct exfat_de_iter *de_iter,
 
 		len = MIN(name_len + 1, ENTRY_NAME_MAX);
 		if (memcmp(name_de->dentry.name.unicode_0_14,
-			   name, len * 2) != 0)
-			return 1;
+			   name, len * sizeof(*name)) != 0) {
+			if (!de_iter->exfat->upcase_table)
+				return 1;
+
+			__le16 dentry_name[ENTRY_NAME_MAX];
+			memcpy(dentry_name, name_de->dentry.name.unicode_0_14,
+			       sizeof(dentry_name));
+			/*
+			 * exFAT file names are case-insensitive according to the
+			 * volume upcase table. Keep the exact comparison as the fast
+			 * path, then compare the canonical characters when the on-disk
+			 * spelling differs.
+			 */
+			for (j = 0; j < len; j++) {
+				__u16 dentry_ch = de_iter->exfat->upcase_table[
+					le16_to_cpu(dentry_name[j])];
+				__u16 name_ch = de_iter->exfat->upcase_table[
+					le16_to_cpu(name[j])];
+
+				if (dentry_ch != name_ch)
+					return 1;
+			}
+		}
 
 		name += len;
 		name_len -= len;
diff --git a/tests/duplicated_name_casefold/exfat.img.tar.xz b/tests/duplicated_name_casefold/exfat.img.tar.xz
new file mode 100644
index 0000000000000000000000000000000000000000..d941e14ffd6e60a09aaba928ad02519bc7ce6f4e
GIT binary patch
literal 3808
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
C<x|A~

literal 0
HcmV?d00001


-- 
2.34.1
