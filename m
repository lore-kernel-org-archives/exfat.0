Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589022;
	b=GQhAo9cOp3wQs2ovlypBMhayJG0VpmD9SBW0KItK4tbAQLTYUg9wBB/fCrXk1vJCwVez
	 nmXqiUm+FGQftLt5MJeDUX617gBEkTDwyoF+TPVp4GnWuoIdNnJvzB8k8JIGIMnERUR18
	 /49k9Lby2N3P5yEra5r9oLyN022c13/OK8/DKE4P1YTWyH1lCYiSCMZcjQHzekMEXmUZM
	 n8qU69IHursKWiSKxobbNj40xmYQ1SfNZYTFvdGD/Sq4I0KNaqxSE49TqEhwx994DCBJf
	 0CEIVazdQyoOF9HrRA1RYqnVrmGQ/jTl1wWLeSyTQhAw4la5+6FeveGOL63Gsggqtcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AHQ/8g4eZroMuguIe5ERSuc/5DFlcaOIxMU5jMTPAYg=;
	b=tH00VpciXFGVIP0Ljurw3C+/SkE4zmsDdE5c6GIkFY//07pW5212TVe6757DgtcLQIBI
	 LEcmn3KnqB1omDCB/mXkMAhFoAyoKEh+GCsCZ7QuE1Yb/m7Q9a10lSF/Ca+bBd+dNpzRw
	 T8gPg8GM17FQEDAvcNqDxtu3q59CcUu4+otgNB0aKwIkKa/fF638tPYazxcCZW9M/BtWn
	 oWxKBhuC0Ngs0Y+wdY8iOE1zOumqtEA9Ze5bSM3aP1jBNNcAUzDA0m6O2tJmVvqXmHaIt
	 xpUo3pp0+fpdtXW8IhcDBXdniIDGIqqufJ66RFJ2+RK87HKlJ7EMVopHDZnovSOp48Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QQt9hKjT;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5746606A331
	for <exfat@lists.linux.dev>; Fri, 18 Dec 2026 10:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5746606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QQt9hKjT
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0d6a9e664so1516835ad.1
        for <exfat@lists.linux.dev>; Fri, 18 Dec 2026 02:17:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797589021; x=1798193821; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AHQ/8g4eZroMuguIe5ERSuc/5DFlcaOIxMU5jMTPAYg=;
        b=QQt9hKjTOT9lJg+sIMWUbW261r8TW4ApLV8kT6N78cqURX64JcJUmwWnZdSLzsZjfL
         2x4j/2bwBXQlVXiJs/oCT0yPHizircy4+xfVhOgi6iwoyI4cneJX7bv+0fvBWgy/SQ4/
         7KxqS6Xgn/AfbuyV5apLkMKYbJDFUavclYtqGiSY+E4sZuM6O0RXuBKXKmoauJvhI7k9
         6ydNAdcZgI2ACA9Cq5t32bn10g09JBMgM75MNt3VpDmjEEGryjnT/F6v6Ig+8WJ9ECxu
         ox6rDMwXybK3bJo2Zgbf+Wlu6npVz8dV+8h0nP5awhQ4K+ZZLQW8Zqt180NCFa4mEGxx
         4i/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589021; x=1798193821;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AHQ/8g4eZroMuguIe5ERSuc/5DFlcaOIxMU5jMTPAYg=;
        b=wd+7fIHx3srs9rwk6P2FcwMjUdACybw22I6HMCA8JH1qAeeyek8OHn5cDrEhQX/iEa
         31V0MlbnFDX2VTgAy3YupLCgvzN2B0D/0nezDfMLlQz3C4ZEW0AQdHRRvPVmIEnv2LWi
         qGKyb7UKJ3oJ/5NkyBH3v856C9AwfCfGErGioyZJar/U4QPGeUDFjyTCrT2VaKulh1X5
         Es80xJgkvO9VRZAPbKU+1zpzW9ZWVmKZKgnvs6XqifqMmiIvjAAD3OB26sZ3c3MKkCbm
         p/shdJkdi9E0eKBCEUGW5VBFr++9UNKs28MFDeYutYRrha1Stw+FSCmBzrf1VW47FoQC
         ttUA==
X-Forwarded-Encrypted: i=1; AL+hErEzGnGfNSaPWMUIGNySQAzXI835XnfLvBwfsL3dtqlJa9O9e5T+qnQkEKqxoujaOZFRKJKa9g==@lists.linux.dev
X-Gm-Message-State: AB4q+uHxxwPKonCOUEeyJQ1VODFMvmYmg60uAjTlN5HqbPKwkCceN1hE
	MLAdnAYe27Y4VJO3FzkuvyY0ikVavBOsqfDurU7eepJjj0tenkWdo9IJ
X-Gm-Gg: AZFdTZeoCv0hOjYWhCEaTMf8J8HI5LadWTR45Jlof8Q4SwYtShfIn4CqmvM4770kzFS
	D0gPdDkUMboBesfEaBQ/VGIQyvVNqTM0WUY8g0yY56AYt4js94RJW/cGpwYFahT33dm9VuOZVmW
	muMZU6hAVUgAh/+PjG5PxJR8CxWIF2CTPynuhoCE3aW0LaViDZ86y6kFITdlO3+IaJ/SdLlHyQZ
	noSuYUjFhb1pNkAxawqErJzwrtW8+jRNNL+EWKndy8CvHecHTyWC93x/PTb6c3+U+Dcmo+ho5pL
	Zm+9OKHaSsri9vpPVQIp2cOV/AcJz8upVP3i1IvUia9wxkUOsmqoHA+VLbWbWx/zy6ZDBBvkWAK
	81gl8iAEvBIuH/9J40azOsJZKwAjbHDxAN0ZEaqyCG+ym+GsFVGzNq9T2h/sboAY+brp5r/QqTX
	JRHWrMZ11wiwK7xvZA44qgfKjCnvu3F4k1DXNl8Sutmm6udWdHMcX4kWMJZdgC2ClonPPil3ly4
	pK05hnrBdG/KKvXUdvqFYOD3WLyXy5NnNYVynsVRdd9zPb4pZ1no2LRSHDkWU7oks2Ji8vt8Zkb
	i73FdESK/+DEvL4D7djvctQxLR+hrJYQ/wCpJg0xgisDeYEjPX/hqTTmR/WF7sVn9U8yYpqgHWH
	74QYaMqIpce8OK5ldz7lcEHQsvStvXgxM5+L4
X-Received: by 2002:a17:90b:4fc3:b0:3b9:6402:1e5e with SMTP id 98e67ed59e1d1-3b96ffb54e5mr7336146a91.4.1797589021116;
        Fri, 18 Dec 2026 02:17:01 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:17:00 -0800 (PST)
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
Subject: [PATCH 11/11] udf: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:12:02 +0800
Message-ID: <20261218101202.241119-12-zwwe1f@gmail.com>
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

udf does direct I/O with __blockdev_direct_IO() to the block device it
is mounted on.  Add a ->getattr for regular files that reports the
alignment that needs with generic_fill_statx_dioalign(): the logical
block size of the device, for memory and for file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/udf/file.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/udf/file.c b/fs/udf/file.c
index 02e9314818dc..a55569997f8d 100644
--- a/fs/udf/file.c
+++ b/fs/udf/file.c
@@ -251,6 +251,18 @@ static int udf_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 	return 0;
 }
 
+static int udf_getattr(const struct mnt_idmap *idmap, const struct path *path,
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
 const struct inode_operations udf_file_inode_operations = {
 	.setattr		= udf_setattr,
+	.getattr		= udf_getattr,
 };
-- 
2.53.0

