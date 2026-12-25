Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798221959;
	b=eb/R0yY0iCemOhu5qdGR/lwRgq1SpT/ivK1228/oE1UR+b3VuNg1CRN22vPUara4Fpay
	 QsKk1jlHbl6yEbo2NcnR5hoY3iJAY7UcALEAh8RD4ICfgNumjWEj35QQ6xoBQCdYXbD+t
	 gw6ZkQMNZwSNrKLEd2p9c3aJ5MLeslXhz3mtNcoX/yBNbpxf/zaaWlQ18nKUdPznf8R+q
	 TY2SnHJiHBy/bfER+lyablMmo38sZL9bNQQLlhcjW97cH6dE1ZqUkVHORshXmaQnMf8Ig
	 GETLRiclH3TbAa/J1Ry+FcG5e2rg4/DfbN1YPQli3hH+coZCMDRwYhwO2W070Q9TfGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798221959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:Cc:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=SJylmmKgpHubQEK0s3hwr/uJJeYWL6SYXWRKJRzgeqQ=;
	b=AKU6aPeANLZbYQJJoa99/BZ2sWuSclW/Y6EjFax6PipIqf7vZgQO13zVx0u40PRxXMlL
	 GTOYJU1i40oMHDaLSWcfuS8mVUl4sZD9EofFENbTkTunzY/X6DpM5UuCFJ9AYwcSKseVD
	 xW22213uHZqMJx+Y/0y+YDSvcg2xjM+RUBNBbM8xMlmy06VYyTu00jWJbCPeYDu4oOTFj
	 0vS7EBKQq90pW/BNhNt1b1kcJTp1kQL4xkTsuMoJrcDtgnkhcW/MJzpM/LqR4gCzYS+cK
	 L0K/3tS3I/sC08IlpM1nSZFWl6mjSosiyVLilgJEIZcDrRMlekN2YlvanlWShSmuhBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dbHyQpB7;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BB7D606A320
	for <sashiko-reviews@lists.linux.dev>; Fri, 25 Dec 2026 18:05:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BB7D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dbHyQpB7
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38af265f23cso7626971eec.1
        for <sashiko-reviews@lists.linux.dev>; Fri, 25 Dec 2026 10:05:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798221958; x=1798826758; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:cc
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SJylmmKgpHubQEK0s3hwr/uJJeYWL6SYXWRKJRzgeqQ=;
        b=dbHyQpB7oSwIQbZ2uQlb+8ibBAuXIWU+FqjMl8S7wm8AYBf52vk22kI1IAqayWd8ai
         xhjx+gSyPXmWrmLswhDmUDg61zL7mJi7C7RJV7o6Rae2+SQJWOfw4R15ZunVF6gnr0zL
         kmu6BoezJcVqN16DcPO65xV+kM6dI+ioFUES7Vfn6XUwROYyPU1WIHHvhshcnfnOeZSG
         wlchIHRD9GwZJAly8x5yegDe6mNB2vjmSrT/vzR+duWkNW0d+nq4lf7bi1RemLk0N1ft
         Oj4mn5RMY2dOQF5wQ7J6AGaSN5EO6wTeLZAVTiZS3ELsP1lC8UhX3aptfdHV5q7ZEojc
         oJqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798221958; x=1798826758;
        h=content-transfer-encoding:content-type:in-reply-to:from:cc
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SJylmmKgpHubQEK0s3hwr/uJJeYWL6SYXWRKJRzgeqQ=;
        b=N2Mt3Ft/z4PQVkKjq+IPIQYKwZY8Pq64C8AAOBIq6SSP+ooN3v5Sz9Y1cWyaMiPzt3
         KD2LVsGt1kMOknC0ORgD7yIdu69xQNZL1vjyLoj2RAf2RoLXA/Ld5THHBUwmGANKKOl9
         JpsxDd9SRtMbgv3lyRA6UXFL/XSKTx0cH/LCkzMnR31N6idA6NPuS0LkkfDcGHPUS+45
         gzLQI/2xPKpfDP/5fqCqutYAfIJK7v0T8ckzSj8Q8ojfgrKB/IK0ik7fnRY84fIMOlE/
         wYbF7N/lWogFHzyIVHYVjvurYHzWssWSGoDgEaKLtE0Oidb4j7ZXIQYpLNg1CYcc0KpW
         Ls4A==
X-Forwarded-Encrypted: i=1; AL+hErFqB3a/W3BQhRItJPaWJuWfKejqfYy6m5QgWlRorAnPBlZ7TiWrix6qfpDUZyiNZlFOfaWnABD6BlGZ4shu7tc=@lists.linux.dev
X-Gm-Message-State: AB4q+uG7UW+zvUZn1j5bXP89Y/FhjSXO0+jHSttOjQqDOxPKEi2EY3oL
	q8h4TCIqFXuYbQ2hYNASLPMmvPkE11smxEpHdhDKRIzM5l9hAS2w62bb
