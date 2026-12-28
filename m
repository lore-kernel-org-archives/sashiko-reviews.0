Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798471422;
	b=3ZRf5kqWNTbQGyxtVHExo/ayvBFwhmA+V59w64t4kskoYU84XnVF52NlzVP03WUA5X6y
	 zaFa4ItfCJJOEGZMnqUZdEzaeQl2/353Zd3uJzFbGSX6AKWf+xAn6gYuMmFXVDaBFPVug
	 lB0LS0hn+D64Bc1BWgsnU3HKrQ0LZC7Mq/7kFk/OnNwrSIMv4EhALFpIyTanoe3+KxS/s
	 58JplOTiDo6epd+Z+4H5qgi9kpgF6M7qwm8p5QHKwT8Cj3GsQDyodZb/DPGoQF0QQaHIV
	 D3ge+YXKGvHamVrUNRi+liDQ/aIYzY+qGy8HR75jslMEKE9KFGgcUhtsebqHcEHKabw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798471422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=vnSgq3Z5h8C6SKMkMHIZKlpzYn3H9wf7l/+t5he+Q8Q=;
	b=d3bcVE2/vXNel53jZEyhZo99SxL6d/wqRvFIXyx9N5RPCcdWHEp0oKGxpN53LeA53IRO
	 HlooeEykk9A3ysBM0G0b0GzDNqOMA5K+OuMVPX0sD3C6Hv3CXE6821tD1E12kwFaEVCv4
	 Mi06K5mhxeIL7E9n2weKn7ivN8Nbj42MWFdavc0ioANReq+CweKxTtPVdir5UgVj2HnQ9
	 d6w+x2zWFLa3i1QArzwLSJ1HFn/pKywXxxEWzSZX/mUa2suZ1mPpLXnEQAtNRQptiZt5Y
	 lBDOmNPg7AyiaxaDyCKaDhAE/5ErFyzeunTT3Y4BRk9D5JjaAtvJAr3WM7i1tHzac/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="vq/GU3xd";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C8E606A682
	for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 15:23:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24C8E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vq/GU3xd
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f10ba7c9beso4004651f8f.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 07:23:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798471420; x=1799076220; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vnSgq3Z5h8C6SKMkMHIZKlpzYn3H9wf7l/+t5he+Q8Q=;
        b=vq/GU3xdpYc6uqypmPj2qHDONtV/r5SiNTUedYLrwGpY4A0MQG8JWtNZdHRIRG48Rc
         P8vXlFuFhphAQj2tuCHjnz2wfH/qzHyBlCaSvF8XzZk5nIYxok5e5feftVRHrSYhthUb
         1YvyZmeI6q+9MbswCeBlHSzmTupal12IvUHNVHQZMJyC7okuEwLwezLm0wg2EhxyNRrp
         WRRFcucKVU8zXyBmAQ3/q2E1gm6ARhuH+LBZxpk4VGZwwucQJsIbvzh4P1ekj3+XQ7+6
         29wk+XvBhnS6Dsgo8qydWQQqnrjz9/mbuRO6wxlpLKPxyMb6h1TEbAiWmsye1tu8ePwQ
         gUrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798471420; x=1799076220;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vnSgq3Z5h8C6SKMkMHIZKlpzYn3H9wf7l/+t5he+Q8Q=;
        b=FHJzgvK6WV526cvh8gSGHMrkNIkmFjiwX1NCy60xgO2Ud6RwAdJ3/GPvZNssC7Ealx
         0q6gEXHxI64er99YhpISvpC8vOjMq4jW5Tgi0RomzVS2DOBZUL0LpUWktAQI0yj918/c
         m0N1efn+eCwkLyEdQALTUgTle1aDki82XhEjtxFdHNYhRm4xymKyXokB7jGHn1E973AN
         rua8xqVgsUCHwnUeLmSj83mDQaKvzTWcqojwIzAJzwsv4j6k2dMszW7kiBRwRAFFbi3k
         GWzFQj551OnxcOCiwSMYHUJN1QAx8f20D7PJYmQIXvjvPZ9amIPgJRFUcSIYZ4BT7B+2
         f3pA==
X-Gm-Message-State: AB4q+uHcgaQ06xoRQ+lxMzDcTLhvZ0yo/ajFN2s0Nd9YL2pLsolZTD6W
	JpuUZM6JjkbnA5ScKgmDp0LIj9/bibdG2JZPGU+4STR13EjbCHEQZBPPEmOjnsqCPLWGuyusghn
	dkbnge0Y=
X-Gm-Gg: AZFdTZdCEDIp/odlDvbNW5Us+OzUTL8+1Rja0FrQ2KoELnKon/9JtO6a/cFfa9d3ka0
	E0yuQRYqsj1abW2MWmecGS38EpZwCcw5cTFHCymNE9GCbX55ep6kx+JS8PYSVJMVGOq9xfan6MC
	I1JPVZIe+wNAQrkn5Zq3OL2J5VU+YYUt/gEP0v/eQJU3l11a5BAZjs7zxlpxxAYHYaIgRfv44zI
	X6UY0laED1IWUyun6dwOpQ14+M0O10448GlT1ljM36Pj/pbQK2REnNBMYdzpQlkaNr9OlEn9BTo
	HOEWz4w44TrHFEW8vMA+QzvQx1y6CIU/niknZBk4SQiX/knBP13lfctDlAZUZ9vqxAorCcuYIKx
	jGBbnGwDYk3tFH253mJN4seF+t90QtKmme0xDs3aV7lpHEv57FDepAmNmTvitksUmtC2/s2JgPG
	T+yzZ7NdsHcHq+QiQZdBUUztNRHThNvhn1M4ORxxkzwCUo4F9D4WWPJUjjZmihq1pk3n6Gq59Zd
	f9ywmqwBbMHMivG6/mdsfhZ4UXov7E1U1SkODC+2f4LMhUNTUkztXzm2GqPlTXTBqO1h7/P7jSE
	0sm+xlZWZgI7II4xtLGCEh7vnJrt9L+C7hSA4AIjAr9rlZVTWDcaqlMVuNU=
