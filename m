Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798805880;
	b=pseSJTLWZdjne0YX1iN+iaZxLg2PaX++nhs8LJTMEfhlrmAb86236fWMcC4IgdAZ0nFv
	 SZK3Z9rbjpj1a2Cqo+em7OT7bsDskOSli0fbXmnhEqty2mbYZGsrKmyXzQfb4SXV7k7Uw
	 CcCg0DkURMq1edoENFOUaG+RpmDx2BEZt+ozmlmh/fHsw/tHQCk9APVj5DUApdkqWZaJS
	 i12CyCMapGi4DAXPIJnykMRVack5ZvOedtKYOE/Up+kEei8RI/VLWHx7V/ffeftd9GE6K
	 w4uRR1SmBKnAgb8lKwUNzY14oY9xgdOoBb8Tv+XHwK0k+dADwV7LwvzlKbINKdXqI6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798805880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Qn8nM4FpgpjBCuv1nzbkgxbFGN0z1ZcoWCxSq+wMga0=;
	b=d3Uw+Te+89Jjq3bc6bj5NGlpAdji/zubP6n5JaJlom8hYgos/tio6qV55Dw52rZ+c+K0
	 u5h3irtRaGdGMoo148DyMxTLq34rmXaTbAJZm41jarz7yDiopCRhBdnCdD5mnV6YALNpy
	 T18EQKENXZZZMoUuxZSn0xr1aWwR1v4Wv9MDpRTwVpe11x41EyJXDk/msAUrXZriAKF1s
	 /0yF/gZkUlPJ9TAXthW3cjvOIouHly/GyeV6D+BcfEyIIOVV5O14nTEfwJXK9pTXVw0j3
	 xsCJI/2I2GRdk37eDQLdzqZ6Vna9Ug7ybVuv3fp4zIUDwS/7Ks+PKZB+dIh7ID9XZlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eSvwwpcJ;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B39C606A684
	for <exfat@lists.linux.dev>; Fri,  1 Jan 2027 12:18:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B39C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eSvwwpcJ
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f72cbf9d45so57987485ad.0
        for <exfat@lists.linux.dev>; Fri, 01 Jan 2027 04:18:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798805879; x=1799410679; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qn8nM4FpgpjBCuv1nzbkgxbFGN0z1ZcoWCxSq+wMga0=;
        b=eSvwwpcJc/BrUb7xaAWghSgJ2kRtkUKksSxcW+ORm+YCLIGEy4sFK6daqCuecNuM7B
         CX78LcHgPdtYiGAv1ozndlqrKPULQAtanoJKwIcPq+rOK9pSRcPxxbCUKgb4GTldhVvm
         r3Y+j+gTmpjMciApdxO9i7JzRDi5C2DkpN4IDONlABXjBWp58Q4n5kkl6lYnMLz+QAyN
         nOg57HP4hagJGxUueZDqEzkQtthE/WZBUkqzzB4eP2OtvNhGbRbE46bO5S713Ou30M1G
         v/LJVnQMLjAUzy01YboKw0nB35yLm8EiybNyQlSsunvT6MigweLs7NgQXLkjtF/Rolig
         oT7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798805879; x=1799410679;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qn8nM4FpgpjBCuv1nzbkgxbFGN0z1ZcoWCxSq+wMga0=;
        b=kjEeRgiV0c+/QcjuVgJPJj+nh7+Sy6yL1Zuf7TPrsxgRaneqZNsgkW5JtwELEY7cJ1
         xTFBpSsHUs5h3kUE1Nspts0CsqkU8Ak3LoJMVkBYp3NXR4ZprHhb0rWuBZpXR+G4hM/U
         GUdQ9GLYba2B2uYPu6TRwV3gztZz8Fyw8kcJL732b9K2l0w0hupsBTkfQ8XPT/A7io4A
         gPD9XiRCpGFDOHE2+kgNtdD77kG57Xmmh7R9qFxmM3mo7VRTkPaCEWS6o+ronM8uQVon
         iZiBZqvNmdUpn9+GHAoemoGDmzryoo0SJmvLRqDN0g32eE7Zguj+hOXPOF+tMa/hbHrd
         3rvA==
X-Forwarded-Encrypted: i=1; AL+hErHII++k4QX8bql+5ROqdYCOaI57nI+uA8zHa5sOkBeFT+sKk+8GruMvYK7TpQxOCyC0N7+EiQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGuuUsWjLQMnKETPS+mIIMr8FRMYC27wpiB0xNEpA/jt5eWDmRZ
	YMLQA5C715MtTvScAMYPTjrJDuU+9yEgIuOht3Nfqz3DO7Tx+brWzriu
