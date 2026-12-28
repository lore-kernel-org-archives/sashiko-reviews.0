Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453541;
	b=tz3ZYamLFdbV5b41ffDXoWpqxb25zpvTe7aLuFGBIv6g1niDqbyGXlgGwebFNNaaPgLH
	 1x/fSmmXOf3M4Wgd2yQTUzl4aO7jmE90WOzLhFcXZ2fRg8lXcNHrSCylYmehER7oLgc5i
	 syyvtxPy0V83r00zEYZ1UkW63RevadneWMrTlCXss5uSQj9WVGskdpxrG7kR+5/ET41Tt
	 f0/5ouZyGip4ByDx5G3xbvH6hKuuqWDsqykXcIr/XT8xuJlC7+DigN7vMLL8qKMsEO7HF
	 oiksfAFv0rblnwtVNnUIVJ2ZPBmL8Ei5EqfsSwS4TNkF1rMFDlOsqJzpK+iVYoMBO5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=V8qriyb974IImTi/7ZppaWSXsJyXaLf5ljQVra4KOGI=;
	b=tRyGWnp0Jl5SeP5Qs1UOX8mMccgZsGW19TyCYNl35PvC2MtKH8X3K27555/cNXxzmfzT
	 E4+HebGmu1xge3Mkaw0bsfb3E3HGIG93hCyMOv3kH1zfHsc/BcjUESJHKPLcD8RkxTBD4
	 SQff+jm3b040ZAet4fZRuvdud34yi//aUFsfRNYziDE60oA11qeroluxyXBuOkSwupbXc
	 mhv5lCWSpwLaDKj94dgNUDCEf/RpszrQLGoJIRZkqi2RDZQpFO6JbqMPFPfbJEBFcOPpS
	 ePO6cGoq7yIAMw66XGSj7brp4AXTbGGSvhH5D4RgEOxfEEZ7ioQZWknnfyXLyUfN98Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cZ5ZciWb;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35FBE606A682
	for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 10:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35FBE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cZ5ZciWb
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so30484785e9.3
        for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 02:25:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798453539; x=1799058339; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=V8qriyb974IImTi/7ZppaWSXsJyXaLf5ljQVra4KOGI=;
        b=cZ5ZciWbKLNAXFEfWW5PVDl8gpRKtUvVw6j95sss54KbR7YLwSlSG92l3bmKMkP01b
         MMQlcXSzwGw7nE3HVj4xpJ3X0xcS9VQGXlIwVnW1N7wVOpHfOabufuF46cjwbD3udX01
         pXbhp8qB4VNzeK5OQLS9J9ZoAHuBtS56NhUMU1WS8wnPwioPrt6QDExrontQwqzi7IrJ
         U9khDbZLoewRt9X9YPcbaeKRcIYbzkfJBlHDOfWVkYFtD55xCVou8gjY3cba59biqZR1
         qGi1kD6wPB3I/1ot/o1QvWW2kKUpJgoi3PeqBHFFrNZhaF9097g0K0sgo1EF4yvX0BaL
         YywA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453539; x=1799058339;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=V8qriyb974IImTi/7ZppaWSXsJyXaLf5ljQVra4KOGI=;
        b=Zh2OFMGe6r6Y6JvYqKdvE42z/VpE8IKsgjJJwyuQ2EI648Q+XJuoU+aBeNbSw9aRJ6
         6P29emlECtdQTXbjaXsLb7NRyo2FYB2kvApjzVyL8bUyQMG7eZoFo0fzViGk8Y7x+eNA
         xPbHrg7nH/IEjUgB43/XhpAPgCsRq2J9l9C/8786cuRIVIQpiqqq9UyoCRn+Ki36QRys
         coV5+g84ClOLwjeMwpOc7n268PJs8xiDjl4y96V9vfjH+OrR5K8wyWyyvGJ+heXC5jws
         1C8PYFo75ImrwU64BVsTXeSY6nHTImV3V+28/s7ZpwF05vkDOYUHSXjJjiDwMiQgPRLI
         iomw==
X-Gm-Message-State: AB4q+uGfv5h8mP2OQp/7jJ3Vo0dBnfyVvh3B1a0zhFAPNwiwvQye1uwl
	lZdRTlIH6D1R267aTZcmUS7U/mZpP5xGS0LtXYFnUz2ys0g31JzdapHr86yDErVAW2R5CHodxZE
	8omNZ+dU=
