Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534818;
	b=RrdNZ7KgW+bZAhfTnPG7Btcuml0aQG0aixxjXDws1A8CInZj/lv5DZiMT6OV9OEQDuw1
	 7lJdQHY2TW/476e3cTKwLNSW0Q4nTf/RQ2c+3yL8bygqDAlUExGThcAmWThbl2G1iwxUx
	 EK9sq2/5UU9OHMQSJTN4NC8PFlyl6e6GoaKwZnmymEMN5rfl+gvAM82cLI+sYgbKA4PkZ
	 HAdBVbJf2QdlV1LEfguaPC9kjpShgrIocB2iWfihALSGoDLmcLN6TRUxhDVDtnArwdI4S
	 famTWWJl2kBwxxfbp1+4aZXivDz17c7A2Hln6nd6F13+LNPkCDPiOO98MRSAwbGFpHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=rHEr/JQrFTvIcG0wLDF6umDSsvF2Yt57+3WRKkvwwHg=;
	b=P1OnbnHCiLaaKvj1rASvTEvBEL3FYpug+DwgordfFCGKzNJ+PS1eoWM9U/XCZ1D9Dqhr
	 ifpk4lf1k7+pkYqE5QO8DmqunLk3MTnHXrW32pg0koXUcCHgSTTIdOJPAtQPQxmMFc7qk
	 ettezWt2bjrrOoiXYdyuMqTfZ67GOKjfC5NqKnFYYrboTOH4srwXxgAFzovPQB+fCmsWH
	 dN6GAz6cH7k7tIVLb9aZeaTLYpg1usyY/OUTDl93JeMreBDWuL1eH9oT/dnUNELco+LAe
	 OzcXXXy3MiNETNfhlpS/OJXla+VV4FI3jTmNjEXFHVn4Bz2baG4ovgVQvaAd0noy0TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=Q4saZm+G;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 195EA606A33D
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 19:13:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 195EA606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=Q4saZm+G
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f52b18e6d0so5805205ad.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 11:13:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797534814; x=1798139614; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rHEr/JQrFTvIcG0wLDF6umDSsvF2Yt57+3WRKkvwwHg=;
        b=Q4saZm+GF2HJQkm20iwn15gRcQFwlSAUjR71ZN3hmG6mxE2XiRKHeGHbLi4HcOY6DC
         FtBcQNshLN9zsojjnIzVBpd1xBnF/WFcRJ5QtssjQdi1a5mbU/g4+w+VjyAutg/SNtum
         iLNAPLXzRbEDPbzSVQMbMGUB/BSRuIWOUUPWr+gP0Y3vdOfJDw2a4Y/NZPNLQUTJQboB
         s5f7F2tzW/bT8qsDFodrdWZZw8L3S2rgHHXGpzQUhtCwv5lIRt8DG3CFVCAEfodLMom9
         P9q/DDclnjlYUdLByRDrx697ywpPAShAJtql6bevBk0rAdxA5F28kRuxpQc1AMY5ZDX7
         aBRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534814; x=1798139614;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rHEr/JQrFTvIcG0wLDF6umDSsvF2Yt57+3WRKkvwwHg=;
        b=hwv4MulqAJ/+m2rJ2+RPxjWclLzPUr6V1CTg/UN/VoBjwSQy+v+cycrkxnxbXRwyi5
         gxGZiY58Sts/sP1m2xCE3ZrVWsV7sVYqyQDPVuDgkZpWXf6RmCpaCyKJef8zXMuETs5k
         Z8xCgh4MGRWfFlKX3VwvZ+7NakFGpgC50D7WboPUi+5eIL43L3f1/Ij6ukXp2u/nWx6P
         7tKiR4g8NkaBjXehRyrJsrftdxt+vG9AeFIgHgftsONzYCXKIx/LS2DwEcOj8e4v9G5e
         IFTZ5RPxGf/IicpZF5cILIgDXiG6OJ8RkGivZzg6OWuMlxIEsTvUU27XYk6Ba4VXEvF9
         v4wA==
X-Gm-Message-State: AB4q+uH/lJuS+KK26T+URLFhtWVY1i9luaKnIyq3MzPlXZSj8zRLB4N6
	WXnsglz1TTh7Fw08/uhN6hzCdnx1w7UJ65bhUYWe9tY/gb6xPDTVYcKyiEy452lBmKvazBEBqWn
	2h6wx30b+fQ==
