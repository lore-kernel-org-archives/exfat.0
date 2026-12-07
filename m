Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657730;
	b=YpLj7R3L/Tx2JL1NhuMVVG/Sprxje38edMQHQrGDPmgCD3rzMcOD4BWLqn4jD9/U0k1O
	 kzpHZgcrwACPDbP80n9REI+JdMwe/xNCBu7RPW/spm50kXnPza1SpgZ+7VvwXRKMSiDET
	 fixEs7mWbZ7Xhi0Mq5zqveX6eiu/bj6VrMLTx2tvaPP7BHP3D86LfJ7D3jketVXJ2ED27
	 Xg/0SUUFAfeUhWgK5LNBzYpADhAI/5DoBfJxTISDFlaHpmDjlF9C2Hg31xaGL9gARenjb
	 kkBKFHc1k3ox3DLqioqV3fAlVnLklREd8jO3SzfCpOmxENUCzP5yLeYqLtRay3R7yvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2TdZwd/4SU97XDsjcpiDbJZcFkfWjxk11C9XqZNQJUM=;
	b=eViJb4qZ+Slp00AlVZ7Pw1dbpOsRfqbiw0Lelq14E/kA8NOw125BuPcMjGQ662kkwy2M
	 w/8D3SGKiPe6iCIR/40uDkG/zdRb4etD55Kro5QM0iYz+PwBhzT1IRhAIPNq1mkvb36U9
	 9AVdxiQ4pqApygBXT+DjHTDNi1TO3pNuB0e8fbqwkow8iY5iDdgivZC605WJZpp5Cq/8E
	 GZRcqkRdDELyWbcrrydL+jtbe2Dn7Jcja7aTWndgqEJ2s0MQpDfSkKDyoB63QpKS196oD
	 MRgpIE/RrWqGiXrgU5g0wvdmvQ4KqnBmSpqAsQgUqw5UZgTurfti4CeLL0HBHaoXRIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lEbug8Nf;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 515A5606A33D
	for <exfat@lists.linux.dev>; Mon,  7 Dec 2026 15:35:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 515A5606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lEbug8Nf
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b402824d07so2238112a91.1
        for <exfat@lists.linux.dev>; Mon, 07 Dec 2026 07:35:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796657727; x=1797262527; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2TdZwd/4SU97XDsjcpiDbJZcFkfWjxk11C9XqZNQJUM=;
        b=lEbug8NfvJXpM54jOGfsmh2KlUa31/l9Q/BpV8cSNnZN/1ihTw5JXJoyjdKa5c7sJ/
         EN3nAYq3nmuSJREZPDfUJAqDIj3zp+3znGPcGe0No0961y0P4FpI3xRqFHchw4UMaB3O
         9rFJWgTbIapn+U84ZMQmX6ocooPZxYgRpcF5gZhsVFh2JmuCHJnF8gw+3W3+gWOHbazj
         qdHyS1Hb4J+nXLZSM1nLg57175KAJD+cm10pqLQxRhLjbV1exkNfFj7h8qcNuUK21Hs7
         x3YtiuIYJP9H3rMEsa5/w+2KH3OQ2vZHTIVYsYWVMf9o1H43oG/nr3Z/P+UExsapa3BY
         AkMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657727; x=1797262527;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2TdZwd/4SU97XDsjcpiDbJZcFkfWjxk11C9XqZNQJUM=;
        b=hUSOzGSWZFNIYwo05asMBHKo4JYAXI+tPtawYo1V9TgEANXoSQYSCugpOCENGo/w4k
         ytZ5OjVPnrc2/tw0DBVZy4jfYE/Klf9r6Az1T6W90wQyRO8bgsFHiFHXID2M6+3DzeMI
         DwxPSJI+P/wIwhQoUoQRnBDwYqpo2QHpnVO3b9TFq1sNoo/11pNzagYNBmBMFnUZfl0M
         jpG4mqjsOCLbKNPDW1DH6rd2Y0fx9hIGD07ds1dFk/SSX6jK10u195xmL0chwb1LMqi4
         v/s5JxBV0FpyjNmoX+jKrq4a20cPUY0BWbyrRcz6ucRjc5V7jenJvOW+MDNz7CrvfDjZ
         rhCw==
