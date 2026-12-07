Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657708;
	b=z1NU8FnUfKEhJ5IVGSQhoYbKT5qfQYmQJqjfEfENNwtBQE/Z5CRJ/RI8250Ek6IFEahZ
	 viX3eLjzm9HSfTOOGBTu1L4dXfLNUYxrQAIKLGXVLUmyITq4U9KqB8gLQeVdzDnPAucpZ
	 yMwOoyG1hNhZBTnCR1oa13WxFltJ6effSeS+66BXuZMeFLG0zadGgu5B0nGqD92lY5NQE
	 hh0guTW0xZMnMOXJwWBYAnQ0NJG6T5Mw2i7q9vqHVHGB2CdHyj6hrdNn6T8Y2yYSMihPP
	 yw+PU1orfqSUYVwXzLb8GuPgFHY5PVAXyugSl+puQPBhoL/VYVAJMCzPHQHesbfVKZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=A0eN2AaGd/OMgkVE6aKwdX+aYbhK3EtfdIr1hkta2z0=;
	b=S1N9IUF1q0epZPVbY/F+xA5O7fiC5H4sHpntwGW9RiBRgry08lkPJW5bS1TZfFpglSSv
	 wqPckFBhZxfXoqYqX2iJaluUjBHM75cGlqlnNQC0fK0Q+0rTQmHHwkk7/SLCNAAJmlQKS
	 gKgM4pgx6o+z34uJjMWHMLcuuAON4l2PbE63SoSph0IL+nC5tr05HggBDjd7BMYWLybZI
	 ICP1+QiDv7m2+/UUK/Bm45K4da3HJQPrpmn8BAJ4hckGK7tcxDZGEo29dwsjTZD4dQFbz
	 vTXIyS4BDuESl6W9tLwbSnW/1IgosQ49ehk9ejWeIm9XyzQUD/JR4uoSmBzamQxb/xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kyihcBzJ;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A8E8606A334
	for <exfat@lists.linux.dev>; Mon,  7 Dec 2026 15:35:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A8E8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kyihcBzJ
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f07a960666so34980805ad.1
        for <exfat@lists.linux.dev>; Mon, 07 Dec 2026 07:35:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796657707; x=1797262507; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=A0eN2AaGd/OMgkVE6aKwdX+aYbhK3EtfdIr1hkta2z0=;
        b=kyihcBzJo/P5KRopJCsduG0EkiLYq3oRUO41fK8+QlRPUPas+PxSaBqMC1UIrEHT8V
         0dnoNhb/K7tDi663rpICDHmyEPJrGnkSpF98muwj8LwzHT25shz6Q3f1CY9l4pYwFkIx
         KJXoMJ7US4Dk4SZ+tmW27JLs50HgGMijRxpA9B8JkEKF2JZQQYollptIOC+8Gy+imCc2
         O5Or0y8MdIR5mqApA6uYg4jW+5Z+zrgS7plT1lgBlTBu2FC4qVC5pNcjOCoj+plBSd+B
         ym5DxcSgkF5iwiawkfWzfg3woXoEYyiQSOts+IHJy4R2nIWwhNjSFIa2DNxuyIHGZYzf
         +uRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657707; x=1797262507;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A0eN2AaGd/OMgkVE6aKwdX+aYbhK3EtfdIr1hkta2z0=;
        b=a3p6DBWsLYjH3U1Oq7cgt3kxZC9lwdJrBXWXsg5BOZ2jfcHp9gwt+JJCU+VMmS1Vlm
         TQ5bZ0m3gFYP6ikf2D3kJd8AcaL8yW0jBsUuvEm7fRWxaMOP6NgAGGLxfpJngJMKrMqV
         9l9d4qgtYRZEsJAGorw+2W52gf4UKP5sDUSE0EjLBfwV6u0JD49S/zQZ9fYFqceVhpkv
         0GvvXcTcJNMudV+5NDBJHYG7b/8hdJGsOwWemJ/QBC/feLVBNFKkKumtyfJthRq8UkSQ
         iGGBS4sekilfSlT3p8fTQazLoTP4KJ7uNtSrdTXUagR8raEGUNBMKvvH0sNES2XWEDQu
         gF0A==