X-Gm-Gg: AZFdTZeR8TP1G+vwWwFbdtIoAyCffDTymqIe3q5PbYM2RhxBSoxnJ7LYGPn+aGAQ3AO
	BGCvQEnQrAD71Iwy4ZUz2XAkfX1WuvkMV4mD7OR5I0C/1j4G1bpQxRYFSk9762mxtAAOGVWhwpe
	xJHDRpxunmdbbHYtCZF7yutCEOvrxB5n5N7VfiAMRjJVd4wvraHJSQKHtLfeVKI4MhKLubCHq71
	U95tzVu31TKy10S6SXS3AAhVqwdkOlmYqb7azCsJcSQs0P/RVK5feJ3UhkX5AWYz2PDtvV6BOIA
	BGoqtJYymKLaB3UQBOdRoARSzblSMwuB7accBymuPpqtxhQwwEJ1w/S6sLujw+H91cTHuPzZU3J
	SAdID8bG2UfHG04x0TjPcOI+AzL8uhXrTM4MEzsPYkkRFQbG/GyTEJ9XS5iINojdoX6jBL/6Zsy
	ssFfcCnVyhgR+SHSRZRyMJ2496k/MTMnuf/VO7rlU2Tf2X8fNKhNEV3J3rV922mzU7mULC1CqPG
	JO2irltwu/FjS4U6HujcpJ772Ib9oHIULroK+R6qpcfuTYvTJx7oWjPJ0nk2lcEKMWDRMRyzexJ
	II7bTQsNMoSyKMOGCrfGYwOGTaAMD6Zp6QoxxrrdQ9zxp2MvPWimeywJpqyi9LN6GUVPpJL4GqN
	Kz+2A9zzu/dNbLHvs+m96zHUYr0P+bgQxhBQcHEtFqgIKyYjf3EPkva2QEeXxknriv6b4G6k+FU
	qvRAgM8cHuOM0a0pm7bo5Yzo2M6ypkTNVFo87mtzC06ZpFO1aP1/X7W0XjZXyicBRg3IrVug==
X-Received: by 2002:a05:7300:504:b0:38a:b962:e61b with SMTP id 5a478bee46e88-38b1487af2bmr18621296eec.3.1798221957555;
        Fri, 25 Dec 2026 10:05:57 -0800 (PST)
Received: from ?IPV6:2409:40c1:1020:42c:322d:3b66:765f:8445? ([2409:40c1:1020:42c:322d:3b66:765f:8445])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm59981802eec.4.2026.12.25.10.05.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 10:05:56 -0800 (PST)
Message-ID: <a733c8d5-408e-4502-966c-1046bfaf3f49@gmail.com>
Date: Fri, 25 Dec 2026 23:35:52 +0530
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH wireless-next] wifi: brcmfmac: add BCM43756 SDIO support
To: linux-wireless@vger.kernel.org
References: <20261220171539.53547-1-surajsonawane0215@gmail.com>
 <sashiko-outbox-280565@kernel.org>
Content-Language: en-US
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
 Ulf Hansson <ulfh@kernel.org>, brcm80211@lists.linux.dev,
 brcm80211-dev-list.pdl@broadcom.com, linux-mmc@vger.kernel.org,
 Suraj Sonawane <surajsonawane0215@gmail.com>, sashiko-reviews@lists.linux.dev
From: Suraj Sonawane <surajsonawane0215@gmail.com>
In-Reply-To: <sashiko-outbox-280565@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 20/12/26 23:00, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] wifi: brcmfmac: missing 256B F2 blocksize for BCM43756 in
>    brcmf_sdiod_probe()
> --
> 
> commit 203334500e273acedac3ec75afaf16aa11e78c18
> Author: Suraj Sonawane <surajsonawane0215@gmail.com>
> 
> wifi: brcmfmac: add BCM43756 SDIO support
> 
> This commit adds SDIO support for the Broadcom BCM43756 wireless chip by
> registering its chip and SDIO device IDs, firmware mapping, and chip
> quirks alongside the BCM43751/BCM43752 family.
> 
> [ ... ]
> 
>> diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
>> index 72dd43b6fe44d..fdbdcbc838535 100644
>> --- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
>> +++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
> 
> [ ... ]
> 
>> @@ -4292,6 +4295,7 @@ static void brcmf_sdio_firmware_callback(struct device *dev, int err,
>>   		switch (sdiod->func1->device) {
>>   		case SDIO_DEVICE_ID_BROADCOM_43751:
>>   		case SDIO_DEVICE_ID_BROADCOM_43752:
>> +		case SDIO_DEVICE_ID_BROADCOM_43756:
>>   		case SDIO_DEVICE_ID_BROADCOM_CYPRESS_4373:
>>   			brcmf_dbg(INFO, "set F2 watermark to 0x%x*4 bytes\n",
>>   				  CY_4373_F2_WATERMARK);
> 
> [Severity: Medium]
> Should SDIO_DEVICE_ID_BROADCOM_43756 also be added to the 256-byte
> SDIO_4373_FUNC2_BLOCKSIZE case in brcmf_sdiod_probe()?
> 
> This hunk sets the 256-byte CY_4373_F2_WATERMARK for BCM43756, matching
> BCM43752 and CYW4373.  However, brcmf_sdiod_probe() leaves f2_blksz at
> SDIO_FUNC2_BLOCKSIZE (512 bytes), which brcmf_sdio_probe() propagates into
> bus->blocksize and bus->roundup.
> 
> On the sibling BCM43752, this same 512-byte blocksize versus 256-byte
> watermark mismatch caused CMD53 scatter-gather block write failures (-84)
> and halted SDIO backplane access under sustained SDR104 TX load, fixed in
> 29ab31f3f271 ("wifi: brcmfmac: set F2 blocksize to 256 for BCM43752").
> 
Hi Arend,

Sashiko pointed out that BCM43752 uses a 256 byte F2 block size in
brcmf_sdiod_probe(), and my patch doesn't set it for BCM43756.

Since 43756 is a sibling of 43752 and already uses the same F2
watermark, I'd like to add it there too for consistency. I tested it
on my board (AP6276S over SDIO) and Wi-Fi works fine with it, no SDIO
errors.

If that's okay with you, I'll add it and send v2.

Best Regards,
Suraj Sonawane

