Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393916;
	b=LZAxfWahpdGBOKsk7AewAxOd91Y5QVB0gtopkEGDGy6YSQBqbx2d/C8dXmiy5j78A4nq
	 /msyB/WCqDlqt65rOqdhpvbkhOIbBjPygq8ZQMFrXPwecmVcR47w8v+7O2+txy+ThZ2dv
	 XPH500fowq1czEZf2Q+TNJiq6UedrAJpLZQkWvg99ljK8wa54whloiyB2fcJp8nMkqWqA
	 HMxsyiCRPLtbWy2LAavkf9d8GG+eVPPaAIGmkzGeFrQcc0bd1G6zh5dhde9NPiRTuWOKz
	 3Fz74qe/1NlxfsP0bKgrF5e5oG+yirq7lF8PqVVVklI9K6s/gZG/EgayNRASrrRJz8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PkDlpyp50oz7e9buIng1NbRmLcX7lREquBD3hL+4ZWw=;
	b=DxXnf6oRVcM5UIVtrOcdHWa9nqDUx86OAVu20wwchsalTliIKa7w7COKWSEAaulncjgj
	 cGlT0XnYK/X/PnYs9KoySv/PGmRU8uZzV3fDnk09qfYDtAghyz65vCPbQ+tMT776GvfrL
	 8PdwllwVelVzeSlvWqAJgbFoYj+91XvTzL01xi7AawDWLPbzlJIGCWULKxCo6LLfZGo71
	 tafL+jb3+VEp9zYxrjaB7Z1687uNwN9ICUDgyrapKUoEhCU23jphyro3v+DoK1TItuTqh
	 8XBV+5xpmdghLgEgAkb/cKPQ/jjZ7uJM02VC/1UA4Fr3yu2wtSFB5ZbDmXrHCtpqT3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QvQ/t/Fq";
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C75E606A322
	for <exfat@lists.linux.dev>; Fri,  4 Dec 2026 14:18:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C75E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QvQ/t/Fq
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f02ee04378so9811155ad.1
        for <exfat@lists.linux.dev>; Fri, 04 Dec 2026 06:18:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796393916; x=1796998716; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PkDlpyp50oz7e9buIng1NbRmLcX7lREquBD3hL+4ZWw=;
        b=QvQ/t/FqPFF4gvUy/keng5ACoF4dGhCLsqlC7jQO05SeDOafMUVgWb//iYuI+udT9w
         cs4LCZ3HYbo1248N86X5kjOYDjAp41DJIAk4hi0aRn7EcGMJCPCXaLm5AiINw/67Jour
         BZ4eUvysVUV/Vn7SQM3scABcy0NHnhFkZuYuga1VNMGitjPC6t5NG6o2FZ0akptYLHsp
         +Yk2fFb8E94aR1LovWLMoLIceM23DavXQsmIdtW5M8RhPwJxVrjYuDUzNYbTT51gGDWN
         AAuto9OQ55JSHhc41Zag4syjwzKRUmQ0HVjAHGOFoe4kZxUeE0+qJo/QlNoJeOPL+DIl
         PM+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796393916; x=1796998716;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PkDlpyp50oz7e9buIng1NbRmLcX7lREquBD3hL+4ZWw=;
        b=y5ui+knkolPuCFFrUfZ1ndViovUUEe7YZzv+QqRb2LZbPZpqRgcMDvAiQQpJNlNP/O
         e32M5WN1UtTq6khRZ1uLVsG++RrRQW1dzkGSR+VUKPj7rauekO1NqhvlYG8OukJ0Pip7
         in6BGl+9uvpr5H+uYYsOHPClgSw3cTu9VJFjDR0+QiqiiMm7yhkaleVXZJ4Ik36g84Kx
         stXuIhcIiH51rhs4ooouOtN5phSzsuLsP2EY9wIVVIqbzgBJnKIfHTdktaSYzyksVWNe
         qmvAJ6SveOVf2pUoOj/5mZaAOK09JRRurmm5+gQTVqp8olW+h0XMLMiBKWNmL3w8dpFn
         iZwQ==
