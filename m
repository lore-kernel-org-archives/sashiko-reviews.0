Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798308620;
	b=GlmhSOYSDL6EKL1VO3idVlwnzVuuSjsYdtdXiEOVb/U6WvTlFBKivNjC9zB9rqrC9puC
	 vKq3TXm21cdNtji7bB80Jj2+k18aNtz0rSFH7bxvBCYhkzmK+hkqfGDqWg48XioLweKBT
	 fMocwevTGAiPetvONweJy5yQO+gkIDY6dYSQHGNMjU8YjihceNg+7JFUiFlXzfOW9POeQ
	 clp23ifLldLMlCVosyc2f8g7vfdPj1qFUstmiMmz2YxbcUw9WsRmoZtL02EpXKz1JBt87
	 vvfNiwP4dQLu/YGnGzB6Y1IuR5P5Z7QdSlxJ4wb03l/1OWyQS2o3EuxQ5LHVBjTQFew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308620;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jdMrnHsreztcKvcH/LLSUmaXAx4vYkHdTlbBGYV9w2A=;
	b=4LyZMoVjf2XRWl+SneGjSUP5StSxefAiXmK727DHq/AEDOUud0X0eZ6wMNbburYn+JSw
	 dlIXZvFljOfLljJbjurtUrnb5zW+pBjYbxhY80P2yWZTToxxXsTrUYTc6FOOou34wXTR9
	 oHkmu0yeebhydZi5jbGHQ/A1YA2Hbt6kZi7ajdGR/9JcEUKktrbFPoObKYH1nlauyTbnI
	 vNZg71fUfrw2zt89jwMY11LMQeumNwLvcxB3JfazdD3tsUcDRC5K9/hNrTFImmp8EarOD
	 TyBiGZKaTy2EugtxGuVEvyejeWrazsqGJvRRsHZbvrjWFZUpHakyepjzAdAtX5k+hTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=M3h69PNw;
	arc=none smtp.remote-ip=95.215.58.111
