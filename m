Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855705;
	b=E/boMxIv7BbpoMfLcccGfd1iW4XNZhUQ9Tj2mXU64dcbRTysY7jaORM5DS4JbkUoGhdv
	 ymy7/c2jjJRqzC6Irfs9eGsDwYyhID2qhBfy7QmRZyPXhJ9t49YkHGkd1tzq7eDeeI+vs
	 LTyUVtSm5NMKSnL1JhtER6QA0W+5VtW0u+QYrWTvC3/QPNWUnC185KiaRV65fanyobXlF
	 8Ynrs76jYJ80pHVG2Llg7OpfmDiwzuPMqfRPbVKc50P/9SDlxhLoz0BkqSMAyU70hsUsf
	 BujCFpgS38h05xeArwvqWhlq2KywhmAWD6h0y2S3Np5K3YECgPOlsKr6Il1fKWTzAjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=xcjYabnLOZzC6kqHai5zkLLDp4SkqgYQuFWIHf8NSN4=;
	b=0DlY9znf0idbZrwopA5zYnVpJI7drUkWBeASCDdXb2vlCrbT/rS89+HClOCIkGvCDF+Y
	 Y/Td5Tia9Q8k+fUYvKf0xWGUIAxKwm9Eu0YcsRcBxJuohmT/nMlj+bWk2OIeRVistuHV2
	 OQGn0GJMKmj/5evbiGSuoSZzM+A3//JU//ocFeyqttYP4SpbTOaX8tgDjCS5Cfv3htnYj
	 9aHBOqRyEhSi7IFJxnvbkVEqJ52rdPJZe2Ac91iNVdR+MUyZLZcfIJurCGJlw6bi1OySa
	 qBzAjymg/Utk5ChCIX0lIZIx5hSXNJs2xv4DOh2/Qcf2g+XjiPXJZBMPfgoPVBIbVEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t6ARIn8s;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AABA6606A338
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 22:35:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AABA6606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t6ARIn8s
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c55b2b09e44so39180766b.0
        for <sashiko-reviews@lists.linux.dev>; Wed, 09 Dec 2026 14:35:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796855703; x=1797460503; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xcjYabnLOZzC6kqHai5zkLLDp4SkqgYQuFWIHf8NSN4=;
        b=t6ARIn8ssQ0kHc7cn09qYeN4PxvvmToGqJ5qRM0t/SJR2lBYBdSvWety15Tl4YWsbt
         auGhgHzLTkBwsRFo1W3ulI4jyBLa2PeIDWiLSaGj6FsC+lrvxrhMzVEmHqSPjRQSDGt7
         UxOTXM1I06Qv86pW8RcGo7CQRkRrfyOTsoQGUnwOvTplfb1B9rHVE92zbLWEEn2rQjnj
         iyip3+5EGr+gn3xmhpb4FDlGnBLZHh0xTlIICTwfc40b2nLIpjA5jmK1OY6TwHhw2C0Q
         pNBQn6MOIaKWumKhVHcgiybQ9iwEF3U2QQRPBjJyjszpNE2ED+jni1rXoMfKlrf8uDwA
         +5aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855703; x=1797460503;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xcjYabnLOZzC6kqHai5zkLLDp4SkqgYQuFWIHf8NSN4=;
        b=zVTevKlXVHKwE92FaPgmlvBXdHW1r2qgwFYCLfchKJs7qGRn2mpV3twcldxZ8BEXFP
         SuG8QPfQVfh+oE1mYXei0Z/1CQydJNBNsJV/0tGi2Aq3yDedV5Lk1MPOGIDX+30paTjG
         JySs+i2xGcE6nA2kqZ69DQDJZoJMAutSrwd+x+l7cJJ9v7p9N/tkRt+CAokmagH3cgii
         WfifEOGjTw56B7RltOHG52/0oDqJi5twhlyrtX+UzTavUxahd8EtFRi5fbUYLLk3o9TB
         N1ANli6iSAPvQT5B+hVedMtuIKhrrsVoynNrlmPCOJfBtR69iHrbX/ncOXNzk3iqBRvj
         IzIA==
