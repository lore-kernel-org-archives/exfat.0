Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263441;
	b=aTJbt1EbVvh7PLWHG2f/R6xU8oJMoi8aL1s/q9PWljXd67u/+/PLljIhIZqecABKWFxJ
	 UuTvnzwS+2gCSzrZCQDYmBxeS+rxzZcQSb59C87MZY9b4yybQ7AtZ5q3LSILDCso85vfm
	 ob/Ns47d1caEJUzcTY1SrdsXXwbyEhoiXhSyImBzfNfcJreMgh0KS67FaRhMRrpMIZhGH
	 tAidKZmKMMOrsmcGKUZQo55UgrvClIKFuBmzXllJHYiq595/oTfIAlO8NLpvilckqzHfm
	 wAoN9qtOFaRPz0n5YhWN1Byld5yfcSzcSdf65xy2TOesYXLAwCB0bsYW4RydLqufT5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Hoocosrec4mLPa1/92KSmddF1PV2+1AqiQmzRcx5k1Y=;
	b=Q290uiO7/cI0z0Qp5hxH2vxSUBXOXHoiflcMtSh6L4nUSueLI+vdo055Nekf0Ajmsmo+
	 7myYpW+zqJqtBT/zPbrN7GFj06exs7Q8sYlKnd5hcLBbOIGzC3QnSM+MiJliAPEzMU5XT
	 gy/prKAuknwzVvi2xxd4nIdvTe0moqVsnHr07kdJVbY7PD36sSP+oPYldciY9XLY1S464
	 G9YMjIUS6nUH4CANPMfXESQkg7DmAQswp/HC2WKdZqat1M7oHffGu1qqPmKln/NEi4Z5r
	 KOzOgjRApzeGnBmZXlxO1Ifd0iQTF/o/iVr5q7yHwxgHJsSQFOCo2dZOIxdiz5vZYtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xb2T9xyN;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 522E8606A31D
	for <exfat@lists.linux.dev>; Mon, 14 Dec 2026 15:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 522E8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xb2T9xyN
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f0481b35c9so18340355ad.0
        for <exfat@lists.linux.dev>; Mon, 14 Dec 2026 07:50:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797263441; x=1797868241; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hoocosrec4mLPa1/92KSmddF1PV2+1AqiQmzRcx5k1Y=;
        b=Xb2T9xyNzUXShQBg51SbzSCtlzLMSMEuikP1tWcqHQmnLtCOR/JCF1iOzRiaNybd7o
         vJmSuoiarUcdGuhzPzBt0QmU0LdEzITDaLlw/imDoszhYH9GaQLZTkZWozJVMrNF37Vc
         fOOtGBUa0bedRpPMC9x6tsBQDUc2mXB2jTYXx5++U6Cy/NUADF3YxE83d/xGWk7cuera
         2HIF7ewDnk7PGCYnbeRlHNHJqmCjZqFPwe/N/E276I4qBQI2tPMoaLorwRqnpWa9yAQE
         8WjCSCzYbJLSZX9WSdeO2zUmD0GCWBibJKKXLfm4pyO0XruIWh806HWeLjdfVCuNhlcY
         DwmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263441; x=1797868241;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hoocosrec4mLPa1/92KSmddF1PV2+1AqiQmzRcx5k1Y=;
        b=vHjhTJUzmUsg84FGRo4ZT2NHNAvvgRkzLbympeSFKRNcsiyynbQYXHA0Lb92I5VR6c
         /VGJ/lK4eurrqgY5NA7U4X+NIi/PHA9g6Fpjml5yvPDC/Gn2oK9q10DomH6hozUBfuya
         rfMiV7wbOYvsfGaT8FPNep8N80tNdoS7y85PnlVIKtAv6tiT70Q2vFrNq3txqG0UUQ+I
         Js1LKfN1YKe0UuCSANy/+13zsYzWv61MzbLx3j7GtHS/yAzU6sbtwEfcoYzw9fyNpS5f
         zeiwyVbiWsYv90facG3vA2cfrxt6/arDQPLB55hoad8TlzeQhOCf02XBKYgFh7AEhRrr
         Dk2w==
X-Forwarded-Encrypted: i=1; AL+hErFanIVmAP9ipUjz2DvhuV09SshuBCM33oiO9OW9ckmifKG8c8usDZ1jutVs0ZKojXzUoT+bpQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFJEaXFh9oKwl2g+/dPhUnMdwvNyaeZ4tSlez/MHQ10hkiCw0fy
	FqPrjBGxCkwbO7g4ojZzdcE76Nlz5QK8IPdw419TquNduypitHjj8BUnAPy7f+RsPc4=
X-Gm-Gg: AZFdTZerXK6mtp66DqAEfY5g2vN8cgC7xRZR05cmnKDktXK07HAK5SoejkwCOJnPpjY
	dFLPDZpwQjhHo/P92llNuQ4RLOv6s/qMqF0esUsQQLOyvh3JOBoJAezSXlbgXmqvzvyAazu95qC
	5AlljLfyGhMCT0WakpJstic1PZNklZy+zTvta7NqJ5SoOT+F3Q92pceaUl+mvHBHa7VYENDXArb
	2gBPwQtsP+/aFHbJbmM7sYCbPmLYbcdsb8YMIzMXNSvPtxRqmdkpcTcFRPEiTyzFZDeRFaeeXvy
	bZjKF71hJLUXOzrxIza3+VD2zgpSqT57tDv4eFz0Z1yudJ0gRNV7aYyKZebySDduqB45voSf2Q3
	t8El4jhuA5cYE5ZL43sZSXCNr+zbYpRLxKNVOXWlfNEE9bQHt61DsNearq4KoRA9EJu4Mw9Dmfc
	AsFITDDwsV4fZ0r7AzFBq2aNLckn9h330psLPxQh/aGhicIaApLwzhRzfs7OByfY/2CZASpacgO
	LtDUbnOlH2U74TD+ECAbOHGGWKdCS3+nWKo9ODDvtoNQ/HdnLyXKfr46GRTeb9Dy9AzK+cJo5D/
	66wD2m7uYFFeaSDeM0UkZdNpGz+Syl75JiQEpbJkMHc=
