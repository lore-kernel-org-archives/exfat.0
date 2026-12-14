Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797227894;
	b=1rllfKY/IZQrwxz7NcDh1nmlcN28OxchJ5Cyh0zhqDg79z1dfbhFZsv/64Yll+zbdHlA
	 yFu8tSOPpclohhc6rQNVsg1qDIfro8lujfJ7xfENuRKpKxhhnSK4H35JiMqoTR+r2vKqm
	 E7xTvIe4T78VqSuReLZYWLtHhfilq7JS1qtNy5KbX/vTQ8VoqRR89iJNOGjpV3Q4D/7Wu
	 qfaPw/1FO5zRTnV5vMqnIumyGEteKuv02E4IpXEmxdzZjrdZobU0ZcpUOMwAGStPd/3dZ
	 pMweYuoh8sUUzsYBtvTfDNcSKwfGpyXVRaAZtqxDfrW56sHXMm6lDeJ6+dbg0GnlTeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227894;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=UyAp4CsrJr27SnuwLMlJyiF/LQfeOFEPlvvjbkmTV7U=;
	b=2SWtGRt0sGPtjh19VaUiM5gK1b+criTqN1Xr50dZw9JxOwT5DomXKIH4UcCFkjP3RuDI
	 +aYGP+OiITP04vv5LVq2Pr3dQKnRtzf6eZ3ad+wF7n7TSOA39c/Bma2nehoh15v7oOX99
	 vnwv43oXbBr5b/Hfceof4LhYlCqmiHmfU+i9GewHbMsC0oxoJetaSlvfqCqjCF57D55LN
	 OQokmYKyj62YgTm3SO2h8aR1S8ki9hKZ8NcqqtUjxsAkXNP6MfF2UlnpfO/RGCR6GwmGG
	 m6OHh6GxAT3f0V1tTX9Fwo1WnfmkhBQ+YM+od4HELX2nBpTQRn5O3J9pLYrEfuGhD5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=n2BOj0k9;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F27B2606A336
	for <exfat@lists.linux.dev>; Mon, 14 Dec 2026 05:58:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F27B2606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=n2BOj0k9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Uy
	Ap4CsrJr27SnuwLMlJyiF/LQfeOFEPlvvjbkmTV7U=; b=n2BOj0k9tBAqVX+oyp
	mSi7c9tcvUH3RHNM96DpydT+qM4StngP4kDO5ZcsoP13O+VnuQuUkzMxqJcSKZG5
	RJnle3qV+MoYyn6YV1CBZcM92lBlIDUU+eEEDA4lMecgo2PrL2wVPUvkZw2uo/LB
	zDQAHRIdeeHowZm9NzT35yfVc=
Received: from shaos.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgCHepRlhR9rLCa7Lg--.29068S2;
	Mon, 14 Dec 2026 13:57:58 +0800 (CST)
From: shaos <shawnq1@163.com>
To: linkinjeon@kernel.org
Cc: sj1557.seo@samsung.com,
	yuezhang.mo@sony.com,
	exfat@lists.linux.dev
Subject: [PATCH v3] exfat: do not free clusters from vendor extensions
Date: Mon, 14 Dec 2026 05:57:57 +0000
Message-Id: <20261214055757.835197-1-shawnq1@163.com>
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
X-CM-TRANSID:QCgvCgCHepRlhR9rLCa7Lg--.29068S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WrW7uFW3KF15ur45KFWfKrg_yoW8ZF18pF
	WkK3y5Gw18X347Zw1vyF109ay5uF4rKa1UGryUWw1j9FZxuF10kr1qk3WUZFykAw4vgr1S
	qFyYgw1xu39xC3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j0pB-UUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC0AYdK2sfhWb9TgAA3E

From: Shawn Shao <shawnq1@163.com>

Removing a file set that contains a benign Vendor Extension entry can
free clusters described by bytes in the extension. A Vendor Extension
entry has no allocation fields; section 7.8.2.1 of the exFAT
specification requires its AllocationPossible flag to be zero. Treating
the extension as a generic benign secondary can therefore clear
unrelated clusters in the allocation bitmap and allow a later allocation
to overwrite existing file data.

Skip Vendor Extension entries when freeing clusters while preserving the
existing handling of allocation-bearing benign secondary entries.

Fixes: 8258ef28001a ("exfat: handle unreconized benign secondary entries")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Changes in v3:
- Rebase and retest on Linux 7.4-rc6.
- Keep the commit message limited to the symptom, cause, and fix.

Tested: QEMU on Linux 7.4-rc6; the baseline trigger overwrites the original
data. The patched trigger preserves it, and the control passes.

Reproduction material: https://gist.github.com/shaos26/fdba1eb6a477a66364db1a5121265afd

 fs/exfat/dir.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/exfat/dir.c b/fs/exfat/dir.c
index 46514b13bebda..3633d33efd5ef 100644
--- a/fs/exfat/dir.c
+++ b/fs/exfat/dir.c
@@ -542,12 +542,16 @@ void exfat_remove_entries(struct inode *inode, struct exfat_entry_set_cache *es,
 		int order, bool free_benign)
 {
 	int i;
+	unsigned int type;
 	struct exfat_dentry *ep;
 
 	for (i = order; i < es->num_entries; i++) {
 		ep = exfat_get_dentry_cached(es, i);
+		type = exfat_get_entry_type(ep);
 
-		if (free_benign && (exfat_get_entry_type(ep) & TYPE_BENIGN_SEC))
+		/* Vendor extensions have no allocation fields. */
+		if (free_benign && type != TYPE_VENDOR_EXT &&
+		    (type & TYPE_BENIGN_SEC))
 			exfat_free_benign_secondary_clusters(inode, ep);
 
 		exfat_set_entry_type(ep, TYPE_DELETED);
-- 
2.34.1

