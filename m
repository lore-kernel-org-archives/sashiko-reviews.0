Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417236;
	b=x1oQ7jfeno3gxKpzY6N5+kcvMqnXEPYzE1NWNUXYPMxiN3rCsIUK0qurWY7BwgoQcE/y
	 LHF5W8Njx+xclRIwWegfND2uw3R9R26HWxvz/mBK8W0QvBP8no/zDxQO3YkCS0GGSxvZ1
	 MRVGD/rPSr6Asioif8O9kFDWbaGHXe7eF1NLPbL15jLeBZaWBMkz0rS/kgnJgD6w0f2Q/
	 0Yac+GmJeODnAV6aJv4e7I0AQpPVrEqP/w++x67lRzQ2m0EaaZ9tXHvqib2nrCpd2Ythy
	 p/MoJ2W5ksEZQ48KXJ5fejU825zgnEe7H3UGCQm2kUT2iKgm+pw7kyTrf7obGJ3+5FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417236;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=vaQ1vOPZxLP5Mf8PFsZcofvY4byZlwwcBI/vJ2BhMtI=;
	b=uFOVLKqoyND4yUGkJGXMkMYQNFBC+5bVasbcbBXg1Yzvfm0Xr9dYneFcy30SnB6GdJ+K
	 /XnfXcebs6KklSJWaEG3Evhff4dBz8w7KmJ4faUfZMbBX9Oa3l20Ga3wCaCAlap7LpTQt
	 83oWeSVlzk9d8dG67pVyydo0hLtFsBGgkA+7+pYI+EIf1eFnPrSuEojaANH/lkr0wRNzB
	 CR5uH7wwB88Q9xN3Wve2vKH+hHmZguMHTPfAuNztdw6fMEUu/42nGzHVccii6+Kg7vWMq
	 A7X2V0yz8HCsAnfrrxMYI3A2+DwsQU00idQYeY65ELYwVgK9GYMQkJFgGlnzoTwRZNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.100
Received: from out28-100.mail.aliyun.com (out28-100.mail.aliyun.com [115.124.28.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE00C606A324
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 10:33:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE00C606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1108314|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00711095-5.51385e-05-0.992834;FP=5468066989789293830|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037071049;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=4;RT=4;SR=0;TI=SMTPD_---.kPFMaly_1797417224;
Received: from 10.10.26.192(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kPFMaly_1797417224 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 18:33:45 +0800
Message-ID: <ee9b9dc8-0ea2-4133-baf2-7e7dd071190f@motor-comm.com>
Date: Wed, 16 Dec 2026 18:33:43 +0800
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
Subject: Re: [PATCH net-next v19 3/6] net: dsa: motorcomm: use GENMASK_U32()
 for mbus phy_mask
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261215064004.2133749-1-kyle.switch@motor-comm.com>
 <20261215064004.2133749-4-kyle.switch@motor-comm.com>
 <sashiko-outbox-272326@kernel.org>
Content-Language: en-US
From: Kyle Switch <kyle.switch@motor-comm.com>
In-Reply-To: <sashiko-outbox-272326@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/16/26 14:40, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] net: dsa: motorcomm: inaccurate build-time check claim in commit
>    message
> --
>
> commit 8b17415f8be22f13406e6d02b55f7d821457c2df
> Author: Kyle Switch <kyle.switch@motor-comm.com>
>
> net: dsa: motorcomm: use GENMASK_U32() for mbus phy_mask
>
> This commit replaces (u32)~GENMASK(max_ports - 1, 0) with
> ~GENMASK_U32(max_ports - 1, 0) when initializing mbus->phy_mask in
> yt921x_mbus_int_init().
>
>> Use GENMASK_U32() instead, which yields a u32 and makes the intended
>> 32-bit width explicit. The cast can then be dropped. GENMASK_U32()
>> also lets the compiler reject out-of-range masks at build time.
> [Severity: Low]
> Can GENMASK_U32() actually reject out-of-range masks at build time here?
>
> In yt921x_mbus_int_init(), max_ports comes at runtime from
> priv->series->max_ports, which is set from the hardware chip ID in
> yt92xx_register_switch().  Because max_ports - 1 is not a compile-time
> constant, GENMASK_U32() cannot enforce its build-time checks here.
>
> Out-of-range values are only caught by the runtime check right above it.
>
 From my perspective, once the max_ports check is fixed, this issue will 
no longer exist.
