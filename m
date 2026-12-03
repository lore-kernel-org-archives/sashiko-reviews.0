Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315348;
	b=D2z+6k11GWz1zHLRADio17F+2DEXsESpQRXy+ePz0jseq9LEhg7OMeSYcB/WH9X8RTrw
	 9GX5swO3BIm3uSrajImVKkDw1BlDBLsdVlEsOKHlMb58TlAVplislAS+b34Sv8wirHAPK
	 oKn72ZiwYPDx4feYQG3AqEg2NpJoyyjqsXCZqHxf91mkd9e4nwg7fsMutc5exmf37SnJ8
	 ysIxvNzfkODaHH5QKhsC8cSGki1jLM/8i7EjZMfLS31/siWod2eMSGe9uxoO4QEfoWULU
	 48kVmt50amRToJi8bPzbOmUCvJTrvTaAjHQFmMbritMGu/I+MwdchUajTua+f6QGIdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Nzls/3s2qzjGbZqPdF9ADR8/FHhMI9yu+me2doaDW9I=;
	b=ft3V9a3yewC/wJfS8DqHldLGbfkFhEkuz7o1BHxWrHpBOk3l4GyjTRSsdEjM66630eMY
	 z0CR5vArAFY424FP4Wa041QBpqF3QRk+kmrY2CMnjEyF/xkwX16zl8NBxHdG7hjfwzMkM
	 bxSQ/FhBP28dreu046bIBFs8sxJbjqjfiQkvIkPhpy7ZFpvDI3YPOSR8tHwkvGwdDMIut
	 Bwq6XJAUynEDCAgibRw6Fki4K5VgooiZy6ZIiKBHSvb8FOEvKx7NancNzsURSvi/X7V7L
	 aH8Sxr890XERM3IjtxbUhpU2WpbYHSXpi4Onfu70W8dWlkHDuxWiynT1k+igBsahyvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=H1t+QjU0;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6F7D606A68A
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 16:29:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6F7D606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=H1t+QjU0
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-843cf077f10so62584a34.1
        for <sashiko-reviews@lists.linux.dev>; Thu, 03 Dec 2026 08:29:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796315346; x=1796920146; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nzls/3s2qzjGbZqPdF9ADR8/FHhMI9yu+me2doaDW9I=;
        b=H1t+QjU0gTudgVdMv2MIIi3MTQIcXZl21IiqMlnTFXu/Z11IIBciGmUyApMG0e4jVG
         W7IN2993HV0bd0S/bb2j92wccidfCafhSMTb+Cy/sXZ+T3YubgcZSPLkSjbJTNIOLRIZ
         HIn+ZndqReY7Kj78cnC7jBV24kJojtBzdbJSLxYidugmlyx+y43pvhIQ4GXMK1Ia3wzv
         4HpDkmhqyEEM3/LUrbM86k2LzINpLP9tdo3GHvoR80ssBLNQOLCEu7/MARS0MPnLkhAf
         ichdwLD2qOBCkiLsrMcJuYWLhV8Mhyr6gFiY620dJBcT2itP8f22V6cnb5+qktgCzvGs
         sl4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315346; x=1796920146;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nzls/3s2qzjGbZqPdF9ADR8/FHhMI9yu+me2doaDW9I=;
        b=R7zbRqz25pU8agbL040l9obWaXt0waoHTrQOVDakFW9w2z0F+s7DAp1wYpK6AnpUlJ
         2vqRi4VDhMuZfUPFWADswHu1tURwnFZHZpXUFY8m5A8j097szPZ+wd/X1fI0Gc8QPi07
         yJpuoLpUYBWA9/hwGI+E9X8WfiYLoBUPE0QmUe56Oh4SVOvGM/n/EpGPK0eR31todtuI
         b4ngTZ94kmcZ/vzlUhzsenkdWukYJ2G3OLbE1EaexisltPOslsGqaBC+qGuJXAQAMAoD
         nmW6K013vjTN08Da7uke9ail2zdA9iyt3QkudvJsQxP+Psy5SixGygAU4GS3JoK/gXLz
         MEFw==
