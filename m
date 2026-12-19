Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797711782;
	b=HTRqXf1OGzzx1gloFPxzP7ImtFm0sTu1vIdR/0IHCtG76CY3lou1xdoZAR49uOxxWmyr
	 IlMeFrOgcBhWNYwaIM7xppNImztiqLrNq7uh8RIhl+anmbW7WhDBK3yOcZfA1zVblNPR8
	 wvfEtwHHrkDfSDo+bpW+7s0kHTT5V1IOeii3P7XyiATWwu22DoQhX+LncZ8WXHOgiJSyn
	 rnn7IWIH4Spp+Lia7DM7IuhihkN5SBGmLndR/dOUvLdYDcD6KiF8Q3ixkcaNODA4b5/H4
	 KxxNVfkJ+rKoCH+vDCcrsvW3QCMAhAK0biJo0OwKqP1vwX/qYkB3z9Njt8NiE/R9w9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797711782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=lEJhkg2AFrONaUOaXLJd1uIffeUjmegskYBiR/t9dWs=;
	b=VEz+j0bHbSRTCeYwqpnLpsal4hKVQbEmrGUlSbXMp/GZa9pb4XLLOL2v+JaEOIe1ewpF
	 rwRcZ93rNxPzKK0LiLFlZL5hDqYjBp8PzmcaVukOKdmu03OUJnwAJ+6kRlyf4fC/t9iXE
	 7RL5QnGdjkhfQ1slQACYd/PUjqA81hLLsYQ43OTsAVc1q+TaD0NA2oA4JpZtKl65sO47C
	 x2RSvsJA4VD/I/usj/jtKSrPqecceBCpAHxRMH7tM1E6dkvyVFZ9snxp6WdliZ65QQA3k
	 6+cMd0Shjywi9m9fN90gfpnW6EyvxEyDi5McnaTzIiexTaRv4lIP1M/bAdGyU5+bZ+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HwEh23EF;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB577606A334
	for <sashiko-reviews@lists.linux.dev>; Sat, 19 Dec 2026 20:23:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB577606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HwEh23EF
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c56b64846dbso386888266b.1
        for <sashiko-reviews@lists.linux.dev>; Sat, 19 Dec 2026 12:23:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797711780; x=1798316580; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lEJhkg2AFrONaUOaXLJd1uIffeUjmegskYBiR/t9dWs=;
        b=HwEh23EFYD52jZndV3nQVcQqYyOMFK0uc/xPfRmNsH9woZ9wPtkUblKPbngZv9IG5/
         BKk+oZTQE7hMum8P4DAlvGTU0zjbIA7LK1Rng/05yfaz48KK3niI9wQJDFszrjDT9Lwe
         nIuCn1EmxYhl8hLLxYt3M3dJRBCWc4IUhr0sNKSx7Ao7KjVtDcM7do4f5E9djci8IL3r
         +JJdXdv/wQ9c8LDI6oHPTJ1VKAzg+P/Vo1MV0hwDMpZr0kTMHEC79MPp5TGmJM4UNetz
         dItNPcuIlEsI0i5bJmxejkMg/ogHR2mNuPappbrbENc9DJffR2vgpUC1c9VoC/+yUQNH
         NfpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797711780; x=1798316580;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lEJhkg2AFrONaUOaXLJd1uIffeUjmegskYBiR/t9dWs=;
        b=I6NwH85kV7jcXzNjiDDsmkj1KMKhTvG3rr2z3aa5c1Y1TPR0PwlLTXIWtHMK8spEVh
         DcH7Cikkk1TrN5lH30/LGA0Qf/+jDwmc4Wui5EWItIXqvLvjoYnbAH2wjYvuhBVK+Bmg
         Bd60MNx36oHwkcqHxd2s3njB+aEuhV2S6bpLTG6b4ebu0NfKBOOEVbYeUucn0EgNWBQM
         dynGEjZawQi3R6ZD6IgaZfReXA5NU9fNBDE2jNGbk+s7U/woGBuhK8T1tlgmN6qqzoQj
         5uY29pg3isimm4fRXakwnZMZAL13yO/6cm3EIfMG85b0GWO0GUTu9tvWGQWzFFk33GoU
         EDeA==