X-Gm-Message-State: APuU4Z+Qw/kOrnsA4sDxr3S5bDD8PN1HtPXxVEtGkcJiS9xlUccZkj7/
	wskm6oZlToVxfUe1r2EQLey25wkfAuMyuB+P2hkJ8IpIYVsZ1V43mXw03mqYETXJ
X-Gm-Gg: AZFdTZeZUaGKqPO9F7PtX8/7VPsLjWDCJj7LOAWp3RyXIFQtTuQBQLrUzJRVhkbq5mS
	HzAIt7cit27d3gHNXq0ajcekJX5L/+V9s+OOsPywTMkdhxzQcW4tKxpq8kOKcvW5/zUW0m6ThH6
	IpMJUEWoFzkziTV72ZkTRCyJtlLRnoTD5vpekeJwCxB+yShvqWCf7r6wIQi6syLWTWVYqxgllMY
	h6s5ryvmrOpiNbsZefTkmWK/XVnXUlelfQDYsgjVmt0YkpWdIirjxGjQIlghE3y0Am/H1CRCp4D
	S0faVsefstIXWBgyUicVfoEo8ChI6dBW4a+KnD8gZN06TrBLBBqCajwEvjMyJskUn5xmofEZfjn
	yh2x9+YhhyuZULL7CIQlx2fO1Aio4WN/2+oiIh9SbcqTI8elLtB8WQKr2v9RjpgBdq4/+iFZOJi
	1FcJO1XRetrQJbQtxdR0DiS/SmJ/C6zM0ttYwx1DZB1DprQrwc3bbEJ63B+tnSV6z2qRnC1MY26
	Kvi9Mcaasqlz9IsMpoCMoffu5sIXuKtoWwfI4tuGPn5fRW3i4G9yDdPuzWT/FhYC0IuaZGDv7HP
	KDDMdUpWWqbd+ivmdbNKEzliYvFUujs=
X-Received: by 2002:a17:907:86aa:b0:c55:9ab9:970a with SMTP id a640c23a62f3a-c559ab99a15mr256550166b.16.1796855702889;
        Wed, 09 Dec 2026 14:35:02 -0800 (PST)
Received: from [192.168.0.68] ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7dc6sm119607066b.36.2026.12.09.14.35.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 14:35:02 -0800 (PST)
Sender: Erikas Bitovtas <erikas99876@gmail.com>
Message-ID: <dcf911ba-9b3f-418b-bfa3-c9f770f13a92@gmail.com>
Date: Thu, 10 Dec 2026 00:35:01 +0200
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
Subject: Re: [PATCH v3 4/7] soc: qcom: pd-mapper: Add SM7125 support
To: sashiko-reviews@lists.linux.dev, Erikas Bitovtas <erikas99876@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
 <20261210-sm7125-samsung-remoteprocs-v3-4-1362e367ffa3@gmail.com>
 <sashiko-outbox-259776@kernel.org>
From: Erikas Bitovtas <xerikasxx@gmail.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-259776@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/10/26 00:14, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] soc: qcom: pd-mapper: Author and Signed-off-by email addresses
>   do not match
> --
> 
> commit 4fbabf95f868a19383302eb8e475ad0c03cbb7ec
> Author: Vitalii Skorkin <nikroksm@mail.ru>
> 
>> soc: qcom: pd-mapper: Add SM7125 support
>>
>> SM7125 uses the same protection domains as SC7180. Add it to the list of
>> supported platforms.
>>
>> Signed-off-by: Vitalii Skorkin <nikroks@mainlining.org>
>> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> 
> [Severity: High]
> Should the Author and Signed-off-by email addresses match?
> 
> The Author header uses nikroksm@mail.ru, while the Signed-off-by trailer
> uses nikroks@mainlining.org.  This triggers a checkpatch.pl mismatch
> warning and leaves inconsistent author attribution compared to the earlier
> commits in this series (such as commit "soc: qcom: pd-mapper: Add CDSP
> domain to SC7180"), which use nikroksm@mail.ru in both places.
> 
I got in touch with the author of the patches, he uses the email
mentioned in SoB.
Will update in v4.
