Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798471861;
	b=gfvoyyN1C1lXA8S9x6imc4Wz/TC46IFNk9y8SJIQCAQgGljzUEwytTfgXU1Ata4ifXeZ
	 VYVYnv+BChLRkWH4P/lTcxyjguyYigatevHDdo3VI6P5hDwpEOHzfHWRpCeUACESD4AUk
	 LCpoU1WY0OBrcWlRD37ptN+XgtuUGWBJWQkgJrHitp9yL/VBcPy2sd71k/Ng/hlvFQYhX
	 WAnQt0A7XLBbOl78QoV2GydjqI3RdFEyKXAqgzLtAMSXG7ZuP7Vnqujoql8yU3JYgorul
	 i1A708DNQ2xvMHMi9ODA8giwHYJhYQP3atYr/VA13WgWfguJBonySHt5kfCzee44LIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798471861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=J659+LLf7RqMsrWfmL7+u7gUec+TbZ1yl06yE4urruU=;
	b=Fa4UsrmL5XVibB+1S5Sq/XCdLt3Ld8yodEr54Tpqin0WxvgLWutulwMCtflEtAikbULe
	 aKcHeJUF95Hw+Ys5HP8Hqa5e3tMLB0M5kaeY3NdYVv3AAPqmoBgByJ0tJq73B0pleXhHC
	 g4fgaIvta9YxTSDWj5dIuf/d9Cu39swQ5O08221V3kASqBFrQPNjLO2I7SlGi9fFnne1W
	 +zTosic+YXqKW95MAVZ/kRNSCwl3wSZBKKJ+3diFSLY2P0SHVBbo4vX8FgwhlzrVcznnx
	 JjPdh8vjGive90VEFtaCozwQhPNmkDK/wBbNDsXv5K3rC8zx9ufU/r9eUpuqMzRCwnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=MQfG9eAE;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D3E7606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 15:31:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D3E7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=MQfG9eAE
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f1579078b9so2224179f8f.1
        for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 07:31:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798471859; x=1799076659; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=J659+LLf7RqMsrWfmL7+u7gUec+TbZ1yl06yE4urruU=;
        b=MQfG9eAEpv5x20WOtXAA/JV7+Cmt85+iYYAiZQM25TbG4y7Qr7z1tFPdJrWbsG8YpG
         XBvFIEwAq8LCGYVTGLXGMuCdcFdp8cgv+oXhelfOFhAA2ZIvFdYRed5CNkZ8+er++qoN
         HcCaEcC0ifHp4dYW1VRiy1SLN3j/IvdusTRjIG73D+S7ZuOYKuS3gS1Mlp7rC3F/NDOB
         UMUNflcnNp2ySlKiEaiT542yMcYqMjtuB3sya0Jd6x96CXTKC16fdVJn93q8rwfCnxZ3
         bBsCA0OZ//dj4kadGz13pgEUXSBe/b/J8GhR2cFYQm8bAeQRqIwtMacGOEbrbIRnj3yd
         m+Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798471859; x=1799076659;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=J659+LLf7RqMsrWfmL7+u7gUec+TbZ1yl06yE4urruU=;
        b=1mbxzNxZZ0PspnfO6xwZS3HRuPBEZYxBeYECq21VvpQmkehcnUGMggBnrxoZMM1lhq
         T4/MqLffQzMyALfgjXgODH54O77GRco7CEAr7FnIIEXfUC+iJhH0PbJtDFSHBWFRGKb2
         hMtDzoQY2nsNiyH+L3PTQXEv1rShOe3fQ/+OzAhsMT+vK9J5GyO28hBgmsvQbmCuzhUT
         9TD1p+eFwr8f/Iyza/seDvJ3FeexA3XkAMFr1vMW3NGxn1qDLOi72/UeIdI3ABJmhRMB
         w/CTCWDn0ePxsUevWEPYwMO/KFdStjtw6d8XB8K62SEjai0hUis4bMEM2v436GA/148g
         ilgw==
X-Gm-Message-State: AB4q+uFUEWU3vrke1+uosCn/AMbzAI4snNHP3J5yhkAoi9UZhfI04i6/
	GAlQNnnjBRyPYX43fBd8gED45T3wU9nQ4GR9xkdXhNWxqb7jzr9X0t5U1tNNzCZB7lkglp3IktV
	hDVieqVI=
