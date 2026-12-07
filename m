Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657663;
	b=WD/f1eB4mDAEDf1FyrkDJieVSpt/TnSj/rOLQ6On6pZ25Pe8tr2jGd07xjpKuw7GLsMA
	 NZ5OjxbaFL+UKiMxveuSh08Y4DM5/IoSHkmfP0DE6gFgc+e8E+Sqyd0ahbwClFTEF2rzW
	 /9c81CoQZHPAH/1cwe5FpwCbAqBWzh3Ktyfx9VaH5rIY+53QaEnudAojYkyo9oSq0Y4bj
	 ayeHwyXXg+DkDO6dVXCU4rwKW5nExtFS/AItgBhnZRjcrJqETxIttX0/CSaQSRwYVgrRb
	 HBGXZgaeKICem1UjVBtmz5cjrkZEQtSTPyewj7UukmWlPDTxWdFRXm8i0tO9SVac25Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xezZn5jBR6IDdp7N6FcgNV6iQjmG4XGGsiVgB+9jXCw=;
	b=A29ZCpgziCSt5El/jAItsQt8eY9JlmwuMCofEi9pMmAi8zSfbPDsDFipDaJTkLxOnkwn
	 3nKjuVTe7S/6D37ZufD0RHuya7FV4XzF3gTDbq1RVLOBmyj/b6i+lMVj5F4+hSrPklnet
	 pbb7P8uRlZsd8Ow/FBKB0YNqwndaiw5V9Xmx6uZibN/br5ED2WSNXzWJnt9eMQFqwKPLB
	 RKzb6v+1Q8MJdHphfV6ml9GMNv/bvLhDQ5SpNDcL7HrDGEsu1wM6BYMoONZ8ovj1wtwO5
	 jC1hMaGv+w3/cc+kXTn/QLqqut0V5jStAVDOcDRC4UHcsXoYwlFEagvo/I3tzKLaEFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NPF1Wd9m;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B81A1606A681
	for <exfat@lists.linux.dev>; Mon,  7 Dec 2026 15:34:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B81A1606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NPF1Wd9m
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f1d18fbb98so21371175ad.3
        for <exfat@lists.linux.dev>; Mon, 07 Dec 2026 07:34:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796657662; x=1797262462; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xezZn5jBR6IDdp7N6FcgNV6iQjmG4XGGsiVgB+9jXCw=;
        b=NPF1Wd9m6JSr0TH7Epv5UDS31JXa/tA32OE7fi+i98Vj1f79sT47Ad+43ATiuhWJDe
         w9Vh6NkvFz1JQnQy5Towxemr6QFVj/E+tufY7tArHuRd3Fc21VJAsKeFqNqmU1kGZYZv
         bZCPzr6G1+As+eSI0izGSPAvsYxNS3om9Ytoj9p0BfJc2dAozzV6FKBUdqr15SvqH+pn
         Ya96P13sJbm0Mh5xWBoFWaofDqlwiVMFTjm32aPbukcTR4gICCtVXUnLiWJCgU0paJka
         m38vxsPOw2BxA99fHfDFMCcGs2t57DJsaWYdgUQZU9OeHr7EfprCVuKbPy4swk07Tyz7
         zfjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657662; x=1797262462;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xezZn5jBR6IDdp7N6FcgNV6iQjmG4XGGsiVgB+9jXCw=;
        b=XOUkLSn1gpRaOJomiLYhnwJFmGOuVEBOTOar4GLU5UAyOnh9/+AtpxnkFDhvlRS9F2
         ko/SHu9HkasegrXQz1yIgvj0DJqjNuIxJr0K0yeatERVs4D7kd6grOO3tBXra4/F3z96
         K3cFhucCF60S4eKs96F6vO/JFkfAu0y5QAQTFDy5EnFubesLIu+SGouan9GJxyS3fXei
         i164m57tU9AGyp3dHt5nPgV+AetL7M3K/80paWDmJEHsB84dJKC8Bb4HsHsWIBlUDhL6
         kfPeZ6IV67L3/qNmd0Pg/yvQc7TEEQa6JM9DomJG8sLYx8CXBDrwFd3DALnWbiQJYmXb
         o/8A==
