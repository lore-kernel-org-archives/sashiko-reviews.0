Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345587;
	b=hymyPmvwrtVPhFGUF+nDKCEKeVGTb8RWDZ6AJWXydGnXh2jh3xhqv70hhupOqv4XzTx3
	 MxYB78KtHrLXxDECEqeG/v8kedpFTaQjpGppFkcQG+YeVzYb5B3WwCaSCRIA9zWK9TQRU
	 gmlylvzhzOEMpKMCZP7QvlDBtHZUNwPO7FxOXE/xJw54S17btEgRrU++VKG/GfYy9wYRr
	 zq1KUwoBPhmNC3ZFyojc9yBCcHHHftgYE3EFzQDF6LnWhcnDlcG/2v+GeCHnXkhUvpGua
	 CxJ9BuJaJtAJfQBQSUfIy9sPDtX9z+df1BmfknBzDMamZJDFWdINKY3ZGOLyMcTohow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=DU4BQobLkaVdxpN30QBUdJjrw++NVSh/JaJ5VcnX8s0=;
	b=AC1IGiYhmArXo6X0E2JpbIlk+vV/pPAupKULrfZvjx0dJqxNSPoI4D9I5NJR3veLXaNg
	 Cq1xxhpz9UltEMRbNleIbhFJD5Lzc8e0rlMrLfiWbKrDr9FSnjb0Z4QzUlvDF6qxZzMtk
	 WZATDReHkuvNmxR5BigXXtQZLGBfGeMwHN/Tf89C65aoAXbfwigiuCfRJEndp32a+UJMe
	 d1Ezt16eGtP5o4ZUpCN632pzhlVT+VmU8nkinrvnFylNseGCLhuqXfsq6+X+mKZUG9XmH
	 MKev+3vPEGem8IRXLy3yg02Bjf+7rY3koTJxeDmaKY+Z3scCCK4p0yGDscY09Ghrfag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ENihhGlr;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30092606A33C
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 14:39:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30092606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ENihhGlr
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-491846221ffso611770f8f.3
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 06:39:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797345584; x=1797950384; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DU4BQobLkaVdxpN30QBUdJjrw++NVSh/JaJ5VcnX8s0=;
        b=ENihhGlrZEa3zlSxaf3RIvrSRaudhWuU3c5RQN6OhzGD88yvw4+3wnIvEV9cdWfuxT
         ot/WG+6qsOM7E3tKlzLuLKxLvGxo+TRZWv8ZQYZsVgeUxzta2/3xqmtpa7/tjwL1epT+
         2pM09ruPMbcoucL1Y2Ic4FrJthvh1YiBGYnjpx8MkDO5so7xnXqzor6XTHFZ1uX0d/4b
         6hxX/WYpkbnk0T3nPScQsSRKFlK/R1FlRIye+VF5MpRBzcunCs8cuHin9zqqepBUVsyy
         Xxrzk/L7KVZak6x3PRzvns9qRYH2d+nc429DPq4tovEaifz/Uf0dRXm/wqAayf9o+UsM
         yaug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345584; x=1797950384;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DU4BQobLkaVdxpN30QBUdJjrw++NVSh/JaJ5VcnX8s0=;
        b=zpuTPv1QIn5w/VsttOGfmRXXjWHMh+d/c12MQtsdWPbrRt+lot/r15MN+yRV69Au1o
         JQoor7V6/28Sx5bKEtes/0HS1HqWyeDJnKcTEtX0BA9vH6jYF30O4hhZJnoSxkj+fXiy
         NF08KxEZ4IfYADctvYgulxwcq8/wnVx+VN1hK01yk5Jt3DLFCCHE7FQiUBKXyb4gQVnE
         eQMiximP6YI1xixPwYCMtbyH6cJ3ww7f9i/Ns/KMPXcblcom2NtanSa7pYuGLa69UNCV
         CsbtWxhXnpUDgEwSdNUM/TKE9dXFuPSReLrD1y6EwJI88/W/o+abBbNmnLDO0ppUc3Oc
         3bpg==
X-Forwarded-Encrypted: i=1; AL+hErEjx6X4zx6qGWkw4BVey1kV6+locrZk4QwJjH1K8vmOq2FK3A7c3j0LsP2l6XG0Pq8ZrjRlwKlBxsBFxzDAa4o=@lists.linux.dev
X-Gm-Message-State: AB4q+uHlik/YTBqHRYGeURTWCb8+PuoZJ0NmR+WlU+3FmVjWVLnat2AQ
	lcKN8cRu5dXpwdgV9oInnb/kddxFffXYFi4rkvJy7of+BDLkUjBBm6UD6HDpr2/LxkWEqnFms0Q
	DO+mL
