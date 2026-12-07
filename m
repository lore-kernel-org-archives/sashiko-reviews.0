Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796624573;
	b=dWb+nl4mT6lDmGQ3zay9nCxlMR2LmeR2/MrqFgtJby8Qv4FkAsczhAJKWLL/M6mz3zKq
	 2PKYQ9ZbXu4U7xQJ4lSq6k9/iSBj8JcncYbXZLgI87iw6Ze7UaDdQ18z8p8SKN/RIc6gx
	 vB0/nXl6vP47RzDKNby5sBY9YGkH7QVe8PTNRIBQPZUPztgD4tE4Nyc9I+sBwBpZhigTd
	 +XQ61dUWQ/3Pzsnjp7RexHHLk96J9MlodO7thE1Lov8CrdY0QfG+6Jes8hVC9CPUgM37/
	 5b8+uh5JgeHL2sfrlgJKzbTAYmQh1CmBsYrEWET774PX6ai+kSkdo3EC+HrvZsh2GdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796624573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=mVN0et/evfP2ToqRLJ9exfW02F52BFxbhFvI39KxTDA=;
	b=QR3yej5NJVfPPbekpV0qUeQ9uWMFXoPnv60Yo+DClaULwtcpVcvISu3IPz8Lga58KITF
	 0FoVz3xgos6Zyn8/DEaAwOlPWw9FPmwvi4HaEtQbjwHcOXJtRElGxYvOHH0L3qc3qbo1Z
	 SqrvDlUf3a3q5MShte5q0rX4Fu5CJdtTPL2o4KYCrZJmXEaH9u+vOAOlwYG+wuHxlfM4g
	 Hgp2v2AjV5KkK0I7cvZOcHenxa6h3GElVQpVUEJEB0n7gHZUusbTf1NGBhODHluNS0mv0
	 5WbGG7pfry4XoT3A2W4c9nVHbXLiQklJ/sZt40ib12O0bjVFgAvAgPh0p7ArkwVotrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=alIGVAg+;
	arc=none smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 956C7606A31D
	for <sashiko-reviews@lists.linux.dev>; Mon,  7 Dec 2026 06:22:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 956C7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=alIGVAg+
Received: by mail-pj2-f9.google.com with SMTP id d9443c01a7336-2f1ae9cd0a2so23749745ad.1
        for <sashiko-reviews@lists.linux.dev>; Sun, 06 Dec 2026 22:22:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796624572; x=1797229372; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mVN0et/evfP2ToqRLJ9exfW02F52BFxbhFvI39KxTDA=;
        b=alIGVAg+/Y5EUcCswbtt1G+HDwRW7vMMZM00sejIQwm/kW3MPgWRnHRYsgMudl7tpM
         CfMPm7nmo1AnsEst3dZXH4udus5xuv/XixY2SmbuY1Fpt0RcbELaMYnCtsjCCPaoKZcH
         qH+9mRUH5PuxAJtjgXAWjNujTKYhXN4guYbIhZKH0UhyHF8QsCdmUAc2xbc1LenpVC0Y
         /21Dn2+D5c6a30sQ5+jBkiNP57a2fceKUQld95N0yi40QhmnWrocBt9DjGG4s/zxVjxD
         tS7FGN2fGfFqK1q1LUV3dyfqN2bUDELt1pMS1/u7nezVG+2AW7B4rcP7kM89gJHwogNa
         Znrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796624572; x=1797229372;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=mVN0et/evfP2ToqRLJ9exfW02F52BFxbhFvI39KxTDA=;
        b=TZwJ+PXJpYnIX+w/+8yJ32L4mCnuTwoyPJpp6ji3qF6ekjsU6LFWlPcALcntf8NCZX
         PVZsGY3z6L00nIOliQdJUy/hoztfm3iraabnuI12niwmj1EjfTdEcdyiWm3wYhxgE053
         VesuUEtQE6FS8EuprZTCH8WpKuOiCphVg/3wWeX1yHPP74PinghBiILCAqckaqEVINHQ
         JDS2gd/U4yuCoYMDh0aZyULkEgeV4L6Y9/skbm6UvrbdIe2fssNFQ0nb6dLX9/2YZ1rE
         tt0dpLfQzoxPmx9RkMG75oR8YXza5NptoNO/6IF05miRqVi3kT0Ui1Vp7QftbzkWFEyN
         Op4A==
X-Forwarded-Encrypted: i=1; AL+hErGpLIh4v4U/vlxSRzU7QLnn8tUIScGPG8MrPN6SYhGI0aZYEzIOO/v3rdmrGW5ZNJ/yViIN5k848PeAcm7S55k=@lists.linux.dev
X-Gm-Message-State: AB4q+uHljHnDRtmoERkd0F1yl2kcA6ABQBzcAZ0s0nOHNluSLVmNa5OW
	lO3gkRUYsbhZvuagNj19pZyVWoevca3OKcsZWm83WP+ihwTHG0hxoQuF
