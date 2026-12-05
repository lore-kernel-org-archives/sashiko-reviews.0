Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796451197;
	b=FNnLUw2nX+Xg/ocQqwTVsg4KK9vKR8Q2vYW4fcBVvLfqEbn4G2TI3q6sfHmIP5Ph7471
	 H0Ki8/7XhJXc+tIsxm6XHuGFSnA/unXgug+ooBOz72pwMC06aX34sXlv5pmEpOmy5HSxI
	 4ypEkaeQigPvnqK/e5HWEymuMCf9jAvhVQM+5rsjTh3cTGxjtUWI+SjL52RfKZmPJAEEo
	 rbcR4yK3f3C6sBrIRTLIi1jKjUpJ+bWhfw28iCt2QgSZy1LOjvgm9JsaA5qq2UXzr96W8
	 ZDBiwE5gxk3MQPgRLVQyZw1bZTNOpq5D2MYIpGzu8BgPUh7SYCiYnpicYraFZdDx7VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796451197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=OUnuCcTPhkdESXoNcd/o3zbnyVi5emaVZ9n7AMwL3sY=;
	b=ZaB0xWLQ7Nj7uWlwrWM8sPkzZkGTxWEfEhRUqd2MKA5nElKF2UlpVofnXJRR7UCoBLpw
	 hsWZvpXdCqqL4+NrpYC41HhhcwpZdW5dIcs4ynfnbQRTUtoyFx7EMj1T7q0x3HXHSGE8H
	 L38Oti4W9TN+0eCLrnACkqkbsd5u9DoHLI/SCR12PdKQzJR69ZsSjDh8bH9SIt2RUVLJT
	 6e4ENl66B1vRP2ZCzrJ1E7vWcJXm1h2h4E/O5YI2L0upNrYwv4o90pKWWI9iJmO+EykjL
	 EFz4AgsFAQsp5SKje3RSiDH8miLQZe64ClpSAHc30DEDCTdrpTLaFOzPNvSVGUcbyCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XoY1YyFQ;
	arc=none smtp.remote-ip=74.125.227.202
