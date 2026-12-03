Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309793;
	b=fwEZ0Z3Shs8146HCvu6EWzuL7TxcrYhUngnfXXkHdUY60dMJ/3VLvYmh2v8iRdKf2Vlg
	 s/sg7mLQEZo0GANYZeBvpfhCbTM1qFReRoU4E5A8Gu45thSe5Fw2EWBu5+nkqS2ed4Ueb
	 8UNaljQnH2moSKArlAVoQULHhLdBZRCzfvbvXR5Zkb1vVCUpU8XjsfNswpYw53H6/GiAm
	 tDn1r/ec8klj3BcrfQ1yzWfCdqTbjk06fQumJZVTfWCUjtIIapd+ES+Ip1ilR6rwZDMDL
	 l0WQuHxwCvrHM5Wt+aIbo+ByUNKB4lxUrxIh6EPxUBxA80DJcO7Sy6+p9YcoMDdkohA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309793;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=h9wbPq4IMIb1559nNSuYlpN5IzyYepZa82V0Q1hkiDk=;
	b=E0z4GJB8WWfXemWIERa6hI9Iad/WeKnEweWwO1i8+LELqy5xY2qXHZ2Ae0T+IpHojHBk
	 i9FqgPRemzAUGj8TI19L7KOhpjg1QbWDplHBSkED1+yRMpTiQ4CTpkD9AM8Lag8ZBOevc
	 opoMpQyHz7M9X9ADtF+pgAar8RwbO76yLsdbYgCPAmcFvbSqJqATyLDzTpK2iX9v9EUCF
	 pS0o3GwfO5xvaIRmCkn7AODfo+8MWPq8oyz5sZEXSg0ZTBKBd+Sps/Ey3oILDKetlcx64
	 WPn4hFZTNm4m8ITNP8YC0V/wtzF+JRlQCuM2BEk+J6/xDG13hRwEO56XXPYQSYYztiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=jSl+IMj5;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B299606A32C
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 14:56:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B299606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=jSl+IMj5
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id F280F1A191C
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 14:56:31 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C985A604ED;
	Thu,  3 Dec 2026 14:56:31 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9944911EA171A;
	Thu, 03 Dec 2026 15:56:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796309791; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=h9wbPq4IMIb1559nNSuYlpN5IzyYepZa82V0Q1hkiDk=;
	b=jSl+IMj5WKXjz35Gl0sZWho/o3laXEftOPMmMPn8dwYPywEi0JyLFkDaUu18q3Z1tqAn78
	r66umirI3FKMsNstFYhv1gbPO4qMVwJeTjPKT1i77ACMU8eFLgaF1DlSS4/9Maw4OdRFd3
	ndBL9X+As7ieRL7D83DMhgG3+dT0cSBWs8HQqM0tZpNL64dt/wwXyEhTrynx6BptT6R/Rr
	nqfeqRjViayE6m0sH7rGMrfxhcGKHTM4vN1sy+rvNyuCKbPh08CY1x9BExrz/jisOFCa36
	mmA2/R2lmlGw/YQJMRMAJtjGlbeOG8Tp78eVdrWYo7svETV83e0J5hONO0Bq9A==
Message-ID: <c7798151-9774-48c9-ae2b-e1ae572ea372@bootlin.com>
Date: Thu, 3 Dec 2026 15:56:30 +0100
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH net-next 6/8] net: pse-pd: tps23881: Factor out power
 policy configuration
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261202-feat_tps23861-v1-0-7d8320369817@bootlin.com>
 <20261202-feat_tps23861-v1-6-7d8320369817@bootlin.com>
 <sashiko-outbox-247929@kernel.org>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-247929@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/3/26 15:11, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found no new issues
> in this patch, but noticed 1 related pre-existing issue it does not
> introduce:
> - [High] net: pse-pd: tps23881: 16-bit foldback value truncated in
>    tps23881_pi_enable_manual_pol() [1]
> --
> 
> commit a24d988872c37423e41bab88b1a60b38aaeef9aa
> Author: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
> 
> net: pse-pd: tps23881: Factor out power policy configuration
> 
> This commit factors out the sequence that enables manual power policy and
> configures the power policy limit into a new tps23881_pi_conf_pw_pol_limit()
> helper.
> 
>> diff --git a/drivers/net/pse-pd/tps23881.c b/drivers/net/pse-pd/tps23881.c
>> index 04ee7f8f3e18a..a7ff69e2561b4 100644
>> --- a/drivers/net/pse-pd/tps23881.c
>> +++ b/drivers/net/pse-pd/tps23881.c
>> @@ -215,6 +215,23 @@ static int tps23881_pi_enable(struct pse_controller_dev *pcdev, int id)
>>   	return 0;
>>   }
>>   
>> +static int tps23881_pi_conf_pw_pol_limit(struct tps23881_priv *priv, int id)
>> +{
>> +	int ret;
>> +
>> +	/* No power policy */
>> +	if (priv->port[id].pw_pol < 0)
>> +		return 0;
>> +
>> +	ret = tps23881_pi_enable_manual_pol(priv, id);
> 
> [Severity: High]
> This problem wasn't introduced by this patch, but does
> tps23881_pi_enable_manual_pol() truncate the 16-bit TPS23881_REG_FOLDBACK
> value [1] on channels 4 through 7?

This is right.
I have sent a fix accordingly.

-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