X-Gm-Gg: AZFdTZd8wHpPUqWZrlrL/iPGMxiyOsrHBajpBPfVtf/keAtyJQktBfU6UI/NzSzO0SO
	HeTqCRCgAYYq3GsN3GYkfql8HWh5JV51rqass/hKRx45csaWOWf4s7K8FpB/qN4vZLclFySDsJa
	mvapQ8djQ5iFMhDNEJRCmsu5A4eVv5qPkaiSpVXkcrRFLVSqvNYlm7gI/mGEv1Qm+vxUgBvdY3J
	7oC8KFPvDDeN7afNCsBQxyn7AYzBu0/VnrT4XxIeMzjih5ZIMTy83G4WisyxnZFHmHecW9v9r7b
	AVgaZIptxOjuZ545nLyqIlmgFqPIqwor/zD7/GIp4+ZZiRTpFSZlbAjYOC6PTRbEa4+KcRndn3L
	phKxpHOVNF94OgTh7N2VCkARcDJaPRJJbjvhzkhsvpw5OZD2/yaicsW5If9aE/36zMC4ZoSfENj
	jeYV5lHp5AU3fgZZ9CSxTudZCkOj0X/zFf3HZpNkl1DwPC83AEB6yVxST9Jc0Z7w69sx8cDOLwl
	reGWcnBJk50HJpnWr49cZwk+2NHi23sIUE4J6LP2X6TNkvkmWPR7tB4+YnZHQCm1hbQay9KdluM
	f0KiDgcyJ/WKo81KJ/ZWOQnQ7STQIv9JRyFUuHHqnxR7fQa43UlXVtEw0MataZG/WxETKWu80+x
	/KJvofDaf/2HK5twtrWdRH+4hKdnbyuu1zp5f0MAyDELaWHDhtFyukyBRAXQxCw==
X-Received: by 2002:a17:903:240c:b0:2f0:3d60:9165 with SMTP id d9443c01a7336-2f1ba13a40dmr98496385ad.11.1796624571781;
        Sun, 06 Dec 2026 22:22:51 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791d62bsm43285425ad.39.2026.12.06.22.22.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 22:22:51 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Mon, 07 Dec 2026 17:10:48 +1100
Subject: [PATCH] hwmon: (coretemp) Keep core temp_data on a list
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-coretemp-core-list-v1-1-f8a8a5cf1dea@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/z2Oy27DIBBFf8ViXSTA5jH+lSoLHuOaqsYu4DRSl
 H8vdqLs5o7unDl3UjBHLGTs7iTjNZa4phb4R0f8bNMX0hhaJoIJxQXT1K8ZKy7bOdCfWCrt+x4
 gBImAQNrhlnGKtxP6eXnmsrtv9PUgHQ1nC1KXbfLzsZr/ljXRhLdK94RXTCe8vFgZf/fmVZ9As
 tnq52Y1dgrDhFxMA3AutAmuOTIFjhmlgU/gJZ+84fb90a/LEuvYGZRiAAkuGGusdoNWQgTBlQ9
 gmDJeaoZhAHJ5PP4BFFgynSIBAAA=
X-Change-ID: 20261207-coretemp-core-list-33399dd5e9e9
To: linux@roeck-us.net
Cc: asafbertizlioglu@gmail.com, sashiko-reviews@lists.linux.dev, 
 bakshansky.lists@gmail.com, sashiko-bot@kernel.org, 
 linux-hwmon@vger.kernel.org
X-Mailer: b4 0.16.0

Core temp_data pointers are kept in pdata->core_data[], and each core
takes a slot from an IDA bounded by the array size. The number of cores
isn't known when the array is allocated, so its size has to be a safe
upper bound.

The array is only used to find a core's temp_data when a CPU goes
offline. Put core temp_data on a list in platform_data instead, and
drop the array, the IDA and nr_cores. With index gone, add is_pkg_data
to mark the package temp_data.

No functional change intended.

Suggested-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
---
This applies to hwmon-next on top of commit 19ed1ea2376a
("hwmon: (coretemp) Fix missing sensors with uneven core counts").

Only tested in QEMU, with 2+4 cores, with and without SMT.
---
 drivers/hwmon/coretemp.c | 56 +++++++++++++++---------------------------------
 1 file changed, 17 insertions(+), 39 deletions(-)

