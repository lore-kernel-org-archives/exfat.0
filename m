Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618938;
	b=Lb/GpaDchNJc4fAP73ImxcP8h4GbSxe8kPemnCF/mYZ2qKSvN8aOWUf73AW98OmGNArm
	 0so/cuJl3Q+Q10N6FZdgbgUbLLyRN3nc0CfnL4Sntc3U4+9REWIdYn4R09k5fpe3N2dOs
	 a50bvsE73n7fdfmCHcNbrzC+VvTWeYGcU2/lpnbKLoOuwTIQ4eDxMr5jeluhUHIR5qqqr
	 RJunWNm16w6q1/va0/+ZzdLZEj50Du3/AV/VMEhZ86Wf/SZPr2F9DQ8fgVuyqQM1Ue3qh
	 km4yXPhzHdwQyt1bkzOFpCLmLSiRLseDn7n4PsXJKbQQ2Ms+qj8lbwWwdUqGbr9l3gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618938;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/3y2G2MvXoTYBYBVI0bU1DxhZaTy2+WkZUONltJrwyo=;
	b=xvjS+A5ql6Rpun4NpOwxF/BVrwuJjFpYR4JiX+y99HMJKpX8iksDmrxCNIqqG/csU5zB
	 sRCK2fbC6z7Uh6z7mQsZjB4LcZplPJDD3kO3qsvnu7ewt8xP7Fracy5pQFZDfJ/EjiFIv
	 ZSOQo45hTs7eJ786Al5LDI/1wRlqzZLwp5pxTxTM+zrTQh6MgQEKxYVXEyL0ze+ruBuYK
	 oyV9ZEC8zeAQoxveh9Jx5Nq/ylXz1cH7MLXyimJE5F876EFPE7JjQoG5mPVnEGSUPOCPm
	 61BxUfNrRqvhjuUy6tzfxYzorQdUF/IQ//oqEUu9/7pzUJKAW1GvL91yvDSDAJ3kgJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cs.unc.edu;
	spf=pass smtp.mailfrom=cs.unc.edu;
	dkim=pass header.d=cs.unc.edu header.i=@cs.unc.edu header.a=rsa-sha256 header.s=google header.b="gvi/Gaud";
	arc=none smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF3EC606A31F
	for <exfat@lists.linux.dev>; Mon,  7 Dec 2026 04:48:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF3EC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cs.unc.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cs.unc.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cs.unc.edu header.i=@cs.unc.edu header.a=rsa-sha256 header.s=google header.b=gvi/Gaud
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67db5e13b0cso2811425d50.3
        for <exfat@lists.linux.dev>; Sun, 06 Dec 2026 20:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cs.unc.edu; s=google; t=1796618937; x=1797223737; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/3y2G2MvXoTYBYBVI0bU1DxhZaTy2+WkZUONltJrwyo=;
        b=gvi/GaudlYP9Fw71ks2d6leQtN+JuWspdRI3edVOskrbZuJAxak7979sq1etob1s7h
         YhXlyMnn72QVpuzHSHCt6g/T+vHksdl2YTFzjoPgpYUtNeoUIa685tikvxk0WdUa8z75
         WOZj0zioXj5dVENJ9+E0oLvGW82RzL/+taymSBWe7r5Xv8iY3mTM2Awqi6UIOvJCYzDi
         +NlM1f3gR9+EzQWDSZCbhO1lZjvi5d2Td4YveHHoXiN1zYjdaq1Hw7NacfSzlTDZG0tw
         djoUMBPS4vtuzDfUyQK6X00cX4d8/NR9tBxyHiInvSDtlxz1k1GR3sM+1GLOVJb0H1K0
         xw/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618937; x=1797223737;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/3y2G2MvXoTYBYBVI0bU1DxhZaTy2+WkZUONltJrwyo=;
        b=tIAU6F+GtdGD6CZf2RdmL7zdh0ENumqhWVWbXhuKAjo1mMm7RBp5tpOHKTDoL6/qVO
         oEjXoVBTk/yIipONe2QOGM0DgTUpYJTt1GrP9nNJlWqFen9FfaVITQkM/GmRT6AefgN/
         ro8pzqTzLwMjXyecU1scjbVGnCPfJ4WFW4/DyOy/e3evU6p+bNHJJy7IC0VEhvXVF7lI
         REEB3nNMrKVJTml2SHZsFF8+p1h2PxSB0oYL4TYXVBEIXeTscdMSzFwWrSDI1s6AcBKf
         /iHqCTEa6m7Jg1TM6QJ2kF2F4GwK9BVohVidd8Wjeh24R0lCsuP2vQBTT8CHDwczRG0G
         x0wQ==
X-Forwarded-Encrypted: i=1; AL+hErEZUTeKfm2UeYYA7CqlJWGcynxlomUhbCKSxcGJbaPK9CZPcbBLICnTjnz5Wrj9Te+VKvf9Bw==@lists.linux.dev
X-Gm-Message-State: AB4q+uG2iVijMCydWcPQFtxtdAFU8GAyES6UPgEyTus2nUZe4G0eR7or
	3cm/4hmaX4p/8Gy4ZoCJ8Q4X/jUTm71aFVPkYdSjXvDMVahSV13fYTKSdKd2ac9/BQ==