X-Forwarded-Encrypted: i=1; AL+hErHDres776x82fr5bsl8JrQKcYwAe5ZTzLbriVphi50net6RmlnM6rb0SHurpnxo2LhwSZy8VQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGYsV3qwg8LTVEeP8PEeuNxlo82evgo6WPbERqoHpiKZL1i+i+F
	5tkPw2q86HsVJ0AEJuGC0RryFvN7Ky3L4dlyIHymS4WveOlWBP1S1syDBKBIDw==
X-Gm-Gg: AZFdTZeWKN1/dC1m/9t9V/uheIJO5oDtjI9znw41Q0Rl30TUuCE9xoCUV7+fzNc5KJE
	pVf4V7EJU0BT+JSwVWsmohYM4Z2nqHwlO4I3XCeQXmi5nsu5GFmMjEnEzjAk57J23O1a4VQe7mt
	FhJvt3QZDdW9+pEooYDOMH5/6ZaaGh7tBDxpeGJvwjgH+w0y/gKkZmatWwqTibnDrhIz2o3pi+D
	ge0RDRqqstybB4mO1bDY4CoL66BGPzzJrtIz5kkevEtDAdzrIzW6Wn+/O9VynouhXm1x/dEnAW6
	5e6rL6UM3NmakKj5JwzsGV1C40Y8zxEGWq+OZ1PF+k3nQnnCSnrbOTGxZNpnUnlFv+K4l7xRbwd
	artO4m59dYX6zCYiP4j7IM/pkLbcZBjWaBK7BQup0f3N0fe4tIRydmHvDaplSmJEowD+B/+5PeA
	I+cNMpHWCUc5C5HKMJRR2AE/82ABVsUty+KJytOOgySqwZkh7/DZOZhxFxRKu5J83bSEZb/IiXp
	A0fxbcMXmKVUb1DEuR6bsq8UcWA7kEiEwpUtg5cNZjQENX/2PodaFj5b28j9GhU2nCRIrEXWGC9
	h5No+2HlOishEfzvsBeFXRlCRhtLIXrXn6RBMvj7lo66OxlakgTEu8jhaEOlaBJXpw==
X-Received: by 2002:a17:90b:1a92:b0:3b3:bf8f:9cce with SMTP id 98e67ed59e1d1-3b5e067a673mr9611294a91.35.1796657727458;
        Mon, 07 Dec 2026 07:35:27 -0800 (PST)
Received: from localhost.localdomain ([47.100.192.162])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de12db32besm6386383b3a.34.2026.12.07.07.35.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:35:27 -0800 (PST)
From: Yang Wen <anmuxixixi@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	dxdt@dev.snart.me
Cc: yuezhang.mo@sony.com,
	exfat@lists.linux.dev,
	Yang Wen <anmuxixixi@gmail.com>
Subject: [PATCH v4 2/2] fsck: preserve original names when renaming duplicates
Date: Mon,  7 Dec 2026 23:34:48 +0800
Message-Id: <20261207153448.2980208-3-anmuxixixi@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207153448.2980208-1-anmuxixixi@gmail.com>
References: <20261207153448.2980208-1-anmuxixixi@gmail.com>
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

Automatic repair replaces duplicate file names with FILEnnnnnnn.CHK,
losing the original name. Preserve its spelling and append a numeric
suffix, starting at -1. Use the volume upcase table when checking whether
a candidate name is already in use.

Shorten the name only as needed to fit the suffix in the existing file
name entries, keeping UTF-16 surrogate pairs intact.

Link: https://github.com/exfatprogs/exfatprogs/issues/415
Signed-off-by: Yang Wen <anmuxixixi@gmail.com>
---
 fsck/repair.c |   74 +++++++++++++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 66 insertions(+), 8 deletions(-)

diff --git a/fsck/repair.c b/fsck/repair.c
index 169f6280fc492503335a6d8f9af561832cf6d04a..8374058cfcb2b63442e37c22eec53de6fe475336 100644
--- a/fsck/repair.c
+++ b/fsck/repair.c
@@ -245,6 +245,56 @@ static int generate_rename(struct exfat_de_iter *iter, __le16 *utf16_name,
 	return err;
 }
 
