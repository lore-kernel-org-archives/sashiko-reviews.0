Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796774166;
	b=Kqv1PuFizK5wkSCN8jBJkqOa7WZGKacGqYFRIoBmUUnxQBbvIk+Rdq6ss69I0j1YfPXf
	 UhywRnU9g+np9mmQI85x4V+vwgz1uj/LRNjrE+aO3V3OB+IZRqcUKNpe9LLXWwfLRIcpd
	 NFBTUKGC+iEbkUCXDHfJ1UBNjoHb7T3toxHG+2jU4APOC8STDTotm1vCzTsEpdWG44ZHB
	 Kr1cTuhw9YZ8dbonD6LCpVFXLLLf77j+2gDGQgMw3QvXORAd2xoZmFxAVX7tkpNzwjbh7
	 /C97CtzRLSl+FnYEMNSuK6IvKI0CI2hQp5b9SlMNKvEqkUQjP5Q8PbZwkCzVKlM/WUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=dqN3o3sI7BOI0iRwvDV9ylD5xarulR8pLjoGNTNrVyk=;
	b=3xl5dDAscS3egkI17sXrTj86S/TTUJbDLvf5ZM96xybmZEXcGsqy7vFk+dj0nh1xZJ28
	 mIm4gA/SvMm8dDlRfGRtOm4aqH/AWDJXqOd+znXbjxz+CVVPqviDv2v5lJHiCN6ZoYLnb
	 bADt34DH9Lf9OMZPaC+VxHiS0v313bWoSAGyTqj5HZaSwaFnZob6wM8BuZVVPdf5hdJx7
	 e9BYvKZoD/QKUbdG/c20QM/cLjr+3yxwtX2yw5MF5dCbAiFwQVssjKRRbEb5tqIoV0eOD
	 4kF0tFhC26NgHj9XfBuAsr3FhLjyoGSyF7S1+TZKti1Yz903GDmmIcFu479Ezm9tM3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iCBqocas;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99A5E606A32D
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 23:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99A5E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iCBqocas
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55ade1de0b4so2834591cf.3
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 15:56:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796774164; x=1797378964; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dqN3o3sI7BOI0iRwvDV9ylD5xarulR8pLjoGNTNrVyk=;
        b=iCBqocasBhUyxwkp6TmYwfDNMuwLaG9452RIzVp5/LYVLrHaLyr3RHDRoidtY2G/tT
         ql4gig/S6BdYX3ILBYY7rh5dlieGzCyTixkDy+eMzJVXhy4hjcSsm81tpoNeQ5LOFDKI
         TbhWLwuee/FmLirIoyFGtj53sQMhaAMi6UcdNjNH6XHxJNHf/P8hpDmFtEch1WniOlXO
         ScqNkQK8BpTpKYDjDOeIQC29D4iQZsjlikFpuaRqqAwazu9/+JZlbP6FXBhbwmDtKaJL
         oq3B/57wY0zJ3zsadxqecvNQTesuCS8eFQu+ZR8VGaDNzL47qbyBOJU5A5927PDzzbDW
         4SJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796774164; x=1797378964;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dqN3o3sI7BOI0iRwvDV9ylD5xarulR8pLjoGNTNrVyk=;
        b=wRonPEybj4052V7ll80xzJkvI3E9TIwdDA+fJFLOf7HAHdRnS+z4wh2GaM4841gA4p
         AY9Ece1VCPkxa6i4BtgezTZPdNO3WuTXFtcqFjdk0eOz3tnXmjGNMXP/KwY7c2VrFbDD
         wDkbGDmc6gyS6v1yhX1UQUYtBEhoRJYk2XiNl9bHa0QqQF6TIj/D6WDo9WN9gO2R70y5
         p/llMq+Mdol+LeBpvpSTrgxA+lSODiEvggNml845yiNpQKBtwr2hOYv9xLZD6kFrgRBA
         Ve4vvTUk/3zv0zwKmWdhMltzLVsXRhM4n48+za7f+OKW+xl2w3taVsdjwGr8HTUQc+AZ
         5Mfg==