X-Gm-Gg: AZFdTZfY3kefReiBPA9z59C2PR7c2Yljf6ToVqA9gmvrSUHv+Eehp0F/XqEAbXjMUbB
	u2yvIVxW/+IOworalnxLI2HVp9hh3J30TTN8BiWz7PFw9M/AQ+Po2+XhuXrCQw+QeMv58HBwiDE
	mERmUXI9DC7vGrdaHwo87oo3BW6uD+VcCnnFu1HV5zPL+wkBw6lStYrGfpvnmodlOD3P+wYySsz
	wzFaBkxbfyBtHorZnF5fRemfwd+hqcoY4SHGecrVy/V/H8gF1iV6Oy7oHAeys3OAUU3PaMFFgmA
	MepSt/BOtRG3BcW2DOH97QUFTx/tHXqpzqGK635NANDT1a0h0LtIktK8GeJu5QXJe+B0Ka+gZyP
	bEJ/l4minwySMb/IYOHEIExezXs4Qz2+DN5mTMQGhSXR3d65o5SCa/o6vzSrLelJJdJzgdk06xA
	pY6kzbxpj/o/XvnrIgEBoXk7Bj/1Q73d3KAmKAiN41z6o9q6RX+xQflKhE0faQrOhMsfO31tC7c
	mb36T+/L9jYhIkN+brZ0Pbgmq9CILMcs8LllqP761mYOHUZgliyparhgB4XL3Pm7sD3WC6cobtN
	4C5yzPhDCVpQVRDQRq9CGVnGyzjOkRBpAG2zWCW2h1z/bhbK9L+Ugjy2ioY=
X-Received: by 2002:a05:6000:144b:b0:4f1:53b3:7130 with SMTP id ffacd0b85a97d-4f153b373a8mr19183746f8f.41.1798471858521;
        Mon, 28 Dec 2026 07:30:58 -0800 (PST)
Received: from linaro.org ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm41948897f8f.13.2026.12.28.07.30.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 07:30:58 -0800 (PST)
Date: Mon, 28 Dec 2026 16:30:56 +0100
From: Stephan Gerhold <stephan.gerhold@linaro.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH 7/7] ASoC: qcom: Add MDM9607 machine driver
Message-ID: <azKAsACC8SE8vqui@linaro.org>
References: <20261228-qdsp6-pcm-v1-0-27884c52e380@linaro.org>
 <20261228-qdsp6-pcm-v1-7-27884c52e380@linaro.org>
 <sashiko-outbox-290570@kernel.org>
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
In-Reply-To: <sashiko-outbox-290570@kernel.org>