X-Gm-Message-State: APuU4Z/rSNLw1U2O2yn5N/iKxpDhF4rMrz0vsdvocXcslBs13/dxeJ36
	9vxZHMBsDQj3pn/PfyoZha+uJn/cHUirgZfksZl3srPOvUgz6UmV936oRiXbjAoBaTY=
X-Gm-Gg: AZFdTZduYL6/Nt2+k1Oc5ns4nN8S4Dn4IMDpPmsI0YLbuqBGgzIBhQQxj74VzHExnrb
	hWdxKOkGxsakcR0MtOOtXffougmQAU63sVSyhzVoCrxItRZV7OL4fauy7ugIgIX+AwIKkEStmLL
	bsdECalXk/pa2Mwmh5l/HXgGNc2loj7hAUMrvfrYLQW4kysH25zDNjiGcK5Eg8biOTu/KGZ0qYc
	BHXLv5ymkywGE9SKexW0axRj4hi8tz6sOPUPa29wAS0eDXutcgc62liR649jCtGMe7K2CU4wvIc
	eZ++dGAPSE9llsQOdANa+GLPkFYK4ZCYaitpV1zwtNVLTPeeq+gHEmDWPqo/6fKKlwz5FDwWh4v
	I8g2zEylhuoWNaC8LOUsXXhzzYLFl8Ym/KAYQZW5h8jLgw0loz5aNnorjj2qLhJ5ifv6yrrbA9M
	mNgB/VW/1LE9sn+6hiZa87p6ainExbJUa5GGqqO6EKbgaUtGziUYJnpikW4tktexaHzf5kbiy/J
	v/ZwjRXogHUobVBPAHsyjvYVUfrhljVZz7dOMPaQohRm+PIyiVdycZ3kd6PTwi1pIjBmAfNdpyT
	slM6eQljxZiHuSk1Js9022lZMhxw97k=
X-Received: by 2002:a05:6820:162b:b0:71b:c1a8:b814 with SMTP id 006d021491bc7-71bc1a8c310mr10239478eaf.35.1796315346610;
        Thu, 03 Dec 2026 08:29:06 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef0ce888sm37222eaf.4.2026.12.03.08.29.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 08:29:06 -0800 (PST)
Message-ID: <d7db2bbe-058c-43b2-8ae7-8dafd12093d0@riscstar.com>
Date: Thu, 3 Dec 2026 10:29:05 -0600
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
Subject: Re: [PATCH v4 2/4] clk: toshiba: introduce a TC9564 clock driver
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: sashiko-reviews@lists.linux.dev, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261201160810.2422466-1-elder@riscstar.com>
 <20261201160810.2422466-3-elder@riscstar.com>
 <sashiko-outbox-243673@kernel.org>
 <872327a9-1c37-4af0-aab7-2e6707c5766f@riscstar.com>
 <179630455194.3767986.11607648073194181268.b4-reply@b4>
 <c827b20f-081d-496d-859b-bf9c6a4f5b83@riscstar.com>
 <179631464066.3767986.13287406761565723851.b4-reply@b4>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <179631464066.3767986.13287406761565723851.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 10:17 AM, Jerome Brunet wrote:
>> The next version registers a single provider for all clocks.
>> That means there's just one clk_hw_onecell_data structure
>> with a hws[] array covering all clocks.
>>
>> The provider only exposes the gate clocks, and a custom "get"
>> function passes back the clk_hw pointer found within a subset
>> of the hws[] array that's associated with a (public) gate
>> clock ID.
>>
> Well I think you don't anything "custom". There is nothing fancy about
> your device. Just keep it simple

What I have now is simple, but rather than try to explain it,
I'll just send the v5 code and let you comment in that context.

Thanks.

					-Alex