X-Gm-Message-State: APuU4Z9ZrbgZ5XuniUmkzJGdmvHPOKHGXI3djRxI54YPuaTVykSAt0Hj
	lkWSMo8RQMpp5UBMiVbfMseBRpaJRou/AcfxbzeH8iH3PU3vb8NUse6L3fVHluvYiXU=
X-Gm-Gg: AZFdTZd3zCpO06n5mXRoA+pmAACVMSYZ4hjmVCgHigS+b2c0WGGtMy20Zaib1yR6e3q
	04ysO4lnoP+Jr0FCJRNEW5vcJrmhQnWjqaHcOSj3cN3wRV5HhYWzEv+TydtwZEWJMXYdgtqfkp7
	AfHQzU7OPPBXxHB3a0N4Df8+SQPc7OBrlqcSFpA3arzajEkynpPXwsKKYzF+AVZKs6MkSH/Gf2y
	GJyx2nhHXajxmgPgwHf9j79FMPDdm49KJB0CHWc4PqOAKjZDLu1nuGzmSCytQxKKxzlybxyB5qx
	XU493E0TgqBqFdPH0daa5vCikLC4KUP2Ok46kQahQd3tMM0VKmKQo2Z3hKihPMlopcBOxonB+j8
	R4R/c4IV35RSShAbjBFQiNbanpYm+sU3dwmBc5ZrwVcgh2lhpZFoq3Np25y8kH8Zocb8MrINrs8
	YlvktrhO8OmK9gcDi2H81Gj3aXT2oVf0MxL5hP31S9je/xL/L3c1MtnXmd8xDQp5wLJkWy2Herc
	SWiQtZ16Emshk+hPu49RyizPw087qkMpFFLxqR9Wecd7Nc+YTkRubODwhyjw3mhda08C0dThsry
	ZNieQGq96DxeKNUSstZCFWSRPdA3fk1MWzaYQFAetO/XvADxTa12d2pVhk6xj6KDkhZRvxhy/Z8
	b0kNKlogr07uALvGr/SVG70aa95OhcrE9aUFLHqDU7Wjk+PsAsCI=
X-Received: by 2002:a05:622a:14c6:b0:536:92a8:aa99 with SMTP id d75a77b69052e-55e7da6b184mr10751421cf.71.1796774164179;
        Tue, 08 Dec 2026 15:56:04 -0800 (PST)
Received: from ?IPV6:2600:4040:5abf:f200::9dd? ([2600:4040:5abf:f200::9dd])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c3157656sm5932586d6.24.2026.12.08.15.56.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 15:56:03 -0800 (PST)
Message-ID: <7c8bb877-a0db-4d7f-a5cf-14dc1dbaeb67@gmail.com>
Date: Tue, 8 Dec 2026 18:56:02 -0500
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
Subject: Re: [PATCH v9 02/13] drm/mediatek: Implement Display Stream
 Compression support
To: sashiko-reviews@lists.linux.dev,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: robh@kernel.org, conor+dt@kernel.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org
References: <20260916110825.102631-1-angelogioacchino.delregno@collabora.com>
 <20260916110825.102631-3-angelogioacchino.delregno@collabora.com>
 <20260916112209.15D5A1F00893@smtp.kernel.org>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <20260916112209.15D5A1F00893@smtp.kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Angelo,