X-Forwarded-Encrypted: i=1; AL+hErFbtY02xISgRC7PiFNXO3Tc3KnJxhZb8R4WWj8Ai4b95a5vC1+fpAV9Nx6iuPUfw4oX1rpKkw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHS9/CRBPL1m6X0FvOvcvn0wWIZvqzzU4sr6mZ1eZ78rYpM/l+L
	TDFxs6noFIaLzmj/1Xyf6eVIXMnGzYa1OFcWiZUpPI0ybfTBLkoszLJ5
X-Gm-Gg: AZFdTZcUvVbKw7EHSj9iSCnbrE6yzIcG5CB4OipR0wvIsKexohtLwVSC6Me76yNm7Sd
	lyf34yBA8Te7a9WrOMl+YFdPFGwyrDnxufvBgue6D4a+h9tGj404f9mgm0yOyM8e3v0I+Bxycnu
	Ew/Ww+vtAwB6yqXTGR7C7RghZdhevBjxF2iaNAVQVv4bNhLtpo9c6mHkXRhc+2WyyXZUE/vBQr+
	D4ZzqbV5GROXICdy1kTeTf1BF7B6ujgX9Z3cDnzPu+ieflvdzUu52ahCQzd7hsxFwoPdu9nvzJ2
	064X6W6scBBaQPmA+W8g4WmFgFauAI+/agUFuYbQpIZV1Lgd8ifEYRZaDCOggZyajuaznn3tD/i
	a1wBqy1TQJ/rXiKa3mjdd8+FfzaUvGNCrHhURZyM7zueyh34yZYW5p/lzt1xny5o2tBnsOPOqNA
	rAxWkZUGLVRjTlaNAZv54PfVJ4L8b6veg5DyFktJJrcVpCjJyK7pPbnomfb72HsUMZanJInlpst
	JwW4/RiAP+dTfnNFcglruBufL1gXBnqxKFjvs4dKNo+kxhTVjQBxSC4CfMSjW1F73pKY3x8pdRj
	wxZuQ4LMPOnY8B1T9eVRmvP4DMnNDYKTSB1zRaz5kdo=
X-Received: by 2002:a17:90a:d884:b0:3b3:b632:7f1b with SMTP id 98e67ed59e1d1-3b5e0653c7amr10184238a91.12.1796657707393;
        Mon, 07 Dec 2026 07:35:07 -0800 (PST)
Received: from localhost.localdomain ([47.100.192.162])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de12db32besm6386383b3a.34.2026.12.07.07.35.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:35:07 -0800 (PST)
From: Yang Wen <anmuxixixi@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	dxdt@dev.snart.me
Cc: yuezhang.mo@sony.com,
	exfat@lists.linux.dev,
	Yang Wen <anmuxixixi@gmail.com>
Subject: [PATCH v4 0/2] fsck: detect and repair duplicate filenames
Date: Mon,  7 Dec 2026 23:34:46 +0800
Message-Id: <20261207153448.2980208-1-anmuxixixi@gmail.com>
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

Changes in v4:
- Fix the LOST+FOUND name conflict in patch 1 and propagate recovery
  errors to fsck's main path.
- Exercise the conflict in the casefold image and verify the recovered
  path after fsck repair.
- Keep the duplicate-name renaming change in patch 2.

Yang Wen (2):
  fsck: detect case-insensitive duplicate filenames
  fsck: preserve original names when renaming duplicates

 fsck/fsck.c                                     |   61 ++++++++++++++-----
 lib/exfat_dir.c                                 |   26 +++++++-
 tests/duplicated_name_casefold/exfat.img.tar.xz |  Bin
 tests/test_fsck.sh                              |   14 ++++
 tests/duplicated_name_casefold/expected_paths   |    2 +
 fsck/repair.c                                   |   74 +++++++++++++++++++++--
 6 files changed, 151 insertions(+), 26 deletions(-)
 create mode 100644 tests/duplicated_name_casefold/exfat.img.tar.xz
 create mode 100644 tests/duplicated_name_casefold/expected_paths

base-commit: c79c942e4091dc3351f757c68fd3f3e06025dfcb

-- 
2.34.1