X-Gm-Gg: AZFdTZfM1a9LdyPKOMmL0T5zSERmhphamo/HB+/60qvKra3rNj4f0pEiqkNRdBszl0o
	TY55wf6G+eAe85gjJy9K6+M6tl6kO20nPyizbMLL1mg4jAin799KCL7zUIVRPfabv88JNGV9Oq2
	MEDrZCqRftdXFLn1qJKrtBjFH4XVsbYRsu6eSl9Wrdl9YplJjqDwogSraLUdxD72jU/u8nD6n/q
	ri6+u2PiF3ojcieEh8uNvdBYibT/Ljr9lQEthje1+N+Juh2ZDBJhdJHIMcfxMCQM72K5YksrE9T
	k5HSJFk3YlVP6cUNpqUAVJV957wfJvo2PDh901WosK8PtzwDTnQLJb2PQ/MPtTd/2RSpVi9BQ9l
	fTigaLxfCg/3mMBkOI+xAqw/6xao14qBhUrWeO25Sck0u50KcPHNqREO0JQfj/IHEKx11pGeEzj
	+1GybhgXT6YF9pWoxgTr/UdVQflwitw/gzSVWY+3notV2SOUF6wD52o4PkLMWaK/Bd2k3l/ekuk
	J/jo8+JI+YZ3tIVHIyxi1KrvqyT3jYMvW2fQ6B8+9dWCStJUINk+tzVIdM1tN5qSmlfQydHA1CY
	pJOZuciB2Xn98lcln1XW3bSDbX00snDjMYoYtizFESMV5s96Rv3U6HEufi6ICjZB3/72swQnjpe
	+VrQWzIJud4NM7thI
X-Received: by 2002:a17:902:f789:b0:2e8:18ca:5f46 with SMTP id d9443c01a7336-2f548ed46e1mr24817465ad.14.1797534814408;
        Thu, 17 Dec 2026 11:13:34 -0800 (PST)
Received: from [192.168.1.27] (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cf900esm81772425ad.69.2026.12.17.11.13.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:13:33 -0800 (PST)
Message-ID: <eb70bad6-0545-418e-b634-d5817f94ec1a@t0.technology>
Date: Thu, 17 Dec 2026 12:12:08 -0700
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
Subject: Re: [PATCH iwl-net] ice: set the Rx buffer length of AF_XDP rings
To: sashiko-reviews@lists.linux.dev, intel-wired-lan@lists.osuosl.org
Cc: bpf@vger.kernel.org
References: <20261217184937.29985-2-gsmecher@t0.technology>
 <sashiko-outbox-275979@kernel.org>
Content-Language: en-US
From: Graeme Smecher <gsmecher@t0.technology>
In-Reply-To: <sashiko-outbox-275979@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 2026-12-17 12:03, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] ice: uncapped XSK rx_buf_len overflows 7-bit rlan_ctx.dbuf on
>    large pages
> --
> 
> commit 14512a35c49b33dfd80e47afa28184860810eef9
> Author: Graeme Smecher <gsmecher@t0.technology>
> 
> ice: set the Rx buffer length of AF_XDP rings
> 
> This patch sets ring->rx_buf_len from xsk_pool_get_rx_frame_size() in
> ice_vsi_cfg_rxq() when an Rx ring is configured with an XSK buffer pool.
> 
>> diff --git a/drivers/net/ethernet/intel/ice/ice_base.c b/drivers/net/ethernet/intel/ice/ice_base.c
>> index 3c44e112acf96..d4cf021e0fa20 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_base.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_base.c
>> @@ -673,6 +673,9 @@ static int ice_vsi_cfg_rxq(struct ice_rx_ring *ring)
>>   		if (ring->xsk_pool) {
>>   			u32 frag_size =
>>   				xsk_pool_get_rx_frag_step(ring->xsk_pool);
>> +
>> +			ring->rx_buf_len =
>> +				xsk_pool_get_rx_frame_size(ring->xsk_pool);
>>   			err = __xdp_rxq_info_reg(&ring->xdp_rxq, ring->netdev,
>>   						 ring->q_index,
>>   						 ring->q_vector->napi.napi_id,
> 
> [Severity: Medium]
> Can this overflow the 7-bit rlan_ctx.dbuf field on kernels with 64KB pages?
> 
> xdp_umem_reg() allows chunk sizes up to PAGE_SIZE, so on 64KB-page kernels
> xsk_pool_get_rx_frame_size() can return 16384 or more (e.g. 32512 for a
> 32KB chunk).  ice_setup_rx_ctx() divides ring->rx_buf_len by 128 into u8
> rlan_ctx.dbuf, which ice_pack_rxq_ctx() packs into a 7-bit field (max 127).
> 
> Values of 16384 or larger trigger a WARN() in __pack() and truncate the
> programmed buffer size, and at 32768 the u8 rlan_ctx.dbuf silently wraps
> to 0 while rlan_ctx.rxmax stays 9728.
> 
> Clamping ring->rx_buf_len to LIBIE_MAX_RX_BUF_LEN, matching
> ice_rxq_pp_create(), avoids both the bitfield overflow and exceeding the
> hardware single-descriptor limit.

I will follow up with v2 (clamping to LIBIE_MAX_RX_BUF_LEN as suggested) 
tomorrow. Thanks all.

best,
Graeme