diff --git a/drivers/hwmon/coretemp.c b/drivers/hwmon/coretemp.c
index d31a05c537ad..8bff363507c6 100644
--- a/drivers/hwmon/coretemp.c
+++ b/drivers/hwmon/coretemp.c
@@ -59,6 +59,9 @@ enum coretemp_attr_index {
  *		IA32_TEMPERATURE_TARGET MSR.
  * @last_updated: The time when the current temperature value was updated
  *		earlier (in jiffies).
+ * @is_pkg_data: If this is true, the temp_data holds pkgtemp data.
+ *		Otherwise, temp_data holds coretemp data.
+ * @node: Entry in platform_data->core_list, for coretemp data only.
  * @cpu_core_id: The CPU Core from which temperature values should be read
  *		This value is passed as "id" field to rdmsr/wrmsr functions.
  * @status_reg: One of IA32_THERM_STATUS or IA32_PACKAGE_THERM_STATUS,
@@ -71,7 +74,8 @@ struct temp_data {
 	int tjmax;
 	u64 last_updated;
 	unsigned int cpu;
-	int index;
+	bool is_pkg_data;
+	struct list_head node;
 	u32 cpu_core_id;
 	u32 status_reg;
 	int attr_size;
@@ -86,11 +90,9 @@ struct temp_data {
 struct platform_data {
 	struct device		*hwmon_dev;
 	u16			pkg_id;
-	int			nr_cores;
-	struct ida		ida;
 	struct cpumask		cpumask;
 	struct temp_data	*pkg_data;
-	struct temp_data	**core_data;
+	struct list_head	core_list;
 };
 
 struct tjmax_pci {
@@ -152,7 +154,7 @@ static const struct tjmax_model tjmax_model_table[] = {
 
 static bool is_pkg_temp_data(struct temp_data *tdata)
 {
-	return tdata->index < 0;
+	return tdata->is_pkg_data;
 }
 
 static int adjust_tjmax(struct cpuinfo_x86 *c, u32 id, struct device *dev)
@@ -482,31 +484,15 @@ init_temp_data(struct platform_data *pdata, unsigned int cpu, int pkg_flag)
 {
 	struct temp_data *tdata;
 
-	if (!pdata->core_data) {
-		/* Packages can have different numbers of cores */
-		int nr_cores = num_possible_cpus();
-
-		pdata->core_data = kvzalloc_objs(struct temp_data *, nr_cores);
-		if (!pdata->core_data)
-			return NULL;
-		pdata->nr_cores = nr_cores;
-	}
-
 	tdata = kzalloc_obj(struct temp_data);
 	if (!tdata)
 		return NULL;
 
 	if (pkg_flag) {
 		pdata->pkg_data = tdata;
-		/* Use tdata->index as indicator of package temp data */
-		tdata->index = -1;
+		tdata->is_pkg_data = true;
 	} else {
-		tdata->index = ida_alloc_max(&pdata->ida, pdata->nr_cores - 1, GFP_KERNEL);
-		if (tdata->index < 0) {
-			kfree(tdata);
-			return NULL;
-		}
-		pdata->core_data[tdata->index] = tdata;
+		list_add_tail(&tdata->node, &pdata->core_list);
 	}
 
 	tdata->status_reg = pkg_flag ? MSR_IA32_PACKAGE_THERM_STATUS :
@@ -522,30 +508,24 @@ init_temp_data(struct platform_data *pdata, unsigned int cpu, int pkg_flag)
 
 static void destroy_temp_data(struct platform_data *pdata, struct temp_data *tdata)
 {
-	if (is_pkg_temp_data(tdata)) {
+	if (is_pkg_temp_data(tdata))
 		pdata->pkg_data = NULL;
-		kvfree(pdata->core_data);
-		pdata->core_data = NULL;
-		pdata->nr_cores = 0;
-	} else {
-		pdata->core_data[tdata->index] = NULL;
-		ida_free(&pdata->ida, tdata->index);
-	}
+	else
+		list_del(&tdata->node);
 	kfree(tdata);
 }
 
 static struct temp_data *get_temp_data(struct platform_data *pdata, int cpu)
 {
-	int i;
+	struct temp_data *tdata;
 
 	/* cpu < 0 means get pkg temp_data */
 	if (cpu < 0)
 		return pdata->pkg_data;
 
-	for (i = 0; i < pdata->nr_cores; i++) {
-		if (pdata->core_data[i] &&
-		    pdata->core_data[i]->cpu_core_id == topology_core_id(cpu))
-			return pdata->core_data[i];
+	list_for_each_entry(tdata, &pdata->core_list, node) {
+		if (tdata->cpu_core_id == topology_core_id(cpu))
+			return tdata;
 	}
 	return NULL;
 }
@@ -623,7 +603,7 @@ static int coretemp_device_add(int zoneid)
 		return -ENOMEM;
 
 	pdata->pkg_id = zoneid;
-	ida_init(&pdata->ida);
+	INIT_LIST_HEAD(&pdata->core_list);
 
 	pdev = platform_device_alloc(DRVNAME, zoneid);
 	if (!pdev) {
@@ -651,8 +631,6 @@ static void coretemp_device_remove(int zoneid)
 	struct platform_device *pdev = zone_devices[zoneid];
 	struct platform_data *pdata = platform_get_drvdata(pdev);
 
-	ida_destroy(&pdata->ida);
-	kvfree(pdata->core_data);
 	kfree(pdata);
 	platform_device_unregister(pdev);
 }

---
base-commit: 8e524959bd8a8a7b47622d216cd98068c570ed49
change-id: 20261207-coretemp-core-list-33399dd5e9e9
prerequisite-patch-id: 6edfe12f4911278db026069b086791f9c51fc81a