On Mon, Dec 28, 2026 at 03:07:11PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] ASoC: qcom: mdm9607: unbounded channels in
>   mdm9607_be_hw_params_fixup()
> - [Medium] ASoC: qcom: mdm9607: skipped IOMUX programming on card rebind
> --
> 
> commit 47d00769f0e3a0a98048a0ef4851f50b23ea46c4
> Author: Stephan Gerhold <stephan.gerhold@linaro.org>
> 
> ASoC: qcom: Add MDM9607 machine driver
> 
> This commit adds an ASoC machine driver for Qualcomm MDM9607 boards using
> QDSP6 and the primary PCM interface, configuring TDM slots from DT, routing
> the I/O mux, and deriving the shared bit clock for playback and capture.
> 
> > diff --git a/sound/soc/qcom/mdm9607.c b/sound/soc/qcom/mdm9607.c
> > new file mode 100644
> > index 0000000000000..a73ebe8be3720
> > --- /dev/null
> > +++ b/sound/soc/qcom/mdm9607.c
> 
> [ ... ]
> 
> > +static int mdm9607_be_hw_params_fixup(struct snd_soc_pcm_runtime *rtd,
> > +				      struct snd_pcm_hw_params *params)
> > +{
> > +	struct snd_interval *channels = hw_param_interval(params, SNDRV_PCM_HW_PARAM_CHANNELS);
> > +	struct snd_interval *rate = hw_param_interval(params, SNDRV_PCM_HW_PARAM_RATE);
> > +	struct snd_mask *fmt = hw_param_mask(params, SNDRV_PCM_HW_PARAM_FORMAT);
> > +	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
> > +	unsigned int num_channels;
> > +
> > +	switch (cpu_dai->id) {
> > +	case PRIMARY_PCM_RX:
> > +		num_channels = mdm9607_dai_tdm_num_slots(cpu_dai, SNDRV_PCM_STREAM_PLAYBACK);
> > +		break;
> > +	case PRIMARY_PCM_TX:
> > +		num_channels = mdm9607_dai_tdm_num_slots(cpu_dai, SNDRV_PCM_STREAM_CAPTURE);
> > +		break;
> > +	default:
> > +		return -EINVAL;
> > +	}
> > +
> > +	rate->min = rate->max = MDM9607_PCM_RATE;
> > +	channels->min = channels->max = num_channels;
> 
> [Severity: Medium]
> Can this force an unsupported channel count onto the backend when a board DT
> omits explicit TDM slot masks?
> 
> When neither dai-tdm-slot-tx-mask nor dai-tdm-slot-rx-mask is set in DT,
> snd_soc_xlate_tdm_slot_mask() sets all bits up to slots (8 or 16).  Setting
> channels->min and channels->max to hweight32() of that mask then causes
> q6pcm_hw_params() to fail with -EINVAL because q6afe_pcm_cfg.slot_mapping
> only supports up to 4 channels.
> 
> Similarly, if DT specifies only the opposite direction's mask,
> snd_soc_xlate_tdm_slot_mask() leaves the active stream mask at 0, which sets
> channels to 0 and passes it into codec hw_params() before q6pcm_hw_params()
> rejects it.
> 

These configurations are invalid, so I don't think it matters much when
or where we return an error, as long as there is a safe error reported
(which is the case in hw_params() already). I could fill the machine
driver with lots of extra validations, but that would just end up taking
over the responsibilities of the ASoC core / DAI driver, which already
specify those constraints. I would leave this as-is.

> [ ... ]
> 
> > +static int mdm9607_pcm_init(struct snd_soc_pcm_runtime *rtd)
> > +{
> > +	struct mdm9607_data *data = snd_soc_card_get_drvdata(rtd->card);
> > +	struct qcom_snd_tdm_slot_cfg cpu_cfg, codec_cfg;
> > +	struct snd_soc_dai *codec_dai;
> > +	unsigned int bclk;
> > +	int i, ret;
> 
> [ ... ]
> 
> > +	bclk = MDM9607_PCM_RATE * cpu_cfg.slots * cpu_cfg.slot_width;
> > +	if (!data->bclk) {
> > +		data->bclk = bclk;
> > +		/* Route the primary interface to PCM and the TLMM pins */
> > +		writel(MODE_MUXSEL_PCM, data->iomux + LPAIF_PRI_MODE_MUXSEL);
> > +		writel(SPKR_CTL_TLMM_SCLK_EN, data->iomux + LPAIF_SPKR_CTL);
> > +	} else if (bclk != data->bclk) {
> > +		return dev_err_probe(rtd->dev, -EINVAL, "Inconsistent PCM bit clock rates\n");
> > +	}
> 
> [Severity: Medium]
> Will gating the IOMUX writes on !data->bclk skip restoring PCM routing when
> the card rebinds?
> 
> When a bound component unregisters, such as during a QDSP6 subsystem restart,
> snd_soc_component_unregister_unlocked() calls snd_soc_card_unbind(card, true)
> without reprobing the mdm9607 platform device, leaving data->bclk non-zero.
> On snd_soc_card_rebind() -> mdm9607_pcm_init(), both writel() calls are
> skipped, leaving primary PCM routing unconfigured if the LPASS registers were
> reset.  Writing these idempotent IOMUX registers unconditionally (as
> apq8016_dai_init() does) or clearing data->bclk on card unbind would avoid
> this.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261228-qdsp6-pcm-v1-0-27884c52e380@linaro.org?part=7

I don't think the IOMUX registers ever lose state, but I'll change it to
do the register writes unconditionally in v2 just because the code for
that is actually a bit simpler.

Thanks,
Stephan