Received: from out-111.mta1.migadu.com (out-111.mta1.migadu.com [95.215.58.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C45A606A31A
	for <sashiko-reviews@lists.linux.dev>; Sat, 26 Dec 2026 18:10:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C45A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=M3h69PNw
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=UkxACvoLHrqnSenns5HxBma6gKGrq9IcQLfZnrz5UUg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798308617; v=1; x=1798913417;
 b=M3h69PNwPWmWqaiusmhieT9QFXuzRsmFawqEF/WeD2S+mObPPeiThnLK2HNGIPKPVso2HSzs
 YQAE72Hlaf15QOiLMkuVexCKKYeQuq/MZLNd8+MSGnH5ft6/6wHa+P83ctaN1C4tq2bKjJdHicF
 poM1OWxYWJibC2WiYkNsgpmw=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 9a6ff0a51718e8e2;
	Sat, 26 Dec 2026 18:10:17 +0000
X-Mizu-Trace-ID: 9a6ff0a51718e8e2
X-Migadu-Flow: FLOW_OUT
Date: Sat, 26 Dec 2026 19:10:12 +0100
From: Luka Gejak <luka.gejak@linux.dev>
To: sashiko-reviews@lists.linux.dev, sashiko-bot@kernel.org,
 Trijal Saha <trijalsaha2012@gmail.com>
CC: devicetree@vger.kernel.org, linux-gpio@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_5/5=5D_pinctrl=3A_samsung=3A_A?=
 =?US-ASCII?Q?dd_zumapro_SoC_pinctrl_configuration?=
In-Reply-To: <sashiko-outbox-289115@kernel.org>
References: <20261226165841.95848-1-trijalsaha2012@gmail.com> <20261226165841.95848-6-trijalsaha2012@gmail.com> <sashiko-outbox-289115@kernel.org>
Message-ID: <913799B8-953D-4C38-8476-6C1016CECB98@linux.dev>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On December 26, 2026 6:14:22 PM GMT+01:00, sashiko-bot@kernel.org wrote:
>Thank you for your contribution! Sashiko AI review found 1 potential
>issue to consider:
>- [High] pinctrl: samsung: active dev_pm_ops alongside syscore_pm breaks
>  sleep/resume
>--
>
>commit d8e9fcc25c0c6df24c45406df43414eba97bc33b
>Author: Trijal Saha <trijalsaha2012@gmail.com>
>
>pinctrl: samsung: Add zumapro SoC pinctrl configuration
>
>This commit adds pinctrl bank tables and wakeup IRQ chip configuration for
>the Google Tensor G4 (zumapro) SoC, along with optional syscore callbacks
>to save and restore bank registers around the noirq sleep phase.
>
>> diff --git a/drivers/pinctrl/samsung/pinctrl-samsung.c
>b/drivers/pinctrl/samsung/pinctrl-samsung.c
>> index 05d7abd75af27..6124fa184530a 100644
>> --- a/drivers/pinctrl/samsung/pinctrl-samsung.c
>> +++ b/drivers/pinctrl/samsung/pinctrl-samsung.c
>
>[ ... ]
>
>> @@ -1256,6 +1261,12 @@ static int samsung_pinctrl_probe(struct
>platform_device *pdev)
>>  
>>  	platform_set_drvdata(pdev, drvdata);
>>  
>> +	if (of_data->syscore_pm) {
>> +		drvdata->syscore.ops = &samsung_pinctrl_syscore_ops;
>> +		drvdata->syscore.data = drvdata;
>> +		register_syscore(&drvdata->syscore);
>> +	}
>> +
>>  	return 0;
>>  
>>  err_unregister:
>> @@ -1276,6 +1287,8 @@ static int __maybe_unused
>samsung_pinctrl_suspend(struct device *dev)
>>  	struct samsung_pin_bank *bank;
>>  	int i;
>>  
>> +	drvdata->syscore_resumed = false;
>> +
>>  	for (i = 0; i < drvdata->nr_banks; i++) {
>>  		bank = &drvdata->pin_banks[i];
>>  		const void __iomem *reg = bank->pctl_base + bank->pctl_offset;
>> @@ -1331,6 +1344,9 @@ static int __maybe_unused
>samsung_pinctrl_resume(struct device *dev)
>>  	struct samsung_pin_bank *bank;
>>  	int i;
>>  
>> +	if (drvdata->syscore_resumed)
>> +		return 0;
>> +
>>  	for (i = 0; i < drvdata->nr_banks; i++) {
>>  		bank = &drvdata->pin_banks[i];
>>  		if (drvdata->resume)
>> @@ -1374,6 +1390,30 @@ static int __maybe_unused
>samsung_pinctrl_resume(struct device *dev)
>>  	return 0;
>>  }
>>  
>> +/*
>> + * For firmware that resets the banks in system sleep. This runs after
>the noirq
>> + * callbacks of the consumers in suspend, and before them in resume.
>> + */
>> +static int samsung_pinctrl_syscore_suspend(void *data)
>> +{
>> +	struct samsung_pinctrl_drv_data *drvdata = data;
>> +
>> +	return samsung_pinctrl_suspend(drvdata->dev);
>> +}
>> +
>> +static void samsung_pinctrl_syscore_resume(void *data)
>> +{
>> +	struct samsung_pinctrl_drv_data *drvdata = data;
>> +
>> +	samsung_pinctrl_resume(drvdata->dev);
>> +	drvdata->syscore_resumed = true;
>> +}
>
>[Severity: High]
>Should the dev_pm_ops suspend_late and resume_early callbacks be skipped
>when syscore_pm is enabled?
>
>Because samsung_pinctrl_pm_ops still wires samsung_pinctrl_suspend() and
>samsung_pinctrl_resume(), zumapro runs samsung_pinctrl_suspend() both in
>dpm_suspend_late() (before consumer suspend_noirq()) and again in
>syscore_suspend().
>
>On s2idle, syscore callbacks do not run and drvdata->syscore_resumed stays
>false.  dpm_resume_early() then runs samsung_pinctrl_resume() after
>consumer resume_noirq() and overwrites consumer pin and EINT state with
>the
>stale dpm_suspend_late() snapshot.
>
>The early dpm_suspend_late() pass also calls gs101_pinctrl_suspend()
>before
>consumer suspend_noirq() arms wakeup interrupts, prematurely switching
>wakeup EINT filters to analog and writing a stale wakeup mask.
>
>On suspend-to-RAM, samsung_pinctrl_suspend() runs twice while
>syscore_resumed skips the second resume.  That calls
>exynos_retention_enable() twice per wakeup controller for one disable,
>leaking exynos_shared_retention_refcnt and duplicating register saves.
>
>Skipping the dev_pm_ops suspend_late and resume_early paths when
>syscore_pm
>is set would avoid both issues.
>
>-- 

Will do in v2, alongside any additional comments from maintainers.

Best regards,
Luka Gejak