X-Forwarded-Encrypted: i=1; AL+hErEuGn4XNkK0J6oKqcRsvNpAYxafy7x4bgjBAmCmfgAtFHlrQYoEVjkaaC7RGfGnLCE1qf2Zag==@lists.linux.dev
X-Gm-Message-State: AB4q+uG1BECnLIIF9SIRBYJ+JYnakOHw7jeZjQ0StcFJ8Yq3uJjghO9M
	+FtOs4Xbk56aqkfEc0heiP+pCq4lsU+3yhCqX7C82YUzQiOHFvC9yB0/
X-Gm-Gg: AZFdTZeKkyAFV5NEs4lpAkueddJIc4AzKUwWOouWUlHYd45mFW0KIeBT4n7eemEaAb0
	jShEm1xEYdox2cVmdGZbzb9Ej47ub0ULAVbf6cMiuSQqTgWsteNeojMiYsdnkT8vdEGxIv9jFjJ
	uVvmMXaWu/WtGNMUCDmjgnwNAPcZ35zVVOYDtGHrgT0REi35kmm5/+lzHhdsQmcbU0LymSZ6a7U
	7SVNlrL4qJ7l3H9kmNU2gzkv2JJ4t0d/0OARq+HdXKMwPIdw9jEEFZnSZy4p7mmqpfDynd+I/tL
	dg/27iB7D58pMV8KwXuAzuBXu9iqNpgQyxe54IzazWXOAqQndfmZRNiFoOpNqkyemmElA7T7hmf
	eHkm1caPZ9m4e0lJTFP3eBVj10MKt3hrg15Vzz22qhd17AtUQkGA3GQGQixB+i0G2KeV0PyvvY0
	/C0vJJ3c4QOM84TMC/ZpaCD1C7jkIIGzlXLEoti+3/MlCVakUUJVQAfMMOuIV2MpS0P0vURLhCF
	rOhGfaDfwzUak1UANNWSF0MqCfJC/W+ESk5rh8VEqgkbgA1W+9Pz1sCJnU6clAYX8jq2w/qZ7vV
	OO+VulrxxfgCEq1HzATUnDX/vDeKTncq4FLfz/Lyn1s=
X-Received: by 2002:a17:903:4b43:b0:2ef:eb06:387 with SMTP id d9443c01a7336-2f1ba1fe21dmr19475475ad.47.1796393915776;
        Fri, 04 Dec 2026 06:18:35 -0800 (PST)
Received: from localhost.localdomain ([47.100.192.162])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79412c1sm12943855ad.50.2026.12.04.06.18.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:18:35 -0800 (PST)
From: Yang Wen <anmuxixixi@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	dxdt@dev.snart.me
Cc: yuezhang.mo@sony.com,
	exfat@lists.linux.dev,
	Yang Wen <anmuxixixi@gmail.com>
Subject: [PATCH v3 0/2] fsck: detect and repair duplicate filenames
Date: Fri,  4 Dec 2026 22:18:10 +0800
Message-Id: <20261204141812.2939068-1-anmuxixixi@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <c08193a0-6488-40af-8bed-ba81e016695f@dev.snart.me>
References: <c08193a0-6488-40af-8bed-ba81e016695f@dev.snart.me>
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

Detect names that differ only in case, then preserve the original
spelling when automatically renaming duplicates. The renamed entries
get numeric suffixes such as -1 and -2.

Changes in v3:
- Keep the case-insensitive lookup and regression image from v2 as patch 1.
- Add patch 2 to preserve original names during automatic duplicate repair.

v2: https://lore.kernel.org/exfat/20261126150920.2761243-1-anmuxixixi@gmail.com/

Yang Wen (2):
  fsck: detect case-insensitive duplicate filenames
  fsck: preserve original names when renaming duplicates

 fsck/repair.c                                   |  74 +++++++++++++++++++++---
 lib/exfat_dir.c                                 |  26 ++++++++-
 tests/duplicated_name_casefold/exfat.img.tar.xz | Bin 0 -> 3808 bytes
 3 files changed, 90 insertions(+), 10 deletions(-)
 create mode 100644 tests/duplicated_name_casefold/exfat.img.tar.xz

base-commit: c79c942e4091dc3351f757c68fd3f3e06025dfcb
-- 
2.34.1