X-Gm-Gg: AZFdTZcYAVRa7mF+UJ3tQYvuglJ+CV7iS/jIuKgBYUI+Dn+YXPY4e0zMLjHF74/6ctq
	XCIH+S8HFnRGzeYziSsoh45ib6TjbTgWNRM6U/PDXFSbgt4u2IUtcg2IorSZJmmarchaTyUQgBb
	11fIP6htw9TqMiy+WdH4z7qppW39wnL8ae09IQ4/v89qFxMO28p9GLUKOig6jXJ/10yWE3p+Yu5
	svwG5WOQCaGXU0b2S/eDPXZ5fmGppFkhL8pO2DFkMtUln54cxh+Z4yB8QksP3zmFMI1Nyh6FWYj
	vxfI2BFQxCsfXMTFayJC6tXPxyMFP4h3x/IsjoPsKeGxwnKCbp2mlzfTyykQzAtu6PsDVl392ZW
	8O2PQo8nMoO4QSu7yz2f3DDTcmNIvyfEsSJRlprmKWrfjIK4apVYFtwvNCN6zkiWOCZdWS/BOJk
	Fkjx62lF22+dMNK6UHSj/sUp3PDknYaXAPG/4SLzob3pQVG8EUf8zbrqv/4VfQRgocEjyHVKoE9
	9/NAbVQP1HV074j82UFZA/F2U61DumpS6q4h3oekkSqCargIDRgJQqBBRgQqZaKFueQTSQtQ94G
	SOkX+roLuLpzCaKCRzfD2ya8v3LrWxeBodZAklgx0o5FNiSe1LRIO+8npVU=
X-Received: by 2002:a05:600c:1d97:b0:4bd:ae52:3308 with SMTP id 5b1f17b1804b1-4bdcf8d69edmr298846265e9.20.1798453539591;
        Mon, 28 Dec 2026 02:25:39 -0800 (PST)
Received: from linaro.org ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm747763445e9.13.2026.12.28.02.25.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:25:39 -0800 (PST)
Date: Mon, 28 Dec 2026 11:25:29 +0100
From: Stephan Gerhold <stephan.gerhold@linaro.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] ASoC: qcom: qdsp6: q6afe: Pass TDM data-out, invert-sync
 and data-delay to DSP
Message-ID: <azI5GdhbLDFlruaU@linaro.org>
References: <20261222-qdsp6-tdm-data-delay-v1-1-afa0e6c9617b@linaro.org>
 <sashiko-outbox-284176@kernel.org>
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
In-Reply-To: <sashiko-outbox-284176@kernel.org>

On Tue, Dec 22, 2026 at 11:04:49AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] ASoC: qcom: struct q6afe_dai_data growth causes order-4
>   allocation in probe
> --
> 
> commit 6fb332d8645a9903d70725f1addb49aad44c6314
> Author: Stephan Gerhold <stephan.gerhold@linaro.org>
> 
> ASoC: qcom: qdsp6: q6afe: Pass TDM data-out, invert-sync and data-delay to DSP
> 
> This commit adds data_out_enable, invert_sync, and data_delay fields to
> struct q6afe_tdm_cfg and propagates the parsed DT values from
> q6tdm_hw_params() through q6afe_tdm_port_prepare() to the DSP.
> 
> > diff --git a/sound/soc/qcom/qdsp6/q6afe.h b/sound/soc/qcom/qdsp6/q6afe.h
> > index 1ac70eb628574..079fe28d10f34 100644
> > --- a/sound/soc/qcom/qdsp6/q6afe.h
> > +++ b/sound/soc/qcom/qdsp6/q6afe.h
> > @@ -190,6 +190,9 @@ struct q6afe_tdm_cfg {
> >  	u16	sync_mode;
> >  	u16	sync_src;
> >  	u16	nslots_per_frame;
> > +	u16	data_out_enable;
> > +	u16	invert_sync;
> > +	u16	data_delay;
> >  	u16	slot_width;
> >  	u16	slot_mask;
> >  	u32	data_align_type;
> 
> [Severity: Medium]
> Does growing struct q6afe_tdm_cfg push q6afe_dai_dev_probe() into an order-4
> allocation?
> 
> Adding these three u16 fields adds 4 net bytes to struct q6afe_tdm_cfg.
> Because struct q6afe_port_config embeds all six port config structs by value
> and struct q6afe_dai_data holds port_config[AFE_PORT_MAX] (205 entries),
> struct q6afe_dai_data grows from 32192 to 33008 bytes on 64-bit kernels.
> 
> q6afe_dai_dev_probe() allocates dai_data via devm_kzalloc_obj(), so on
> 64-bit 4 KiB-page kernels this crosses 32 KiB into an order-4 (64 KiB)
> allocation, exceeding PAGE_ALLOC_COSTLY_ORDER.  That wastes ~32 KiB per
> probe and increases -ENOMEM risk under fragmentation during ADSP restart.
> 
> Converting struct q6afe_port_config to a union (matching union
> afe_port_config in q6afe.c) would avoid the order-4 allocation.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261222-qdsp6-tdm-data-delay-v1-1-afa0e6c9617b@linaro.org?part=1

For reference: This is valid AFAICT, but really unrelated to the fix
I submitted. I sent a separate patch changing the struct to union:

https://lore.kernel.org/r/20261228-b4-q6afe-port-config-union-v1-1-08e126e4103b@linaro.org/

Thanks,
Stephan