X-Gm-Gg: AZFdTZdxGj5GczdrffsK+35qYDM6v6j8ugFlKCteSf5cgiyR5bKrOAqkUFRIAEKuIUl
	8LXXHCUlrrByUpXI+QRLJVGER+ypqvm5xF1vH0XV6x7tI89I9YVGNm0Jo+A6eMrDb2GghgnkUUD
	oq99WQmLPW14RX2AeZRNDe41gdUs5TVxC7HFvwEwzM87OQ/af9wg6g1mHv3X8QlQtPpveGUbTYn
	FXB49YzznvIpOzRQ5j60ayVs0THuR5dlS3frq+tbxbbG+37rawUkW5juVZexGK8+0xbvKHBJZUG
	v0im98LGITBoIYVl0CEVNjGR+8m/eRCZ/K3cpI/aV+Pg8iBaBWvni8wH9WEh6MPDyKf9NNgzhr8
	+m8+frinqO6cobUKYWr7yxyiyxiYdnit9jRekBlxCPzZTmzhWHL0Q0vSR4wTs5K8PM48ErkbNx2
	e7UyI572BZR4S/JuxnEzgXbbIf5cak4ze/ZZczMoEfk2vt5MxAJc1Adb0BRFrAheSnSLKeV8UuL
	lFMVotBsYMUfiSKnPpmfdPmJPqNfyCD9KQjoAXRju/85p06ncYnGMK0zG7IWIRDJQn9nVp+K5Ol
	BVhMWQ4GzuRfSeDAg51YCagDLv6E+saebEN/PxfQoJbdbCyNKz4u6eMXb3Mh6hR4phrdfDNB
X-Received: by 2002:a05:690e:a47:b0:67d:eb6d:7451 with SMTP id 956f58d0204a3-67f6ec7ac55mr3600257d50.33.1796618937004;
        Sun, 06 Dec 2026 20:48:57 -0800 (PST)
Received: from cobra01.cs.unc.edu (cobra01.cs.unc.edu. [152.2.130.143])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd2afc5sm4107583d50.19.2026.12.06.20.48.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:48:56 -0800 (PST)
From: Hengyu Liang <hengyul@cs.unc.edu>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>
Cc: Yuezhang Mo <yuezhang.mo@sony.com>,
	Ethan Ferguson <ethan.ferguson@zetier.com>,
	exfat@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] exfat: do not change the volume label of a read-only mount
Date: Sun,  6 Dec 2026 23:48:45 -0500
Message-ID: <20261207044845.814798-1-hengyul@cs.unc.edu>
X-Mailer: git-send-email 2.53.0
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

Commit d01579d590f7 ("exfat: Add support for FS_IOC_{GET,SET}FSLABEL")
added the FS_IOC_SETFSLABEL ioctl to exfat.

However, exfat_ioctl_set_volume_label() does not ask for write access
to the mount. As of now, the ioctl changes the label on disk when the
volume is mounted read-only, and when it is called through a read-only
bind mount.

The issue can be reproduced with:

    mkfs.exfat -L OLD /dev/vda
    mount -o ro /dev/vda /mnt
    xfs_io -r -c "label -s NEW" /mnt
    xfs_io -r -c "label" /mnt

The result is:

    label = "NEW"
    label = "NEW"

On xfs, the same commands give:

    label: Read-only file system
    label = "OLD"

This patch will call mnt_want_write_file() before the label is
written, as FAT_IOCTL_SET_ATTRIBUTES does.

Fixes: d01579d590f7 ("exfat: Add support for FS_IOC_{GET,SET}FSLABEL")
Cc: stable@vger.kernel.org # v6.18
Signed-off-by: Hengyu Liang <hengyul@cs.unc.edu>
---
 fs/exfat/file.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/fs/exfat/file.c b/fs/exfat/file.c
index 5b67bbf81186..a4e1ae686d91 100644
--- a/fs/exfat/file.c
+++ b/fs/exfat/file.c
@@ -632,9 +632,9 @@ static int exfat_ioctl_get_volume_label(struct super_block *sb, unsigned long ar
 	return 0;
 }
 
-static int exfat_ioctl_set_volume_label(struct super_block *sb,
-					unsigned long arg)
+static int exfat_ioctl_set_volume_label(struct file *file, unsigned long arg)
 {
+	struct super_block *sb = file_inode(file)->i_sb;
 	int ret = 0, lossy, label_len;
 	char label[FSLABEL_MAX] = {0};
 	struct exfat_uni_name uniname;
@@ -658,7 +658,13 @@ static int exfat_ioctl_set_volume_label(struct super_block *sb,
 
 	uniname.name_len = ret;
 
-	return exfat_write_volume_label(sb, &uniname);
+	ret = mnt_want_write_file(file);
+	if (ret)
+		return ret;
+
+	ret = exfat_write_volume_label(sb, &uniname);
+	mnt_drop_write_file(file);
+	return ret;
 }
 
 long exfat_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
@@ -678,7 +684,7 @@ long exfat_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
 	case FS_IOC_GETFSLABEL:
 		return exfat_ioctl_get_volume_label(inode->i_sb, arg);
 	case FS_IOC_SETFSLABEL:
-		return exfat_ioctl_set_volume_label(inode->i_sb, arg);
+		return exfat_ioctl_set_volume_label(filp, arg);
 	default:
 		return -ENOTTY;
 	}

base-commit: bed2920b29eb46b884f8b8330e3e903a218ee672
-- 
2.53.0