X-Gm-Gg: AZFdTZe/U8+Ikk+cuVBLu4bgxZ+/+UvZn8qQ5EqW9br//z4j7zb7m4CcKfWnyiw/u7d
	vp2Vs0sqJ6Xw/WGYXw38nGF0ofL0205h6wZtDioqtnaJ+f+Bt+p+TXN0e9NpDGLAFLJPb7iuLqw
	KDq/bzQys0KYRk9nZrxUesRzvee3or4Q3xmXxc4N7o4nyCAYPHOuJFaxQIcPzcc/kNRIyvNba+e
	NvLhXhMAL3uphVDT0ytqObc2UhSri5xt3z7wDIG3IS2GQNhU71t6/TIhxHeGyYTbr476lZiD3XK
	l6FwLH/pSMRvGyLk2mXUPC3yVvS5E0RInf6j3UA++LI3xXjMENpq+wslL/9I7LHLwJUFEX/TDHn
	KeeS6gFmoDtsV6N3gpZRMmoPMwLm5MDBSu8qAYGeliWDD88Lx/TX1LbQIe3SZZT3furyQQI2spY
	HNxRsub7rUrx9GZWg6QG9RtI2ALwb+2vm+WLHU6M2DcGsTkFHiN2+1g1a80o2RQx1+v0dQGtRP6
	l51OoCAy1p9389Ku8+jdoiDgzJh0C2DWm/vGaBw4Sq0YUWzVbbLxaEY8+OhmeyBcNja+oFm0e9N
	5mnCWYPxzTrxxi3wQ9mqDzIaxlaXaPyPAR0jPIcRqNMdrNVRiIyP
X-Received: by 2002:a17:902:ce01:b0:2f0:3c38:914f with SMTP id d9443c01a7336-2f772149c2dmr243768015ad.45.1798805879399;
        Fri, 01 Jan 2027 04:17:59 -0800 (PST)
Received: from [172.25.0.2] ([112.10.199.210])
        by smtp.googlemail.com with ESMTPSA id d9443c01a7336-2f594cb6e6fsm265953755ad.30.2027.01.01.04.17.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 04:17:58 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: linkinjeon@kernel.org,
	sj1557.seo@samsung.com
Cc: yuezhang.mo@sony.com,
	exfat@lists.linux.dev,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH] exfat: show zero allow_utime when the default is nonzero
Date: Fri, 01 Jan 2027 12:17:57 +0000
Message-ID: <179880587770.954940.5345083149451052095@gmail.com>
X-Mailing-List: exfat@lists.linux.dev
List-Id: <exfat.lists.linux.dev>
List-Post: <mailto:exfat@lists.linux.dev>
List-Help: <mailto:exfat+help@lists.linux.dev>
List-Subscribe: <mailto:exfat+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:exfat+unsubscribe@lists.linux.dev>
List-Owner: <mailto:exfat+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Mounting with dmask=0000,allow_utime=0000 leaves allow_utime out of
/proc/mounts.  Reusing the reported options for a fresh mount then
sets allow_utime to 0022, since exfat_fill_super() derives the default
from the inverse of dmask.

Show allow_utime even when it is zero if omitting it would select a
nonzero default.  Keep the existing output for nonzero values and for
mounts where both the value and its default are zero.

Made with an AI coding assistant, reviewed by the submitter.

Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
Tested on x86-64 under QEMU with 512-byte and 4096-byte sectors. For
each dmask in {0000, 0002, 0020, 0022}, the test used the same four
values of allow_utime and the case where it was omitted. It compared
the exFAT options in /proc/mounts and /proc/self/mountinfo, unmounted
the volume and mounted it again with the reported options. Three of the
20 cases changed allow_utime before the patch and none did afterwards.
The test also checked the effective value before and after each round
trip: exfat_reconfigure() accepts only the current allow_utime value.

 fs/exfat/super.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/exfat/super.c b/fs/exfat/super.c
index b6e826e4a..da76ea07e 100644
--- a/fs/exfat/super.c
+++ b/fs/exfat/super.c
@@ -142,7 +142,7 @@ static int exfat_show_options(struct seq_file *m, struct dentry *root)
 		seq_printf(m, ",gid=%u",
 				from_kgid_munged(&init_user_ns, opts->fs_gid));
 	seq_printf(m, ",fmask=%04o,dmask=%04o", opts->fs_fmask, opts->fs_dmask);
-	if (opts->allow_utime)
+	if (opts->allow_utime || (~opts->fs_dmask & 0022))
 		seq_printf(m, ",allow_utime=%04o", opts->allow_utime);
 	if (opts->utf8)
 		seq_puts(m, ",iocharset=utf8");
