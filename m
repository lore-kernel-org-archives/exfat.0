Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263372;
	b=pYg2utSnTWAUsfAEA2Jh3SEFWho3NQhfFBbeCDLV+uhVux0XIMntqxgWHzvH9e+h69M8
	 7gX1QkzEeen7iPj1BrfvIXs8k5JVLbsh8kQmy1WqPR+qMTFpQ/0dU+wmtm8KT6eUWvEmH
	 dWBxtP0L2mgyR9DopNreZ7ARXDxdB2rHxdGJWmn5VsQhIosVzjYgDieMzf7VuTQS53VGl
	 vgmEUCuAbq+bj30YBKi4bITx6plf8tr7Tt8Yg4djl04/oPKXC4K9JQ6XBbX0GQizt3eke
	 e+eX6bgg90KaoTDFHqyNOH2CFu+2ybvhwykNDO6U68ajJlmEvD6dbBxNjid4fJGd/ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zmSlHmD58wwjQvwY7NOTI6QYWUtYROr6O6MoO32hPbA=;
	b=3b0h/engDdqH0M5hh9u4+BkEIOsA6GuY5DFE/0LALWfAfI90uTUbAIJDRPvqLqAw1X70
	 VMspuJrCK82earE0cGenjGBq+vdzlEBkBNT+pMPVa8Evtk9SW7hVFXr7A65chqREMZJ8v
	 7u7hMdVlZV9B7hPOD54uY6vR9HDPuSwamQqRqnDie1LrmC4LPLmqswOx4/bINHmPQHP61
	 X8JM9fnn4LqzRJvyanCf03DgY6M7BU1LNFR7hnozx9cwtRQL6VYzIy8vtOkVdUa7TSsIC
	 s5Uh+VMxQJrlwa19of7+Xo//alrwgimNYP40Rhn8IX2uyO+PJNqEnwauXNmKre9SNfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yix3fi+d;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D4F606A327
	for <exfat@lists.linux.dev>; Mon, 14 Dec 2026 15:49:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96D4F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yix3fi+d
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f020d0169eso17997145ad.0
        for <exfat@lists.linux.dev>; Mon, 14 Dec 2026 07:49:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797263371; x=1797868171; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zmSlHmD58wwjQvwY7NOTI6QYWUtYROr6O6MoO32hPbA=;
        b=Yix3fi+dJRtow21/Vwe4dLSYceRqS/hefFIiif9CtcY6kdRDf9nyZ9tiFTgD+5iOQO
         frwbatlB10PdV9l5Lro2WHdaC/Ka0H0SwT796F/lvr2ufM1qWVeaz5aC35+JQzVjLEDy
         vVx2QbBH9oLuvFquly3RvgsVq0Xxhwu/DNOQYU7ZB0JgcwL6EMf8CHQSHABD2gdVdoDU
         ube+DTWlcMfxGgVI4z+25STeXUIIyK8c5JJxhGSqfXwRc5ZR/+xgDpYheb0KJJnjJZT2
         AiVRyYXkaU2WmbGL7lZ8dP9UDpINBbYasCQToVqXS/JlGYyyrdIRAf76QpsNaU9CTUmD
         Evzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263371; x=1797868171;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zmSlHmD58wwjQvwY7NOTI6QYWUtYROr6O6MoO32hPbA=;
        b=JCplyHLYkXr5mkLEEVCiNtisDw19K8/+Fu5lFsg8HMjRcN2JBue1jSI4l0Cl4XbiWN
         kZcxe5Y3dFmA7PH0kDTWVa6sCq3Oe5chq1EnenZkyqB/t1IRsm3ElpqH0cFuZ2PPXO5H
         BbWj270JmpT6BjAAN0/bCBQZoh5K8zV8FPkjzAEF8dDMY+vC6bBaNMJK3giMnxQYjJ7p
         5a0BSMa8nVl7VlymGfvfum5lOPNy5VGHkAmESgQCT0LpkcZsLwIVwjMBArWoZ22A5oxp
         6hPc5ysgvXMH9sx3TTuLKRLYmqmqXpLaXfFAG5M6SWGo3QOYZO/RFdU08EHFNEwZYpNh
         mJsA==
