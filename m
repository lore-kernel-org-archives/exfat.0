Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678943;
	b=jdKHsMtW7I7vb4wUFlzqJUIuusivKViQZ69Yd05L9pmPZyMTSDWuGVHPo54sPa5+p6i7
	 XFHwmpAaZh9T+O5JYw9SdpAHl0uBGgRRolaEGMZYa9ubqzbfoRxQEkrxTlMdj460sdiHX
	 Fs43/Dkm2A9NoV6kGS9FMXbbXBebFFTSWLUISmW35WgQ5wdbe0y3FpRqrlCPWknqh7Wu2
	 7U2LPgrIiqxXwdiXMNIwWCMRThtLVOdUbcbcAve+brMfSSQfRTHPQnMX784sR5WEFfld1
	 0oyF/E+qJCkw+b9md7XD0G3jb0B1GdkfsEBowK+IsC9I1OPtp3Gs3qMLDPhX+ISYaQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678943;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uHIhdiCoY9Hj/U5YvTQqLYh2dwWXKQjIOjx0E8XmnzU=;
	b=LBmQ+nr3OdHG+LVkh69LZcyB+ykIRor6K6V8q6lDfukRGB2joLQVPlv3HW9upYCr26Z4
	 oVzBRA9tu26T8F93kmplJ8ffAoFZ2c5RWWfu0yUrZ1JUL8XcBndb4ny7tpEXlV+jKtk+P
	 cNjZxzEflfQpJY5jQGG7sGYaO1XgYDgE+NlEfhGeCaDv73vFA1wjAAIdGzP8p9W/9Zuhd
	 ubknzh7Ak0/XYHC38k6QKJGI0WBY92yVIE7DwF4MFrEf9JnXPkSdOmwRh1+vbMe6876aX
	 gE3tj5+DalM89khRmpq5/4jVnFF5Rx+yn2YDoDPovyOYi+RY4FV65/ifh0IxqR2KWgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NDgRN7Oc;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97297606A688
	for <exfat@lists.linux.dev>; Thu, 31 Dec 2026 01:02:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97297606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NDgRN7Oc
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8f237ff31d0so3741595b3a.3
        for <exfat@lists.linux.dev>; Wed, 30 Dec 2026 17:02:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678942; x=1799283742; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uHIhdiCoY9Hj/U5YvTQqLYh2dwWXKQjIOjx0E8XmnzU=;
        b=NDgRN7Ocsh/8eSAot2AzdJ0uglBRPuWe6ejeHL/uzdR5nmvNkMyGf6XajQ9LIVP5iu
         N0wotOwPr0797C0+FoD7JsUwMermnmJrBlkBKCLbfCr0Oa5xmd0dSZ4P/+Q5nP1Htme1
         0H94x5sMY5N61MN2uKhh029WEYRnnz+R3omd4vPFF8Ib8hYyrrteL+1Yc2PCyva6rJRs
         AT/7oDIHGV4mf7QUinm+WFX7c0ChFRAh36zoHFPABfSLzRlE/wjD13SIRaB1nK8PO/YN
         +eGQlu55GWEX2x2/EdeRrOuSGJ3t6vuxFNt9lo92mlxaOhyAfO3YpfFrbuM7juakoU6O
         64rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678942; x=1799283742;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uHIhdiCoY9Hj/U5YvTQqLYh2dwWXKQjIOjx0E8XmnzU=;
        b=jsDSyEHNjd8frtfbCsU7TPHWRCytmMVyrNtv4Q7bd3Btg7BYWctsit/TtJfFEHVNRJ
         7ttd0byGEryRGid5vhBiuvI+0d9/Ffu4S+KzurnD0MZrCWnSKKQ56+/RSo8aDguFu6cf
         n76gY9XQmbmmbI5WUdLmBOqq9d9nYiKT4jHMYKSi3B3EDpXraVB9bp5SXTaSPrhVez/p
         LJKBh9Ij9cimLhmixD8bug/Y2HeMxB2JurN+JM4R6rQWI79jepQV6Qwuqq1BZKr46bBZ
         uBKaBe+tEw70Yd9Qv+n9I7MelHaGkFGwWV+/mbCSYiYE0/47Threfw/LnOsOpiXi06ow
         45aQ==
X-Forwarded-Encrypted: i=1; AL+hErFOgiyx/N59M1ZqWjMDm1ikCVLCMMC307T0SUReqzaz9S02sutSjT3uKOj+bf8G/YZaIYVM0g==@lists.linux.dev
X-Gm-Message-State: AB4q+uG7F7F/WtuQvSzq4HNKZBwhakPgH9cpVYdM1NchOtcd/7ByrB/W
	c83hBJ/aqHvAAiqJcq1IgjVY4cC6BCxOGb//DTZqfiFuPAOirU1d8R7e
X-Gm-Gg: AZFdTZeGTG8LzCUloMN1unQoMTaK0k68dsRazqZjk6h6AJ9ri6qe8iLGTNJlkohrEjd
	1HsLwK8dKD4z1qa97MWrpbzlzAIkFYI85gKndFiQmuGeHyQO6M1vL8j+1G0f5dBv7tUoX1eme10
	LRvGZ5wAfoFse2MAVzzmgH8yUau8Fr8lFc2kS1AoTisecxAdc4M7OBmIgMNmrihxmkJys8jtsT1
	FyoDbFYgn3VSlA+kw8XYFMbn7aMpishPw9OX5iHJJ9Z/rCeAbmgVlyMTkrckE0JaLq3JP2AVDDE
	OXr5hFqdDSF++WdgvcxPL4EljC2S/NodSIMJSIJFO1QlYOKTBJ3+w3ECt6tKlf2wn7Yuetu8yPg
	3rxVUNXk/+oF+7pOv0fEsYIxVzsFAXF3mHqGc9WoEx/Ul1vg1gAdtDnOCusBTaMNWr5oW0jPFb8
	x1zZ5dd4dNtjsNEkyNQxo4qmQ18S7OCzAznzAkvOOui6ORWcO60SgQXFhW+wk5nhIDweqgpT2He
	U0s6GmPx/aVgcaGT96aZFTE8i+Ys72VjXnlSsR7xx06AAvXzpnw0K6ZsDiQfW0bx2yBKFYm8XJw
	KJY/QxLB8fxufy9+3B0Ezwa0DVPhefUsqliViugDddVy50fo2rUrDkYn3BxyzULSy9GDFXHsT/P
	bvkdcLu6u0Q==