X-Received: by 2002:a17:903:fa6:b0:2f0:3c38:914f with SMTP id d9443c01a7336-2f49f559719mr58569515ad.45.1797263440568;
        Mon, 14 Dec 2026 07:50:40 -0800 (PST)
Received: from localhost.localdomain ([47.100.192.162])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3078d61sm48138295ad.26.2026.12.14.07.50.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:50:40 -0800 (PST)
From: Yang Wen <anmuxixixi@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	dxdt@dev.snart.me
Cc: yuezhang.mo@sony.com,
	exfat@lists.linux.dev,
	Yang Wen <anmuxixixi@gmail.com>
Subject: [PATCH v5 2/2] fsck: preserve original names when renaming duplicates
Date: Mon, 14 Dec 2026 23:49:11 +0800
Message-Id: <20261214154911.3057253-3-anmuxixixi@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214154911.3057253-1-anmuxixixi@gmail.com>
References: <20261214154911.3057253-1-anmuxixixi@gmail.com>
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

Insert the new name's CRC32 into the directory's name hash tree
after each rename. Flush pending changes before looking up a
possible duplicate so the lookup sees earlier renames.

Link: https://github.com/exfatprogs/exfatprogs/issues/415
Signed-off-by: Yang Wen <anmuxixixi@gmail.com>
---
 fsck/fsck.c   |   26 +++++++++++++--------
 fsck/fsck.h   |    1 +
 fsck/repair.c |   71 +++++++++++++++++++++++++++++++++++++++++++++++++++------
 3 files changed, 80 insertions(+), 18 deletions(-)

diff --git a/fsck/fsck.c b/fsck/fsck.c
index 01ae23ceea2bb966a42753da8ab8cbb7b89477bd..2b4848912cb0da69869e017448a462a7241002a4 100644
--- a/fsck/fsck.c
+++ b/fsck/fsck.c
@@ -713,6 +713,11 @@ static int handle_duplicated_filename(struct exfat_de_iter *iter,
 	int ret;
 	struct exfat_lookup_filter filter;
 
+	/* The lookup uses a separate buffer and must see earlier renames. */
+	ret = exfat_de_iter_flush(iter);
+	if (ret)
+		return ret;
+
 	ret = exfat_lookup_file_by_utf16name(iter->exfat, iter->parent,
 			inode->name, &filter);
 	if (ret)
@@ -745,6 +750,15 @@ static int hash_tree_compf(const void *a, const void *b)
 	return 1;
 }
 
+void exfat_insert_name_hash(struct exfat_de_iter *iter, uint32_t hash)
+{
+	if (!tsearch((void *)(uintptr_t)hash, iter->name_hash_tree,
+		     hash_tree_compf)) {
+		exfat_err("failed to allocate memory\n");
+		exit(FSCK_EXIT_OPERATION_ERROR);
+	}
+}
+
 static int check_name_dentry_set(struct exfat_de_iter *iter,
 				 struct exfat_inode *inode)
 {
@@ -795,16 +809,8 @@ static int check_name_dentry_set(struct exfat_de_iter *iter,
 
 	if (tfind((void *)(uintptr_t)hash_crc32, iter->name_hash_tree, hash_tree_compf))
 		ret = handle_duplicated_filename(iter, inode);
-	else {
-		void *inserted = tsearch((void *)(uintptr_t)hash_crc32,
-					 iter->name_hash_tree, hash_tree_compf);
-
-		if (inserted == NULL) {
-			exfat_err("failed to allocate memory\n");
-			/* Returning -ENOMEM here results in incorrect behaviour :( */
-			exit(FSCK_EXIT_OPERATION_ERROR);
-		}
-	}
+	else
+		exfat_insert_name_hash(iter, hash_crc32);
 
 	return ret;
 }
diff --git a/fsck/fsck.h b/fsck/fsck.h
index 6e621e660d4c5b03fe580ecbdc4f11f5a94ebf1b..11a433341411cd73f679a6941c9dec329487cdbd 100644
--- a/fsck/fsck.h
+++ b/fsck/fsck.h
@@ -49,5 +49,6 @@ struct exfat_fsck {
 };
 
 off_t exfat_c2o(struct exfat *exfat, unsigned int clus);
+void exfat_insert_name_hash(struct exfat_de_iter *iter, uint32_t hash);
 
 #endif
diff --git a/fsck/repair.c b/fsck/repair.c
index 169f6280fc492503335a6d8f9af561832cf6d04a..1e8543bdf53f40f7b6af8debb508f25e7ff9af3e 100644
--- a/fsck/repair.c
+++ b/fsck/repair.c
@@ -245,6 +245,51 @@ static int generate_rename(struct exfat_de_iter *iter, __le16 *utf16_name,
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
@@ -263,19 +308,23 @@ ask_again:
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
@@ -287,14 +336,20 @@ ask_again:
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
+		memcpy(uname, utf16_name, ret * sizeof(*uname));
+		uname[ret] = 0;
+		exfat_insert_name_hash(iter,
+				exfat_calc_name_hash_crc32(iter->exfat, uname, ret));
 		return 1;
 
 	}

-- 
2.34.1