X-Gm-Gg: AZFdTZcuDNj2E671BUGffvRegi1aMUhjbYR28eGgugH0uTsNNpWk09aixVWkhy560ym
	dbK/CbIIFCO/fy1PbGvoUZL5ry+htB5ni+gAYC7WvpXY4I1+1dOYI7fWnIFOYEbVDycYiJKsL6f
	6prhhru0wQ4bNwK/HMm6x1ULLO0U89iGJiDRankv0t2w7fs5cfPEp04rcseS6K8DdGHi9NlIiub
	4Qy7JGcj6lqefNR90C1/i3xtCCL/rFwj5Z7QjG0aDks+1UwR2uRN3HE0zfPd0vry0cyuvOdNGlV
	IZwdqg6rGp3kaieC0UuRajOjULhjwTlUr9AZ94EImnieDkPS/fMTGjQEEdt00TuMxqci/23nxh7
	WQ8c35PNFagqOI7J9b5L4vskFnXmGmOhIjTGl1fS/TkSmcyWBL8ca7G+JYVVAQVPr1uwL+KhfGK
	EwnCNWETDl2ZLyBa/6VvYf2dN+yO6pv5m7fJUAE8q265YAp98B1B23kTBYi5ARt3lXXL/5PNN9G
	wv/YasWsc7CQwKbAdqs8hg1iEULsdC4JlIQKkpDjF1rHLcrG/E0b6sMpStfpj3FTPJBxIrDJPUU
	LddO8P+fZUQ04NIJP/MI6L82oVm5s6HfoSahJxpGj3SZGVnymTxTf4StV9YCUmDi3E/fE/9lCKM
	afoXxZXWR2m9BIGXwJ8uPcImE65GbFi/qA5IXkxcoxy4EyA6lb6Wm6zsS6waNCZl9XtDaX629t7
	4IrwE+CQiL
X-Received: by 2002:a05:6000:5c1:b0:490:9fe2:6a39 with SMTP id ffacd0b85a97d-4e923ed9738mr4266193f8f.20.1797345584537;
        Tue, 15 Dec 2026 06:39:44 -0800 (PST)
Received: from ?IPV6:2a02:842a:aa82:f701:d0cf:8b55:c45a:2d6c? (2a02-842a-aa82-f701-d0cf-8b55-c45a-2d6c.rev.sfr.net. [2a02:842a:aa82:f701:d0cf:8b55:c45a:2d6c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f5807sm4229921f8f.22.2026.12.15.06.39.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:39:44 -0800 (PST)
Message-ID: <86e9c473-a8a2-4c39-9ce0-ac92d880ca72@baylibre.com>
Date: Tue, 15 Dec 2026 15:39:43 +0100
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
Subject: Re: [PATCH 00/10] LM5066Hx hotswap controller support
To: Guenter Roeck <linux@roeck-us.net>, sashiko-reviews@lists.linux.dev
Cc: linux-hwmon@vger.kernel.org
References: <20261214-lm5066h-support-v1-0-d8d49ec150d3@baylibre.com>
 <sashiko-outbox-268783@kernel.org>
 <4c6ca573-eb15-4563-9947-560f9b872548@roeck-us.net>
Content-Language: en-US
From: Julien Panis <jpanis@baylibre.com>
In-Reply-To: <4c6ca573-eb15-4563-9947-560f9b872548@roeck-us.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/14/26 19:12, Guenter Roeck wrote:
> On 12/14/26 06:54, sashiko-bot@kernel.org wrote:
>> Sashiko has finished reviewing this 10-patch series:
>>
>> - Patches 1, 4, 6, and 8: no issues found.
>> - Patch 2 ("hwmon: (pmbus/lm25066) Do not scale telemetry with a..."): 2
>>    potential issues (2 Low)
>> - Patch 3 ("hwmon: (pmbus/lm25066) Fix VAUX to VIN telemetry con..."): 1
>>    potential issue (1 Medium)
>> - Patch 5 ("dt-bindings: hwmon: ti,lm25066: Add LM5066H1 and LM5..."): 1
>>    potential issue (1 Low)
>> - Patch 7 ("hwmon: (pmbus/lm25066) Add support for LM5066H1 and..."): 5
>>    potential issues (3 Medium, 2 Low)
>> - Patch 9 ("hwmon: (pmbus/lm25066) Export LM5066Hx config and ac..."): 2
>>    potential issues (2 Medium)
>> - Patch 10 ("docs: hwmon: lm25066: Document the LM5066H1 and LM50..."):
>>    1 potential issue (1 Low)
>>
>> Detailed reviews have been sent as separate replies to patches 2, 3, 5,
>> 7, 9, and 10.
>>
> Please address those issues.
>
> Thanks,
> Guenter

Will do.
All questions/suggestions without answer can be considered as already
accepted and will be implemented in v2.
I am going to send answers for some of these questions.

Thanks.

Julien