X-Forwarded-Encrypted: i=1; AL+hErFdMGc1wT2YjzS7Bxz66SK3r27PBUxB6X+G9604ABZFscvirG+bYzJU3Fp5asxvx64F1JnO8A==@lists.linux.dev
X-Gm-Message-State: AB4q+uEFWPlb9O7vsWZou3qHUtvnoSQnLadKYZ25hPKHZnQwgfPxCi8P
	ZChliNSElz0ApakGT+imRo1ehWTIaKPkxmZmrTAJSrYoI15lyfuVyMFR
X-Gm-Gg: AZFdTZfTakj6TEor4RUCl2iMQtId01ze4XQAvjIqeNkkVnW//4Z5xVHYO8jTzWcilQb
	6nxq7ZDRNqtiVzPT9zx6uDOiOkV7Ufywop6sNLyjG/jDq6tKASSNpVBN93D/rU5SRIv6ziHz6cI
	u+9nfNP1/jnM4kXP/I3tD+J8VVEdsTvJf0x7YPb/7z6l02+AO42clEfLR2rTJ35fIIBYHQfoVhH
	ML1CgyJvMcIrtTewhwpFyb4vE89lXIW/L4hxx9M4+Pp8RHCWLHWIr23fftrY+al09ed7ANY+M7K
	bSG9Ziwv8rLlvSCdZzcITbV+KJ16OTFNSpvBJ9yx+pfwxNy4hKttwLExDw6BpCRn8nGXWoEebpA
	cu3uqkiH3srbgiWpJxAkg5Ks33nSWgcHyWv+U8jpggFbZpfQr8KrZHS200jzZtJdWd9rOEwP3Zc
	FhoFdDpX6eNeXtF12LNmfDfgpa6FBTMXjiuHTR6J/ekI1hj6SCHtwSJbdg4ft031Ay9nnu+hG+w
	BsMOTXp+ik9/IXq5WTy+T5W7WcKJSa5T41Qk9EBTUJk4HMEjWK8yiYufutg1nc/ag7GhuBmgBqE
	YqPU3r/BIgpX2TViVi0UnUuqP10SXMeq0Ji24VOMACk=
X-Received: by 2002:a17:902:ccc8:b0:2e9:7719:4104 with SMTP id d9443c01a7336-2f4a91f24e2mr51346385ad.8.1797263370619;
        Mon, 14 Dec 2026 07:49:30 -0800 (PST)
Received: from localhost.localdomain ([47.100.192.162])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3078d61sm48138295ad.26.2026.12.14.07.49.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:49:30 -0800 (PST)
From: Yang Wen <anmuxixixi@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	dxdt@dev.snart.me
Cc: yuezhang.mo@sony.com,
	exfat@lists.linux.dev,
	Yang Wen <anmuxixixi@gmail.com>
Subject: [PATCH v5 0/2] fsck: detect and repair duplicate filenames
Date: Mon, 14 Dec 2026 23:49:09 +0800
Message-Id: <20261214154911.3057253-1-anmuxixixi@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Detect duplicate exFAT names that differ only in case and preserve
the original spelling when automatically renaming duplicates.

Changes in v5:
- Keep the original orphan recovery flow so bitmap repairs are
  written even if recovery fails.
- Record the CRC32 of each new name after a rename and flush pending
  directory changes before checking a potential duplicate.

Yang Wen (2):
  fsck: detect case-insensitive duplicate filenames
  fsck: preserve original names when renaming duplicates

 fsck/fsck.c                                     |  83 +++++++++++++++++-------
 fsck/fsck.h                                     |   1 +
 fsck/repair.c                                   |  71 +++++++++++++++++---
 lib/exfat_dir.c                                 |  26 +++++++-
 tests/duplicated_name_casefold/exfat.img.tar.xz | Bin 0 -> 3932 bytes
 tests/duplicated_name_casefold/expected_paths   |   2 +
 tests/test_fsck.sh                              |  14 ++++
 7 files changed, 162 insertions(+), 35 deletions(-)
 create mode 100644 tests/duplicated_name_casefold/exfat.img.tar.xz
 create mode 100644 tests/duplicated_name_casefold/expected_paths

base-commit: c79c942e4091dc3351f757c68fd3f3e06025dfcb

-- 
2.34.1