X-Received: by 2002:a05:6a00:a93:b0:8e1:b5e7:a95f with SMTP id d2e1a72fcca58-8f274d70649mr20407116b3a.24.1798678941736;
        Wed, 30 Dec 2026 17:02:21 -0800 (PST)
Received: from localhost.localdomain ([112.10.199.210])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b276sm25407472b3a.20.2026.12.30.17.02.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 17:02:21 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: linkinjeon@kernel.org,
	sj1557.seo@samsung.com
Cc: yuezhang.mo@sony.com,
	exfat@lists.linux.dev,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH] exfat: report which option cannot be changed on remount
Date: Thu, 31 Dec 2026 01:02:13 +0000
Message-ID: <20261231010213.255074-1-xqjun0315@gmail.com>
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

When a remount tries to change a setting cached in inodes or dentries,
exfat_reconfigure() returns -EINVAL without identifying the setting.
For example, a caller that passes both errors=continue and a different
uid gets no indication from the fspick() file descriptor that uid is
the problem.

Return the name of the first changed setting from the existing checks
and report it through invalfc(). Keep the comparison order and report
the effective mask (fmask or dmask) when umask changes both. The legacy
mount(2) path gets the same diagnostic in the kernel log.

Made with an AI coding assistant, reviewed by the submitter.

Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
Tested on x86-64 under QEMU with lockdep on exFAT volumes with 512-byte
and 4096-byte sectors. Checked all nine fixed settings via fspick() and
fsconfig(), including mixed options and umask. Rejected changes still
returned EINVAL, with a diagnostic readable from the context fd. Also
checked unchanged settings, changes to errors= and legacy mount(2).

 fs/exfat/super.c | 44 +++++++++++++++++++++++++++++---------------
 1 file changed, 29 insertions(+), 15 deletions(-)

diff --git a/fs/exfat/super.c b/fs/exfat/super.c
index b6e826e4a..b440a8706 100644
--- a/fs/exfat/super.c
+++ b/fs/exfat/super.c
@@ -789,6 +789,31 @@ static void exfat_free(struct fs_context *fc)
 		exfat_free_sbi(sbi);
 }
 
+/* Settings cached in inodes or dentries cannot change on remount. */
+static const char *exfat_changed_fixed_option(const struct exfat_mount_options *old,
+					      const struct exfat_mount_options *new)
+{
+	if (new->iocharset && strcmp(new->iocharset, old->iocharset))
+		return "iocharset";
+	if (new->keep_last_dots != old->keep_last_dots)
+		return "keep_last_dots";
+	if (new->sys_tz != old->sys_tz)
+		return "sys_tz";
+	if (new->time_offset != old->time_offset)
+		return "time_offset";
+	if (!uid_eq(new->fs_uid, old->fs_uid))
+		return "uid";
+	if (!gid_eq(new->fs_gid, old->fs_gid))
+		return "gid";
+	if (new->fs_fmask != old->fs_fmask)
+		return "fmask";
+	if (new->fs_dmask != old->fs_dmask)
+		return "dmask";
+	if (new->allow_utime != old->allow_utime)
+		return "allow_utime";
+	return NULL;
+}
+
 static int exfat_reconfigure(struct fs_context *fc)
 {
 	struct super_block *sb = fc->root->d_sb;
@@ -796,6 +821,7 @@ static int exfat_reconfigure(struct fs_context *fc)
 	struct exfat_sb_info *sbi = EXFAT_SB(sb);
 	struct exfat_mount_options *new_opts = &remount_sbi->options;
 	struct exfat_mount_options *cur_opts = &sbi->options;
+	const char *opt;
 
 	fc->sb_flags |= SB_NODIRATIME;
 
@@ -808,21 +834,9 @@ static int exfat_reconfigure(struct fs_context *fc)
 		mutex_unlock(&sbi->s_lock);
 	}
 
-	/*
-	 * Since the old settings of these mount options are cached in
-	 * inodes or dentries, they cannot be modified dynamically.
-	 */
-	if ((new_opts->iocharset &&
-	     strcmp(new_opts->iocharset, cur_opts->iocharset)) ||
-	    new_opts->keep_last_dots != cur_opts->keep_last_dots ||
-	    new_opts->sys_tz != cur_opts->sys_tz ||
-	    new_opts->time_offset != cur_opts->time_offset ||
-	    !uid_eq(new_opts->fs_uid, cur_opts->fs_uid) ||
-	    !gid_eq(new_opts->fs_gid, cur_opts->fs_gid) ||
-	    new_opts->fs_fmask != cur_opts->fs_fmask ||
-	    new_opts->fs_dmask != cur_opts->fs_dmask ||
-	    new_opts->allow_utime != cur_opts->allow_utime)
-		return -EINVAL;
+	opt = exfat_changed_fixed_option(cur_opts, new_opts);
+	if (opt)
+		return invalfc(fc, "Cannot change %s on remount", opt);
 
 	/* A shutdown turned discard off for good. */
 	if (exfat_forced_shutdown(sb))
