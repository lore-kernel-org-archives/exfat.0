Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393932;
	b=u7iBb8W6KUz1Enil9MrIRCJpgdz7GeotnDPEDplSvZbnaJF+yIMbOCiWJ/grUuSN/j+p
	 jxvsk5+fzzz868+a9CRERnES5cYM3VtnoeffHRVnni3vZemrwtjnGUClipNkntrCdQ8gP
	 gVhax4DOB/kTdsSmYRhWv7aGWaRzuN7bPvyfKlSL58hZrzyRoU9UhhfC6mvDufwjRQ+RP
	 MO7g5IpJqUvJk6pWacdTgh43jJ5YVic1yxSQ7bRVPTPcZ0Z5d52JCEyZ0SRyIVwureu+4
	 vzzV0D9RMytkoLlgA+/Gi2EeZQQnL/GOOmsHnfrV80QGisrVyoCfTY+fEmYr/MewloQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JG7Q/FB43Ra7lV0iwz31BBuN2OuBqhEBqlDkD8Ivuu0=;
	b=M2m9y6k46vR9D4jX5WcTGRjzfLMAkgYlmECB3yGNZDNgz4AFpwE4Ut4yfqC9LlzHZBH5
	 ryvOhcEGGtCAoEJXdY7YGe8qbFnMdkRVcRGSpjzJw9Sd+mm/rNVpREfMJOSE1m2oWG84v
	 2Uc/r8GH+nhbUFfrkO3StMXj54SHlExfgNarDosYVvND0rPUq+4wUApvF5JzjSei/s1Io
	 JZd16QKsubCrYcPM8JN95qLcqAJAX0o/ZhSMp65tWVJ5Hol5sqa1nGJITpQRVXC9mnQsj
	 fSKb8ZayAOK5ImC+uh5/HxSIKv00yJ+xaHiTEWVxU04JnVTiXffcuzuBk74Jt36XnrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wrhlv+WA;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15A72606A339
	for <exfat@lists.linux.dev>; Fri,  4 Dec 2026 14:18:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15A72606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wrhlv+WA
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so638441a91.3
        for <exfat@lists.linux.dev>; Fri, 04 Dec 2026 06:18:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796393931; x=1796998731; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JG7Q/FB43Ra7lV0iwz31BBuN2OuBqhEBqlDkD8Ivuu0=;
        b=Wrhlv+WABiApWm8cHgwzq3UbumHl98IAUdreJPLgrSgRdOViv+NcE6/prEQ18S2O7T
         evhud1XVWBU0QppoUitLgikOSVhRDUmatmplluGEev4UQgwep0ABnlBRkfH2RAaPADKg
         XyMdsE2Y0VikJm81ByIHbMsxZ/waSfjh6mDiSMo5oB4dg0eJRtpj3tLnYQAw2v0puCA3
         QhMKtPJ8TiXrj4+Cp2QaiEst2h/pLcNdpql7EKuBN8SV9/VzT9RBNHs7sxNDi6lw3Gzo
         7OtjdqXr5b2/2eP3x62JRIGZ1fg3BngjjyGCJf+dc8hu8vblF88YZuSdfPUTuQYYFUG1
         2+pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796393931; x=1796998731;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JG7Q/FB43Ra7lV0iwz31BBuN2OuBqhEBqlDkD8Ivuu0=;
        b=UL3JPFE/P+E8+NNQupHsYJD/UR8MYg4ytwbJFwPwp0JwsJpTQoOx9LhSRHM1iiF+5W
         /AZsmo0pe0k8gIAuVvVqnkaOqlSXrau5pq5IZ3KGQ7Qq4xl9SsL+e6vaOASGaclCa4eZ
         wP0LYErrivniE0CiF1LRcHLmE6h4YJBA5MiSe5pau12PUy9znp9GfQIApDLU85cou0Lt
         Ujz9RoWe4x5tAdwrJQ9Ow0PKbgGYlX+GZJm2hoHKG+aJ/zMdYxZygYF550+T49bVuN3q
         BQX6DigK5iEw2B/K4dI342gx81/6TlJhJrWk1f9Ia5uSM/ptxyW46Vva+QDSbheWdR+N
         mo5Q==
X-Forwarded-Encrypted: i=1; AL+hErGcHfuRDi6QSUyDA2Ou2SktX+I89KfdcGsFPwcHKA2AmhrKbwfAdB0OduJWSsKig8jmXHgM/A==@lists.linux.dev
X-Gm-Message-State: AB4q+uFgtEa29hXHljirXQxCaUsUlB2ahNOOeFQe8f87f/YSQUspPdf0
	1EAlFgNYSoFELRTkO6QRaAogocCOt6Mm5HWNcqFYjS04EAkhj5qtiBfs
X-Gm-Gg: AZFdTZd/ePhFf189409lPZ1OfMDSEAH+4SsIaE4bbv7JPJaQGBWSkS5/IZLtqpK3mwt
	xxiVCcLexlhu3A0IIsxo8t0RCzhu5rUijD5WnxHvMlKChwJY/YzRUu4nGS2sHPxl0l9tXOIK2Ot
	1wcjPvhnJT7+W1LgDaaEWZReYkCKC4hcihk5irc2TqQGaJZ97TNPR+R2dc4RLb7dggimSh0tPIC
	3yPB4AsgR3venuxMmdp1ZpP10aWdBt+Heb5QXKHjKsT588Nbj46RNnQsVN3Ar+jFS0MrWgexi2h
	Qe9lwq9qTSKvMpfT9jW9a06bUuJCXYJtYcLucN1vumn2xMeZH0PSQjxUKB1Kig9iXVxj1N0ahog
	qwnpmXnwqTG5SFsXBEgVnsSDuxMMtQ1KWLbdj1lgu0JKDARJDBsrjUBQGorXBAlepNMyr+5RNNL
	91uDNPF1wr9hXVenzvUOAqYfx5gCNke6xJYk3ZXvksa4Ppsj6VrZy/RuLdM2QXWGN3ETuQ7NEAe
	UW9Kud++B3AxrEPjStuB+/N3HaWB81aapWqPuOIFH2vf9tGahDTCjf/Tn/weubEcFHhq1CCkZPz
	J/OQnuWhvkSEX/ZInzmbcQA09p/jt4HgDqKFXy8r9pI=
X-Received: by 2002:a17:90a:e7ca:b0:3b4:1877:8d30 with SMTP id 98e67ed59e1d1-3b5e06ba868mr1851134a91.62.1796393931163;
        Fri, 04 Dec 2026 06:18:51 -0800 (PST)
Received: from localhost.localdomain ([47.100.192.162])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79412c1sm12943855ad.50.2026.12.04.06.18.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:18:50 -0800 (PST)
From: Yang Wen <anmuxixixi@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	dxdt@dev.snart.me
Cc: yuezhang.mo@sony.com,
	exfat@lists.linux.dev,
	Yang Wen <anmuxixixi@gmail.com>
Subject: [PATCH v3 2/2] fsck: preserve original names when renaming duplicates
Date: Fri,  4 Dec 2026 22:18:12 +0800
Message-Id: <20261204141812.2939068-3-anmuxixixi@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204141812.2939068-1-anmuxixixi@gmail.com>
References: <c08193a0-6488-40af-8bed-ba81e016695f@dev.snart.me>
 <20261204141812.2939068-1-anmuxixixi@gmail.com>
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
 fsck/repair.c | 74 ++++++++++++++++++++++++++++++++++++++++++++++++++++-------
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