X-Received: by 2002:a05:6000:2284:b0:4ef:ec52:5206 with SMTP id ffacd0b85a97d-4f00dbffbbbmr34290493f8f.26.1798471420481;
        Mon, 28 Dec 2026 07:23:40 -0800 (PST)
Received: from linaro.org ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1392ffdd5sm38961567f8f.51.2026.12.28.07.23.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 07:23:40 -0800 (PST)
Date: Mon, 28 Dec 2026 16:23:35 +0100
From: Stephan Gerhold <stephan.gerhold@linaro.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH 2/7] ASoC: qcom: qdsp6: q6afe: Add support for PCM ports
Message-ID: <azJ-9xxRmaFxjQW7@linaro.org>
References: <20261228-qdsp6-pcm-v1-0-27884c52e380@linaro.org>
 <20261228-qdsp6-pcm-v1-2-27884c52e380@linaro.org>
 <sashiko-outbox-290562@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-290562@kernel.org>

On Mon, Dec 28, 2026 at 03:00:36PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] ASoC: qcom: q6afe: order-4 allocation for struct
>   q6afe_dai_data
> --
> 
> commit 2b9cd95f841b67bd7e9cb6795ce2316044b34a6b
> Author: Stephan Gerhold <stephan.gerhold@linaro.org>
> 
> ASoC: qcom: qdsp6: q6afe: Add support for PCM ports
> 
> This commit adds Q6AFE port definitions, configuration handling, and clock
> IDs for the primary through senary PCM ports.
> 
> > diff --git a/sound/soc/qcom/common.h b/sound/soc/qcom/common.h
> > index 4d489db393565..76b101ecec6d3 100644
> > --- a/sound/soc/qcom/common.h
> > +++ b/sound/soc/qcom/common.h
> > @@ -7,7 +7,7 @@
> >  #include <dt-bindings/sound/qcom,q6afe.h>
> >  #include <sound/soc.h>
> >  
> > -#define LPASS_MAX_PORT			(AIF_TDM_TX_12 + 1)
> > +#define LPASS_MAX_PORT			(SENARY_PCM_TX + 1)
> >  
> >  struct qcom_snd_tdm_slot_cfg {
> >  	unsigned int tx_mask;
> 
> [ ... ]
> 
> > diff --git a/sound/soc/qcom/qdsp6/q6afe.h b/sound/soc/qcom/qdsp6/q6afe.h
> > index 1ac70eb628574..846bbbd1635b1 100644
> > --- a/sound/soc/qcom/qdsp6/q6afe.h
> > +++ b/sound/soc/qcom/qdsp6/q6afe.h
> 
> [ ... ]
> 
> > @@ -239,6 +252,7 @@ struct q6afe_port_config {
> >  	struct q6afe_hdmi_cfg hdmi;
> >  	struct q6afe_slim_cfg slim;
> >  	struct q6afe_i2s_cfg i2s_cfg;
> > +	struct q6afe_pcm_cfg pcm_cfg;
> >  	struct q6afe_tdm_cfg tdm;
> >  	struct q6afe_cdc_dma_cfg dma_cfg;
> >  	struct q6afe_usb_cfg usb_audio;
> 
> [Severity: Medium]
> Does expanding LPASS_MAX_PORT and struct q6afe_port_config push struct
> q6afe_dai_data over 32 KB into an order-4 allocation?
> 
> In sound/soc/qcom/qdsp6/q6afe-dai.c, q6afe_dai_dev_probe() allocates struct
> q6afe_dai_data (which embeds port_config[AFE_PORT_MAX]) via
> devm_kzalloc_obj().  Bumping LPASS_MAX_PORT from 205 to 217 and growing
> q6afe_port_config from 120 to 140 bytes pushes it from ~32 KB to ~38 KB.
> 
> On 4 KB-page kernels, kmalloc rounds that up to 64 KB (order 4), exceeding
> PAGE_ALLOC_COSTLY_ORDER.  This wastes ~26 KB and makes probe susceptible to
> compaction stalls or -ENOMEM under fragmentation, including during ADSP
> subsystem restart on memory-constrained platforms like MDM9607.
> 
> Converting struct q6afe_port_config to a union, matching union
> afe_port_config in q6afe.c, would shrink it to 44 bytes and reduce struct
> q6afe_dai_data to ~18 KB since each DAI ID uses only one protocol config.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261228-qdsp6-pcm-v1-0-27884c52e380@linaro.org?part=2

This is the same comment as in my other patch, the fix is submitted in
https://lore.kernel.org/r/20261228-b4-q6afe-port-config-union-v1-1-08e126e4103b@linaro.org/

Thanks,
Stephan