X-Gm-Message-State: AB4q+uFCA+ayT1XujKICE4Jz87Y8t/D9u3gpw5gk1DETU6Cm3O6UnYSD
	45EBeWpBS4byMinThGUJr2Vr2e0sPJqTWrzqM4KkCE7bd0W5yDEiKlQni+XXoO4mtCwpDIoFW3l
	rggIoolmr
X-Gm-Gg: AZFdTZcJp5c0cpnOBwNP+ulEu8xkvxeGXUlhNOfydQUfHyNhK0V11ap68Nc4zvLAcnp
	6bE/zPpsEJLZ4PHpL8/ZkPl1piBuJP/0IQPXFo1QAla0HnhepwKyJdRlcrWIPxnZQdehTlnxjY7
	gYO/nURoACWN9dOzBviAoqzeJa2xmnify9hRgCVxq3Z1+0j+7smNkTC4EjCOVQdBaoe+B6or1kr
	HJGm1ZmpSezzNGuLO7MtPdImugPHv67AjrRLqxjPd09EL04i0UkhLJpD7ezk6EhRZH5SfVrnZzv
	zq6qcg0MvF0USM6v140QnyUxy64i2u8/KwAXyE9gJ90yzJO7Isrlmp1JA8oDjEfKordZZepjUhC
	ismQaVVQq28Vbv7FWQhePLEe2+s0kCNARGIl1NYz9ApEesE9aqe3Sp6/QS4BdfP1s1xEaGlq/6J
	BoByf1o1+8jwIndJO9UjO1y12wjGvlkL1ORN++ywFNkKTjhcS8G90EQBll+0aK2y9DIV1ZBRAQy
	Wpc6lKyTQ9BH1LsHf2BwMmR5OWKbaM12y+JIzMVtZRhPcTE7dpg2C+1b4WZSuTDvKCpSKbqpCbk
	w34npnYmuHi3Yw5U9Ys0mMD3e45MX4SOO7xe3MzN2qEL9jl7LSX8fnFSKuyKrXKNZ9tVNKnENpM
	FAeXNgxlpGxXtxA8a0jLN4y2eMqa3X/FGWqwCdnzSQHD896mOLCeONTEQsli2Bm3rlcQ7H7iP2e
	xa3+PJ36ARb1doJ3o/Wu78n2IqVZRcTOC+ii4/Vja91JtsmkPNBvzA7fMX0p7R4yoKYm8AKngUc
	oiKv6mS+09M9w/2Kef+lq/ZH3JVXUCmpMsxMB7+NJzBTOsjWDSuU/JjrdLdDIgcdveJ8r9o5Rgf
	Gi8bd/tPD3PnUdAZMZ7cQlSjml0KrFHHug==
X-Received: by 2002:a17:907:d649:b0:c3e:2224:1b86 with SMTP id a640c23a62f3a-c599c20065bmr153455466b.2.1797711780220;
        Sat, 19 Dec 2026 12:23:00 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b54sm58415266b.23.2026.12.19.12.22.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:22:59 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: sashiko-reviews@lists.linux.dev
Cc: sashiko-bot@kernel.org,
	linux-hyperv@vger.kernel.org
Subject: Re: [PATCH net v2 1/2] hv_netvsc: delete the NAPIs of the channels a lower count drops
Date: Sat, 19 Dec 2026 21:23:00 +0100
Message-ID: <20261219202300.1688804-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-279620@kernel.org>
References: <20261218155018.993217-1-julius@bairaktaris.de> <20261218155018.993217-2-julius@bairaktaris.de> <sashiko-outbox-279620@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat, 19 Dec 2026 15:50:43 +0000, sashiko-bot@kernel.org wrote:
> - [High] hv_netvsc: netvsc_drop_channels() races with netvsc_sc_open()

A conforming host offers only the sub channels it granted, with
sub_channel_index 1 to the granted count; rndis_set_subchannel() relies
on that when it waits for open_chn to reach 1 + granted. Those indexes
stay below the new num_chn, so netvsc_sc_open() and the deletes never
touch the same channel. v3 still lowers num_chn before the deletes and
reads it with READ_ONCE() in netvsc_sc_open():
https://lore.kernel.org/all/20261219201701.1672758-1-julius@bairaktaris.de/

> - [Medium] hv_netvsc: netvsc_drop_channels() causes repeated
>   synchronize_net() calls

Fixed in v3: __netif_napi_del() for each NAPI and one synchronize_net()
after the loop.

Julius