+static int generate_duplicate_rename(struct exfat_de_iter *iter,
+		const __le16 *name, __le16 *new_name)
+{
+	int name_len = exfat_utf16_len(name, EXFAT_NAME_MAX);
+	int max_len = MIN(EXFAT_NAME_MAX,
+			DIV_ROUND_UP(name_len, ENTRY_NAME_MAX) * ENTRY_NAME_MAX);
+	unsigned int number;
+	int ret;
+
+	if (!name_len)
+		return -EINVAL;
+
+	/* Lookups must see any names repaired earlier in this directory. */
+	ret = exfat_de_iter_flush(iter);
+	if (ret)
+		return ret;
+
+	for (number = 1; number <= INVALID_NAME_NUM_MAX; number++) {
+		struct exfat_lookup_filter filter;
+		char suffix[16];
+		int suffix_len, prefix_len, new_len, i;
+
+		suffix_len = snprintf(suffix, sizeof(suffix), "-%u", number);
+		/* Stay within the existing file name entries, without splitting
+		 * a surrogate pair when shortening the name.
+		 */
+		prefix_len = MIN(name_len, max_len - suffix_len);
+		if (prefix_len < name_len && prefix_len > 0 &&
+		    (le16_to_cpu(name[prefix_len - 1]) & 0xfc00) == 0xd800)
+			prefix_len--;
+
+		memcpy(new_name, name, prefix_len * sizeof(*name));
+		for (i = 0; i < suffix_len; i++)
+			new_name[prefix_len + i] = cpu_to_le16(suffix[i]);
+		new_len = prefix_len + suffix_len;
+		memset(new_name + new_len, 0,
+		       NAME_BUFFER_SIZE - new_len * sizeof(*name));
+
+		ret = exfat_lookup_file_by_utf16name(iter->exfat, iter->parent,
+						    new_name, &filter);
+		if (ret == EOF)
+			return new_len * sizeof(*name);
+		if (ret)
+			return ret;
+		free(filter.out.dentry_set);
+	}
+
+	return -ERANGE;
+}
+
 int exfat_repair_rename_ask(struct exfat_fsck *fsck, struct exfat_de_iter *iter,
 		__le16 *uname, er_problem_code_t prcode, char *error_msg)
 {
@@ -263,19 +313,23 @@ ask_again:
 			" [2] Automatically renames filename.\n"
 			" [3] Bypass this check(No repair)\n");
 	if (num) {
-		__le16 utf16_name[ENTRY_NAME_MAX];
+		__le16 utf16_name[EXFAT_NAME_MAX + 1];
 		__u16 hash;
 		struct exfat_dentry *dentry;
-		int ret;
+		int ret, i;
 
 		switch (num) {
 		case 1:
 			ret = get_rename_from_user(iter, utf16_name,
-					sizeof(utf16_name));
+					sizeof(dentry->name_unicode));
 			break;
 		case 2:
-			ret = generate_rename(iter, utf16_name,
-					sizeof(utf16_name));
+			if (prcode == ER_DE_DUPLICATED_NAME)
+				ret = generate_duplicate_rename(iter, uname,
+								utf16_name);
+			else
+				ret = generate_rename(iter, utf16_name,
+						sizeof(dentry->name_unicode));
 			break;
 		case 3:
 			return -EINVAL;
@@ -287,14 +341,18 @@ ask_again:
 		if (ret < 0)
 			return -EINVAL;
 
-		exfat_de_iter_get_dirty(iter, 2, &dentry);
-
 		ret >>= 1;
-		memcpy(dentry->name_unicode, utf16_name, ENTRY_NAME_MAX * 2);
+		for (i = 0; i < MAX(1, DIV_ROUND_UP(ret, ENTRY_NAME_MAX)); i++) {
+			exfat_de_iter_get_dirty(iter, i + 2, &dentry);
+			memcpy(dentry->name_unicode, utf16_name + i * ENTRY_NAME_MAX,
+			       sizeof(dentry->name_unicode));
+		}
 		hash = exfat_calc_name_hash(iter->exfat, utf16_name, ret);
 		exfat_de_iter_get_dirty(iter, 1, &dentry);
 		dentry->stream_name_len = (__u8)ret;
 		dentry->stream_name_hash = cpu_to_le16(hash);
+		if (num == 2 && prcode == ER_DE_DUPLICATED_NAME)
+			memcpy(uname, utf16_name, NAME_BUFFER_SIZE);
 		return 1;
 
 	}

-- 
2.34.1