On 9/16/26 7:22 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential issue(s) to consider:
> - [High] drm/mediatek: dsc: Hardware enabled before configuration causing mid-flight reconfiguration
> - [High] drm/mediatek: dsc: Stale dsc_config_done flag breaks non-DSC display modes
> - [Medium] drm/mediatek: mtk_dsi: Uninitialized DSC slice_chunk_size used in early PS control write
> --
> 
> commit 28d40a7882b85945a98abc9cb60efffdd694dc30
> Author: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
> 
> drm/mediatek: Implement Display Stream Compression support
> 
> This commit introduces a new driver for the Display Stream Compression (DSC)
> IP and adds DSC parameter handling to the mtk_dsi driver to compute and
> configure the required compression parameters.
> 
>> diff --git a/drivers/gpu/drm/mediatek/mtk_crtc.c b/drivers/gpu/drm/mediatek/mtk_crtc.c
>> --- a/drivers/gpu/drm/mediatek/mtk_crtc.c
>> +++ b/drivers/gpu/drm/mediatek/mtk_crtc.c
> [ ... ]
>> @@ -406,6 +409,17 @@ static int mtk_crtc_ddp_hw_init(struct mtk_crtc *mtk_crtc)
>>  	for (i = 0; i < mtk_crtc->ddp_comp_nr; i++) {
>>  		struct mtk_ddp_comp *comp = mtk_crtc->ddp_comp[i];
> [ ... ]
>>  		mtk_ddp_comp_config(comp, width, height, vrefresh, bpc, NULL);
>>  		mtk_ddp_comp_start(comp);
>>  	}
>>  
>> +	/* Setup the DSC if present, with the config coming from DSI */
>> +	if (comp_dsc && comp_dsi) {
>> +		dsc_cfg = mtk_dsi_get_dsc_config(comp_dsi->dev);
>> +		if (dsc_cfg)
>> +			mtk_ddp_comp_dsc_setup(comp_dsc, dsc_cfg);
>> +	}
> 
> [Severity: High]
> In the loop above, mtk_ddp_comp_start() is called for all components, which
> would execute mtk_dsc_start() and set the DSC_EN bit. Since
> mtk_ddp_comp_dsc_setup() is only called after this loop finishes, does this
> enable the DSC IP hardware before its configuration registers are initialized?
> 
>> diff --git a/drivers/gpu/drm/mediatek/mtk_disp_dsc.c b/drivers/gpu/drm/mediatek/mtk_disp_dsc.c
>> --- /dev/null
>> +++ b/drivers/gpu/drm/mediatek/mtk_disp_dsc.c
> [ ... ]
>> +void mtk_dsc_stop(struct device *dev)
>> +{
>> +	struct mtk_dsc *disp_dsc = dev_get_drvdata(dev);
>> +
>> +	writel(0, disp_dsc->reg + DISP_REG_DSC_CON);
>> +}
> 
> [Severity: High]
> When the hardware is stopped here, the disp_dsc->dsc_config_done flag isn't
> cleared. If the display pipeline is later restarted in a non-DSC mode, will
> this stale flag cause mtk_dsc_start() to skip the bypass mode setup and
> incorrectly enable the compression hardware?
> 
>> diff --git a/drivers/gpu/drm/mediatek/mtk_dsi.c b/drivers/gpu/drm/mediatek/mtk_dsi.c
>> --- a/drivers/gpu/drm/mediatek/mtk_dsi.c
>> +++ b/drivers/gpu/drm/mediatek/mtk_dsi.c
[...]

Thanks for this patchset, I'm using it to bring up mainline on a Moto
Pad 2026 (MT6835). I ran into sashiko's flagged first issue on real
hardware and saw a consequence of the stale dsc_config_done flag
(second issue) when re-enabling the display in DSC mode without 
switching to non-DSC (needed to get touch working...)

First enable: mtk_dsc_start() sees !dsc_config_done and starts DSC in
bypass.
Later enables: mtk_dsc_stop() wrote CON = 0 without clearing
dsc_config_done, so mtk_dsc_start() sets EN on a cleared control 
register.

In both cases mtk_dsc_setup() then disables and re-enables DSC_EN mid-
-stream after the loop. The panel receives a malformed stream for a 
moment at every enable, on this hardware the panel can't recover from
that unless it is reinitialized, showing some snow/static patterns.
Manually toggling DSC_EN off and back on mid-stream reproduces the same
garbled state until the panel is reinitialized. 

Moving mtk_ddp_comp_dsc_setup() before the config/start loop fixes this
on my hardware (clearing dsc_config_done in mtk_dsc_stop() would still be
needed for switching back to non-DSC.)

Thanks,
Haipeng