X-Forwarded-Encrypted: i=1; AL+hErEbp/jJRkVUc8j/ak/aQWJr9QGNVewaU4DbZQvu4g9oeufsJjscPYqU3GeO8j2YsS1Rbcl9Qw==@lists.linux.dev
X-Gm-Message-State: AB4q+uG0/cbPtzuTxbonhSghYg9TLUmjE7HWkLIbrv9JVJ2r53HvLruA
	LeIITyfge9PAyIAj4prbrpYodrkE3QINLemYGNFjWIHrQfKqyYrq20WU
X-Gm-Gg: AZFdTZcwkEJ01KvWlOhkGxzgyj/Bnh0V0I3KTMrVZDtwKiJn+PMuXbKPcX3mQ23g3ie
	rOxfENEaMShnZMO35e4cQipTHFt6fPDHdsS0fr7NeWVZEF01Yc+HxgnjjxAgDvOtUvaAWyCImlu
	ilbvVo6wjEmMXYnsE7f6qevuhA0vWScFEGUMiYhB6YIHEW9wv7Vf5Hg+9baka3xTQ96cLkL4kAs
	JxXdNkhBPVHP8S7dFOM0QylxMwJkCEjnpbY1byqcNLK7SaSHrGuJLQmxYaMblIUPdqH0Kv5em0j
	DfMyKFEvHePDg7c4cmPvdKNu1FsmW2zW0Ozhe5aMD4F8R/9J0bD8a7O2bW0tSAy+MH1CiR5hQd8
	3wgq4wc5uS9eoZuPJBlDSoJHsIscgF9q9anWTxawCa0D420LvnU2WRi7JFLILoSfC75efUjUPS1
	fqYmV1cT4z2D0smO47oYKLswezkkhu6lXuGAPEh3rcLCmO47nAbQ6AXYZxPD3BMhxsu2Ryn0JQ0
	IGdd2Cb8gsKbuDoGrnjulcVWEdWDbPRCp1RpcFBgKgOz4etxBdpsYUdJ68sedm6sCsGMEcQphzm
	0r1Y36IIW2ff56n2Ly5SKC0gKWGjkUwgIbyuX9pTmIk=
X-Received: by 2002:a17:902:ced2:b0:2ef:e1a8:ef1f with SMTP id d9443c01a7336-2f1b9eab4c0mr113882295ad.5.1796657661909;
        Mon, 07 Dec 2026 07:34:21 -0800 (PST)
Received: from localhost.localdomain ([47.100.192.162])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784da70sm51972505ad.5.2026.12.07.07.34.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:34:21 -0800 (PST)
From: Yang Wen <anmuxixixi@gmail.com>
To: hyc.lee@gmail.com
Cc: anmuxixixi@gmail.com,
	dxdt@dev.snart.me,
	exfat@lists.linux.dev,
	linkinjeon@kernel.org,
	yuezhang.mo@sony.com
Subject: Re: [PATCH v3 1/2] fsck: detect case-insensitive duplicate filenames
Date: Mon,  7 Dec 2026 23:34:04 +0800
Message-Id: <20261207153404.2980064-1-anmuxixixi@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <CANFS6baqF6ix7FukKQhwrxe0GTyAX4+iydK0-RRvArUnmsykQg@mail.gmail.com>
References: <CANFS6baqF6ix7FukKQhwrxe0GTyAX4+iydK0-RRvArUnmsykQg@mail.gmail.com>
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
Content-Transfer-Encoding: 8bit

Hi Hyunchul,

On Mon, Dec 7, 2026 at 3:36 PM Hyunchul Lee <hyc.lee@gmail.com> wrote:
> With this patch, if root has a regular file "lost+found" but no
> "LOST+FOUND" directory,
> exfat_create_file() returns -EEXIST. So rescue_orphan_clusters() exits before
> any recovery.

Thanks for pointing this out.

In v4, fsck preserves the existing file and recovers the orphan
clusters into the first unused numbered directory, such as
LOST+FOUND-1. I added a regression case that checks both the original
file and the recovered file. The old code fails this check, and v4
passes.

I also tested Windows CHKDSK. It used FOUND.000 when the name was free
and moved on to FOUND.001 when a lowercase found.000 file or directory
already existed. CHKDSK preserved the existing entry in both cases.
The v4 patch keeps the exfatprogs LOST+FOUND naming.

Thanks.