Received: from mail-pi2-f10.google.com (mail-pi2-f10.google.com [74.125.227.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B84B606A32D
	for <sashiko-reviews@lists.linux.dev>; Sat,  5 Dec 2026 06:13:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B84B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XoY1YyFQ
Received: by mail-pi2-f10.google.com with SMTP id 41be03b00d2f7-cdeaecd9d76so543422a12.0
        for <sashiko-reviews@lists.linux.dev>; Fri, 04 Dec 2026 22:13:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796451196; x=1797055996; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OUnuCcTPhkdESXoNcd/o3zbnyVi5emaVZ9n7AMwL3sY=;
        b=XoY1YyFQQJjbLIBHrYkil8XjpA47Eq17Ks+wY1Iz/YjgKJ09htApWUnwk58mKwH+Kq
         6+gccmLl6nuiwo6nHoan3zcg8uZQtJq5eQcd/dUbhw1W/S4wvumwiSf7t8lUjxOADTBI
         Yz04DPy7pKKuEW6bVS4ntpLOZs45XASUAa4hXMIYei5+MhAyw4HtcM4aGI6Bo8iyPQNf
         Z0wFl2Ag6GrCyEohYHSH21S95/EHWebpeDWdxyTECIXORDPsCyT89u0/rfF90pxT5h+X
         6syGVGGZSITv+X56Rl4P8/QYiVzv+iuG1w9RYcrYsgP5TdB2PRgifbWnYBEVaD3gdSCm
         lJYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796451196; x=1797055996;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=OUnuCcTPhkdESXoNcd/o3zbnyVi5emaVZ9n7AMwL3sY=;
        b=NPJ/eLBLGcnv6Lu5Nzho6YzKRH9DdvO5QxAQom5M+oi/3ndAJp0fWjeJENuIsS331c
         UcD6UuPvGuVMvZL4H982VThmdP3N43J7G/xP8+4iUnTfUgItd6NiYfrDPVN01/3sSD8g
         nvwb6xcUkO9NQpJ982CsBWeUHwl5TMl+ZIiKXyPZHVlh84Go3lv5ju7CGAPEEV8+yAtM
         tOe3n+9xQdbexZ/egn8k/Ilw7CjIGICKKYhgwN19AqxlgE58JWxgHok8gkUyboGumgTi
         oBNlyc+ICHLtEGyQAYWDASdZysOFA6/yV5NqRjiY8kjzDGk5pRJcymC1ckwoacZA9S2n
         4eVQ==
X-Forwarded-Encrypted: i=1; AL+hErFElk8NznqYsfYYvZ9VZReAMsKgMwKR2yn9aa84JhaOEQ1dmPTZfkcgOI59/f8LciOQdHGgMYavvO9s0xB+PEA=@lists.linux.dev
X-Gm-Message-State: APuU4Z/ddc0Nik5lN1xI64kNLyLl8CPK5zT4vWcYKeOZuPMyeeC97cLg
	dkrjR7xF21b6kVj26V1GPHBx5O8ysJAkgComzISYaI9i2f1z4XJKx+KY
X-Gm-Gg: AZFdTZce4y3Pi7Jj9yplhcQREOS7fx0VRRrR6mdms/f2+wpPIz7ml9T8N9yQOB4KFQh
	5Ahj+3JIAj0hKKPk02i1QZVt4WUII+S8esUQSyHPXNeWLqzxasRxcUQEIX1WgrlqSgnPr7KIuc0
	4X+8aYh3j/ciyx5qOKg152mFRcAjBfV0SvYdp91i37KAN48irmrZWO4NK5ilcxlpuS51yIi/isa
	QDusXIq0rJzEAwSxQ/sENA5jQpMu9j5LUwS2/jXklQnCM6TiUNy7NW1yaYJnPlWipqo9iuJOx+2
	aQU218wMQiN76pv8jxo+butAAB/dKlttE7QP67/hQ+fmOKgku5eTx9v+1972+PbtbI28EyIlDjk
	EzB6VA6feUrnEahzANXxGGJWtou2zMKDllSb7hnyOfHTJEYebwFrE2EQr7LUDpAbBgVHWw4hlZG
	T1DFXWOQQIh5Z9prvQ3N7ZiYjM2S5hzlpheJz3s2MnKNBwNve6LxliejnEnizxJqlZrUipcfVZi
	6Q+nXL+z9Y9Pl9gacFnL0+dyoQMWRZ2Yp2QZgYAjS17R6TYbHO7VHYNzHHKTK5yo2kGwB7fT9Uo
	ZPaEwzYBxjfuAyXeKC6W8c9EaA3TA2BGpz3sX/2hOdJ8xrj+YIah2Yi07vSxsdkr49cfa/h1JxI
	vyBvksCypAaSKgdfVijBay8GoTQalXG60k3zGb/8PMcrzMzbSHD+vPVvpb6eNr24=
X-Received: by 2002:a05:6a00:4086:b0:89e:3ccd:b3c7 with SMTP id d2e1a72fcca58-8de2d917f10mr3663874b3a.33.1796451196313;
        Fri, 04 Dec 2026 22:13:16 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de1348d14bsm2789588b3a.45.2026.12.04.22.13.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:13:16 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Sat, 05 Dec 2026 17:12:43 +1100
Subject: [PATCH v2] hwmon: (coretemp) Fix missing sensors with uneven core
 counts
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261205-coretemp-core-limit-v2-1-e10810df5a3a@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMwQ6CMBBEf4Xs2cZSQBN/xXhoywprbEt2qzEh/
 Dst3uZNZt4KgkwocGtWYPySUIoFzKkBP9s4oaKxMBhtLq3Rg/KJMWNYjqDeFCirHnvdOT9eXTt
 AeS6MT/od1vvjz/JxL/S5qurCWUHl2EY/1yoxTRTPwUpGhm3bARx0Be+XAAAA
X-Change-ID: 20261205-coretemp-core-limit-4e403bcd7b15
To: linux@roeck-us.net
Cc: asafbertizlioglu@gmail.com, linux-hwmon@vger.kernel.org, 
 sashiko-bot@kernel.org, bakshansky.lists@gmail.com, 
 sashiko-reviews@lists.linux.dev
X-Mailer: b4 0.16.0

topology_num_cores_per_package() returns the core count of the package
with the lowest APIC ID. If another package has more cores, e.g. because
the BIOS disabled cores on only one CPU, the extra cores get no
temperature sensors and "Adding Core N failed" is logged.

Use num_possible_cpus() as the limit instead, and allocate the array
with kvzalloc_objs() so large systems don't need a high-order
allocation.

Fixes: b89e1255c92b ("hwmon: (coretemp) replace hardcoded core count with dynamic value")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/linux-hwmon/20260516121622.1E9DAC19425@smtp.kernel.org/
Tested-by: Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>
Reviewed-by: Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
---
v2: Use kvzalloc_objs() as Guenter suggested, and state the exact
condition in the commit message. Kept Asaf's tags since the allocation
change is small.

Only tested in QEMU, with 2+4 cores.

v1: https://lore.kernel.org/r/20261205-coretemp-core-limit-v1-1-a7020e0e4208@gmail.com
---
 drivers/hwmon/coretemp.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/hwmon/coretemp.c b/drivers/hwmon/coretemp.c
index 96d57fe12de6..936c16310c10 100644
--- a/drivers/hwmon/coretemp.c
+++ b/drivers/hwmon/coretemp.c
@@ -491,9 +491,10 @@ init_temp_data(struct platform_data *pdata, unsigned int cpu, int pkg_flag)
 	struct temp_data *tdata;
 
 	if (!pdata->core_data) {
-		int nr_cores = topology_num_cores_per_package();
+		/* Packages can have different numbers of cores */
+		int nr_cores = num_possible_cpus();
 
-		pdata->core_data = kzalloc_objs(struct temp_data *, nr_cores);
+		pdata->core_data = kvzalloc_objs(struct temp_data *, nr_cores);
 		if (!pdata->core_data)
 			return NULL;
 		pdata->nr_cores = nr_cores;
@@ -531,7 +532,7 @@ static void destroy_temp_data(struct platform_data *pdata, struct temp_data *tda
 {
 	if (is_pkg_temp_data(tdata)) {
 		pdata->pkg_data = NULL;
-		kfree(pdata->core_data);
+		kvfree(pdata->core_data);
 		pdata->core_data = NULL;
 		pdata->nr_cores = 0;
 	} else {
@@ -659,7 +660,7 @@ static void coretemp_device_remove(int zoneid)
 	struct platform_data *pdata = platform_get_drvdata(pdev);
 
 	ida_destroy(&pdata->ida);
-	kfree(pdata->core_data);
+	kvfree(pdata->core_data);
 	kfree(pdata);
 	platform_device_unregister(pdev);
 }

---
base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
change-id: 20261205-coretemp-core-limit-4e403bcd7b15

